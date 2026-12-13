#!/usr/bin/env python3
import re
import sys

from smali_patcher import SmaliFile, find_smali


def patch_network_speed(settings_dir: str) -> None:
    ctrl_path = find_smali(
        settings_dir,
        "com/samsung/android/settings/notification/StatusBarNetworkSpeedController.smali",
        required=False,
    )
    if ctrl_path is not None:
        ctrl = SmaliFile(ctrl_path)
        if "CscFeature_Common_SupportZProjectFunctionInGlobal" in ctrl.get_method("<clinit>()V"):
            ctrl.regex_in_method(
                "<clinit>()V",
                r"invoke-static \{\}, Lcom/samsung/android/feature/SemCscFeature;->getInstance\(\)Lcom/samsung/android/feature/SemCscFeature;\s+"
                r"move-result-object ([vp]\d+)\s+"
                r'const-string [vp]\d+, "CscFeature_Common_SupportZProjectFunctionInGlobal"\s+'
                r"const/4 [vp]\d+, 0x0\s+"
                r"invoke-virtual \{\1, [vp]\d+, [vp]\d+\}, Lcom/samsung/android/feature/SemCscFeature;->getBoolean\(Ljava/lang/String;Z\)Z\s+"
                r"move-result \1",
                r"const/4 \1, 0x1",
                label="SUPPORT_NETWORK_SPEED",
            )
            ctrl.write()

    more_path = find_smali(
        settings_dir,
        "com/samsung/android/settings/notification/ConfigureNotificationMoreSettings$1.smali",
        required=False,
    )
    if more_path is not None:
        more = SmaliFile(more_path)
        sig = "getNonIndexableKeys(Landroid/content/Context;)Ljava/util/List;"
        if more.has_method(sig) and "CscFeature_Common_SupportZProjectFunctionInGlobal" in more.get_method(sig):
            more.regex_in_method(
                sig,
                r"invoke-static \{\}, Lcom/samsung/android/feature/SemCscFeature;->getInstance\(\)Lcom/samsung/android/feature/SemCscFeature;\s+"
                r"move-result-object ([vp]\d+)\s+"
                r'const-string [vp]\d+, "CscFeature_Common_SupportZProjectFunctionInGlobal"\s+'
                r"const/4 [vp]\d+, 0x0\s+"
                r"invoke-virtual \{\1, [vp]\d+, [vp]\d+\}, Lcom/samsung/android/feature/SemCscFeature;->getBoolean\(Ljava/lang/String;Z\)Z\s+"
                r"move-result \1",
                r"const/4 \1, 0x1",
                label="ConfigureNotificationMoreSettings$1",
            )
            more.write()

    notif_path = find_smali(
        settings_dir,
        "com/samsung/android/settings/eternal/provider/items/NotificationsItem.smali",
        required=False,
    )
    if notif_path is not None:
        notif = SmaliFile(notif_path)
        for m in re.finditer(r"^[ \t]*\.method\b[^\n]*[ \t]([^\s]+)[ \t]*$", notif.text, re.MULTILINE):
            sig = m.group(1)
            seg = notif.get_method(sig)
            if "CscFeature_Common_SupportZProjectFunctionInGlobal" not in seg:
                continue

            def patch_notif(body: str) -> str:
                updated = re.sub(
                    r"invoke-static \{\}, Lcom/samsung/android/feature/SemCscFeature;->getInstance\(\)Lcom/samsung/android/feature/SemCscFeature;\s+"
                    r"move-result-object ([vp]\d+)\s+"
                    r'const-string [vp]\d+, "CscFeature_Common_SupportZProjectFunctionInGlobal"\s+'
                    r"const/4 ([vp]\d+), 0x0\s+"
                    r"invoke-virtual \{\1, [vp]\d+, \2\}, Lcom/samsung/android/feature/SemCscFeature;->getBoolean\(Ljava/lang/String;Z\)Z\s+"
                    r"move-result \1(\s+if-eqz \1, :cond_\w+\s+const-string \1, \"network_speed\"\s+)",
                    r"const/4 \1, 0x1\3const/4 \2, 0x0\n\n    ",
                    body,
                )
                updated = re.sub(
                    r"invoke-static \{\}, Lcom/samsung/android/feature/SemCscFeature;->getInstance\(\)Lcom/samsung/android/feature/SemCscFeature;\s+"
                    r"move-result-object ([vp]\d+)\s+"
                    r'const-string [vp]\d+, "CscFeature_Common_SupportZProjectFunctionInGlobal"\s+'
                    r"const/4 [vp]\d+, 0x0\s+"
                    r"invoke-virtual \{\1, [vp]\d+, [vp]\d+\}, Lcom/samsung/android/feature/SemCscFeature;->getBoolean\(Ljava/lang/String;Z\)Z\s+"
                    r"move-result \1",
                    r"const/4 \1, 0x1",
                    updated,
                )
                return updated

            notif.edit_method(sig, patch_notif)
        notif.write()


