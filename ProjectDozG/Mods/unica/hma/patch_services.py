#!/usr/bin/env python3
import pathlib
import re
import sys

from smali_patcher import SmaliFile, copy_overlay_tree, find_smali


COMPUTER_ENGINE_METHODS = """.method public static isBootCompleted()Z
    .locals 2

    const-string/jumbo v0, "sys.boot_completed"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public final canHideApp(ILjava/lang/String;)Z
    .locals 4

    invoke-static {}, Lcom/android/server/pm/ComputerEngine;->isBootCompleted()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/android/server/pm/ComputerEngine;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/android/server/pm/ComputerEngine;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    const-string v2, "com.android.vending"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    return v3

    :cond_2
    if-eqz p2, :cond_6

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {v0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    return v1

    :cond_4
    const-string/jumbo v0, "youtube"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string/jumbo v0, "microg"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string/jumbo v0, "revanced"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "gms"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_5

    goto :goto_0

    :cond_5
    invoke-virtual {p0, p1}, Lcom/android/server/pm/ComputerEngine;->isCallerSystem(I)Z

    move-result p0

    if-nez p0, :cond_6

    invoke-static {p1}, Landroid/os/Process;->isIsolated(I)Z

    move-result p0

    if-nez p0, :cond_6

    invoke-static {p1}, Landroid/os/Process;->isSdkSandboxUid(I)Z

    move-result p0

    if-nez p0, :cond_6

    return v3

    :cond_6
    :goto_0
    return v1
.end method

.method public final isCallerHome(II)Z
    .locals 1

    iget-object v0, p0, Lcom/android/server/pm/ComputerEngine;->mDefaultAppProvider:Lcom/android/server/pm/DefaultAppProvider;

    invoke-virtual {v0, p2}, Lcom/android/server/pm/DefaultAppProvider;->getDefaultHome(I)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/android/server/pm/ComputerEngine;->isCallerSameApp(ILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public final isCallerSystem(I)Z
    .locals 2

    invoke-static {p1}, Lcom/android/server/pm/PackageManagerServiceUtils;->isSystemOrRootOrShell(I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-object p0, p0, Lcom/android/server/pm/ComputerEngine;->mSettings:Lcom/android/server/pm/ComputerEngine$Settings;

    invoke-static {p1}, Landroid/os/UserHandle;->getAppId(I)I

    move-result p1

    iget-object p0, p0, Lcom/android/server/pm/ComputerEngine$Settings;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {p0, p1}, Lcom/android/server/pm/Settings;->getSettingLPr(I)Lcom/android/server/pm/SettingBase;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_1

    return p1

    :cond_1
    invoke-virtual {p0}, Lcom/android/server/pm/SettingBase;->getFlags()I

    move-result p0

    and-int/lit8 v0, p0, 0x1

    if-eq v0, v1, :cond_3

    const/16 v0, 0x80

    and-int/2addr p0, v0

    if-ne p0, v0, :cond_2

    goto :goto_0

    :cond_2
    return p1

    :cond_3
    :goto_0
    return v1
.end method

.method public recreateApplicationList(ILandroid/content/Context;ILjava/util/List;)Ljava/util/List;
    .locals 0

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3, p4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/4 p4, 0x0

    invoke-virtual {p0, p1, p4}, Lcom/android/server/pm/ComputerEngine;->canHideApp(ILjava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    return-object p3

    :cond_0
    invoke-static {p2}, Lio/mesalabs/unica/HideAppListUtils;->getApps(Landroid/content/Context;)Ljava/util/Set;

    move-result-object p0

    new-instance p1, Lcom/android/server/pm/ComputerEngine$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, p4}, Lcom/android/server/pm/ComputerEngine$$ExternalSyntheticLambda0;-><init>(Ljava/util/Set;I)V

    invoke-interface {p3, p1}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    return-object p3
.end method

.method public recreatePackageList(ILandroid/content/Context;ILjava/util/List;)Ljava/util/List;
    .locals 0

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3, p4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/4 p4, 0x0

    invoke-virtual {p0, p1, p4}, Lcom/android/server/pm/ComputerEngine;->canHideApp(ILjava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    return-object p3

    :cond_0
    invoke-static {p2}, Lio/mesalabs/unica/HideAppListUtils;->getApps(Landroid/content/Context;)Ljava/util/Set;

    move-result-object p0

    new-instance p1, Lcom/android/server/pm/ComputerEngine$$ExternalSyntheticLambda0;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Lcom/android/server/pm/ComputerEngine$$ExternalSyntheticLambda0;-><init>(Ljava/util/Set;I)V

    invoke-interface {p3, p1}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    return-object p3
.end method

.method public final shouldFilterApplicationCustom(Lcom/android/server/pm/pkg/PackageStateInternal;II)Z
    .locals 2

    invoke-static {}, Lcom/android/server/pm/ComputerEngine;->isBootCompleted()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    if-nez p1, :cond_1

    return v1

    :cond_1
    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_2

    return v1

    :cond_2
    invoke-virtual {p0, p2, p1}, Lcom/android/server/pm/ComputerEngine;->isCallerSameApp(ILjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p0, p2}, Lcom/android/server/pm/ComputerEngine;->isCallerSystem(I)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p0, p2, p3}, Lcom/android/server/pm/ComputerEngine;->isCallerHome(II)Z

    move-result p2

    if-eqz p2, :cond_3

    goto :goto_0

    :cond_3
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p2

    invoke-virtual {p0, p2, p1}, Lcom/android/server/pm/ComputerEngine;->canHideApp(ILjava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4

    iget-object p0, p0, Lcom/android/server/pm/ComputerEngine;->mContext:Landroid/content/Context;

    invoke-static {p0, p1}, Lio/mesalabs/unica/HideAppListUtils;->shouldHideAppList(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    :goto_0
    return v1
.end method

.method public final shouldHideApplicationInfoInternal(IIJLjava/lang/Object;)Z
    .locals 2

    check-cast p5, Ljava/lang/String;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-virtual {p0, v0, p5}, Lcom/android/server/pm/ComputerEngine;->canHideApp(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/server/pm/ComputerEngine;->mContext:Landroid/content/Context;

    invoke-static {v0, p5}, Lio/mesalabs/unica/HideAppListUtils;->shouldHideAppList(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final shouldHideApplicationInfoInternal(Ljava/lang/String;JILjava/lang/Object;)Z
    .locals 2

    check-cast p5, Ljava/lang/String;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-virtual {p0, v0, p5}, Lcom/android/server/pm/ComputerEngine;->canHideApp(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/server/pm/ComputerEngine;->mContext:Landroid/content/Context;

    invoke-static {v0, p5}, Lio/mesalabs/unica/HideAppListUtils;->shouldHideAppList(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
"""

