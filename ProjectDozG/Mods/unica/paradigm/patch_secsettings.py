#!/usr/bin/env python3
import re
import sys

from smali_patcher import SmaliFile, find_smali

GET_INT = "Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I"
PUT_INT = "Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z"

# The three patch variants only renumber registers in DisplaySettings$4; the
# semantic edits are identical.
VARIANT_REGS = {
    "default": ("v7", "v8", "v9"),
    "resolution": ("v7", "v8", "v9"),
    "resolution_legacy": ("v6", "v7", "v8"),
}


def method_sigs(text: str) -> list[str]:
    return re.findall(r"^[ \t]*\.method\b[^\n]*[ \t]([^\s]+)[ \t]*$", text, re.MULTILINE)


def patch_display_settings(settings_dir: str, variant: str) -> None:
    path = find_smali(settings_dir, "com/android/settings/DisplaySettings$4.smali")
    sf = SmaliFile(path)
    if "notified_ead_camera_use" in sf.text:
        return

    cr, key, val = VARIANT_REGS[variant]
    variant_anchor = re.compile(
        rf"(invoke-static \{{{cr}, {key}, {val}\}}, {re.escape(PUT_INT)})"
        r"(\n\n    new-instance [vp]\d+, Lcom/samsung/android/settings/display/ScreenModeSettingManager;)"
    )
    generic_anchor = re.compile(
        r"(invoke-static \{([vp]\d+), ([vp]\d+), ([vp]\d+)\}, "
        + re.escape(PUT_INT)
        + r")"
        r"(\n\n    new-instance [vp]\d+, Lcom/samsung/android/settings/display/ScreenModeSettingManager;)"
    )

    m = variant_anchor.search(sf.text)
    if m is not None:
        put, tail = m.group(1), m.group(2)
    else:
        m = generic_anchor.search(sf.text)
        if m is None:
            raise RuntimeError(f"{path.name}: ScreenModeSettingManager reset block not found")
        put, cr, key, val, tail = m.groups()

    inserts = "\n\n".join(
        [
            f'    const-string {key}, "ead_enabled"',
            f"    invoke-static {{{cr}, {key}, {val}}}, {PUT_INT}",
            f'    const-string {key}, "notified_ead_camera_use"',
            f"    invoke-static {{{cr}, {key}, {val}}}, {PUT_INT}",
            f'    const-string {key}, "notified_ead_camera_use_routine"',
            f"    invoke-static {{{cr}, {key}, {val}}}, {PUT_INT}",
        ]
    )
    sf.text = sf.text.replace(m.group(0), f"{put}\n\n{inserts}{tail}", 1)
    sf.write()


def patch_display_color_reset(settings_dir: str) -> None:
    path = find_smali(
        settings_dir,
        "com/samsung/android/settings/bixby/target/DisplayColorResetAction.smali",
    )
    sf = SmaliFile(path)
    sig = "doSetAction()Landroid/os/Bundle;"
    if "sec_ead" in sf.get_method(sig):
        return

    # v0 is still the ContentResolver here and v13/v14 are dead after the
    # screen mode block, so the setting can be reset without bumping .locals.
    sf.replace_in_method(
        sig,
        "    :cond_9\n    new-instance v0, Ljava/lang/StringBuilder;\n",
        """    :cond_9
    const-string v14, "ead_enabled"

    invoke-static {v0, v14, v11}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v13

    if-eqz v13, :unica_ead_dcr_reset_done

    invoke-static {v0, v14, v11}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    :unica_ead_dcr_reset_done
    new-instance v0, Ljava/lang/StringBuilder;
""",
        label="DisplayColorResetAction ead reset",
    )

    # The confirmation message is skipped only when all three toggles are on.
    sf.replace_in_method(
        sig,
        "    if-nez v1, :cond_a\n\n    if-eqz v12, :cond_f\n",
        """    if-nez v13, :cond_a

    if-nez v1, :cond_a

    if-eqz v12, :cond_f
""",
        label="DisplayColorResetAction message condition",
    )

    sf.replace_in_method(
        sig,
        '    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V\n\n    const-string v4, ","',
        """    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v13, :unica_ead_dcr_msg_done

    iget-object v13, p0, Lcom/samsung/android/settings/bixby/target/actions/Action;->mContext:Landroid/content/Context;

    const v14, 0x7f14250e

    invoke-virtual {v13, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v13, "sec_ead"

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :unica_ead_dcr_msg_done
    const-string v4, ","
""",
        label="DisplayColorResetAction ead message",
    )

    sf.write()


