LOG "- Introducing CscFeatureHooks in /system/system/framework/framework.jar"
RUN_UNICA_PYTHON "system" "system/framework/framework.jar" "$MODPATH/patch_framework.py"

# Enable Power off lock feature
SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali_classes6/com/samsung/android/globalactions/util/SystemPropertiesWrapper.smali" "return" \
    'isBrazilianCountryISO()Z' 'true'

DECODE_APK "system_ext" "priv-app/SystemUI/SystemUI.apk"
LOG "- Applying CSC SystemUI hooks"
RUN_UNICA_PYTHON "system_ext" "priv-app/SystemUI/SystemUI.apk" "$MODPATH/patch_systemui.py"
SYSTEMUI_DEVICE_CONTROLLER="$(find "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk" \
    -path '*/com/android/systemui/bixby2/controller/DeviceController.smali' -printf '%P\n' -quit)"
if [[ -n "$SYSTEMUI_DEVICE_CONTROLLER" ]]; then
    SMALI_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
        "$SYSTEMUI_DEVICE_CONTROLLER" "return" \
        'isSupportPowerOffLock()Z' 'true'
else
    LOG "- SystemUI has no Bixby DeviceController; skipping Power off lock hook"
fi

# SecSettings CSC hooks + Hide Remote management tile in Settings app
DECODE_APK "system" "system/priv-app/SecSettings/SecSettings.apk"
LOG "- Applying CSC SecSettings hooks"
RUN_UNICA_PYTHON "system" "system/priv-app/SecSettings/SecSettings.apk" "$MODPATH/patch_secsettings.py"
REMOTE_SUPPORT_CONTROLLER="$(find "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk" \
    -path '*/com/samsung/android/settings/homepage/TopLevelRemoteSupportPreferenceController.smali' -printf '%P\n' -quit)"
if [[ -n "$REMOTE_SUPPORT_CONTROLLER" ]]; then
    SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
        "$REMOTE_SUPPORT_CONTROLLER" "return" \
        'getAvailabilityStatus()I' '3'
else
    LOG "- Remote management controller is absent; its Settings tile is already hidden"
fi

unset SYSTEMUI_DEVICE_CONTROLLER REMOTE_SUPPORT_CONTROLLER
