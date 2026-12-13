#!/usr/bin/env python3
import re
import sys

from smali_patcher import SmaliFile, find_smali


CLASS_ARRAYS = {
    "com/samsung/android/sead/EadFlickerController.smali": {
        "0x1070065": "config_EadLuxHysteresisInput_Brightening_Sub",
        "0x1070069": "config_EadLuxHysteresisOutput_Brightening_Sub",
        "0x1070067": "config_EadLuxHysteresisInput_Darkening_Sub",
        "0x107006b": "config_EadLuxHysteresisOutput_Darkening_Sub",
        "0x1070056": "config_EadLuxHysteresisInput_Brightening_Sub",
        "0x107005a": "config_EadLuxHysteresisOutput_Brightening_Sub",
        "0x1070058": "config_EadLuxHysteresisInput_Darkening_Sub",
        "0x107005c": "config_EadLuxHysteresisOutput_Darkening_Sub",
    },
    "com/samsung/android/sead/EadLuxController.smali": {
        "0x1070064": "config_EadLuxHysteresisInput_Brightening",
        "0x1070068": "config_EadLuxHysteresisOutput_Brightening",
        "0x1070066": "config_EadLuxHysteresisInput_Darkening",
        "0x107006a": "config_EadLuxHysteresisOutput_Darkening",
        "0x1070055": "config_EadLuxHysteresisInput_Brightening",
        "0x1070059": "config_EadLuxHysteresisOutput_Brightening",
        "0x1070057": "config_EadLuxHysteresisInput_Darkening",
        "0x107005b": "config_EadLuxHysteresisOutput_Darkening",
    },
    "com/samsung/android/sead/EnvironmentAdaptiveDisplayService.smali": {
        "0x107004b": "config_Blf_Custom_CCT",
        "0x107006c": "config_EadMeasuredCCT",
        "0x107006d": "config_EadTargetCCT",
        "0x1070072": "config_EadWhiteRGB_TargetCCT",
        "0x1070073": "config_EadWhiteRGB_TargetCCT_Natural",
        "0x107006e": "config_EadWhiteRGB_Offset",
        "0x107006f": "config_EadWhiteRGB_Offset_Natural",
        "0x1070070": "config_EadWhiteRGB_Offset_Sub",
        "0x1070071": "config_EadWhiteRGB_Offset_Sub_Natural",
        "0x107007d": "config_Gallery_App_Launcher",
        "0x107004f": "config_Camera_App_Launcher",
        "0x1070047": "config_Blf_Custom_CCT",
        "0x107005d": "config_EadMeasuredCCT",
        "0x107005e": "config_EadTargetCCT",
        "0x1070063": "config_EadWhiteRGB_TargetCCT",
        "0x1070064": "config_EadWhiteRGB_TargetCCT_Natural",
        "0x107005f": "config_EadWhiteRGB_Offset",
        "0x1070060": "config_EadWhiteRGB_Offset_Natural",
        "0x1070061": "config_EadWhiteRGB_Offset_Sub",
        "0x1070062": "config_EadWhiteRGB_Offset_Sub_Natural",
        "0x107006e": "config_Gallery_App_Launcher",
    },
}


def main() -> int:
    ead_dir = sys.argv[1]
    for rel, id_map in CLASS_ARRAYS.items():
        sf = SmaliFile(find_smali(ead_dir, rel))
        # Handle EnvironmentAdaptiveDisplayService special case: 0x107004b is Blf_Custom_CCT
        # when passed to getIntArray, and Camera_App_Launcher when passed to getStringArray.
        if rel.endswith("EnvironmentAdaptiveDisplayService.smali"):
            def repl_eads(m: re.Match[str]) -> str:
                reg, res_id, invoke = m.group(1), m.group(2), m.group(3)
                if res_id == "0x107004b":
                    name = "config_Camera_App_Launcher" if "getStringArray" in invoke else "config_Blf_Custom_CCT"
                else:
                    name = id_map.get(res_id)
                if not name:
                    return m.group(0)
                return f"sget {reg}, Lcom/android/internal/R$array;->{name}:I\n\n    {invoke}"

            sf.text = re.sub(
                r"const ([vp]\d+), (0x10700[0-9a-f]+)\s+(invoke-virtual \{[^\}]+\}, Landroid/content/res/Resources;->get(?:Int|String)Array\(I\)\[(?:I|Ljava/lang/String;))",
                repl_eads,
                sf.text,
            )
        else:
            def repl_other(m: re.Match[str]) -> str:
                reg, res_id, invoke = m.group(1), m.group(2), m.group(3)
                name = id_map.get(res_id)
                if not name:
                    return m.group(0)
                return f"sget {reg}, Lcom/android/internal/R$array;->{name}:I\n\n    {invoke}"

            sf.text = re.sub(
                r"const ([vp]\d+), (0x10700[0-9a-f]+)\s+(invoke-virtual \{[^\}]+\}, Landroid/content/res/Resources;->get(?:Int|String)Array\(I\)\[(?:I|Ljava/lang/String;))",
                repl_other,
                sf.text,
            )
        sf.write()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
