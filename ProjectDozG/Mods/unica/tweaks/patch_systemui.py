#!/usr/bin/env python3
import pathlib
import re
import sys

from smali_patcher import SmaliFile, find_smali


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


def main() -> int:
    ui_dir = pathlib.Path(sys.argv[1])
    disable_marquee(ui_dir)
    adjust_multiwave_stepx(ui_dir)
    remove_sensor_confirm_dialog(ui_dir)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
