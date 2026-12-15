#!/usr/bin/env python3
"""Apply the UN1CA Settings framework/services hooks to decoded Smali."""

from __future__ import annotations

import hashlib
import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT.parent / "unica_mods"))
from smali_patcher import SmaliFile, find_smali  # noqa: E402

CONVERTED = ROOT / "upstream/converted"
BRANCHES = ("sixteen-qpr2", "seventeen")


def log(message: str) -> None:
    print(f"[-] [Settings] {message}")


def digest(text: str) -> str:
    return hashlib.sha256(text.encode("utf-8")).hexdigest()


def dex_dirs(root: pathlib.Path) -> list[pathlib.Path]:
    dirs = [
        path
        for path in root.iterdir()
        if path.is_dir() and (path.name == "smali" or re.fullmatch(r"smali_classes\d+", path.name))
    ]
    return sorted(
        dirs,
        key=lambda path: 1 if path.name == "smali" else int(path.name.removeprefix("smali_classes")),
    )


def install_overlays(root: pathlib.Path, converted: pathlib.Path, manifest: dict) -> dict[str, str]:
    final_texts: dict[str, str] = {}
    for entry in manifest["new_classes"]:
        rel_path = entry["path"]
        rel_class = pathlib.PurePosixPath(*pathlib.PurePosixPath(rel_path).parts[1:])
        source = converted / "overlays" / rel_class
        if not source.is_file():
            raise RuntimeError(f"Converted overlay is missing: {source}")
        text = source.read_text(encoding="utf-8")
        if digest(text) != entry["sha256"]:
            raise RuntimeError(f"Converted overlay checksum mismatch: {source}")

        existing = find_smali(root, str(rel_class), required=False)
        if existing is not None:
            existing_text = existing.read_text(encoding="utf-8")
            if digest(existing_text) not in (entry["sha256"], entry["final_sha256"]):
                raise RuntimeError(f"Existing class conflicts with converted overlay: {existing}")
            text = existing_text
        else:
            preferred = rel_path.split("/", 1)[0]
            target_dex = root / preferred
            if not target_dex.is_dir():
                target_dex = dex_dirs(root)[-1]
            target = target_dex / rel_class
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_text(text, encoding="utf-8")
        final_texts[rel_path] = text
    return final_texts


def apply_overlay_edits(
    root: pathlib.Path, manifest: dict, final_texts: dict[str, str]
) -> None:
    for edit in manifest["edits"]:
        if edit["path"] not in final_texts:
            continue
        path = find_smali(root, edit["path"])
        text = path.read_text(encoding="utf-8")
        for hunk in edit["hunks"]:
            old, new = hunk["old"], hunk["new"]
            if text.count(old) == 1:
                text = text.replace(old, new, 1)
            elif new in text:
                continue
            else:
                raise RuntimeError(
                    f"{edit['path']} ({edit['source']}): overlay anchor not found"
                )
        path.write_text(text, encoding="utf-8")
        final_texts[edit["path"]] = text

    for entry in manifest["new_classes"]:
        path = find_smali(root, entry["path"])
        if digest(path.read_text(encoding="utf-8")) != entry["final_sha256"]:
            raise RuntimeError(f"{entry['path']}: overlay did not reach expected content")


def patch_sem_system_properties(root: pathlib.Path) -> None:
    smali = SmaliFile(find_smali(root, "android/os/SemSystemProperties.smali"))
    get = smali.get_method("get(Ljava/lang/String;)Ljava/lang/String;")
    if "SamsungPropsHooks;->onSystemPropertiesGet" in get:
        return
    smali.ensure_locals("get(Ljava/lang/String;)Ljava/lang/String;", 1)
    old = (
        "    invoke-static {p0}, Landroid/os/SystemProperties;->get"
        "(Ljava/lang/String;)Ljava/lang/String;"
    )
    hook = (
        "    invoke-static {p0}, Lio/mesalabs/unica/SamsungPropsHooks;->"
        "onSystemPropertiesGet(Ljava/lang/String;)Ljava/lang/String;\n\n"
        "    move-result-object v0\n\n"
        "    if-eqz v0, :unica_sysprop\n\n"
        "    return-object v0\n\n"
        "    :unica_sysprop\n"
    )
    smali.replace_in_method(
        "get(Ljava/lang/String;)Ljava/lang/String;",
        old,
        hook + old,
        label="SemSystemProperties.get hook",
    )
    smali.write()
    log("Hooked SemSystemProperties.get")


