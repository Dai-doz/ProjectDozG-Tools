#!/usr/bin/env python3
import re
import sys

from smali_patcher import SmaliFile, find_smali


def main() -> int:
    apk_dir = sys.argv[1]
    rune = SmaliFile(find_smali(apk_dir, "com/samsung/android/secsoundpicker/util/PickerRune.smali"))

    def patch_clinit(seg: str) -> str:
        if "SEM_FIRST_SDK_INT" not in seg:
            return seg
        updated, n = re.subn(
            r"sget [vp]\d+, Landroid/os/Build\$VERSION;->SEM_FIRST_SDK_INT:I\s+"
            r"const/16 [vp]\d+, 0x23\s+"
            r"if-lt [vp]\d+, [vp]\d+, :cond_\w+\s+"
            r"move ([vp]\d+), ([vp]\d+)\s+"
            r":cond_\w+\s+"
            r"sput-boolean \1, Lcom/samsung/android/secsoundpicker/util/PickerRune;->SUPPORT_SAMSUNG_BRAND_SOUND_ONEUI_7:Z",
            r"sput-boolean \2, Lcom/samsung/android/secsoundpicker/util/PickerRune;->SUPPORT_SAMSUNG_BRAND_SOUND_ONEUI_7:Z",
            seg,
            count=1,
        )
        if n != 1:
            updated, n = re.subn(
                r"sget [vp]\d+, Landroid/os/Build\$VERSION;->SEM_FIRST_SDK_INT:I.*?sput-boolean ([vp]\d+), Lcom/samsung/android/secsoundpicker/util/PickerRune;->SUPPORT_SAMSUNG_BRAND_SOUND_ONEUI_7:Z",
                r"const/4 \1, 0x1\n\n    sput-boolean \1, Lcom/samsung/android/secsoundpicker/util/PickerRune;->SUPPORT_SAMSUNG_BRAND_SOUND_ONEUI_7:Z",
                seg,
                count=1,
                flags=re.DOTALL,
            )
            if n != 1:
                raise RuntimeError("PickerRune: SUPPORT_SAMSUNG_BRAND_SOUND_ONEUI_7 guard not matched")
        return updated

    rune.edit_method("<clinit>()V", patch_clinit)
    rune.write()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
