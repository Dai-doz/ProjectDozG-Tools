#!/usr/bin/env python3
import pathlib
import re
import sys

from smali_patcher import SmaliFile, find_smali


WRITE_OP = re.compile(
    r"(?:const\S*|move\S*|sget\S*|iget\S*|new-\S+|add-\S+|sub-\S+|mul-\S+|"
    r"div-\S+|rem-\S+|and-\S+|or-\S+|xor-\S+|shl-\S+|shr-\S+|ushr-\S+|"
    r"neg-\S+|not-\S+|int-to-\S+|long-to-\S+|float-to-\S+|double-to-\S+|"
    r"cmp\S*|check-cast|instance-of|array-length|string-length|create-\S+)"
)


def _replace_method_body(smali: SmaliFile, sig: str, body: str) -> None:
    if body.strip() not in smali.get_method(sig):
        smali.replace_method_body(sig, body)


def _last_write(method: str, register: str, end: int) -> str | None:
    pattern = re.compile(rf"(?m)^[ \t]*(\S+)[ \t]+{re.escape(register)}\b[^\n]*$")
    last = None
    for match in pattern.finditer(method, 0, end):
        if WRITE_OP.fullmatch(match.group(1)):
            last = match.group(0).strip()
    return last


def _true_register(method: str, end: int) -> str:
    registers = sorted(set(re.findall(r"(?m)^[ \t]*\S+[ \t]+([vp]\d+)\b", method[:end])))
    for register in registers:
        if _last_write(method, register, end) == f"const/4 {register}, 0x1":
            return register
    raise RuntimeError("InputRune: no register holds 1 before the flag assignment")


def _enable_input_rune_flag(input_rune: SmaliFile, field: str) -> None:
    sig = "<clinit>()V"
    method = input_rune.get_method(sig)
    field_ref = f"Lcom/samsung/android/rune/InputRune;->{field}:Z"
    pattern = re.compile(
        rf"(?m)^([ \t]*)sput-boolean ([vp]\d+), {re.escape(field_ref)}[ \t]*$"
    )
    matches = list(pattern.finditer(method))
    if len(matches) != 1:
        raise RuntimeError(f"InputRune: expected one assignment for {field}, found {len(matches)}")

    target = matches[0]
    register = target.group(2)
    if _last_write(method, register, target.start()) == f"const/4 {register}, 0x1":
        return

    constant = _true_register(method, target.start())
    updated = (
        method[: target.start()]
        + f"{target.group(1)}sput-boolean {constant}, {field_ref}"
        + method[target.end() :]
    )
    input_rune.replace_method(sig, updated)


def main() -> int:
    if len(sys.argv) != 2:
        raise SystemExit("Usage: patch_framework.py <framework-smali>")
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