def patch_floating_feature(root: pathlib.Path) -> None:
    path = find_smali(
        root, "com/samsung/android/feature/SemFloatingFeature.smali", required=False
    )
    if path is None:
        raise RuntimeError("SemFloatingFeature.smali not found")
    smali = SmaliFile(path)
    getters = (
        ("getBoolean(Ljava/lang/String;)Z", "onGetBoolean", "v1", "Boolean", "booleanValue", "Z"),
        ("getBoolean(Ljava/lang/String;Z)Z", "onGetBoolean", "v0", "Boolean", "booleanValue", "Z"),
        ("getInt(Ljava/lang/String;)I", "onGetInt", "v1", "Integer", "intValue", "I"),
        ("getInt(Ljava/lang/String;I)I", "onGetInt", "v0", "Integer", "intValue", "I"),
        (
            "getString(Ljava/lang/String;)Ljava/lang/String;",
            "onGetString",
            "v1",
            "String",
            None,
            "Ljava/lang/String;",
        ),
        (
            "getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
            "onGetString",
            "v0",
            "String",
            None,
            "Ljava/lang/String;",
        ),
    )
    for sig, hook_name, temp, boxed, unbox, _kind in getters:
        if not smali.has_method(sig):
            log(f"Skipping missing SemFloatingFeature.{sig}")
            continue
        if f"FloatingFeatureHooks;->{hook_name}" in smali.get_method(sig):
            continue
        smali.ensure_locals(sig, 2)
        body = smali.get_method(sig)
        if unbox is None:
            code = (
                f"    invoke-static {{p1}}, Lio/mesalabs/unica/FloatingFeatureHooks;->"
                f"{hook_name}(Ljava/lang/String;)Ljava/lang/String;\n\n"
                f"    move-result-object {temp}\n\n"
                f"    if-eqz {temp}, :unica_ff_continue\n\n"
                f"    move-object p0, {temp}\n\n"
                "    goto :unica_ff_done\n"
            )
            body = body.replace(
                "    return-object p0\n.end method",
                "    :unica_ff_done\n    return-object p0\n.end method",
                1,
            )
        else:
            code = (
                f"    invoke-static {{p1}}, Lio/mesalabs/unica/FloatingFeatureHooks;->"
                f"{hook_name}(Ljava/lang/String;)Ljava/lang/{boxed};\n\n"
                f"    move-result-object {temp}\n\n"
                f"    if-eqz {temp}, :unica_ff_continue\n\n"
                f"    invoke-virtual {{{temp}}}, Ljava/lang/{boxed};->{unbox}()"
                f"{'Z' if boxed == 'Boolean' else 'I'}\n\n"
                "    move-result p0\n\n"
                "    return p0\n"
            )
        anchor = re.search(
            r"(?m)^([ \t]*):cond_0[ \t]*\n(?=[ \t]*(?:\.line[ \t]+\d+[ \t]*\n[ \t]*)?"
            r"iget-object p0, p0, Lcom/samsung/android/feature/SemFloatingFeature;->"
            r"mFeatureList:Ljava/util/Hashtable;)",
            body,
        )
        if anchor is None:
            raise RuntimeError(f"SemFloatingFeature.{sig}: insertion point not found")
        body = (
            body[: anchor.end()]
            + "\n"
            + code
            + "\n    :unica_ff_continue\n"
            + body[anchor.end() :]
        )
        body = body.replace("if-nez p0, :cond_1", "if-nez p0, :unica_ff_missing", 1)
        body = body.replace("\n    :cond_1\n", "\n    :unica_ff_missing\n", 1)
        smali.replace_method(sig, body)
        log(f"Hooked SemFloatingFeature.{sig}")
    smali.write()


