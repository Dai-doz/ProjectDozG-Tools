#!/usr/bin/env python3
import pathlib
import re
import sys

from smali_patcher import SmaliFile, find_smali, install_new_smali_tree


def _hook_sysprop_get(sp: SmaliFile, sig: str) -> None:
    method = sp.get_method(sig)
    if "KnoxPatchHooks;->onSystemPropertiesGet" in method:
        return

    locals_directive = re.search(r"(?m)^([ \t]*)\.locals[ \t]+(\d+)", method)
    if locals_directive:
        sp.ensure_locals(sig, 1)
    else:
        registers_directive = re.search(r"(?m)^([ \t]*)\.registers[ \t]+(\d+)", method)
        if registers_directive is None:
            raise RuntimeError(f"SystemProperties.smali: no register directive in {sig}")
        parameter_count = 1 if sig == "get(Ljava/lang/String;)Ljava/lang/String;" else 2
        current_registers = int(registers_directive.group(2))
        required_registers = parameter_count + 1
        if current_registers < required_registers:
            sp.regex_in_method(
                sig,
                r"(?m)^([ \t]*\.registers[ \t]+)\d+",
                lambda match: match.group(1) + str(required_registers),
                label="register count",
            )

    method = sp.get_method(sig)
    # Hook at the getter entry instead of relying on a native_get call being
    # present in a particular framework implementation. A null hook result
    # falls through to the original getter unchanged.
    label_index = 0
    label = "cond_unica_kp_sp_entry"
    while re.search(rf"(?m)^[ \t]*:{re.escape(label)}(?:[ \t]|$)", method):
        label_index += 1
        label = f"cond_unica_kp_sp_entry_{label_index}"

    directive_pattern = re.compile(
        r"(?m)^(?P<indent>[ \t]*)\.(?:locals|registers)[ \t]+\d+[^\n]*\n"
    )
    if not directive_pattern.search(method):
        raise RuntimeError(f"SystemProperties.smali: no register directive in {sig}")

    def hook_at_entry(match: re.Match[str]) -> str:
        indent = match.group("indent")
        return (
            match.group(0)
            + f"{indent}if-eqz p0, :{label}\n\n"
            + f"{indent}invoke-static/range {{p0 .. p0}}, "
            + "Lio/mesalabs/unica/KnoxPatchHooks;->onSystemPropertiesGet(Ljava/lang/String;)Ljava/lang/String;\n\n"
            + f"{indent}move-result-object v0\n\n"
            + f"{indent}if-eqz v0, :{label}\n\n"
            + f"{indent}return-object v0\n\n"
            + f"{indent}:{label}\n"
        )

    sp.regex_in_method(
        sig,
        directive_pattern.pattern,
        hook_at_entry,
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
    )
    _hook_sysprop_get(
        sp,
        "get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
    )
    sp.write()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