def patch_white_balance(settings_dir: str) -> None:
    path = find_smali(
        settings_dir,
        "com/samsung/android/settings/bixby/target/WhiteBalanceAction.smali",
    )
    sf = SmaliFile(path)
    sig = "doSupportAction()Landroid/os/Bundle;"
    if "adaptive_color_tone" in sf.get_method(sig):
        return
    sf.ensure_locals(sig, 4)

    sf.replace_in_method(
        sig,
        """    move-result p0

    if-eqz p0, :cond_2

    const/4 v1, 0x1

    :cond_2
    if-nez v1, :cond_3
""",
        """    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    :cond_2
    const-string v3, "ead_enabled"

    invoke-static {p0, v3, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :unica_ead_wb_ead_done

    const/4 v2, 0x1

    :unica_ead_wb_ead_done
    if-nez v1, :cond_3

    if-nez v2, :cond_3
""",
        label="WhiteBalanceAction ead support check",
    )

    sf.replace_in_method(
        sig,
        "    :cond_4\n    new-instance v0, Landroid/os/Bundle;\n",
        """    :cond_4
    if-eqz v2, :unica_ead_wb_msg_done

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :unica_ead_wb_comma_done

    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :unica_ead_wb_comma_done
    const-string v0, "adaptive_color_tone"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :unica_ead_wb_msg_done
    new-instance v0, Landroid/os/Bundle;
""",
        label="WhiteBalanceAction adaptive color tone target",
    )

    sf.write()


def patch_bixby_routine_handler(settings_dir: str) -> None:
    path = find_smali(
        settings_dir,
        "com/samsung/android/settings/bixbyroutinehandler/BixbyRoutineActionHandler.smali",
    )
    sf = SmaliFile(path)
    old = """    :pswitch_2
    sget-object p0, Lcom/samsung/android/settings/Rune;->COMMON_CONFIG_PACKAGE_NAME_SMART_MANAGER:Ljava/lang/String;

    return-object v0

    :pswitch_3
"""
    new = """    :pswitch_2
    sget-object v0, Lcom/samsung/android/settings/Rune;->COMMON_CONFIG_PACKAGE_NAME_SMART_MANAGER:Ljava/lang/String;

    goto :goto_2

    :pswitch_3
"""
    if old not in sf.text:
        if new in sf.text:
            return
        raise RuntimeError(f"{path.name}: ead_enabled routine case not found")
    sf.replace(old, new, label="BixbyRoutineActionHandler ead case")
    sf.write()


def patch_new_mode_preview_dialog(settings_dir: str) -> None:
    path = find_smali(
        settings_dir,
        "com/samsung/android/settings/display/NewModePreview$3.smali",
    )
    sf = SmaliFile(path)
    sig = "onClick(Landroid/view/View;)V"
    if "ead_enabled" in sf.get_method(sig):
        return
    sf.ensure_locals(sig, 6)

    sf.replace_in_method(
        sig,
        """    invoke-static {v2, v3, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    sget-object v0, Lcom/samsung/android/settings/Rune;->COMMON_CONFIG_PACKAGE_NAME_SMART_MANAGER:Ljava/lang/String;
""",
        """    invoke-static {v2, v3, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v5

    sget-object v0, Lcom/samsung/android/settings/Rune;->COMMON_CONFIG_PACKAGE_NAME_SMART_MANAGER:Ljava/lang/String;
""",
        label="NewModePreview$3 preset state",
    )

    sf.replace_in_method(
        sig,
        """    const v2, 0x7f1428a0

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v2, 0x7f14289d

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;
""",
        """    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "ead_enabled"

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v4

    const v2, 0x7f1428a0

    const v3, 0x7f14289d

    if-eqz v4, :unica_ead_nmp3_default

    if-eqz v5, :unica_ead_nmp3_ead_only

    const v2, 0x7f14289f

    const v3, 0x7f14289e

    goto :unica_ead_nmp3_default

    :unica_ead_nmp3_ead_only
    const v2, 0x7f1428a2

    const v3, 0x7f1428a1

    :unica_ead_nmp3_default
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;
""",
        label="NewModePreview$3 ead dialog text",
    )

    sf.write()


