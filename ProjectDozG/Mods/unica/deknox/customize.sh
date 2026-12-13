# Android 16 (SDK 36) moved Knox, DualDAR, SDP and HDM implementation details
# and several of their framework classes are shared by non-Knox services.
# Deleting the legacy class set leaves dangling references. Keep the platform
# implementation intact and disable only the externally visible services
# through stable feature gates; KnoxPatch handles integrity compatibility
# without changing framework ABIs.
if [ "$SOURCE_PLATFORM_SDK_VERSION" -lt "36" ]; then
    LOG "- deknox: the legacy Knox removal requires Android 16 (SDK 36) or newer"
    return 0
fi

LOG "- Using non-destructive Android 16 Knox compatibility mode"
SET_PROP_IF_DIFF "vendor" "ro.security.fips.ux" "Disabled"

# KnoxGuard is disabled in services.jar below. Leaving its privileged client
# installed makes zygote repeatedly abort while assigning the legacy fixed UID
# 5959 because the Android 17 seapp policy has no matching domain. Remove only
# this now-orphaned client and its registrations.
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.samsung.android.kgclient.xml"
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/signature-permissions-com.samsung.android.kgclient.xml"
DELETE_FROM_WORK_DIR "system" "system/etc/sysconfig/preinstalled-packages-com.samsung.android.kgclient.xml"
DELETE_FROM_WORK_DIR "system" "system/priv-app/KnoxGuard"

# Also omit the KnoxGuard 3.0 vendor initialisation that the Exynos 990
# vendor/kernel cannot provide; the Binder service stays publishable.
LOG "- Disabling KnoxGuard in /system/system/framework/services.jar"
RUN_UNICA_PYTHON "system" "system/framework/services.jar" "$MODPATH/patch_services.py"

SET_FLOATING_FEATURE_CONFIG \
    "SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_BLOCKCHAIN_SERVICE" --delete
DECODE_APK "system" "system/framework/framework.jar"
PRODUCT_PACKAGES_RUNE="$(find "$APKTOOL_DIR/system/framework/framework.jar" \
    -type f -path '*/com/samsung/android/ProductPackagesRune.smali' -printf '%P\n' -quit)"
if [ "$PRODUCT_PACKAGES_RUNE" ]; then
    PRODUCT_PACKAGES_RUNE_FILE="$APKTOOL_DIR/system/framework/framework.jar/$PRODUCT_PACKAGES_RUNE"
    if grep -Fq 'SERVICE_SAMSUNG_BLOCKCHAIN:Z = true' "$PRODUCT_PACKAGES_RUNE_FILE"; then
        SMALI_PATCH "system" "system/framework/framework.jar" \
            "$PRODUCT_PACKAGES_RUNE" "replaceall" \
            "SERVICE_SAMSUNG_BLOCKCHAIN:Z = true" \
            "SERVICE_SAMSUNG_BLOCKCHAIN:Z = false"
    else
        LOG "ProductPackagesRune blockchain service is already disabled; skipping duplicate patch"
    fi
    unset PRODUCT_PACKAGES_RUNE_FILE
fi
unset PRODUCT_PACKAGES_RUNE
return 0
