#!/usr/bin/env python3
import pathlib
import re
import sys

from smali_patcher import SmaliFile, find_smali


SEM_BIOMETRIC_FEATURE = "Lcom/android/server/biometrics/SemBiometricFeature;"
POWER_MANAGER_UTIL = "Lcom/android/server/power/PowerManagerUtil;"

WRITE_OP = re.compile(
    r"(?:const\S*|move\S*|sget\S*|iget\S*|new-\S+|add-\S+|sub-\S+|mul-\S+|"
    r"div-\S+|rem-\S+|and-\S+|or-\S+|xor-\S+|shl-\S+|shr-\S+|ushr-\S+|"
    r"neg-\S+|not-\S+|int-to-\S+|long-to-\S+|float-to-\S+|double-to-\S+|"
    r"cmp\S*|check-cast|instance-of|array-length|string-length|create-\S+)"
)


def _last_write_before(method: str, register: str, end: int) -> str | None:
    last = None
    pattern = re.compile(rf"(?m)^[ \t]*(?P<opcode>\S+)[ \t]+{re.escape(register)}\b[^\n]*$")
    for match in pattern.finditer(method, 0, end):
        if WRITE_OP.fullmatch(match.group("opcode")):
            last = match.group(0).strip()
    return last


def _constant_register(method: str, end: int, value: bool) -> str:
    registers = sorted(set(re.findall(r"(?m)^[ \t]*\S+[ \t]+([vp]\d+)\b", method[:end])))
    for register in registers:
        if _last_write_before(method, register, end) == f"const/4 {register}, 0x{int(value):x}":
            return register
    raise RuntimeError("no register holds the requested constant at the side-FP assignment")


def _replace_method(smali: SmaliFile, method: str) -> None:
    smali.replace_method("<clinit>()V", method)


def _force_boolean(smali: SmaliFile, field: str, value: bool) -> None:
    method = smali.get_method("<clinit>()V")
    field_ref = f"{SEM_BIOMETRIC_FEATURE}->{field}:Z"
    pattern = re.compile(rf"(?m)^([ \t]*)sput-boolean ([vp]\d+), {re.escape(field_ref)}[ \t]*$")
    matches = list(pattern.finditer(method))
    if not matches:
        if re.search(rf"(?m)^[ \t]*sput-boolean [vp]\d+, {re.escape(field_ref)}[ \t]*$", smali.text):
            raise RuntimeError(f"{smali.path.name}: {field} is not assigned in <clinit>")
        return
    if len(matches) != 1:
        raise RuntimeError(f"{smali.path.name}: expected one assignment for {field}")

    target = matches[0]
    register = _constant_register(method, target.start(), value)
    if target.group(2) == register:
        return

    updated = (
        method[: target.start()]
        + f"{target.group(1)}sput-boolean {register}, {field_ref}"
        + method[target.end() :]
    )
    _replace_method(smali, updated)


def _force_side_sensor(smali: SmaliFile) -> None:
    method = smali.get_method("<clinit>()V")
    field_ref = f"{SEM_BIOMETRIC_FEATURE}->FP_FEATURE_SENSOR_IS_SIDE:Z"
    parse = re.compile(
        r'(?m)^(?P<indent>[ \t]*)const-string(?:/jumbo)? (?P<reg>[vp]\d+), "side"[ \t]*\n'
        r"(?:[ \t]*\n)*"
        r"[ \t]*invoke-static \{[^}]*\}, "
        r"Lcom/android/server/aod/AODConfig\$\$ExternalSyntheticOutline0;->"
        r"m\(Ljava/lang/String;Ljava/lang/String;\)Z[ \t]*\n"
        r"(?:[ \t]*\n)*"
        r"[ \t]*move-result (?P=reg)[ \t]*\n"
        r"(?:[ \t]*\n)*"
        rf"[ \t]*sput-boolean (?P=reg), {re.escape(field_ref)}[ \t]*$"
    )
    match = parse.search(method)
    if match is not None:
        indent = match.group("indent")
        register = match.group("reg")
        updated = (
            method[: match.start()]
            + f"{indent}const/4 {register}, 0x1\n\n"
            + f"{indent}sput-boolean {register}, {field_ref}"
            + method[match.end() :]
        )
        _replace_method(smali, updated)
        return

    assignment = re.search(
        rf"(?m)^([ \t]*)sput-boolean ([vp]\d+), {re.escape(field_ref)}[ \t]*$", method
    )
    if assignment is None:
        raise RuntimeError(f"{smali.path.name}: side fingerprint assignment not found")
    register = assignment.group(2)
    if _last_write_before(method, register, assignment.start()) == f"const/4 {register}, 0x1":
        return
    constant = _constant_register(method, assignment.start(), True)
    updated = (
        method[: assignment.start()]
        + f"{assignment.group(1)}sput-boolean {constant}, {field_ref}"
        + method[assignment.end() :]
    )
    _replace_method(smali, updated)


def _patch_sem_biometric_feature(smali: SmaliFile) -> None:
    _force_boolean(smali, "FP_FEATURE_SENSOR_IS_IN_DISPLAY_TYPE", False)
    _force_boolean(smali, "FP_FEATURE_SENSOR_IS_OPTICAL", False)
    _force_boolean(smali, "FP_FEATURE_SENSOR_IS_ULTRASONIC", False)
    _force_side_sensor(smali)
    smali.write()


def _remove_in_display_flag(smali: SmaliFile) -> None:
    field = ".field public static final SECURITY_FINGERPRINT_IN_DISPLAY:Z"
    if field in smali.text:
        smali.remove_field(field)

    method = smali.get_method("<clinit>()V")
    pattern = (
        rf"(?m)^[ \t]*sput-boolean [vp]\d+, "
        rf"{re.escape(POWER_MANAGER_UTIL)}->SECURITY_FINGERPRINT_IN_DISPLAY:Z[ \t]*\n"
        rf"(?:[ \t]*\n)?"
    )
    updated = re.sub(pattern, "", method)
    if updated != method:
        _replace_method(smali, updated)
    smali.write()


def _remove_early_wakeup_check(smali: SmaliFile) -> None:
    signature = "setEarlyDisplayEnabledLocked(IZ)V"
    method = smali.get_method(signature)
    pattern = (
        rf"(?m)^[ \t]*sget-boolean [vp]\d+, "
        rf"{re.escape(POWER_MANAGER_UTIL)}->SECURITY_FINGERPRINT_IN_DISPLAY:Z[ \t]*\n"
        rf"(?:[ \t]*\n)?"
        rf"[ \t]*if-nez [vp]\d+, :\w+[ \t]*\n"
        rf"(?:[ \t]*\n)?"
    )
    updated = re.sub(pattern, "", method)
    if updated != method:
        smali.replace_method(signature, updated)
    smali.write()


def main() -> int:
    if len(sys.argv) != 2:
        raise SystemExit("Usage: patch_services.py <services-smali>")
    services = pathlib.Path(sys.argv[1])

    _patch_sem_biometric_feature(
        SmaliFile(find_smali(services, "com/android/server/biometrics/SemBiometricFeature.smali"))
    )
    _remove_in_display_flag(
        SmaliFile(find_smali(services, "com/android/server/power/PowerManagerUtil.smali"))
    )
    _remove_early_wakeup_check(
        SmaliFile(find_smali(services, "com/android/server/display/EarlyWakeUpManager.smali"))
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
