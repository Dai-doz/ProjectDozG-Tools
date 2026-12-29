SKIPUNZIP=1

SYSTEMUI_PARTITION="system_ext"
SYSTEMUI_FILE="priv-app/SystemUI/SystemUI.apk"
SYSTEMUI_SMALI='com/android/systemui/navigationbar/NavigationBarControllerImpl$2.smali'

# onDisplayAddSystemDecorations() ends its "desktop display" branch (hit by
# DeX, Wireless DeX and screen cast adding a non-taskbar external display)
# with a bare "throw v3", where v3 is null — an unconditional crash.
# Everywhere else that reaches the same state just returns, so do that here
# too instead of throwing. Builds whose SystemUI.apk isn't at this path, or
# no longer has this exact crash, are skipped rather than failing the build.
if ! DECODE_APK "$SYSTEMUI_PARTITION" "$SYSTEMUI_FILE"; then
    LOG "- SystemUI.apk not found at /$SYSTEMUI_PARTITION/$SYSTEMUI_FILE, skipping."
    return 0
fi

if ! grep -q '^\s*throw v3\s*$' \
        "$APKTOOL_DIR/$SYSTEMUI_PARTITION/${SYSTEMUI_FILE//system\//}/smali_classes2/$SYSTEMUI_SMALI" \
        2>/dev/null; then
    LOG "- SystemUI navbar crash pattern not present, skipping."
    return 0
fi

SMALI_PATCH "$SYSTEMUI_PARTITION" "$SYSTEMUI_FILE" \
    "smali_classes2/$SYSTEMUI_SMALI" \
    "replace" \
    "onDisplayAddSystemDecorations(I)V" \
    "throw v3" \
    "return-void"
