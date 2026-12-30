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
    header = block.splitlines()[0]
    literal = f"const/4 v0, 0x{value:x}"
    replacement = (
        f"{header}\n"
        "    .locals 1\n\n"
        f"    {literal}\n\n"
        "    return v0\n"
        ".end method"
    )
    if block.strip() == replacement.strip():
        return False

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
    if '"persist.sys.unica.device_image"' in text:
        return

    property_read = re.compile(
        r'(?m)^(?P<indent>[ \t]*)const-string(?:/jumbo)?[ \t]+'
        r'(?P<register>v[0-9]+),[ \t]*"ril\.product_code"\s*\n'
        r'(?P=indent)invoke-static[ \t]*\{[ \t]*(?P=register)[ \t]*\},[ \t]*'
        r'Landroid/os/SystemProperties;->get\(Ljava/lang/String;\)Ljava/lang/String;\s*\n'
        r'(?P=indent)move-result-object[ \t]+(?P=register)[ \t]*$'
    )
    if len(property_read.findall(text)) != 1:
        log("Skipping DeviceImageManager, unexpected product code reads")
        return
    match = property_read.search(text)
    assert match is not None

    indent = match.group("indent")
    register = match.group("register")
    label = "cond_unica_dev_img"
    suffix = 1
    while f":{label}" in text:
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
    updated = text[: match.start()] + hook + text[match.end() :]
    path.write_text(updated, encoding="utf-8")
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


def patch_background_transparency(root: Path) -> None:
    path = find_smali(root, "SecSettingsBaseActivity.smali")
    if path is None:
        raise RuntimeError("SecSettingsBaseActivity.smali not found")
    text = path.read_text(encoding="utf-8")
    hook = (
        "    invoke-static {p0}, Lio/mesalabs/unica/settings/display/"
        "SettingsBackgroundTransparencyUtils;->apply(Landroid/content/Context;)V"
    )
    if hook in text:
        return

    anchor = re.search(
        r"(?m)^([ \t]*)iput-object p1, p0, Lcom/samsung/android/settings/core/"
        r"SecSettingsBaseActivity;->mAccessibilityManager:"
        r"Landroid/view/accessibility/AccessibilityManager;[ \t]*$",
        text,
    )
    if anchor is None:
        raise RuntimeError("SecSettingsBaseActivity: onCreate anchor not found")
    text = text[: anchor.end()] + "\n\n" + hook + text[anchor.end() :]

    bounds = method_bounds(text, "onResume()V")
    if bounds is None:
        raise RuntimeError("SecSettingsBaseActivity: onResume not found")
    start, end = bounds
    block = text[start:end]
    return_line = None
    for return_line in re.finditer(r"(?m)^[ \t]*return-void[ \t]*$", block):
        pass
    if return_line is None:
        raise RuntimeError("SecSettingsBaseActivity: onResume return not found")
    block = block[: return_line.start()] + hook + "\n\n" + block[return_line.start() :]
    path.write_text(text[:start] + block + text[end:], encoding="utf-8")
    log("Hooked Settings background transparency")


def patch_motion_smoothness(root: Path) -> None:
    stock = "com.samsung.android.settings.display.HighRefreshRateFragment"
    custom = "io.mesalabs.unica.settings.display.MotionSmoothnessFragment"
    manifest = root / "AndroidManifest.xml"
    if manifest.is_file():
        text = manifest.read_text(encoding="utf-8")
        if stock in text:
            manifest.write_text(text.replace(stock, custom), encoding="utf-8")
            log("Routed High refresh rate settings activity to Motion smoothness fragment")
    display_xml = root / "res/xml/sec_display_settings.xml"
    if display_xml.is_file():
        text = display_xml.read_text(encoding="utf-8")
        if stock in text:
            display_xml.write_text(text.replace(stock, custom), encoding="utf-8")
            log("Routed display preference to Motion smoothness fragment")
    needle = f"L{stock.replace('.', '/')};"
    replacement = f"L{custom.replace('.', '/')};"
    for name in ("HighRefreshRatePreferenceController.smali", "SettingsGateway.smali"):
        for path in root.rglob(name):
            text = path.read_text(encoding="utf-8")
            if needle in text:
                path.write_text(text.replace(needle, replacement), encoding="utf-8")
                log(f"Routed {name} to Motion smoothness fragment")