ACTIVITY_STARTER_CAN_HIDE = """.method public final canHideApp(ILandroid/content/pm/ActivityInfo;)Z
    .locals 4

    const-string v0, "sys.boot_completed"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object p0, p0, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object p0, p0, Lcom/android/server/wm/ActivityTaskManagerService;->mContext:Landroid/content/Context;

    if-nez p0, :cond_1

    return v1

    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    if-nez p0, :cond_2

    return v1

    :cond_2
    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    return v1

    :cond_3
    const-string v2, "com.android.vending"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_4

    return v3

    :cond_4
    if-nez p2, :cond_5

    return v1

    :cond_5
    iget-object p2, p2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_6

    return v1

    :cond_6
    invoke-virtual {v0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_7

    return v1

    :cond_7
    const-string v2, "youtube"

    invoke-virtual {p2, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_c

    const-string v2, "microg"

    invoke-virtual {p2, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_c

    const-string v2, "revanced"

    invoke-virtual {p2, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_c

    const-string v2, "gms"

    invoke-virtual {p2, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_8

    goto :goto_0

    :cond_8
    :try_start_0
    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p2

    iget v0, p2, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/2addr v0, v3

    if-eq v0, v3, :cond_c

    iget p2, p2, Landroid/content/pm/ApplicationInfo;->flags:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v0, 0x80

    and-int/2addr p2, v0

    if-ne p2, v0, :cond_9

    goto :goto_0

    :cond_9
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.MAIN"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "android.intent.category.HOME"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "android.intent.category.DEFAULT"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v0, 0x10000

    invoke-virtual {p0, p2, v0}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object p0

    if-eqz p0, :cond_a

    iget-object p2, p0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz p2, :cond_a

    iget-object p2, p2, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz p2, :cond_a

    iget p0, p2, Landroid/content/pm/ApplicationInfo;->uid:I

    if-ne p0, p1, :cond_a

    return v1

    :cond_a
    const/16 p0, 0x3e8

    if-eq p1, p0, :cond_c

    if-eqz p1, :cond_c

    const/16 p0, 0x7d0

    if-ne p1, p0, :cond_b

    goto :goto_0

    :cond_b
    invoke-static {p1}, Landroid/os/Process;->isIsolated(I)Z

    move-result p0

    if-nez p0, :cond_c

    invoke-static {p1}, Landroid/os/Process;->isSdkSandboxUid(I)Z

    move-result p0

    if-nez p0, :cond_c

    return v3

    :catch_0
    :cond_c
    :goto_0
    return v1
.end method
"""


