#!/usr/bin/env python3
import re
import sys

from smali_patcher import SmaliFile, find_smali


BRAND_SOUND = "Lcom/samsung/android/secsoundpicker/util/PickerRune;->SUPPORT_SAMSUNG_BRAND_SOUND_ONEUI_7:Z"

OLD_BLOCK = re.compile(
    r"[ \t]*sget [vp]\d+, Landroid/os/Build\$VERSION;->SEM_FIRST_SDK_INT:I\s+"
    r"const/16 [vp]\d+, 0x23\s+"
    r"if-lt [vp]\d+, [vp]\d+, :([A-Za-z0-9_]+)\s+"
    r"move [vp]\d+, [vp]\d+\s+"
    r":\1\s+"
    r"sput-boolean [vp]\d+, " + re.escape(BRAND_SOUND)
)


def main() -> int:
    picker = SmaliFile(
        find_smali(sys.argv[1], "com/samsung/android/secsoundpicker/util/PickerRune.smali")
    )
    needle = f"sput-boolean v3, {BRAND_SOUND}"
    if needle in picker.text and not OLD_BLOCK.search(picker.text):
        return 0

    updated, count = OLD_BLOCK.subn(f"    {needle}", picker.text, count=1)
    if count != 1:
        raise RuntimeError("PickerRune: SUPPORT_SAMSUNG_BRAND_SOUND_ONEUI_7 block not found")
    picker.text = updated
    picker.write()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
