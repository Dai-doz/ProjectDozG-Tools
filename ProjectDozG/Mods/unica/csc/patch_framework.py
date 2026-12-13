#!/usr/bin/env python3
import pathlib
import re
import sys

from smali_patcher import SmaliFile, copy_overlay_tree, find_smali


def patch_sem_system_properties(framework_dir: str) -> None:
    ssp = SmaliFile(find_smali(framework_dir, "android/os/SemSystemProperties.smali"))
    ssp.regex_in_method(
        "getCountryCode()Ljava/lang/String;",
        r'(\.locals \d+\s+)(const-string(?:/jumbo)? [vp]\d+, "ro\.csc\.country_code".*?)(return-object ([vp]\d+))',
        r"""\1invoke-static {}, Lio/mesalabs/unica/CscFeatureHooks;->onGetCountryCode()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_unica_csc_cc

    return-object v0

    :cond_unica_csc_cc
    \2\3""",
        flags=re.DOTALL,
        label="getCountryCode CscFeatureHooks",
    )
    ssp.write()


def patch_sem_csc_feature(framework_dir: str) -> None:
    csc = SmaliFile(find_smali(framework_dir, "com/samsung/android/feature/SemCscFeature.smali"))

    def hook_primitive(sig: str, hook_method: str, box_type: str, unbox_method: str) -> None:
        csc.ensure_locals(sig, 1)
        csc.regex_in_method(
            sig,
            r"(\.locals \d+\s+)",
            f"""\\1invoke-static {{p1}}, Lio/mesalabs/unica/CscFeatureHooks;->{hook_method}(Ljava/lang/String;){box_type}

    move-result-object v0

    if-eqz v0, :cond_unica_csc_hook

    invoke-virtual {{v0}}, {box_type}->{unbox_method}

    move-result p0

    return p0

    :cond_unica_csc_hook
""",
            label=f"{sig} hook",
        )

    hook_primitive("getBoolean(Ljava/lang/String;)Z", "onGetBoolean", "Ljava/lang/Boolean;", "booleanValue()Z")
    hook_primitive("getBoolean(Ljava/lang/String;Z)Z", "onGetBoolean", "Ljava/lang/Boolean;", "booleanValue()Z")
    hook_primitive("getInt(Ljava/lang/String;)I", "onGetInt", "Ljava/lang/Integer;", "intValue()I")
    hook_primitive("getInt(Ljava/lang/String;I)I", "onGetInt", "Ljava/lang/Integer;", "intValue()I")

    for sig in ("getString(Ljava/lang/String;)Ljava/lang/String;", "getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;"):
        csc.ensure_locals(sig, 1)
        csc.regex_in_method(
            sig,
            r"(\.locals \d+\s+)",
            """\\1invoke-static {p1}, Lio/mesalabs/unica/CscFeatureHooks;->onGetString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_unica_csc_hook

    return-object v0

    :cond_unica_csc_hook
""",
            label=f"{sig} hook",
        )

    csc.write()


def main() -> int:
    framework_dir = sys.argv[1]
    mod_dir = pathlib.Path(__file__).resolve().parent
    copy_overlay_tree(mod_dir / "files/framework.jar", framework_dir)
    patch_sem_system_properties(framework_dir)
    patch_sem_csc_feature(framework_dir)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