def patch_fingerprint_gestures(root: Path) -> None:
    rune = next(
        (
            path
            for path in smali_files(root)
            if path.as_posix().endswith("/com/samsung/android/settings/Rune.smali")
        ),
        None,
    )
    replace_method_return(rune, "supportFingerPrint(Landroid/content/Context;)Z", 1)


ABOUT_PACKAGE = "com/samsung/android/settings/deviceinfo/aboutphone"
ABOUT_PACKAGE_DOT = "com.samsung.android.settings.deviceinfo.aboutphone"
ABOUT_UTILS = f"L{ABOUT_PACKAGE}/ProjectDozGAboutUtils;"
ABOUT_BINDER = f"L{ABOUT_PACKAGE}/ProjectDozGAboutBinder;"
ABOUT_HEADER = f"L{ABOUT_PACKAGE}/DeviceInfoHeader;"


def patch_about_coloros(root: Path) -> None:
    controller = find_smali(root, "DeviceInfoHeaderPreferenceController.smali")
    if controller is None:
        log("Skipping About style, DeviceInfoHeaderPreferenceController missing")
        return
    text = controller.read_text(encoding="utf-8")
    bounds = method_bounds(text, "displayPreference(Landroidx/preference/PreferenceScreen;)V")
    if bounds is None:
        log("Skipping About style, displayPreference missing")
        return
    start, end = bounds
    block = text[start:end]
    original = block

    if "resolveHeaderLayout" not in block:
        inflate_pattern = re.compile(
            r"(?m)^(?P<indent>    )const (?P<layout>v\d+), 0x7f0e[0-9a-f]+\n\n"
            r"(?P=indent)const/4 (?P<temp>v\d+), 0x0\n\n"
            r"(?P=indent)invoke-virtual \{(?P<inflater>v\d+), (?P=layout), (?P=temp)\}, "
            r"Landroid/view/LayoutInflater;->inflate\(ILandroid/view/ViewGroup;\)"
            r"Landroid/view/View;"
        )
        match = inflate_pattern.search(block)
        if match is None:
            log("Skipping About header, inflate anchor not found")
        else:
            indent = match.group("indent")
            replacement = (
                f"{indent}invoke-virtual {{{match.group('inflater')}}}, "
                "Landroid/view/LayoutInflater;->getContext()Landroid/content/Context;\n\n"
                f"{indent}move-result-object {match.group('temp')}\n\n"
                f"{indent}invoke-static {{{match.group('temp')}}}, {ABOUT_UTILS}->"
                "resolveHeaderLayout(Landroid/content/Context;)I\n\n"
                f"{indent}move-result {match.group('layout')}\n\n"
                f"{indent}const/4 {match.group('temp')}, 0x0\n\n"
                f"{indent}invoke-virtual {{{match.group('inflater')}, {match.group('layout')}, "
                f"{match.group('temp')}}}, "
                "Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)"
                "Landroid/view/View;"
            )
            block = block[: match.start()] + replacement + block[match.end() :]

    if "ProjectDozGAboutBinder;->bindIfEnabled" not in block:
        anchor = re.compile(
            r"(?m)^(    iget-object (?P<view>v\d+), (?P<header>v\d+), "
            r"Lcom/samsung/android/settings/deviceinfo/aboutphone/DeviceInfoHeader;->"
            r"mHeaderView:Landroid/view/View;\n\n)"
            r"(?=    new-instance \w+, Lcom/android/settingslib/widget/LayoutPreference;)"
        )
        match = anchor.search(block)
        if match is None:
            log("Skipping About binder, header view anchor not found")
        else:
            hook = (
                f"    invoke-static {{{match.group('view')}}}, {ABOUT_BINDER}->"
                "bindIfEnabled(Landroid/view/View;)V\n\n"
            )
            block = block[: match.end()] + hook + block[match.end() :]

    if block != original:
        text = text[:start] + block + text[end:]

    init_chart = (
        f"invoke-virtual {{v2}}, {ABOUT_HEADER}->initInfoChart()V"
    )
    init_chart_static = (
        f"invoke-static {{v2}}, {ABOUT_UTILS}->"
        "initStockInfoChartIfNeeded(Lcom/samsung/android/settings/deviceinfo/aboutphone/"
        "DeviceInfoHeader;)V"
    )
    if init_chart in text:
        text = text.replace(init_chart, init_chart_static, 1)

    init_image = (
        f"invoke-virtual {{v2}}, {ABOUT_HEADER}->initDeviceImage()V"
    )
    init_image_static = (
        f"invoke-static {{v2}}, {ABOUT_UTILS}->"
        "initStockDeviceImageIfNeeded(Lcom/samsung/android/settings/deviceinfo/aboutphone/"
        "DeviceInfoHeader;)V"
    )
    if init_image in text:
        text = text.replace(init_image, init_image_static, 1)

    name_bounds = method_bounds(text, "setDeviceName(Ljava/lang/String;)V")
    if name_bounds is not None:
        name_start, name_end = name_bounds
        name_block = text[name_start:name_end]
        if "projectdozg_name_fallback_ok" not in name_block:
            locals_match = re.search(r"(?m)^([ \t]*)\.locals ([0-9]+)$", name_block)
            if locals_match is not None:
                indent = locals_match.group(1)
                local_count = max(int(locals_match.group(2)), 2)
                if local_count != int(locals_match.group(2)):
                    name_block = (
                        name_block[: locals_match.start(2)]
                        + str(local_count)
                        + name_block[locals_match.end(2) :]
                    )
                    locals_match = re.search(r"(?m)^([ \t]*)\.locals ([0-9]+)$", name_block)
                    assert locals_match is not None
                fallback = (
                    f"\n\n{indent}invoke-static {{p1}}, "
                    "Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z\n\n"
                    f"{indent}move-result v1\n\n"
                    f"{indent}if-eqz v1, :projectdozg_name_fallback_ok\n\n"
                    f"{indent}invoke-static {{}}, {ABOUT_UTILS}->isColorOsStyleEnabled()Z\n\n"
                    f"{indent}move-result v1\n\n"
                    f"{indent}if-eqz v1, :projectdozg_name_fallback_ok\n\n"
                    f"{indent}sget-object p1, Landroid/os/Build;->MODEL:Ljava/lang/String;\n\n"
                    f"{indent}:projectdozg_name_fallback_ok"
                )
                name_block = (
                    name_block[: locals_match.end()] + fallback + name_block[locals_match.end() :]
                )
                text = text[:name_start] + name_block + text[name_end:]

    controller.write_text(text, encoding="utf-8")

    fragment = find_smali(root, "SecMyDeviceInfoFragment.smali")
    if fragment is None:
        log("Skipping About style, SecMyDeviceInfoFragment missing")
        return
    text = fragment.read_text(encoding="utf-8")

    bounds = method_bounds(text, "getPreferenceScreenResId()I")
    if bounds is not None:
        start, end = bounds
        header = text[start:end].splitlines()[0]
        replacement = (
            f"{header}\n"
            "    .locals 1\n\n"
            "    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->"
            "getContext()Landroid/content/Context;\n\n"
            "    move-result-object v0\n\n"
            f"    invoke-static {{v0}}, {ABOUT_UTILS}->"
            "resolveAboutPreferenceScreenResId(Landroid/content/Context;)I\n\n"
            "    move-result v0\n\n"
            "    return v0\n"
            ".end method"
        )
        if text[start:end].strip() != replacement.strip():
            text = text[:start] + replacement + text[end:]

    fragment_init = (
        f"invoke-virtual {{p0}}, {ABOUT_HEADER}->initInfoChart()V"
    )
    fragment_init_static = (
        f"invoke-static {{p0}}, {ABOUT_UTILS}->"
        "initStockInfoChartIfNeeded(Lcom/samsung/android/settings/deviceinfo/aboutphone/"
        "DeviceInfoHeader;)V"
    )
    if fragment_init in text:
        text = text.replace(fragment_init, fragment_init_static, 1)

    fragment.write_text(text, encoding="utf-8")
    log("Hooked ColorOS About style with stock fallback")


