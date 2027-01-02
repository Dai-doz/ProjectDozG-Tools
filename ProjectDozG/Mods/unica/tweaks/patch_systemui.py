#!/usr/bin/env python3
import pathlib
import re
import sys

from smali_patcher import SmaliFile, copy_overlay_tree, find_smali


STYLE = "Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;"
BATTERY = "Lcom/android/systemui/projectdozg/ProjectDozGPixelBattery;"
TWEAKS = "Lcom/android/systemui/projectdozg/ProjectDozGSystemTweaks;"

MARQUEE_LAYOUTS = (
    "res/layout/keyguard_status_bar.xml",
    "res/layout/sec_qs_large_tile_label.xml",
    "res/layout/sec_qs_tile_label.xml",
    "res/layout/sec_status_bar_notification_shelf.xml",
    "res/layout/shade_carrier.xml",
)


def disable_marquee(ui_dir: pathlib.Path) -> None:
    for rel in MARQUEE_LAYOUTS:
        p = ui_dir / rel
        if not p.is_file():
            continue
        text = p.read_text()
        text = text.replace('android:ellipsize="marquee"', 'android:ellipsize="end"')
        text = text.replace(' android:marqueeRepeatLimit="3"', "")
        p.write_text(text)

    carrier_path = find_smali(ui_dir, "com/android/keyguard/CarrierText.smali", required=False)
    if carrier_path is not None:
        carrier = SmaliFile(carrier_path)
        for m in re.finditer(r"^[ \t]*\.method\b[^\n]*[ \t](onVisibilityChanged\([^\s]+)[ \t]*$", carrier.text, re.MULTILINE):
            sig = m.group(1)
            seg = carrier.get_method(sig)
            if "TruncateAt;->MARQUEE" in seg:
                def patch_ct(body: str) -> str:
                    updated, n = re.subn(
                        r"if-nez [vp]\d+, (:cond_\w+)\s+"
                        r"sget-object [vp]\d+, Landroid/text/TextUtils\$TruncateAt;->MARQUEE:Landroid/text/TextUtils\$TruncateAt;\s+"
                        r"invoke-virtual \{[^\}]+\}, Landroid/widget/TextView;->setEllipsize\(Landroid/text/TextUtils\$TruncateAt;\)V\s+"
                        r"return-void\s+"
                        r"\1\s+",
                        "",
                        body,
                        count=1,
                    )
                    if n != 1:
                        raise RuntimeError("CarrierText: MARQUEE block not matched")
                    return updated
                carrier.edit_method(sig, patch_ct)
        carrier.write()

    sd_path = find_smali(ui_dir, "com/android/systemui/statusbar/phone/SwitchableDoubleShadowTextView.smali", required=False)
    if sd_path is not None:
        sd = SmaliFile(sd_path)
        for m in re.finditer(r"^[ \t]*\.method\b[^\n]*[ \t]([^\s]+)[ \t]*$", sd.text, re.MULTILINE):
            sig = m.group(1)
            seg = sd.get_method(sig)
            if "TruncateAt;->MARQUEE" in seg:
                def patch_sd(body: str) -> str:
                    updated, n = re.subn(
                        r"if-eqz [vp]\d+, (:cond_\w+)\s+"
                        r"sget-object [vp]\d+, Landroid/text/TextUtils\$TruncateAt;->MARQUEE:Landroid/text/TextUtils\$TruncateAt;\s+"
                        r"invoke-virtual \{[^\}]+\}, Landroid/widget/TextView;->setEllipsize\(Landroid/text/TextUtils\$TruncateAt;\)V\s+"
                        r"const/4 [vp]\d+, 0x1\s+"
                        r"invoke-virtual \{[^\}]+\}, Landroid/widget/TextView;->setSelected\(Z\)V\s+"
                        r"return-void\s+"
                        r"\1\s+",
                        "",
                        body,
                        count=1,
                    )
                    if n != 1:
                        raise RuntimeError("SwitchableDoubleShadowTextView: MARQUEE block not matched")
                    return updated
                sd.edit_method(sig, patch_sd)
        sd.write()


