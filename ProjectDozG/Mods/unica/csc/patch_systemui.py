#!/usr/bin/env python3
import re
import sys

from smali_patcher import SmaliFile, find_smali


def main() -> int:
    ui_dir = sys.argv[1]

    # Enable Smart View tile visibility settings (QpRune.QUICK_TILE_HIDE_FROM_BAR)
    qp_path = find_smali(ui_dir, "com/android/systemui/QpRune.smali", required=False)
    if qp_path is not None:
        qp = SmaliFile(qp_path)
        qp.regex_in_method(
            "<clinit>()V",
            r"invoke-static \{\}, Lcom/samsung/android/feature/SemCscFeature;->getInstance\(\)Lcom/samsung/android/feature/SemCscFeature;\s+"
            r"move-result-object ([vp]\d+)\s+"
            r'const-string [vp]\d+, "CscFeature_Common_SupportZProjectFunctionInGlobal"\s+'
            r"invoke-virtual \{\1, [vp]\d+, ([vp]\d+)\}, Lcom/samsung/android/feature/SemCscFeature;->getBoolean\(Ljava/lang/String;Z\)Z\s+"
            r"move-result \1\s+"
            r"sput-boolean \1, Lcom/android/systemui/QpRune;->QUICK_TILE_HIDE_FROM_BAR:Z",
            r"sput-boolean \2, Lcom/android/systemui/QpRune;->QUICK_TILE_HIDE_FROM_BAR:Z",
            label="QUICK_TILE_HIDE_FROM_BAR",
        )
        qp.write()

    # Android 16 (salvo/ArtisanROM): Enable real-time network speed in status bar
    basic_path = find_smali(ui_dir, "com/android/systemui/BasicRune.smali", required=False)
    if basic_path is not None:
        basic = SmaliFile(basic_path)
        clinit = basic.get_method("<clinit>()V")
        if "SYSUI_CHINA_FEATURE:Z" in clinit and "STATUS_POP_OVER_PANEL_BAR:Z" in clinit:
            def patch_basic(seg: str) -> str:
                updated, n = re.subn(
                    r"(sput-boolean [vp]\d+, Lcom/android/systemui/BasicRune;->STATUS_POP_OVER_PANEL_BAR:Z\s+)"
                    r"sget-boolean ([vp]\d+), Lcom/android/systemui/Rune;->SYSUI_CHINA_FEATURE:Z",
                    r"\1const/4 \2, 0x1",
                    seg,
                    count=1,
                )
                return updated if n == 1 else seg
            try:
                basic.edit_method("<clinit>()V", patch_basic)
                basic.write()
            except RuntimeError:
                pass

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