def _extract_methods(block: str) -> list[tuple[str, str]]:
    res = []
    for m in re.finditer(r"^\.method\b[^\n]*[ \t]([^\s]+)[ \t]*$.*?^\.end method", block, re.MULTILINE | re.DOTALL):
        res.append((m.group(1), m.group(0)))
    return res


def _pick_method(ce: SmaliFile, *sigs: str) -> str:
    for sig in sigs:
        if ce.has_method(sig):
            return sig
    raise RuntimeError(f"{ce.path.name}: none of the expected methods found: {', '.join(sigs)}")


def _descriptor_types(descriptor: str) -> list[str]:
    result: list[str] = []
    index = 0
    while index < len(descriptor):
        start = index
        while index < len(descriptor) and descriptor[index] == "[":
            index += 1
        if index < len(descriptor) and descriptor[index] == "L":
            end = descriptor.find(";", index)
            if end < 0:
                raise RuntimeError(f"Malformed Smali descriptor: {descriptor}")
            index = end + 1
        elif index < len(descriptor):
            index += 1
        else:
            raise RuntimeError(f"Malformed Smali descriptor: {descriptor}")
        result.append(descriptor[start:index])
    return result


def _register_layout(method: str, sig: str) -> tuple[str, int, bool]:
    declaration = re.search(r"(?m)^\s*\.(locals|registers)\s+(\d+)\s*$", method)
    if declaration is None:
        raise RuntimeError(f"{sig}: register declaration not found")
    directive = declaration.group(1)
    count = int(declaration.group(2))
    header = method[: method.find("\n")]
    is_static = bool(re.search(r"\bstatic\b", header))
    if directive == "locals":
        return directive, count, is_static

    descriptor_start = sig.find("(")
    descriptor_end = sig.rfind(")")
    if descriptor_start < 0 or descriptor_end < descriptor_start:
        raise RuntimeError(f"{sig}: method descriptor not found")
    parameter_words = 0 if is_static else 1
    for parameter in _descriptor_types(sig[descriptor_start + 1 : descriptor_end]):
        parameter_words += 2 if parameter in ("J", "D") else 1
    locals_count = count - parameter_words
    if locals_count < 0:
        raise RuntimeError(f"{sig}: invalid .registers count")
    return directive, locals_count, is_static


def _reserve_locals(method: str, sig: str, count: int) -> tuple[str, int]:
    """Append scratch locals while keeping explicit parameter v-registers aligned."""
    declaration = re.search(r"(?m)^([ \t]*)\.(locals|registers)[ \t]+(\d+)[ \t]*$", method)
    if declaration is None:
        raise RuntimeError(f"{sig}: register declaration not found")
    directive, local_count, _ = _register_layout(method, sig)
    declared_count = int(declaration.group(3))
    register_ref = re.compile(r"(?<![A-Za-z0-9_$/])v(\d+)(?![A-Za-z0-9_$/])")

    def shift_parameter_registers(line: str) -> str:
        if line.lstrip().startswith("#"):
            return line
        boundaries = [position for position in (line.find('"'), line.find("#")) if position >= 0]
        code_end = min(boundaries) if boundaries else len(line)
        code, suffix = line[:code_end], line[code_end:]
        code = register_ref.sub(
            lambda match: (
                f"v{int(match.group(1)) + count}"
                if int(match.group(1)) >= local_count
                else match.group(0)
            ),
            code,
        )
        return code + suffix

    shifted = "".join(shift_parameter_registers(line) for line in method.splitlines(keepends=True))
    declaration = re.search(r"(?m)^([ \t]*)\.(locals|registers)[ \t]+(\d+)[ \t]*$", shifted)
    if declaration is None:
        raise RuntimeError(f"{sig}: register declaration lost")
    updated = f"{declaration.group(1)}.{directive} {declared_count + count}"
    shifted = shifted[: declaration.start()] + updated + shifted[declaration.end() :]
    if local_count + count > 256:
        raise RuntimeError(f"{sig}: scratch registers exceed move/from16 limits")
    return shifted, local_count