def adjust_multiwave_stepx(ui_dir: pathlib.Path) -> None:
    renderer_path = find_smali(
        ui_dir,
        "com/android/systemui/media/audiovisseekbar/renderer/track/auto/MultiWaveAreaTrackRenderer.smali",
        required=False,
    )
    if renderer_path is None:
        return
    renderer = SmaliFile(renderer_path)
    for m in re.finditer(r"^[ \t]*\.method\b[^\n]*[ \t](<init>\([^\s]+)[ \t]*$", renderer.text, re.MULTILINE):
        sig = m.group(1)
        seg = renderer.get_method(sig)
        if "->stepX:I" in seg:
            def patch_stepx(body: str) -> str:
                if "const/16 " in body and "->stepX:I" in body:
                    # Ensure stepX gets 0xa right before iput
                    pass
                updated, n = re.subn(
                    r"([ \t]*)(iput ([vp]\d+), p0, Lcom/android/systemui/media/audiovisseekbar/renderer/track/auto/MultiWaveAreaTrackRenderer;->stepX:I)",
                    r"\1const/16 \3, 0xa\n\n\1\2",
                    body,
                    count=1,
                )
                if n != 1:
                    raise RuntimeError("MultiWaveAreaTrackRenderer: stepX iput not matched")
                return updated
            renderer.edit_method(sig, patch_stepx)
    renderer.write()


def remove_sensor_confirm_dialog(ui_dir: pathlib.Path) -> None:
    tile_path = find_smali(ui_dir, "com/android/systemui/qs/tiles/SensorPrivacyToggleTile.smali", required=False)
    if tile_path is None:
        return
    tile = SmaliFile(tile_path)
    tile.replace_method_body(
        "toggleTileState()V",
        """    .locals 3

    iget-object v0, p0, Lcom/android/systemui/qs/tiles/SensorPrivacyToggleTile;->mSensorPrivacyController:Lcom/android/systemui/statusbar/policy/IndividualSensorPrivacyController;

    check-cast v0, Lcom/android/systemui/statusbar/policy/IndividualSensorPrivacyControllerImpl;

    const/4 v1, 0x1

    invoke-virtual {p0}, Lcom/android/systemui/qs/tiles/SensorPrivacyToggleTile;->getSensorId()I

    move-result v2

    invoke-virtual {p0}, Lcom/android/systemui/qs/tiles/SensorPrivacyToggleTile;->getSensorId()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/systemui/statusbar/policy/IndividualSensorPrivacyControllerImpl;->isSensorBlocked(I)Z

    move-result p0

    xor-int/2addr p0, v1

    invoke-virtual {v0, v1, v2, p0}, Lcom/android/systemui/statusbar/policy/IndividualSensorPrivacyControllerImpl;->setSensorBlocked(IIZ)V

    return-void""",
    )
    tile.write()


def install_status_bar_overlay(ui_dir: pathlib.Path) -> None:
    src = pathlib.Path(__file__).resolve().parent / "files" / "SystemUI.apk"
    if src.is_dir():
        copy_overlay_tree(src, ui_dir)


def _insert_after(smali: SmaliFile, sig: str, anchor: str, code: str, marker: str) -> None:
    body = smali.get_method(sig)
    if marker in body:
        return
    target = anchor.strip()
    matches = [line for line in body.splitlines() if line.strip() == target]
    if len(matches) != 1:
        raise RuntimeError(f"{smali.path.name}: {anchor}: expected 1 line, found {len(matches)}")
    lines = body.splitlines(keepends=True)
    for i, line in enumerate(lines):
        if line.strip() == target:
            lines.insert(i + 1, "\n" + code.strip("\n") + "\n")
            break
    smali.replace_method(sig, "".join(lines))


def patch_status_bar_style(ui_dir: pathlib.Path) -> None:
    app_path = find_smali(ui_dir, "com/android/systemui/application/impl/SystemUIApplicationImpl.smali")
    app = SmaliFile(app_path)
    _insert_after(
        app,
        "onCreate()V",
        "invoke-super {p0}, Landroid/app/Application;->onCreate()V",
        f"    invoke-static {{p0}}, {STYLE}->ensureReceiver(Landroid/content/Context;)V",
        "->ensureReceiver(",
    )
    app.write()

    icon_path = find_smali(ui_dir, "com/android/systemui/statusbar/StatusBarIconView.smali")
    icon = SmaliFile(icon_path)
    _insert_after(
        icon,
        "getIcon(Lcom/android/internal/statusbar/StatusBarIcon;)Landroid/graphics/drawable/Drawable;",
        ":goto_0",
        f"""    invoke-static {{v1, p1}}, {STYLE}->resolveStatusBarIcon(Landroid/content/Context;Lcom/android/internal/statusbar/StatusBarIcon;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-eqz v2, :projectdozg_stock_icon

    move-object p1, v2

    goto :goto_1

    :projectdozg_stock_icon""",
        "->resolveStatusBarIcon(",
    )
    icon.write()

    binder_path = find_smali(ui_dir, "com/android/systemui/common/ui/binder/IconViewBinder.smali")
    binder = SmaliFile(binder_path)
    _insert_after(
        binder,
        "bind(Lcom/android/systemui/common/shared/model/Icon;Landroid/widget/ImageView;)V",
        "invoke-static {v1, p1}, Lcom/android/systemui/common/ui/binder/ContentDescriptionViewBinder;->bind(Lcom/android/systemui/common/shared/model/ContentDescription;Landroid/view/View;)V",
        f"""    invoke-static {{p1, p0}}, {STYLE}->resolveBinderIcon(Landroid/widget/ImageView;Lcom/android/systemui/common/shared/model/Icon;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :projectdozg_binder_stock

    invoke-virtual {{p1, v0}}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void

    :projectdozg_binder_stock""",
        "->resolveBinderIcon(",
    )
    binder.write()