def patch_settings_global(root: pathlib.Path) -> None:
    path = find_smali(root, "android/provider/Settings$Global.smali", required=False)
    if path is None:
        raise RuntimeError("Settings$Global.smali not found")
    smali = SmaliFile(path)
    sig = "getStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;"
    if "HideDeveloperStatusUtils;->shouldHideDevStatus" in smali.get_method(sig):
        return
    smali.ensure_locals(sig, 1)
    hook = (
        "    invoke-virtual {p0}, Landroid/content/ContentResolver;->getPackageName()"
        "Ljava/lang/String;\n\n"
        "    move-result-object v0\n\n"
        "    invoke-static {p0, v0, p1}, Lio/mesalabs/unica/HideDeveloperStatusUtils;->"
        "shouldHideDevStatus(Landroid/content/ContentResolver;Ljava/lang/String;"
        "Ljava/lang/String;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :unica_hds_continue\n\n"
        '    const-string p0, "0"\n\n'
        "    return-object p0\n\n"
        "    :unica_hds_continue\n"
    )
    smali.regex_in_method(
        sig,
        r"(?m)^([ \t]*)(sget-object v0, Landroid/provider/Settings\$Global;->"
        r"sNameValueCache:Landroid/provider/Settings\$NameValueCache;)",
        lambda match: f"{match.group(1)}{hook.lstrip()}\n{match.group(1)}{match.group(2)}",
        label="Settings$Global hook",
    )
    smali.write()
    log("Hooked Settings$Global.getStringForUser")


def patch_system_properties(root: pathlib.Path) -> None:
    path = find_smali(root, "android/os/SystemProperties.smali", required=False)
    if path is None:
        raise RuntimeError("SystemProperties.smali not found")
    smali = SmaliFile(path)
    for sig in (
        "get(Ljava/lang/String;)Ljava/lang/String;",
        "get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
    ):
        if "SamsungPropsHooks;->onSystemPropertiesGet" in smali.get_method(sig):
            continue
        smali.ensure_locals(sig, 1)
        smali.regex_in_method(
            sig,
            r"(?m)^([ \t]*)invoke-static \{p0(?:, p1)?\}, "
            r"Landroid/os/SystemProperties;->native_get\(Ljava/lang/String;"
            r"(?:Ljava/lang/String;)?\)Ljava/lang/String;",
            lambda match: (
                f"{match.group(1)}invoke-static {{p0}}, "
                "Lio/mesalabs/unica/SamsungPropsHooks;->onSystemPropertiesGet("
                "Ljava/lang/String;)Ljava/lang/String;\n\n"
                f"{match.group(1)}move-result-object v0\n\n"
                f"{match.group(1)}if-eqz v0, :unica_samsung_real_property\n\n"
                f"{match.group(1)}return-object v0\n\n"
                f"{match.group(1)}:unica_samsung_real_property\n"
                f"{match.group(1)}{match.group(0).lstrip()}"
            ),
            label=f"SystemProperties.{sig} hook",
        )
        log(f"Hooked SystemProperties.{sig}")
    smali.write()


