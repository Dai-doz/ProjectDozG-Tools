#!/usr/bin/env python3
import re
import sys

from smali_patcher import SmaliFile, find_smali


def main() -> int:
    framework_dir = sys.argv[1]
    helper = SmaliFile(find_smali(framework_dir, "com/samsung/android/core/pm/multiuser/MultiUserSupportsHelper.smali"))

    def patch_clinit(seg: str) -> str:
        seg, n1 = re.subn(
            r'const-string(?:/jumbo)? ([vp]\d+), "ro\.build\.characteristics"\s+'
            r'const-string [vp]\d+, ""\s+'
            r'invoke-static \{\1, [vp]\d+\}, Landroid/os/SystemProperties;->get\(Ljava/lang/String;Ljava/lang/String;\)Ljava/lang/String;\s+'
            r'move-result-object \1\s+'
            r'const-string(?:/jumbo)? ([vp]\d+), "tablet"\s+'
            r'invoke-virtual \{\1, \2\}, Ljava/lang/String;->contains\(Ljava/lang/CharSequence;\)Z\s+'
            r'move-result \1',
            r"const/4 \1, 0x1",
            seg,
        )
        if n1 != 1:
            raise RuntimeError(f"Expected 1 ro.build.characteristics block, found {n1}")

        seg, n2 = re.subn(
            r"if-eqz [vp]\d+, :cond_\w+\s+"
            r"const/16 ([vp]\d+), 0x8\s+"
            r"goto :goto_\w+\s+"
            r":cond_\w+\s+"
            r"const/4 \1, 0x1\s+"
            r":goto_\w+",
            r"const/16 \1, 0x8",
            seg,
        )
        if n2 != 1:
            raise RuntimeError(f"Expected 1 DEFAULT_MAX_USERS branch, found {n2}")
        return seg

    helper.edit_method("<clinit>()V", patch_clinit)
    helper.write()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
