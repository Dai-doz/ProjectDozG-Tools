#!/usr/bin/env python3
import pathlib
import re
import sys

from smali_patcher import SmaliFile, find_smali


LS_RUNE = "Lcom/android/systemui/LsRune;"
DEVICE_TYPE = "Lcom/android/systemui/util/DeviceType;"

WRITE_OP = re.compile(
    r"(?:const\S*|move\S*|sget\S*|iget\S*|new-\S+|add-\S+|sub-\S+|mul-\S+|"
    r"div-\S+|rem-\S+|and-\S+|or-\S+|xor-\S+|shl-\S+|shr-\S+|ushr-\S+|"
    r"neg-\S+|not-\S+|int-to-\S+|long-to-\S+|float-to-\S+|double-to-\S+|"
    r"cmp\S*|check-cast|instance-of|array-length|string-length|create-\S+)"
)

IN_DISPLAY_BODY = """    .locals 3

    sget v0, Lcom/android/systemui/util/DeviceType;->supportInDisplayFingerprint:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    sput v2, Lcom/android/systemui/util/DeviceType;->supportInDisplayFingerprint:I

    :cond_0
    sget v0, Lcom/android/systemui/util/DeviceType;->supportInDisplayFingerprint:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    return v1

    :cond_1
    return v2"""

OPTICAL_BODY = """    .locals 3

    sget v0, Lcom/android/systemui/util/DeviceType;->supportOpticalFingerprint:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    sput v2, Lcom/android/systemui/util/DeviceType;->supportOpticalFingerprint:I

    :cond_0
    sget v0, Lcom/android/systemui/util/DeviceType;->supportOpticalFingerprint:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    return v1

    :cond_1
    return v2"""

SIDE_BODY = """    .locals 3

    sget v0, Lcom/android/systemui/util/DeviceType;->supportSideFingerprint:I

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    sput v2, Lcom/android/systemui/util/DeviceType;->supportSideFingerprint:I

    :cond_0
    sget v0, Lcom/android/systemui/util/DeviceType;->supportSideFingerprint:I

    if-ne v0, v2, :cond_1

    return v2

    :cond_1
    const/4 v0, 0x0

    return v0"""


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


def _zero_register(method: str, end: int) -> str:
    registers = sorted(set(re.findall(r"(?m)^[ \t]*\S+[ \t]+([vp]\d+)\b", method[:end])))
    for register in registers:
        if _last_write(method, register, end) == f"const/4 {register}, 0x0":
            return register
    raise RuntimeError("LsRune: no register holds 0 before the fingerprint assignment")


def _disable_rune_flag(smali: SmaliFile, field: str) -> None:
    if not re.search(rf"(?m)^\.field[^\n]*\b{re.escape(field)}:Z[ \t]*$", smali.text):
        return

    sig = "<clinit>()V"
    method = smali.get_method(sig)
    field_ref = f"{LS_RUNE}->{field}:Z"
    pattern = re.compile(
        rf"(?m)^([ \t]*)sput-boolean ([vp]\d+), {re.escape(field_ref)}[ \t]*$"
    )
    matches = list(pattern.finditer(method))
    if len(matches) != 1:
        raise RuntimeError(f"LsRune: expected one assignment for {field}, found {len(matches)}")

    target = matches[0]
    register = target.group(2)
    if _last_write(method, register, target.start()) == f"const/4 {register}, 0x0":
        return

    constant = _zero_register(method, target.start())
    updated = (
        method[: target.start()]
        + f"{target.group(1)}sput-boolean {constant}, {field_ref}"
        + method[target.end() :]
    )
    smali.replace_method(sig, updated)


def main() -> int:
    if len(sys.argv) != 2:
        raise SystemExit("Usage: patch_systemui.py <systemui-smali>")
    systemui = pathlib.Path(sys.argv[1])

    device_type = SmaliFile(
        find_smali(systemui, "com/android/systemui/util/DeviceType.smali")
    )
    _replace_method_body(device_type, "isInDisplayFingerprintSupported()Z", IN_DISPLAY_BODY)
    _replace_method_body(device_type, "isOpticalFingerprintSupported()Z", OPTICAL_BODY)
    _replace_method_body(device_type, "isSideFingerprintSupported()Z", SIDE_BODY)
    device_type.write()

    ls_rune = SmaliFile(find_smali(systemui, "com/android/systemui/LsRune.smali"))
    _disable_rune_flag(ls_rune, "SECURITY_FINGERPRINT_IN_DISPLAY")
    _disable_rune_flag(ls_rune, "SECURITY_FINGERPRINT_IN_DISPLAY_OPTICAL")
    ls_rune.write()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