def patch_instrumentation(root: pathlib.Path) -> None:
    path = find_smali(root, "android/app/Instrumentation.smali", required=False)
    if path is None:
        raise RuntimeError("Instrumentation.smali not found")
    smali = SmaliFile(path)
    for sig, register in (
        ("newApplication(Ljava/lang/Class;Landroid/content/Context;)Landroid/app/Application;", "p1"),
        (
            "newApplication(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Context;)"
            "Landroid/app/Application;",
            "p3",
        ),
    ):
        if not smali.has_method(sig):
            log(f"Skipping missing Instrumentation.{sig}")
            continue
        if "SamsungPropsHooks;->init" in smali.get_method(sig):
            continue
        anchor = (
            f"    invoke-virtual {{p0, {register}}}, "
            "Landroid/app/Application;->attach(Landroid/content/Context;)V"
        )
        smali.replace_in_method(
            sig,
            anchor,
            anchor
            + "\n\n    invoke-static {"
            + register
            + "}, Lio/mesalabs/unica/SamsungPropsHooks;->"
            "init(Landroid/content/Context;)V",
            label="SamsungPropsHooks.init",
        )
        log(f"Hooked Instrumentation.{sig}")
    smali.write()


def patch_secure_windows(root: pathlib.Path) -> None:
    path = find_smali(
        root,
        "com/android/server/wm/WindowManagerService$SettingsObserver.smali",
        required=False,
    )
    if path is None:
        raise RuntimeError("WindowManagerService$SettingsObserver.smali not found")
    smali = SmaliFile(path)
    observer = re.search(
        r'const-string/jumbo (v\d+), "disable_secure_windows"', smali.text
    )
    if observer is not None:
        register = observer.group(1)
        smali.text = (
            smali.text[: observer.start()]
            + f'const-string/jumbo {register}, "unica_secure_ss"'
            + smali.text[observer.end() :]
        )
        lines = smali.text.splitlines(keepends=True)
        for index, line in enumerate(lines):
            if f'const-string/jumbo {register}, "unica_secure_ss"' not in line:
                continue
            for candidate in range(index + 1, min(index + 9, len(lines))):
                if (
                    f"invoke-static {{{register}}}" in lines[candidate]
                    and "Landroid/provider/Settings$Secure;->getUriFor" in lines[candidate]
                ):
                    lines[candidate] = lines[candidate].replace(
                        "Landroid/provider/Settings$Secure;->getUriFor",
                        "Landroid/provider/Settings$System;->getUriFor",
                        1,
                    )
                    break
            else:
                raise RuntimeError("secure windows observer update: getUriFor not found")
            break
        smali.text = "".join(lines)
    sig = "updateDisableSecureWindows()V"
    method = smali.get_method(sig)
    if '"unica_secure_ss"' not in method:
        method = re.sub(
            r"(?m)^([ \t]*)const-string/jumbo v0, \"ro\.debuggable\".*?:try_start_0\n",
            "",
            method,
            count=1,
            flags=re.DOTALL,
        )
        method = re.sub(
            r"(?m)^[ \t]*:try_end_0\n[ \t]*\.catch [^\n]*\n",
            "",
            method,
            count=1,
        )
        method = method.replace(
            'const-string/jumbo v2, "disable_secure_windows"',
            'const-string/jumbo v2, "unica_secure_ss"',
            1,
        )
        method = method.replace(
            "invoke-static {v0, v2, v1}, Landroid/provider/Settings$Secure;->"
            "getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)I",
            "invoke-static {v0, v2, v1}, Landroid/provider/Settings$System;->"
            "getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I",
            1,
        )
        if "const/4 v1, 0x0" not in method:
            method = method.replace(
                "move-result-object v0\n",
                "move-result-object v0\n\n    const/4 v1, 0x0\n",
                1,
            )
        smali.replace_method(sig, method)
    smali.write()
    log("Hooked secure windows setting")