def patch_settings(root: Path, firmware: Path) -> None:
    oneui = find_smali(root, "OneUIVersionPreferenceController.smali")
    replace_method_return(oneui, "isDeviceWithMicroVersion()Z", 1)
    patch_model_name(root)
    patch_device_image(root)
    patch_search_indexes(root)
    patch_background_transparency(root)
    patch_motion_smoothness(root)
    patch_fingerprint_gestures(root)
    patch_ota_reference(root, firmware)
    patch_about_coloros(root)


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
        r"\[Ljava/lang/String;$",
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
        r"\[Ljava/lang/String;$",
        block,
    )
    assert array_match is not None
    indent = array_match.group("indent")
    insertion = f'{indent}const-string v{new_register}, "top_level_unica"\n\n'
    block = block[:array_match.start()] + insertion + block[array_match.start():]
    block = re.sub(
        r"(?m)^(\s*filled-new-array/range \{v1 \.\. v)"
        + str(last_register)
        + r"(\}, \[Ljava/lang/String;)$",
        r"\g<1>" + str(new_register) + r"\g<2>",
        block,
        count=1,
    )
    collector.write_text(text[:start] + block + text[end:], encoding="utf-8")
    log("Added UN1CA Settings to SecSettingsIntelligence search categories")


def patch_multisound(root: Path) -> None:
    path = find_smali(root, "SelectMultipleAppsFragment.smali")
    if path is None:
        raise RuntimeError("SelectMultipleAppsFragment.smali not found")
    text = path.read_text(encoding="utf-8")
    if ".field private static final MAX_SELECTION:I = 0x7fff" in text:
        return

    text, count = re.subn(
        r"(?m)^([ \t]*)\.field private static final MAX_SELECTION:I = 0x5[ \t]*$",
        r"\1.field private static final MAX_SELECTION:I = 0x7fff",
        text,
        count=1,
    )
    if count != 1:
        raise RuntimeError("MultiSoundSetting: MAX_SELECTION field not found")

    pattern = re.compile(
        r"(?m)^([ \t]*)const/4 (?P<limit>v2|p2), 0x5[ \t]*\n"
        r"(?P<between>(?:(?:[ \t]*\n|[ \t]*\.line[ \t]+\d+[ \t]*\n|"
        r"[ \t]*const/4 v0, 0x0[ \t]*\n)*))"
        r"([ \t]*)if-lt (?P<value>v1|p1), (?P=limit), :(?P<label>cond_\w+)[ \t]*$"
    )
    text, count = pattern.subn(
        lambda match: (
            f"{match.group(1)}const/16 {match.group('limit')}, 0x7fff\n"
            f"{match.group('between')}{match.group(4)}"
            f"if-lt {match.group('value')}, {match.group('limit')}, :{match.group('label')}"
        ),
        text,
    )
    if count != 2:
        raise RuntimeError(f"MultiSoundSetting: expected 2 selection limits, found {count}")
    path.write_text(text, encoding="utf-8")
    log("Allowed more than five MultiSound apps")


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--intelligence", type=Path)
    parser.add_argument("--multisound", type=Path)
    parser.add_argument("settings_root", nargs="?", type=Path)
    parser.add_argument("firmware_root", nargs="?", type=Path)
    args = parser.parse_args()

    if args.intelligence:
        patch_intelligence(args.intelligence)
        return
    if args.multisound:
        patch_multisound(args.multisound)
        return
    if args.settings_root is None or args.firmware_root is None:
        parser.error("settings_root and firmware_root are required")
    patch_settings(args.settings_root, args.firmware_root)


if __name__ == "__main__":
    main()