def _physical_register(register: str, locals_count: int) -> int:
    if register.startswith("p"):
        return locals_count + int(register[1:])
    if register.startswith("v"):
        return int(register[1:])
    raise RuntimeError(f"Unsupported Smali register: {register}")


def _invoke_word_types(opcode: str, target: str, register_count: int) -> list[str]:
    if opcode == "filled-new-array":
        array_type = target.split("#", 1)[0].strip()
        if not array_type.startswith("["):
            raise RuntimeError(f"Malformed filled-new-array target: {target}")
        element_type = array_type[1:]
        if element_type.startswith("[") or element_type.startswith("L"):
            kind = "object"
        elif element_type in ("J", "D"):
            kind = "wide"
        else:
            kind = "value"
        return [kind] * register_count

    invocation = target.split("#", 1)[0].strip()
    if opcode == "invoke-polymorphic":
        method_target = invocation.split(",", 1)[-1].strip()
    else:
        method_target = invocation.split(",", 1)[0].strip()
    descriptor_start = method_target.find("(")
    descriptor_end = method_target.find(")", descriptor_start)
    if descriptor_start < 0 or descriptor_end < 0:
        raise RuntimeError(f"Cannot read invocation descriptor: {target}")
    types = _descriptor_types(method_target[descriptor_start + 1 : descriptor_end])
    word_types: list[str] = []
    if opcode != "invoke-static":
        word_types.append("object")
    for value_type in types:
        if value_type in ("J", "D"):
            word_types.extend(("wide", "wide"))
        elif value_type.startswith("[") or value_type.startswith("L"):
            word_types.append("object")
        else:
            word_types.append("value")
    return word_types


def _repair_high_invokes(method: str, sig: str, scratch_base: int, scratch_count: int) -> tuple[str, bool]:
    _, locals_count, _ = _register_layout(method, sig)
    line_pattern = re.compile(
        r"^([ \t]*)(invoke-[a-z-]+|filled-new-array)(/range)?[ \t]+\{([^}]+)\},[ \t]*(.*?)(\r?\n)?$"
    )
    repaired = False
    output: list[str] = []
    for line in method.splitlines(keepends=True):
        match = line_pattern.match(line)
        if match is None or match.group(3) == "/range":
            output.append(line)
            continue

        indent, opcode, _, registers_text, target, newline = match.groups()
        registers = [register.strip() for register in registers_text.split(",")]
        if not any(_physical_register(register, locals_count) > 15 for register in registers):
            output.append(line)
            continue
        if opcode not in {
            "invoke-virtual", "invoke-super", "invoke-direct", "invoke-static",
            "invoke-interface", "invoke-polymorphic", "filled-new-array",
        }:
            raise RuntimeError(f"{sig}: cannot repair high-register instruction: {line.strip()}")

        word_types = _invoke_word_types(opcode, target, len(registers))
        if len(word_types) != len(registers):
            raise RuntimeError(
                f"{sig}: {opcode} register count does not match invocation descriptor: {line.strip()}"
            )
        if len(registers) > scratch_count:
            raise RuntimeError(f"{sig}: invocation needs {len(registers)} scratch registers")

        moves: list[str] = []
        index = 0
        while index < len(registers):
            register = registers[index]
            kind = word_types[index]
            if kind == "object":
                move_opcode = "move-object/from16"
            elif kind == "wide":
                if index + 1 >= len(registers) or registers[index + 1] != f"{register[0]}{int(register[1:]) + 1}":
                    raise RuntimeError(f"{sig}: malformed wide register pair in {line.strip()}")
                move_opcode = "move-wide/from16"
            else:
                move_opcode = "move/from16"
            moves.append(f"{indent}{move_opcode} v{scratch_base + index}, {register}\n")
            index += 2 if kind == "wide" else 1

        range_end = scratch_base + len(registers) - 1
        range_opcode = f"{opcode}/range"
        moves.append(
            f"{indent}{range_opcode} {{v{scratch_base} .. v{range_end}}}, {target.strip()}"
            f"{newline or ''}"
        )
        output.extend(moves)
        repaired = True
    return "".join(output), repaired