def patch_app_downgrade(root: pathlib.Path) -> None:
    path = find_smali(root, "com/android/server/pm/PackageManagerService.smali", required=False)
    if path is None:
        raise RuntimeError("PackageManagerService.smali not found")
    smali = SmaliFile(path)
    if any('"unica_allow_downgrade"' in smali.get_method(sig) for sig in smali_methods(smali)):
        return
    patched = False
    for sig in smali_methods(smali):
        method = smali.get_method(sig)
        if "isDowngradePermitted(IZ)Z" not in method:
            continue
        match = re.search(
            r"(?m)^([ \t]*)if-nez v0, :(?P<target>cond_[0-9a-z_]+)[ \t]*\n"
            r"(?=\s*(?:\.line[ \t]+\d+[ \t]*\n\s*)*invoke-interface \{v14\}, "
            r"Lcom/android/server/pm/pkg/AndroidPackage;->isDebuggable\(\)Z)",
            method,
        )
        if match is None:
            continue
        indent = match.group(1)
        target = match.group("target")
        hook = (
            f"\n{indent}iget-object v0, v2, "
            "Lcom/android/server/pm/InstallPackageHelper;->mContext:Landroid/content/Context;\n\n"
            f"{indent}move-object/from16 p0, v0\n\n"
            f"{indent}invoke-virtual/range {{p0 .. p0}}, "
            "Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;\n\n"
            f"{indent}move-result-object p0\n\n"
            f'{indent}const-string p1, "unica_allow_downgrade"\n\n'
            f"{indent}const/16 p2, 0x0\n\n"
            f"{indent}invoke-static/range {{p0 .. p2}}, "
            "Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;"
            "Ljava/lang/String;I)I\n\n"
            f"{indent}move-result v0\n\n"
            f"{indent}move-object/from16 p1, v5\n\n"
            f"{indent}if-nez v0, :{target}\n"
        )
        method = method[: match.end()] + hook + method[match.end() :]
        smali.replace_method(sig, method)
        patched = True
        log("Hooked app downgrade setting")
        break
    if not patched:
        raise RuntimeError("PackageManagerService: downgrade insertion point not found")
    smali.write()


def patch_target_sdk_bypass(root: pathlib.Path) -> None:
    path = find_smali(root, "com/android/server/pm/InstallPackageHelper.smali", required=False)
    if path is None:
        raise RuntimeError("InstallPackageHelper.smali not found")
    smali = SmaliFile(path)
    if '"unica_allow_sdkbypass"' in smali.text:
        return
    old = re.compile(
        r"(?m)^([ \t]*):cond_16[ \t]*\n"
        r"[ \t]*move v0, v8[ \t]*\n"
        r"(?=\s*(?:\.line[ \t]+\d+[ \t]*\n\s*)*:goto_11[ \t]*$)"
    )
    match = old.search(smali.text)
    if match is None:
        raise RuntimeError("InstallPackageHelper: target-SDK insertion point not found")
    indent = match.group(1)
    hook = (
        f"{indent}:cond_16\n"
        f"{indent}move v0, v8\n\n"
        f"{indent}iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->"
        "mContext:Landroid/content/Context;\n\n"
        f"{indent}invoke-virtual {{v0}}, Landroid/content/Context;->getContentResolver()"
        "Landroid/content/ContentResolver;\n\n"
        f"{indent}move-result-object v0\n\n"
        f'{indent}const-string v4, "unica_allow_sdkbypass"\n\n'
        f"{indent}invoke-static {{v0, v4, v8}}, Landroid/provider/Settings$System;->getInt("
        "Landroid/content/ContentResolver;Ljava/lang/String;I)I\n\n"
        f"{indent}move-result v0\n"
    )
    smali.text = smali.text[: match.start()] + hook + smali.text[match.end() :]
    smali.write()
    log("Hooked app target-SDK bypass setting")


