#!/usr/bin/env python3
"""Apply UN1CA Settings hooks by resolving the target smali at build time."""

from __future__ import annotations

import argparse
import re
from pathlib import Path


def log(message: str) -> None:
    print(f"[-] [SecSettings] {message}")


def smali_files(root: Path):
    return sorted(root.rglob("*.smali"))


def find_smali(root: Path, name: str) -> Path | None:
    return next((path for path in smali_files(root) if path.name == name), None)


def method_bounds(text: str, signature: str) -> tuple[int, int] | None:
    lines = text.splitlines(keepends=True)
    offset = 0
    start = None
    for index, line in enumerate(lines):
        if line.startswith(".method ") and signature in line:
            start = offset
            break
        offset += len(line)
    if start is None:
        return None

    end_match = re.search(r"(?m)^\.end method\s*$", text[start:])
    if not end_match:
        return None
    return start, start + end_match.end()


def replace_method_return(path: Path | None, signature: str, value: int) -> bool:
    if path is None:
        return False
    text = path.read_text(encoding="utf-8")
    bounds = method_bounds(text, signature)
    if bounds is None:
        log(f"Skipping missing {signature} in {path.name}")
        return False

    start, end = bounds
    block = text[start:end]
    literal = f"const/4 v0, 0x{value:x}"
    if literal in block and "return v0" in block:
        return False

    header = block.splitlines()[0]
    replacement = (
        f"{header}\n"
        "    .locals 1\n\n"
        f"    {literal}\n\n"
        "    return v0\n"
        ".end method"
    )
    path.write_text(text[:start] + replacement + text[end:], encoding="utf-8")
    log(f"Hooked {signature} in {path.name}")
    return True


def patch_model_name(root: Path) -> None:
    path = find_smali(root, "ModelNameGetter.smali")
    if path is None:
        return
    text = path.read_text(encoding="utf-8")
    bounds = method_bounds(text, "getModelName()Ljava/lang/String;")
    if bounds is None:
        return
    start, end = bounds
    block = text[start:end]
    updated = block.replace('"ro.product.model"', '"ro.boot.em.model"', 1)
    if updated != block:
        path.write_text(text[:start] + updated + text[end:], encoding="utf-8")
        log("Hooked ModelNameGetter to use the real device model")


def patch_device_image(root: Path) -> None:
    path = find_smali(root, "DeviceImageManager$1.smali")
    if path is None:
        return
    text = path.read_text(encoding="utf-8")
    method = re.search(r"(?m)^\.method [^\n]*requestPki\([^\n]*$", text)
    if method is None:
        return
    end = re.search(r"(?m)^\.end method\s*$", text[method.start():])
    if end is None:
        return
    method_end = method.start() + end.end()
    block = text[method.start():method_end]
    if '"persist.sys.unica.device_image"' in block:
        return

    property_read = re.compile(
        r'(?m)^(?P<indent>[ \t]*)const-string(?:/jumbo)?[ \t]+'
        r'(?P<register>v[0-9]+),[ \t]*"ril\.product_code"\s*\n'
        r'(?P=indent)invoke-static[ \t]*\{[ \t]*(?P=register)[ \t]*\},[ \t]*'
        r'Landroid/os/SystemProperties;->get\(Ljava/lang/String;\)Ljava/lang/String;\s*\n'
        r'(?P=indent)move-result-object[ \t]+(?P=register)[ \t]*$'
    )
    match = property_read.search(block)
    if match is None:
        return

    indent = match.group("indent")
    register = match.group("register")
    label = "cond_unica_dev_img"
    suffix = 1
    while f":{label}" in block:
        label = f"cond_unica_dev_img_{suffix}"
        suffix += 1
    hook = (
        f'{indent}const-string/jumbo {register}, "persist.sys.unica.device_image"\n\n'
        f"{indent}invoke-static {{{register}}}, "
        "Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;\n\n"
        f"{indent}move-result-object {register}\n\n"
        f"{indent}invoke-static {{{register}}}, "
        "Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z\n\n"
        f"{indent}move-result v2\n\n"
        f"{indent}if-eqz v2, :{label}\n\n"
        f'{indent}const-string/jumbo {register}, "ril.product_code"\n\n'
        f"{indent}invoke-static {{{register}}}, "
        "Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;\n\n"
        f"{indent}move-result-object {register}\n\n"
        f"{indent}:{label}"
    )
    updated_block = property_read.sub(lambda _: hook, block, count=1)
    path.write_text(text[:method.start()] + updated_block + text[method_end:], encoding="utf-8")
    log("Hooked DeviceImageManager to read persist.sys.unica.device_image")