def patch_power_off_lock(settings_dir: str) -> None:
    pol_path = find_smali(
        settings_dir,
        "com/samsung/android/settings/security/PowerOffLockPreferenceController.smali",
        required=False,
    )
    if pol_path is None:
        return
    pol = SmaliFile(pol_path)
    sig = "getAvailabilityStatus()I"
    if pol.has_method(sig) and "getCountryIso" in pol.get_method(sig):
        pol.regex_in_method(
            sig,
            r"if-eqz p0, :cond_\w+\s+"
            r'const-string p0, "BR"\s+'
            r"invoke-static \{\}, Landroid/os/SemSystemProperties;->getCountryIso\(\)Ljava/lang/String;\s+"
            r"move-result-object v0\s+"
            r"invoke-virtual \{p0, v0\}, Ljava/lang/String;->equalsIgnoreCase\(Ljava/lang/String;\)Z\s+"
            r"move-result p0\s+"
            r"if-nez p0, :cond_\w+\s+"
            r"goto :goto_\w+\s+"
            r":cond_\w+\s+"
            r"const/4 p0, 0x0\s+"
            r"return p0\s+"
            r":cond_\w+\s+"
            r":goto_\w+",
            """if-eqz p0, :cond_unica_pol_unavail

    const/4 p0, 0x0

    return p0

    :cond_unica_pol_unavail""",
            label="PowerOffLock country check",
        )
        pol.write()


def patch_secure_folder_quick_switch(settings_dir: str) -> None:
    uf_path = find_smali(
        settings_dir,
        "com/samsung/android/settings/usefulfeature/Usefulfeature$1.smali",
        required=False,
    )
    if uf_path is not None:
        uf = SmaliFile(uf_path)
        for m in re.finditer(r"^[ \t]*\.method\b[^\n]*[ \t]([^\s]+)[ \t]*$", uf.text, re.MULTILINE):
            sig = m.group(1)
            seg = uf.get_method(sig)
            if '"com.samsung.android.aliveprivacy"' in seg:
                uf.regex_in_method(
                    sig,
                    r'const-string ([vp]\d+), "com\.samsung\.android\.aliveprivacy"\s+'
                    r"invoke-static \{p1, \1\}, Lcom/android/settings/Utils;->hasPackage\(Landroid/content/Context;Ljava/lang/String;\)Z\s+"
                    r"move-result \1\s+"
                    r"if-eqz \1, (:cond_\w+)\s+(.*?)\s+\1\s+",
                    r"\2\n\n    ",
                    flags=re.DOTALL,
                    label="Usefulfeature$1 aliveprivacy check",
                )
        uf.write()

    fk_path = find_smali(
        settings_dir,
        "com/samsung/android/settings/usefulfeature/functionkey/FunctionKeyUtils.smali",
        required=False,
    )
    if fk_path is not None:
        fk = SmaliFile(fk_path)
        for m in re.finditer(r"^[ \t]*\.method\b[^\n]*[ \t]([^\s]+)[ \t]*$", fk.text, re.MULTILINE):
            sig = m.group(1)
            seg = fk.get_method(sig)
            if "hasPackage" in seg and "aliveprivacy" in seg:
                try:
                    fk.regex_in_method(
                        sig,
                        r'const-string ([vp]\d+), "com\.samsung\.android\.aliveprivacy".*?'
                        r"invoke-static \{[vp]\d+, \1\}, Lcom/android/settings/Utils;->hasPackage\(Landroid/content/Context;Ljava/lang/String;\)Z\s+"
                        r"move-result \1",
                        r"const/4 \1, 0x1",
                        flags=re.DOTALL,
                        label="FunctionKeyUtils aliveprivacy",
                    )
                except RuntimeError:
                    pass
        fk.write()


def main() -> int:
    settings_dir = sys.argv[1]
    patch_network_speed(settings_dir)
    patch_power_off_lock(settings_dir)
    patch_secure_folder_quick_switch(settings_dir)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