def patch_new_mode_preview_confirm(settings_dir: str) -> None:
    path = find_smali(
        settings_dir,
        "com/samsung/android/settings/display/NewModePreview$6.smali",
    )
    sf = SmaliFile(path)
    sig = "onClick(Landroid/content/DialogInterface;I)V"
    if "ead_enabled" in sf.get_method(sig):
        return
    sf.ensure_locals(sig, 4)

    sf.replace_in_method(
        sig,
        "    .locals 4\n",
        "    .locals 4\n\n    move-object v3, p0\n",
        label="NewModePreview$6 keep listener",
    )

    sf.replace_in_method(
        sig,
        """    :cond_0
    :goto_0
    sget-object p0, Lcom/samsung/android/settings/Rune;->COMMON_CONFIG_PACKAGE_NAME_SMART_MANAGER:Ljava/lang/String;
""",
        """    :cond_0
    :goto_0
    iget-object v0, v3, Lcom/samsung/android/settings/display/NewModePreview$6;->this$0:Lcom/samsung/android/settings/display/NewModePreview;

    invoke-virtual {v0}, Lcom/android/settings/SettingsPreferenceFragment;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "ead_enabled"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :unica_ead_nmp6_done

    iget-object v0, v3, Lcom/samsung/android/settings/display/NewModePreview$6;->this$0:Lcom/samsung/android/settings/display/NewModePreview;

    invoke-virtual {v0}, Lcom/android/settings/SettingsPreferenceFragment;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    :unica_ead_nmp6_done
    sget-object p0, Lcom/samsung/android/settings/Rune;->COMMON_CONFIG_PACKAGE_NAME_SMART_MANAGER:Ljava/lang/String;
""",
        label="NewModePreview$6 ead reset",
    )

    sf.write()


def patch_new_mode_preview(settings_dir: str) -> None:
    path = find_smali(settings_dir, "com/samsung/android/settings/display/NewModePreview.smali")
    sf = SmaliFile(path)
    if 'const-string v1, "ead_enabled"' in sf.text:
        return

    sf.replace(
        '    const-string/jumbo v1, "sec_display_preset_index"\n',
        """    const-string v1, "ead_enabled"

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/settings/display/NewModePreview;->mEadObserver:Lcom/samsung/android/settings/display/NewModePreview$9;

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    const-string/jumbo v1, "sec_display_preset_index"\n""",
        label="NewModePreview register ead observer",
    )

    sf.replace(
        """    iget-object p0, p0, Lcom/samsung/android/settings/display/NewModePreview;->mSeekBarObserver:Lcom/samsung/android/settings/display/NewModePreview$9;
""",
        """    iget-object v1, p0, Lcom/samsung/android/settings/display/NewModePreview;->mEadObserver:Lcom/samsung/android/settings/display/NewModePreview$9;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    iget-object p0, p0, Lcom/samsung/android/settings/display/NewModePreview;->mSeekBarObserver:Lcom/samsung/android/settings/display/NewModePreview$9;
""",
        label="NewModePreview unregister ead observer",
    )

    sig = "setEnabledExclusiveSettings()V"
    sf.ensure_locals(sig, 6)
    sf.replace_in_method(
        sig,
        """    if-nez v0, :cond_2

    if-nez v3, :cond_2

    goto :goto_1
""",
        """    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v5, "ead_enabled"

    invoke-static {v4, v5, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v4

    if-nez v0, :cond_2

    if-nez v3, :cond_2

    if-nez v4, :cond_2

    goto :goto_1
""",
        label="NewModePreview ead enable condition",
    )

    sf.write()


