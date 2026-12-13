#!/usr/bin/env python3
import pathlib
import sys

from smali_patcher import SmaliFile, find_smali, install_new_smali_tree


def _hook_sysprop_get(sp: SmaliFile, sig: str, native_call: str) -> None:
    if "KnoxPatchHooks;->onSystemPropertiesGet" in sp.get_method(sig):
        return
    sp.ensure_locals(sig, 1)
    sp.regex_in_method(
        sig,
        rf"(\.locals \d+[^\n]*\n(?:[ \t]*\.annotation.*?\.end annotation\s+)?)"
        rf"({native_call})",
        r"""\1invoke-static {p0}, Lio/mesalabs/unica/KnoxPatchHooks;->onSystemPropertiesGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_unica_kp_sp

    return-object v0

    :cond_unica_kp_sp
    \2""",
        label=sig,
    )


def main() -> int:
    framework_dir = sys.argv[1]
    mod_dir = pathlib.Path(__file__).resolve().parent
    install_new_smali_tree(mod_dir / "files/framework.jar", framework_dir)

    sp = SmaliFile(find_smali(framework_dir, "android/os/SystemProperties.smali"))
    _hook_sysprop_get(
        sp,
        "get(Ljava/lang/String;)Ljava/lang/String;",
        r"invoke-static \{p0\}, Landroid/os/SystemProperties;->native_get\(Ljava/lang/String;\)Ljava/lang/String;",
    )
    _hook_sysprop_get(
        sp,
        "get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
        r"invoke-static \{p0, p1\}, Landroid/os/SystemProperties;->native_get\(Ljava/lang/String;Ljava/lang/String;\)Ljava/lang/String;",
    )
    sp.write()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