def patch_status_bar_battery(ui_dir: pathlib.Path) -> None:
    drawable_path = find_smali(ui_dir, "com/android/systemui/battery/SamsungBatteryMeterDrawable.smali")
    drawable = SmaliFile(drawable_path)
    _insert_after(
        drawable,
        "draw(Landroid/graphics/Canvas;)V",
        "move-object/from16 v0, p0",
        f"""    move-object/from16 v1, p1

    invoke-static {{v0, v1}}, {BATTERY}->drawDrawable(Ljava/lang/Object;Landroid/graphics/Canvas;)Z

    move-result v1

    if-eqz v1, :projectdozg_battery_draw_stock

    return-void

    :projectdozg_battery_draw_stock""",
        "->drawDrawable(",
    )
    for sig, method_name, field_name in (
        ("getIntrinsicHeight()I", "intrinsicHeight", "intrinsicHeight"),
        ("getIntrinsicWidth()I", "intrinsicWidth", "intrinsicWidth"),
    ):
        if f"->{method_name}(" in drawable.get_method(sig):
            continue
        drawable.ensure_locals(sig, 1)
        body = drawable.get_method(sig)
        anchor = f"    iget p0, p0, Lcom/android/systemui/battery/SamsungBatteryMeterDrawable;->{field_name}:I"
        if body.count(anchor) != 1:
            raise RuntimeError(f"{drawable.path.name}: {sig}: intrinsic field access not matched")
        hook = f"""    invoke-static {{p0}}, {BATTERY}->{method_name}(Ljava/lang/Object;)I

    move-result v0

    if-gez v0, :projectdozg_intrinsic_stock

    return v0

    :projectdozg_intrinsic_stock

"""
        body = body.replace(anchor, hook + anchor, 1)
        drawable.replace_method(sig, body)
    drawable.write()

    meter_path = find_smali(ui_dir, "com/android/systemui/battery/BatteryMeterView.smali")
    meter = SmaliFile(meter_path)
    _insert_after(
        meter,
        "scaleBatteryMeterViewsLegacy()V",
        "invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V",
        f"    invoke-static {{p0}}, {BATTERY}->resizeMeterView(Ljava/lang/Object;)V",
        "->resizeMeterView(",
    )
    meter.write()

    layout_path = find_smali(ui_dir, "com/android/systemui/battery/BatteryLayoutState.smali", required=False)
    if layout_path is not None:
        layout = SmaliFile(layout_path)
        if "->adjustLayoutWidth(" not in layout.text:
            anchor = "    iput p13, p0, Lcom/android/systemui/battery/BatteryLayoutState;->totalWidthPx:I"
            if layout.text.count(anchor) != 1:
                raise RuntimeError(f"{layout.path.name}: totalWidthPx assignment not matched")
            hook = f"""    move/from16 p1, p13

    move/from16 p2, p14

    move/from16 p3, p24

    invoke-static {{p1, p2, p3}}, {BATTERY}->adjustLayoutWidth(IIZ)I

    move-result p1

    iput p1, p0, Lcom/android/systemui/battery/BatteryLayoutState;->totalWidthPx:I"""
            layout.replace(anchor, hook)
            layout.write()

    compose_path = find_smali(
        ui_dir,
        "com/android/systemui/battery/view/SamsungBatteryComposeViewKt$$ExternalSyntheticLambda0.smali",
        required=False,
    )
    if compose_path is not None:
        compose = SmaliFile(compose_path)
        if "->drawCompose(" not in compose.text:
            anchor = "    move-object/from16 v0, p0"
            if compose.text.count(anchor) != 1:
                raise RuntimeError(f"{compose.path.name}: invoke anchor not matched")
            hook = f"""    move-object/from16 v0, p1

    move-object/from16 v1, p0

    invoke-static {{v0, v1}}, {BATTERY}->drawCompose(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :projectdozg_compose_stock

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :projectdozg_compose_stock

"""
            compose.replace(anchor, hook + anchor)
            compose.write()