def patch_adaptive_display_search(settings_dir: str) -> None:
    path = find_smali(
        settings_dir,
        "com/samsung/android/settings/display/SecAdaptiveDisplaySettings$21.smali",
    )
    sf = SmaliFile(path)
    sig = "getNonIndexableKeys(Landroid/content/Context;)Ljava/util/List;"
    if "ead_enabled" in sf.get_method(sig):
        return
    sf.ensure_locals(sig, 6)

    sf.replace_in_method(
        sig,
        """    move-result v1

    if-eqz v1, :cond_0

    const/4 v3, 0x1

    :cond_0
""",
        """    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    move v1, v2

    goto :unica_ead_21_flag_done

    :cond_0
    const/4 v1, 0x0

    :unica_ead_21_flag_done
""",
        label="SecAdaptiveDisplaySettings$21 flags",
    )

    sf.replace_in_method(
        sig,
        """    move-result p1

    if-nez v0, :cond_1

    if-nez v3, :cond_1

    if-nez p1, :cond_1

    goto :goto_0
""",
        """    move-result v4

    const/4 v3, 0x0

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v5, "ead_enabled"

    invoke-static {p1, v5, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    if-eqz p1, :unica_ead_21_ead_done

    const/4 v3, 0x1

    :unica_ead_21_ead_done
    if-nez v0, :cond_1

    if-nez v1, :cond_1

    if-nez v4, :cond_1

    if-eqz v3, :cond_2
""",
        label="SecAdaptiveDisplaySettings$21 ead check",
    )

    sf.write()


def patch_adaptive_display_observers(settings_dir: str) -> None:
    path = find_smali(
        settings_dir,
        "com/samsung/android/settings/display/SecAdaptiveDisplaySettings.smali",
    )
    sf = SmaliFile(path)
    if 'const-string v1, "ead_enabled"' in sf.text:
        return

    anchor = """    sget-object v0, Lcom/samsung/android/settings/Rune;->COMMON_CONFIG_PACKAGE_NAME_SMART_MANAGER:Ljava/lang/String;

    iget-boolean v0, p0, Lcom/samsung/android/settings/display/SecAdaptiveDisplaySettings;->mIsSupportAdvancedWhiteBalance:Z
"""
    hits = [sig for sig in method_sigs(sf.text) if anchor in sf.get_method(sig)]
    if len(hits) != 2:
        raise RuntimeError(f"{path.name}: expected 2 EAD observer hooks, found {len(hits)}")

    # The unregister hook precedes the register hook in the file.
    unregister_sig, register_sig = hits

    sf.replace_in_method(
        unregister_sig,
        anchor,
        """    sget-object v0, Lcom/samsung/android/settings/Rune;->COMMON_CONFIG_PACKAGE_NAME_SMART_MANAGER:Ljava/lang/String;

    iget-object v0, p0, Lcom/samsung/android/settings/display/SecAdaptiveDisplaySettings;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/android/settings/display/SecAdaptiveDisplaySettings;->mEadObserver:Lcom/samsung/android/settings/display/SecAdaptiveDisplaySettings$3;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    iget-boolean v0, p0, Lcom/samsung/android/settings/display/SecAdaptiveDisplaySettings;->mIsSupportAdvancedWhiteBalance:Z
""",
        label="SecAdaptiveDisplaySettings unregister ead observer",
    )

    sf.replace_in_method(
        register_sig,
        anchor,
        """    sget-object v0, Lcom/samsung/android/settings/Rune;->COMMON_CONFIG_PACKAGE_NAME_SMART_MANAGER:Ljava/lang/String;

    iget-object v0, p0, Lcom/samsung/android/settings/display/SecAdaptiveDisplaySettings;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "ead_enabled"

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/settings/display/SecAdaptiveDisplaySettings;->mEadObserver:Lcom/samsung/android/settings/display/SecAdaptiveDisplaySettings$3;

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    iget-boolean v0, p0, Lcom/samsung/android/settings/display/SecAdaptiveDisplaySettings;->mIsSupportAdvancedWhiteBalance:Z
""",
        label="SecAdaptiveDisplaySettings register ead observer",
    )

    sf.write()