def _repair_computer_engine_invokes(ce: SmaliFile) -> None:
    method_sigs = [
        match.group(1)
        for match in re.finditer(
            r"(?m)^[ \t]*\.method\b[^\n]*[ \t]([^\s]+)[ \t]*$", ce.text
        )
    ]
    for sig in method_sigs:
        method = ce.get_method(sig)
        if not re.search(r"(?m)^\s*\.(?:locals|registers)\s+\d+\s*$", method):
            continue
        _, locals_count, _ = _register_layout(method, sig)
        line_pattern = re.compile(
            r"(?m)^[ \t]*(?:invoke-[a-z-]+|filled-new-array)(?!/range)[ \t]+\{([^}]+)\}"
        )
        has_high_invoke = any(
            _physical_register(register.strip(), locals_count) > 15
            for match in line_pattern.finditer(method)
            for register in match.group(1).split(",")
        )
        if not has_high_invoke:
            continue

        # HMA hooks use ordinary invoke instructions with p-registers. Once
        # those aliases map above v15, copy the arguments to scratch locals and
        # emit an /range call so Apktool can encode them correctly.
        method, scratch_base = _reserve_locals(method, sig, 5)
        method, repaired = _repair_high_invokes(method, sig, scratch_base, 5)
        if not repaired:
            raise RuntimeError(f"{sig}: high-register invoke was detected but not repaired")
        ce.replace_method(sig, method)


