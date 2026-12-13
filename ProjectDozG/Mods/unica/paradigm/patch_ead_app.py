#!/usr/bin/env python3
import re
import sys

from smali_patcher import SmaliFile, find_smali


RESOURCE_IDS = {
    "com/samsung/android/sead/EadFlickerController.smali": {
        "0x1070056": "0x1070057",
        "0x107005a": "0x107005b",
        "0x1070058": "0x1070059",
        "0x107005c": "0x107005d",
    },
    "com/samsung/android/sead/EadLuxController.smali": {
        "0x1070055": "0x1070056",
        "0x1070059": "0x107005a",
        "0x1070057": "0x1070058",
        "0x107005b": "0x107005c",
    },
    "com/samsung/android/sead/EnvironmentAdaptiveDisplayService.smali": {
        "0x1070047": "0x1070048",
        "0x107005d": "0x107005e",
        "0x107005e": "0x107005f",
        "0x1070063": "0x1070064",
        "0x1070064": "0x1070065",
        "0x107005f": "0x1070060",
        "0x1070060": "0x1070061",
        "0x1070061": "0x1070062",
        "0x1070062": "0x1070063",
        "0x107006e": "0x107006f",
        "0x107004b": "0x107004c",
    },
}

CONST_ARRAY = re.compile(
    r"^(?P<indent>[ \t]*)const (?P<reg>[vp]\d+), "
    r"(?P<value>0x[0-9a-fA-F]+)"
    r"(?P<gap>(?:\r?\n[ \t]*)+)"
    r"invoke-virtual \{(?P<obj>[vp]\d+), (?P=reg)\}, "
    r"Landroid/content/res/Resources;->get(?:Int|String)Array\(I\)\[",
    re.MULTILINE,
)


def count_uses(text: str, values: set[str]) -> dict[str, int]:
    counts = {value: 0 for value in values}
    for match in CONST_ARRAY.finditer(text):
        value = match.group("value").lower()
        if value in counts:
            counts[value] += 1
    return counts


def patch_file(smali: SmaliFile, mapping: dict[str, str]) -> bool:
    old_only = {old for old in mapping if old not in mapping.values()}
    new_only = {new for new in mapping.values() if new not in mapping}

    old_counts = count_uses(smali.text, set(mapping))
    old_only_counts = {old: old_counts[old] for old in old_only}
    new_only_counts = count_uses(smali.text, new_only)

    if all(count == 0 for count in old_only_counts.values()) and all(
        count == 1 for count in new_only_counts.values()
    ):
        return False

    if any(count != 1 for count in old_counts.values()) or any(
        count > 0 for count in new_only_counts.values()
    ):
        raise RuntimeError(
            f"{smali.path}: unexpected EAD resource IDs "
            f"(old={old_counts}, new={new_only_counts})"
        )

    applied = {old: 0 for old in mapping}

    def replace(match: re.Match[str]) -> str:
        value = match.group("value").lower()
        if value not in mapping:
            return match.group(0)
        applied[value] += 1
        return match.group(0).replace(match.group("value"), mapping[value], 1)

    smali.text = CONST_ARRAY.sub(replace, smali.text)

    missing = [old for old, count in applied.items() if count != 1]
    if missing:
        raise RuntimeError(f"{smali.path}: EAD resource IDs not replaced: {missing}")
    return True


def main() -> int:
    apk_dir = sys.argv[1]
    for rel, mapping in RESOURCE_IDS.items():
        smali = SmaliFile(find_smali(apk_dir, rel))
        if patch_file(smali, mapping):
            smali.write()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