def patch_screenshot_animation(ui_dir: pathlib.Path) -> None:
    path = find_smali(
        ui_dir,
        "com/android/systemui/screenshot/sep/ScreenCaptureHelper.smali",
        required=False,
    )
    if path is None:
        return
    helper = SmaliFile(path)
    _insert_after(
        helper,
        "isShowScreenshotAnimation(Landroid/content/Context;)Z",
        "    .locals 1",
        f"""    invoke-static {{p1}}, {TWEAKS}->isScreenshotAnimationDisabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :projectdozg_screenshot_animation_show

    const/4 v0, 0x0

    return v0

    :projectdozg_screenshot_animation_show""",
        "->isScreenshotAnimationDisabled(",
    )
    helper.write()


def patch_screenshot_vibration(ui_dir: pathlib.Path) -> None:
    path = find_smali(
        ui_dir,
        "com/android/systemui/screenshot/sep/ScreenshotFeedbackController.smali",
        required=False,
    )
    if path is None:
        return
    feedback = SmaliFile(path)
    _insert_after(
        feedback,
        "semPlayCameraSound()V",
        "if-ne v3, v5, :cond_7",
        f"""    iget-object v0, p0, Lcom/android/systemui/screenshot/sep/ScreenshotFeedbackController;->mContext:Landroid/content/Context;

    invoke-static {{v0}}, {TWEAKS}->isScreenshotVibrationMuted(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :projectdozg_screenshot_vibrate

    return-void

    :projectdozg_screenshot_vibrate""",
        "->isScreenshotVibrationMuted(",
    )
    feedback.write()


def patch_carrier_text(ui_dir: pathlib.Path) -> None:
    path = find_smali(ui_dir, "com/android/keyguard/CarrierText.smali", required=False)
    if path is None:
        return
    carrier = SmaliFile(path)
    _insert_after(
        carrier,
        "setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V",
        "    .locals 2",
        f"""    invoke-virtual {{p0}}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {{v0}}, {TWEAKS}->isCarrierTextHidden(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :projectdozg_carrier_text_show

    const-string p1, ""

    :projectdozg_carrier_text_show""",
        "->isCarrierTextHidden(",
    )
    carrier.write()


def patch_screenshot_sound(ui_dir: pathlib.Path) -> None:
    path = find_smali(
        ui_dir,
        "com/android/systemui/screenshot/sep/ScreenshotCaptureSound.smali",
        required=False,
    )
    if path is None:
        return
    sound = SmaliFile(path)
    _insert_after(
        sound,
        "play(Z)V",
        "    .locals 11",
        f"""    iget-object v0, p0, Lcom/android/systemui/screenshot/sep/ScreenshotCaptureSound;->mContext:Landroid/content/Context;

    invoke-static {{v0}}, {TWEAKS}->isScreenshotSoundMuted(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :projectdozg_screenshot_sound

    return-void

    :projectdozg_screenshot_sound""",
        "->isScreenshotSoundMuted(",
    )
    sound.write()


def patch_low_battery_warning(ui_dir: pathlib.Path) -> None:
    path = find_smali(
        ui_dir,
        "com/android/systemui/power/feature/lowbattery/LowBatteryWarningUI.smali",
        required=False,
    )
    if path is None:
        return
    warning = SmaliFile(path)
    _insert_after(
        warning,
        "showLowBatteryWarning(ZLcom/android/systemui/power/feature/lowbattery/LowBatteryWarningRenderModel;)V",
        "    .locals 3",
        f"""    iget-object v0, p0, Lcom/android/systemui/power/feature/lowbattery/LowBatteryWarningUI;->context:Landroid/content/Context;

    invoke-static {{v0}}, {TWEAKS}->isLowBatteryWarningSuppressed(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :projectdozg_low_battery_show

    invoke-virtual {{p0}}, Lcom/android/systemui/power/feature/lowbattery/LowBatteryWarningUI;->dismissLowBatteryWarning()V

    return-void

    :projectdozg_low_battery_show""",
        "->isLowBatteryWarningSuppressed(",
    )
    warning.write()


def main() -> int:
    ui_dir = pathlib.Path(sys.argv[1])
    install_status_bar_overlay(ui_dir)
    patch_status_bar_style(ui_dir)
    patch_status_bar_battery(ui_dir)
    patch_screenshot_sound(ui_dir)
    patch_screenshot_animation(ui_dir)
    patch_screenshot_vibration(ui_dir)
    patch_carrier_text(ui_dir)
    patch_low_battery_warning(ui_dir)
    disable_marquee(ui_dir)
    adjust_multiwave_stepx(ui_dir)
    remove_sensor_confirm_dialog(ui_dir)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