def patch_ead_preference(settings_dir: str) -> None:
    path = find_smali(
        settings_dir,
        "com/samsung/android/settings/display/controller/SecEADPreferenceController.smali",
    )
    sf = SmaliFile(path)
    old = """    sget-object p0, Lcom/samsung/android/settings/Rune;->COMMON_CONFIG_PACKAGE_NAME_SMART_MANAGER:Ljava/lang/String;

    const/4 p0, 0x3

    return p0
"""
    new = """    sget-object p0, Lcom/samsung/android/settings/Rune;->COMMON_CONFIG_PACKAGE_NAME_SMART_MANAGER:Ljava/lang/String;

    const/4 p0, 0x0

    return p0
"""
    if old not in sf.text:
        if new in sf.text:
            return
        raise RuntimeError(f"{path.name}: availability return not found")
    sf.replace(old, new, label="SecEADPreferenceController availability")
    sf.write()


def patch_display_item(settings_dir: str) -> None:
    path = find_smali(
        settings_dir,
        "com/samsung/android/settings/eternal/provider/items/DisplayItem.smali",
    )
    sf = SmaliFile(path)

    scene_anchor = """    :pswitch_b
    sget-object v0, Lcom/samsung/android/settings/Rune;->COMMON_CONFIG_PACKAGE_NAME_SMART_MANAGER:Ljava/lang/String;

    return-object v6
"""
    if '"ead_enabled"' not in sf.text:
        sf.replace(
            scene_anchor,
            """    :pswitch_b
    sget-object v0, Lcom/samsung/android/settings/Rune;->COMMON_CONFIG_PACKAGE_NAME_SMART_MANAGER:Ljava/lang/String;

    const-string v0, "ead_enabled"

    invoke-static {v7, v0, v5}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v6, v1, v5}, Lcom/samsung/android/lib/episode/Scene$Builder;->setValue(Ljava/lang/Object;Z)V

    if-nez v0, :unica_ead_item_set_default

    goto :unica_ead_item_default

    :unica_ead_item_set_default
    move v14, v5

    :unica_ead_item_default
    invoke-virtual {v6, v14}, Lcom/samsung/android/lib/episode/Scene$Builder;->setDefault(Z)V

    return-object v6
""",
            label="DisplayItem ead scene",
        )

    set_old = """    :pswitch_b
    sget-object v0, Lcom/samsung/android/settings/Rune;->COMMON_CONFIG_PACKAGE_NAME_SMART_MANAGER:Ljava/lang/String;

    iput-object v11, v10, Lcom/samsung/android/lib/episode/SceneResult$Builder;->mResultType:Lcom/samsung/android/lib/episode/SceneResult$ResultType;

    sget-object v0, Lcom/samsung/android/lib/episode/SceneResult$ErrorType;->NOT_SUPPORTED:Lcom/samsung/android/lib/episode/SceneResult$ErrorType;

    iput-object v0, v10, Lcom/samsung/android/lib/episode/SceneResult$Builder;->mErrorType:Lcom/samsung/android/lib/episode/SceneResult$ErrorType;
"""
    set_new = """    :pswitch_b
    sget-object v0, Lcom/samsung/android/settings/Rune;->COMMON_CONFIG_PACKAGE_NAME_SMART_MANAGER:Ljava/lang/String;

    const-string v0, "ead_enabled"

    invoke-static {v13, v14, v0}, Lcom/samsung/android/settings/asbase/vibration/SecSoundDeviceVibrationController$$ExternalSyntheticOutline0;->m(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)V
"""
    if set_new not in sf.text:
        if set_old not in sf.text:
            raise RuntimeError(f"{path.name}: ead setValue case not found")
        sf.replace(set_old, set_new, label="DisplayItem ead setValue")

    sf.write()


def main() -> int:
    settings_dir = sys.argv[1]
    variant = sys.argv[2] if len(sys.argv) > 2 else "default"
    if variant not in VARIANT_REGS:
        raise SystemExit(f"Unknown Adaptive color tone variant: {variant}")

    patch_display_settings(settings_dir, variant)
    patch_display_color_reset(settings_dir)
    patch_white_balance(settings_dir)
    patch_bixby_routine_handler(settings_dir)
    patch_new_mode_preview_dialog(settings_dir)
    patch_new_mode_preview_confirm(settings_dir)
    patch_new_mode_preview(settings_dir)
    patch_adaptive_display_search(settings_dir)
    patch_adaptive_display_observers(settings_dir)
    patch_ead_preference(settings_dir)
    patch_display_item(settings_dir)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