def main() -> int:
    services_dir = sys.argv[1]
    mod_dir = pathlib.Path(__file__).resolve().parent
    copy_overlay_tree(mod_dir / "files/services.jar", services_dir)

    ce = SmaliFile(find_smali(services_dir, "com/android/server/pm/ComputerEngine.smali"))
    for sig, body in _extract_methods(COMPUTER_ENGINE_METHODS):
        ce.ensure_method(sig, body)

    # 1) canPackageQuery
    ce.replace_in_method(
        "canPackageQuery(Ljava/lang/String;[Ljava/lang/String;I)[Z",
        "    invoke-static {}, Landroid/os/Binder;->getCallingUid()I",
        """    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    move-object/from16 v2, p0

    move-object/from16 v4, p1

    invoke-virtual {v2, v0, v4}, Lcom/android/server/pm/ComputerEngine;->canHideApp(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_unica_hma_cpq

    iget-object v0, v2, Lcom/android/server/pm/ComputerEngine;->mContext:Landroid/content/Context;

    invoke-static {v0, v4}, Lio/mesalabs/unica/HideAppListUtils;->shouldHideAppList(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_unica_hma_cpq

    const/4 v0, 0x0

    return-object v0

    :cond_unica_hma_cpq
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I""",
        label="canPackageQuery HMA hook",
        allow_noop_if_present=True,
    )

    # 2) getApplicationInfoInternal
    app_info_sig = _pick_method(
        ce,
        "getApplicationInfoInternal(Ljava/lang/String;JII)Landroid/content/pm/ApplicationInfo;",
        "getApplicationInfoInternal(IIJLjava/lang/String;)Landroid/content/pm/ApplicationInfo;",
    )
    app_info_helper_sig = (
        "(Ljava/lang/String;JILjava/lang/Object;)Z"
        if "getApplicationInfoInternal(Ljava/lang/String;JII)" in app_info_sig
        else "(IIJLjava/lang/Object;)Z"
    )
    ce.regex_in_method(
        app_info_sig,
        r"(invoke-virtual \{p0, v\d+, v\d+, p5\}, Lcom/android/server/pm/ComputerEngine;->resolveInternalPackageName\(JLjava/lang/String;\)Ljava/lang/String;)\s*(?:\.line[ \t]+\d+[ \t]*\n\s*)*move-result-object p5",
        rf"""\1

    invoke-virtual/range {{p0 .. p5}}, Lcom/android/server/pm/ComputerEngine;->shouldHideApplicationInfoInternal{app_info_helper_sig}

    move-result v0

    if-eqz v0, :unica_hma_get_app_info_continue

    const/16 p0, 0x0

    return-object p0

    :unica_hma_get_app_info_continue""",
        label="getApplicationInfoInternal HMA hook",
    )

    # 3) getInstalledApplications
    ce.regex_in_method(
        _pick_method(
            ce,
            "getInstalledApplications(JII)Ljava/util/List;",
            "getInstalledApplications(IIJZ)Ljava/util/List;",
        ),
        r"(invoke-virtual \{v0, v1, v8, v9, v4\}, Lcom/android/server/pm/ComputerEngine;->getPackageInfo\(Ljava/lang/String;JI\)Landroid/content/pm/PackageInfo;\s*(?:\.line[ \t]+\d+[ \t]*\n\s*)*)"
        r"move-result-object v0\s*(?:\.line[ \t]+\d+[ \t]*\n\s*)*"
        r"iget-object v0, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;\s*(?:\.line[ \t]+\d+[ \t]*\n\s*)*"
        r"invoke-static \{v0\}, Ljava/util/Collections;->singletonList\(Ljava/lang/Object;\)Ljava/util/List;",
        r"""\1move-result-object v1

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iget-object v2, v0, Lcom/android/server/pm/ComputerEngine;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v7, v2, v4, v1}, Lcom/android/server/pm/ComputerEngine;->recreateApplicationList(ILandroid/content/Context;ILjava/util/List;)Ljava/util/List;""",
        label="getInstalledApplications HMA hook",
    )

    # 4) getInstalledPackages
    ce.regex_in_method(
        _pick_method(
            ce,
            "getInstalledPackages(JI)Landroid/content/pm/ParceledListSlice;",
            "getInstalledPackages(JI)Landroid/content/pm/PackageInfoList;",
        ),
        r"([ \t]*)(new-instance v0, Landroid/content/pm/(?:PackageInfoList|ParceledListSlice);\s*(?:\.line[ \t]+\d+[ \t]*\n\s*)*invoke-direct \{v0, v6\}, Landroid/content/pm/(?:PackageInfoList|ParceledListSlice);-><init>\(Ljava/util/List;\)V)",
        r"""\1invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    iget-object v2, v0, Lcom/android/server/pm/ComputerEngine;->mContext:Landroid/content/Context;

    move/from16 v3, p3

    invoke-virtual {v0, v1, v2, v3, v6}, Lcom/android/server/pm/ComputerEngine;->recreatePackageList(ILandroid/content/Context;ILjava/util/List;)Ljava/util/List;

    move-result-object v6

    \2""",
        label="getInstalledPackages HMA hook",
    )

    # 5) getPackageInfo
    ce.regex_in_method(
        "getPackageInfo(Ljava/lang/String;JI)Landroid/content/pm/PackageInfo;",
        r"(\.locals \d+\s+)",
        r"""\1invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-virtual {v1, v0, v2}, Lcom/android/server/pm/ComputerEngine;->canHideApp(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_unica_hma_gpi

    iget-object v0, v1, Lcom/android/server/pm/ComputerEngine;->mContext:Landroid/content/Context;

    invoke-static {v0, v2}, Lio/mesalabs/unica/HideAppListUtils;->shouldHideAppList(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_unica_hma_gpi

    const/4 v0, 0x0

    return-object v0

    :cond_unica_hma_gpi
""",
        label="getPackageInfo HMA hook",
    )

    # 6) shouldFilterApplication
    for m in re.finditer(r"^[ \t]*\.method\b[^\n]*[ \t](shouldFilterApplication\([^\s]+)[ \t]*$", ce.text, re.MULTILINE):
        sig = m.group(1)
        method = ce.get_method(sig)
        if "->shouldFilterApplicationCustom(" in method:
            continue
        if not re.search(r":goto_1\s+if-eqz p1, :cond_\w+", method):
            continue

        def add_filter_hook(method: str) -> str:
            hook = re.compile(r"(:goto_1\s+)(if-eqz p1, :cond_\w+)")
            match = hook.search(method)
            if match is None:
                raise RuntimeError(f"{sig}: HMA insertion point not found")
            indent = re.search(r"[ \t]*$", match.group(1)).group(0)
            instructions = [
                "move/from16 v3, p5",
                "invoke-virtual {p0, p1, v4, v3}, Lcom/android/server/pm/ComputerEngine;->shouldFilterApplicationCustom(Lcom/android/server/pm/pkg/PackageStateInternal;II)Z",
                "move-result v3",
                "if-eqz v3, :cond_unica_hma_sfa",
                "return v0",
                ":cond_unica_hma_sfa",
            ]
            replacement = (
                match.group(1)
                + ("\n\n" + indent).join(instructions)
                + "\n\n"
                + indent
                + match.group(2)
            )
            return hook.sub(lambda _: replacement, method, count=1)

        ce.edit_method(sig, add_filter_hook)
    _repair_computer_engine_invokes(ce)
    ce.write()

    # ActivityStarter
    starter = SmaliFile(find_smali(services_dir, "com/android/server/wm/ActivityStarter.smali"))
    for sig, body in _extract_methods(ACTIVITY_STARTER_CAN_HIDE):
        starter.ensure_method(sig, body)

    starter_patched = False
    for m in re.finditer(r"^[ \t]*\.method\b[^\n]*[ \t]([^\s]+)[ \t]*$", starter.text, re.MULTILINE):
        sig = m.group(1)
        seg = starter.get_method(sig)
        if "PackageArchiver;->OPACITY_LAYER_FILTER" not in seg:
            continue

        def patch_starter(body: str) -> str:
            uid_matches = list(
                re.finditer(
                    r"invoke-static \{(v\d+)\}, Landroid/os/UserHandle;->getUserId\(I\)I",
                    body,
                )
            )
            if not uid_matches:
                raise RuntimeError("ActivityStarter: calling uid register not found")
            uid_reg = uid_matches[-1].group(1)

            def insert(m: re.Match[str]) -> str:
                act_reg = m.group(3)
                if int(act_reg[1:]) <= 15:
                    move = ""
                    use = act_reg
                else:
                    move = f"    move-object/from16 v7, {act_reg}\n\n"
                    use = "v7"
                return (
                    f"{m.group(1)}if-eqz {act_reg}, :unica_hma_activity_archiver\n\n"
                    f"{move}"
                    f"    invoke-virtual {{v3, {uid_reg}, {use}}}, Lcom/android/server/wm/ActivityStarter;->canHideApp(ILandroid/content/pm/ActivityInfo;)Z\n\n"
                    "    move-result v6\n\n"
                    "    if-eqz v6, :cond_unica_hma_as_skip\n\n"
                    "    iget-object v6, v3, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;\n\n"
                    "    iget-object v6, v6, Lcom/android/server/wm/ActivityTaskManagerService;->mContext:Landroid/content/Context;\n\n"
                    f"    iget-object v7, {use}, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;\n\n"
                    "    invoke-static {v6, v7}, Lio/mesalabs/unica/HideAppListUtils;->shouldHideAppList(Landroid/content/Context;Ljava/lang/String;)Z\n\n"
                    "    move-result v6\n\n"
                    "    if-eqz v6, :cond_unica_hma_as_skip\n\n"
                    "    goto :unica_hma_activity_archiver\n\n"
                    "    :cond_unica_hma_as_skip\n"
                    f"    goto {m.group(2)}\n\n"
                    "    :unica_hma_activity_archiver\n"
                    f"    {m.group(4)}"
                )

            updated, n = re.subn(
                r"(if-nez v0, (:cond_\w+)\s*(?:\.line[ \t]+\d+[ \t]*\n\s*)*)"
                r"if-nez (v\d+), \2\s*(?:\.line[ \t]+\d+[ \t]*\n\s*)*"
                r"(sget-object v0, Lcom/android/server/pm/PackageArchiver;->OPACITY_LAYER_FILTER)",
                insert,
                body,
                count=1,
            )
            if n != 1:
                raise RuntimeError("ActivityStarter: OPACITY_LAYER_FILTER guard not matched")
            return updated

        starter.edit_method(sig, patch_starter)
        starter_patched = True
    if not starter_patched:
        raise RuntimeError("ActivityStarter: OPACITY_LAYER_FILTER reference not found")
    starter.write()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
