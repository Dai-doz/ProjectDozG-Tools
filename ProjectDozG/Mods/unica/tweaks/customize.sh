# Disable app compaction
# Guard the patch as the source firmware might have this already disabled
LOG "- Applying \"Disable app compaction\" to /system/system/framework/services.jar"
RUN_UNICA_PYTHON "system" "system/framework/services.jar" "$MODPATH/patch_services.py" "appcompactor" || true

LOG "- Fixing PM haptics for DC motors in /system/system/framework/services.jar"
RUN_UNICA_PYTHON "system" "system/framework/services.jar" "$MODPATH/patch_services.py" "haptics"

LOG "- Applying SystemUI tweaks"
RUN_UNICA_PYTHON "system_ext" "priv-app/SystemUI/SystemUI.apk" "$MODPATH/patch_systemui.py"

# Disable FM Radio country restrictions
if [ "$(GET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_FMRADIO_CONFIG_AVOID_REGION")" ]; then
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_FMRADIO_CONFIG_AVOID_REGION" --delete
fi

# Show battery regulatory info in Settings
# Requires SEM_BATTERY_PROPERTY_IC_AUTHENTICATION_RESULT support
if [ "$(GET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_BATTERY_SUPPORT_BSOH_SETTINGS")" ]; then
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_BATTERY_SUPPORT_BSOH_SETTINGS" --delete
fi
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_SETTINGS_ENABLE_EU_BATTERY_REGULATORY" "TRUE"