def patch_screen_capture(root: pathlib.Path) -> None:
    controller = SmaliFile(
        find_smali(root, "com/android/server/wm/ScreenRecordingCallbackController.smali")
    )
    sig = "dispatchCallbacks(Landroid/util/ArraySet;Z)V"
    if '"unica_ss_detection"' not in controller.get_method(sig):
        controller.regex_in_method(
            sig,
            r"^([ \t]*\.locals[ \t]+\d+[ \t]*\n)",
            lambda match: match.group(1)
            + '\n    iget-object v0, p0, Lcom/android/server/wm/ScreenRecordingCallbackController;->'
            "mWms:Lcom/android/server/wm/WindowManagerService;\n\n"
            "    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->"
            "mContext:Landroid/content/Context;\n\n"
            "    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()"
            "Landroid/content/ContentResolver;\n\n"
            "    move-result-object v0\n\n"
            '    const-string v1, "unica_ss_detection"\n\n'
            "    const/4 v2, 0x0\n\n"
            "    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt("
            "Landroid/content/ContentResolver;Ljava/lang/String;I)I\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :unica_ss_dispatch\n\n"
            "    const/4 p2, 0x0\n\n"
            "    :unica_ss_dispatch\n",
            label="screen capture dispatch hook",
        )
        controller.write()
        log("Hooked screen recording dispatch")

    wms = SmaliFile(find_smali(root, "com/android/server/wm/WindowManagerService.smali"))
    sig = "notifyScreenshotListeners(I)Ljava/util/List;"
    if '"unica_ss_detection"' not in wms.get_method(sig):
        wms.regex_in_method(
            sig,
            r"(?m)^([ \t]*)if-eqz v0, :(?P<target>cond_[0-9a-z_]+)[ \t]*\n",
            lambda match: (
                f"{match.group(1)}if-eqz v0, :{match.group('target')}\n\n"
                f"{match.group(1)}iget-object v0, p0, "
                "Lcom/android/server/wm/WindowManagerService;->mContext:Landroid/content/Context;\n\n"
                f"{match.group(1)}invoke-virtual {{v0}}, "
                "Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;\n\n"
                f"{match.group(1)}move-result-object v0\n\n"
                f'{match.group(1)}const-string v1, "unica_ss_detection"\n\n'
                f"{match.group(1)}const/4 v3, 0x0\n\n"
                f"{match.group(1)}invoke-static {{v0, v1, v3}}, "
                "Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;"
                "Ljava/lang/String;I)I\n\n"
                f"{match.group(1)}move-result v0\n\n"
                f"{match.group(1)}if-eqz v0, :unica_ss_notify\n\n"
                f"{match.group(1)}invoke-static {{}}, "
                "Ljava/util/Collections;->emptyList()Ljava/util/List;\n\n"
                f"{match.group(1)}move-result-object p0\n\n"
                f"{match.group(1)}return-object p0\n\n"
                f"{match.group(1)}:unica_ss_notify\n"
            ),
            label="screenshot listener hook",
        )
        wms.write()
        log("Hooked screenshot listeners")

    sig = "registerScreenRecordingCallback(Landroid/window/IScreenRecordingCallback;)Z"
    if '"unica_ss_detection"' not in wms.get_method(sig):
        wms.regex_in_method(
            sig,
            r"(?m)^([ \t]*)invoke-virtual \{p0\}, "
            r"Landroid/view/IWindowManager\$Stub;->registerScreenRecordingCallback_"
            r"enforcePermission\(\)V[ \t]*\n",
            lambda match: (
                f"{match.group(1)}invoke-virtual {{p0}}, "
                "Landroid/view/IWindowManager$Stub;->registerScreenRecordingCallback_"
                "enforcePermission()V\n\n"
                f"{match.group(1)}iget-object v0, p0, "
                "Lcom/android/server/wm/WindowManagerService;->mContext:Landroid/content/Context;\n\n"
                f"{match.group(1)}invoke-virtual {{v0}}, "
                "Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;\n\n"
                f"{match.group(1)}move-result-object v0\n\n"
                f'{match.group(1)}const-string v2, "unica_ss_detection"\n\n'
                f"{match.group(1)}const/4 v1, 0x0\n\n"
                f"{match.group(1)}invoke-static {{v0, v2, v1}}, "
                "Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;"
                "Ljava/lang/String;I)I\n\n"
                f"{match.group(1)}move-result v0\n\n"
                f"{match.group(1)}if-eqz v0, :unica_ss_register\n\n"
                f"{match.group(1)}return v1\n\n"
                f"{match.group(1)}:unica_ss_register\n"
            ),
            label="screen recording registration hook",
        )
        wms.write()
        log("Hooked screen recording registration")