def patch_search_indexes(root: Path) -> None:
    resources = find_smali(root, "SearchIndexableResourcesMobile.smali")
    if resources is not None:
        text = resources.read_text(encoding="utf-8")
        updated, count = re.subn(
            r"(?m)^(\.class public )final (Lcom/android/settingslib/search/"
            r"SearchIndexableResourcesMobile;)$",
            r"\1\2",
            text,
            count=1,
        )
        if count:
            resources.write_text(updated, encoding="utf-8")
            log("Enabled UN1CA Settings search indexing")

    provider = find_smali(root, "SearchFeatureProviderImpl$$ExternalSyntheticLambda0.smali")
    if provider is None:
        return
    text = provider.read_text(encoding="utf-8")
    bounds = method_bounds(text, "invoke()Ljava/lang/Object;")
    if bounds is None:
        return
    start, end = bounds
    block = text[start:end]
    if "UnicaSearchIndexableResources;->addIndexes" in block:
        return
    return_line = re.search(r"(?m)^(\s*)return-object p0\s*$", block)
    if return_line is None:
        return
    indent = return_line.group(1)
    hook = (
        f"{indent}invoke-static {{p0}}, "
        "Lio/mesalabs/unica/search/UnicaSearchIndexableResources;->"
        "addIndexes(Lcom/android/settingslib/search/SearchIndexableResourcesBase;)V\n\n"
    )
    updated_block = block[:return_line.start()] + hook + block[return_line.start():]
    provider.write_text(text[:start] + updated_block + text[end:], encoding="utf-8")
    log("Registered UN1CA Settings search indexes")


def patch_ota_reference(root: Path, firmware: Path) -> None:
    update_apps = (
        firmware / "system/system/priv-app/ChoiDujour/ChoiDujour.apk",
        firmware / "system/system/priv-app/FotaAgent/FotaAgent.apk",
    )
    if any(path.is_file() for path in update_apps):
        return

    software_utils = find_smali(root, "SoftwareUpdateUtils.smali")
    if software_utils is not None and method_bounds(
        software_utils.read_text(encoding="utf-8"),
        "isOTAUpgradeAllowed(Landroid/content/Context;)Z",
    ) is not None:
        replace_method_return(software_utils, "isOTAUpgradeAllowed(Landroid/content/Context;)Z", 0)
        return

    controller = find_smali(root, "TopLevelSoftwareUpdatePreferenceController.smali")
    if controller is not None:
        replace_method_return(controller, "getAvailabilityStatus()I", 3)


def patch_settings(root: Path, firmware: Path) -> None:
    oneui = find_smali(root, "OneUIVersionPreferenceController.smali")
    replace_method_return(oneui, "isDeviceWithMicroVersion()Z", 1)
    patch_model_name(root)
    patch_device_image(root)
    patch_search_indexes(root)
    patch_ota_reference(root, firmware)


def patch_intelligence(root: Path) -> None:
    collector = find_smali(root, "TopLevelKeysCollector.smali")
    if collector is None:
        return
    text = collector.read_text(encoding="utf-8")
    if '"top_level_unica"' in text:
        return

    bounds = method_bounds(text, "<init>(Landroid/content/Context;)V")
    if bounds is None:
        return
    start, end = bounds
    block = text[start:end]
    locals_match = re.search(r"(?m)^([ \t]*)\.locals ([0-9]+)$", block)
    array_match = re.search(
        r"(?m)^(?P<indent>[ \t]*)filled-new-array/range \{v1 \.\. v(?P<last>[0-9]+)\}, "
        r"\[Ljava/lang/String;\]$",
        block,
    )
    if locals_match is None or array_match is None:
        return

    local_count = int(locals_match.group(2))
    last_register = int(array_match.group("last"))
    new_register = last_register + 1
    block = block[:locals_match.start(2)] + str(local_count + 1) + block[locals_match.end(2):]
    array_match = re.search(
        r"(?m)^(?P<indent>[ \t]*)filled-new-array/range \{v1 \.\. v(?P<last>[0-9]+)\}, "
        r"\[Ljava/lang/String;\]$",
        block,
    )
    assert array_match is not None
    indent = array_match.group("indent")
    insertion = f'{indent}const-string v{new_register}, "top_level_unica"\n\n'
    block = block[:array_match.start()] + insertion + block[array_match.start():]
    block = re.sub(
        r"(?m)^(\s*filled-new-array/range \{v1 \.\. v)"
        + str(last_register)
        + r"(\}, \[Ljava/lang/String;\])$",
        r"\g<1>" + str(new_register) + r"\g<2>",
        block,
        count=1,
    )
    collector.write_text(text[:start] + block + text[end:], encoding="utf-8")
    log("Added UN1CA Settings to SecSettingsIntelligence search categories")


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--intelligence", type=Path)
    parser.add_argument("settings_root", nargs="?", type=Path)
    parser.add_argument("firmware_root", nargs="?", type=Path)
    args = parser.parse_args()

    if args.intelligence:
        patch_intelligence(args.intelligence)
        return
    if args.settings_root is None or args.firmware_root is None:
        parser.error("settings_root and firmware_root are required")
    patch_settings(args.settings_root, args.firmware_root)


if __name__ == "__main__":
    main()
