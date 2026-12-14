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
    field_write = re.compile(
        rf"(?m)^([ \t]*)iput-byte [vp]\d+, p0, {re.escape(HIDL_SENSOR_TYPE)}[ \t]*$"
    )
    writes = list(field_write.finditer(body))
    if len(writes) != 1:
        raise RuntimeError(
            "HidlFingerprintSensorConfig: expected one sensorType assignment, "
            f"found {len(writes)}"
        )
    if re.search(
        rf"(?m)^[ \t]*const/4 (v\d+), 0x5[ \t]*\n(?:[ \t]*\n)*"
        rf"[ \t]*iput-byte \1, p0, {re.escape(HIDL_SENSOR_TYPE)}[ \t]*$",
        body,
    ):
        return

    def add_override(method: str) -> str:
        register_decl = re.search(
            r"(?m)^([ \t]*)\.(locals|registers)[ \t]+(\d+)[ \t]*$", method
        )
        if register_decl is None:
            raise RuntimeError(
                "HidlFingerprintSensorConfig: constructor has no register declaration"
            )

        kind = register_decl.group(2)
        register_count = int(register_decl.group(3))
        local_count = register_count
        if kind == "registers":
            header = method[: method.find("\n")]
            is_static = bool(re.search(r"\bstatic\b", header))
            descriptor = target_sig[target_sig.find("(") + 1 : target_sig.rfind(")")]
            parameter_words = 0 if is_static else 1
            index = 0
            while index < len(descriptor):
                char = descriptor[index]
                if char == "[":
                    while index < len(descriptor) and descriptor[index] == "[":
                        index += 1
                    if index < len(descriptor) and descriptor[index] == "L":
                        index = descriptor.find(";", index) + 1
                    else:
                        index += 1
                    parameter_words += 1
                elif char == "L":
                    index = descriptor.find(";", index) + 1
                    parameter_words += 1
                else:
                    parameter_words += 2 if char in "JD" else 1
                    index += 1
            local_count = register_count - parameter_words
            if local_count < 0:
                raise RuntimeError(
                    "HidlFingerprintSensorConfig: invalid constructor register count"
                )

        # Adding a local moves parameter registers. Preserve any p-registers
        # that this method spells as vN, then use the newly reserved local.
        register_ref = re.compile(
            r"(?<![A-Za-z0-9_$/])v(\d+)(?![A-Za-z0-9_$/])"
        )

        def shift_parameters(line: str) -> str:
            if line.lstrip().startswith("#"):
                return line
            quote = line.find('"')
            if quote < 0:
                quote = len(line)
            code, literal = line[:quote], line[quote:]
            code = register_ref.sub(
                lambda match: (
                    f"v{int(match.group(1)) + 1}"
                    if int(match.group(1)) >= local_count
                    else match.group(0)
                ),
                code,
            )
            return code + literal

        method = "".join(
            shift_parameters(line) for line in method.splitlines(keepends=True)
        )
        register_decl = re.search(
            r"(?m)^([ \t]*)\.(locals|registers)[ \t]+(\d+)[ \t]*$", method
        )
        if register_decl is None:
            raise RuntimeError("HidlFingerprintSensorConfig: register declaration lost")
        new_decl = (
            f"{register_decl.group(1)}.{register_decl.group(2)} "
            f"{int(register_decl.group(3)) + 1}"
        )
        method = (
            method[: register_decl.start()]
            + new_decl
            + method[register_decl.end() :]
        )

        updated_write = re.compile(
            rf"(?m)^([ \t]*)iput-byte [vp]\d+, p0, {re.escape(HIDL_SENSOR_TYPE)}[ \t]*$"
        )
        write = updated_write.search(method)
        if write is None:
            raise RuntimeError(
                "HidlFingerprintSensorConfig: sensorType assignment changed unexpectedly"
            )
        indent = write.group(1)
        temp = f"v{local_count}"
        replacement = (
            f"{indent}const/4 {temp}, 0x5\n"
            f"{indent}iput-byte {temp}, p0, {HIDL_SENSOR_TYPE}"
        )
        return updated_write.sub(lambda _: replacement, method, count=1)

    hidl.edit_method(target_sig, add_override)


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
