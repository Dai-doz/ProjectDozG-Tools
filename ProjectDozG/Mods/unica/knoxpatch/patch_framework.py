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
    call_pattern = re.compile(
        r"(?m)^(?P<indent>[ \t]*)invoke-static(?:/range)?[ \t]+\{(?P<args>[^}]+)\},[ \t]*"
        r"Landroid/os/SystemProperties;->native_get\([^\n]+\)[ \t]*$"
    )
    calls = list(call_pattern.finditer(method))
    if not calls:
        raise RuntimeError(f"SystemProperties.smali: native_get call not found in {sig}")

    suffix = 0
    labels = ["cond_unica_kp_sp" if index == 0 else f"cond_unica_kp_sp_{index}" for index in range(len(calls))]
    while any(f":{label}" in method for label in labels):
        suffix += len(calls)
        labels = [
            "cond_unica_kp_sp" if suffix + index == 0 else f"cond_unica_kp_sp_{suffix + index}"
            for index in range(len(calls))
        ]
    next_label = 0

    def hook(match: re.Match[str]) -> str:
        nonlocal next_label
        indent = match.group("indent")
        label = labels[next_label]
        next_label += 1
        return (
            f"{indent}invoke-static {{p0}}, "
            "Lio/mesalabs/unica/KnoxPatchHooks;->onSystemPropertiesGet(Ljava/lang/String;)Ljava/lang/String;\n\n"
            f"{indent}move-result-object v0\n\n"
            f"{indent}if-eqz v0, :{label}\n\n"
            f"{indent}return-object v0\n\n"
            f"{indent}:{label}\n"
            f"{match.group(0)}"
        )

    sp.regex_in_method(
        sig,
        call_pattern.pattern,
        hook,
        count=0,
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
