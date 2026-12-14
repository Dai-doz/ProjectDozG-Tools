#!/usr/bin/env python3
import pathlib
import re
import sys

from smali_patcher import SmaliFile, find_smali


HIDL_SENSOR_TYPE = (
    "Landroid/hardware/fingerprint/HidlFingerprintSensorConfig;->sensorType:B"
)


def _replace_method_body(smali: SmaliFile, sig: str, body: str) -> None:
    if body.strip() not in smali.get_method(sig):
        smali.replace_method_body(sig, body)


def _set_side_sensor_type(hidl: SmaliFile) -> None:
    methods = re.finditer(
        r"(?m)^[ \t]*\.method\b[^\n]*[ \t]([^\s]+)[ \t]*$", hidl.text
    )
    target_sig = None
    for match in methods:
        sig = match.group(1)
        body = hidl.get_method(sig)
        if HIDL_SENSOR_TYPE in body and "->setSensorLocation(III)V" in body:
            target_sig = sig
            break

    if target_sig is None:
        raise RuntimeError(
            "HidlFingerprintSensorConfig: constructor assigning sensorType not found"
        )

    body = hidl.get_method(target_sig)
    mapping = re.compile(
        rf"(?m)^([ \t]*)iput-byte v2, p0, {re.escape(HIDL_SENSOR_TYPE)}[ \t]*$"
    )
    if re.search(
        rf"(?m)^([ \t]*)const/4 v2, 0x5\s+iput-byte v2, p0, {re.escape(HIDL_SENSOR_TYPE)}$",
        body,
    ):
        return

    if len(list(mapping.finditer(body))) != 1:
        raise RuntimeError(
            "HidlFingerprintSensorConfig: expected one sensorType assignment from v2"
        )
    hidl.regex_in_method(
        target_sig,
        mapping.pattern,
        rf"\1const/4 v2, 0x5\n\n\1iput-byte v2, {HIDL_SENSOR_TYPE}",
        label="side sensor type mapping",
    )


def _enable_input_rune_flag(input_rune: SmaliFile, field: str) -> None:
    sig = "<clinit>()V"
    pattern = re.compile(
        rf"(?m)^([ \t]*sput-boolean )v\d+(, Lcom/samsung/android/rune/InputRune;->{re.escape(field)}:Z[ \t]*)$"
    )
    matches = list(pattern.finditer(input_rune.get_method(sig)))
    if len(matches) != 1:
        raise RuntimeError(f"InputRune: expected one assignment for {field}, found {len(matches)}")
    if matches[0].group(0).split()[1] == "v4":
        return
    input_rune.regex_in_method(
        sig,
        pattern.pattern,
        rf"\1v4\2",
        label=f"enable {field}",
    )


def main() -> int:
    framework_dir = pathlib.Path(sys.argv[1])

    fingerprint_manager = SmaliFile(
        find_smali(framework_dir, "android/hardware/fingerprint/FingerprintManager.smali")
    )
    _replace_method_body(
        fingerprint_manager,
        "semGetSensorPosition()I",
        """    .locals 1

    const/4 v0, 0x4

    return v0""",
    )
    fingerprint_manager.write()

    hidl_sensor_config = SmaliFile(
        find_smali(
            framework_dir,
            "android/hardware/fingerprint/HidlFingerprintSensorConfig.smali",
        )
    )
    _set_side_sensor_type(hidl_sensor_config)
    hidl_sensor_config.write()

    characteristics = SmaliFile(
        find_smali(
            framework_dir,
            "com/samsung/android/bio/fingerprint/SemFingerprintManager$Characteristics.smali",
        )
    )
    _replace_method_body(
        characteristics,
        "getSensorType()I",
        """    .locals 0

    const/4 p0, 0x1

    return p0""",
    )
    characteristics.write()

    input_rune = SmaliFile(
        find_smali(framework_dir, "com/samsung/android/rune/InputRune.smali")
    )
    _enable_input_rune_flag(input_rune, "PWM_FINGERPRINT_SIDE_TOUCH")
    _enable_input_rune_flag(input_rune, "PWM_SKIP_TOO_FAST_DOUBLE_PRESS")
    input_rune.write()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