def patch_asks(root: pathlib.Path) -> None:
    path = find_smali(root, "com/android/server/asks/ASKSManagerService.smali")
    lines = path.read_text(encoding="utf-8").splitlines(keepends=True)
    if any("persist.sys.unica.asks" in line for line in lines):
        return
    key = '"ro.build.official.release"'
    two_arg = "Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)"
    replaced = 0
    for index, line in enumerate(lines):
        if key not in line:
            continue
        window = lines[index + 1 : index + 12]
        get_at = next(
            (i for i, item in enumerate(window) if "Landroid/os/SystemProperties;->get(" in item),
            None,
        )
        if get_at is None or two_arg not in window[get_at]:
            continue
        default_at = next(
            (i for i, item in enumerate(window[:get_at]) if '"false"' in item), None
        )
        if default_at is None:
            raise RuntimeError("ASKSManagerService: default value not found")
        lines[index] = line.replace(key, '"persist.sys.unica.asks"', 1)
        lines[index + 1 + default_at] = window[default_at].replace('"false"', '"true"', 1)
        replaced += 1
    if replaced != 2:
        raise RuntimeError(f"ASKSManagerService: expected 2 property reads, patched {replaced}")
    path.write_text("".join(lines), encoding="utf-8")
    log("Hooked ASKS property")


def smali_methods(smali: SmaliFile) -> list[str]:
    return re.findall(
        r"(?m)^[ \t]*\.method\b[^\n]*[ \t]([^\s]+)[ \t]*$", smali.text
    )


def patch_framework(root: pathlib.Path, converted: pathlib.Path, manifest: dict) -> None:
    overlay_final = install_overlays(root, converted, manifest)
    apply_overlay_edits(root, manifest, overlay_final)
    patch_sem_system_properties(root)
    patch_floating_feature(root)
    patch_settings_global(root)
    patch_system_properties(root)
    patch_instrumentation(root)


def patch_services(root: pathlib.Path, converted: pathlib.Path, manifest: dict) -> None:
    install_overlays(root, converted, manifest)
    patch_secure_windows(root)
    patch_app_downgrade(root)
    patch_target_sdk_bypass(root)
    patch_screen_capture(root)
    patch_asks(root)


def main() -> int:
    if len(sys.argv) != 4:
        raise SystemExit(
            "Usage: patch_framework_services.py <branch> <framework|services> <decoded-dir>"
        )
    branch, artifact = sys.argv[1], sys.argv[2]
    root = pathlib.Path(sys.argv[3])
    if branch not in BRANCHES:
        raise RuntimeError(f"Unsupported Settings patch branch: {branch}")
    if artifact not in ("framework", "services"):
        raise RuntimeError(f"Unsupported Settings patch artifact: {artifact}")
    if not root.is_dir():
        raise RuntimeError(f"Decoded {artifact} directory not found: {root}")

    converted = CONVERTED / branch / artifact
    manifest = json.loads((converted / "direct_edits.json").read_text(encoding="utf-8"))
    if (manifest.get("format"), manifest.get("branch"), manifest.get("artifact")) != (
        2,
        branch,
        artifact,
    ):
        raise RuntimeError(f"Invalid converted manifest: {converted / 'direct_edits.json'}")

    if artifact == "framework":
        patch_framework(root, converted, manifest)
    else:
        patch_services(root, converted, manifest)
    print(f"Applied Settings {artifact} hooks ({branch})")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
