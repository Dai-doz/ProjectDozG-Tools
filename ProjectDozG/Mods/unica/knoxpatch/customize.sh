# Nuke WSM
DELETE_FROM_WORK_DIR "system" "system/etc/public.libraries-wsm.samsung.txt"
DELETE_FROM_WORK_DIR "system" "system/lib/libhal.wsm.samsung.so"
DELETE_FROM_WORK_DIR "system" "system/lib/vendor.samsung.hardware.security.wsm.service-V1-ndk.so"
DELETE_FROM_WORK_DIR "system" "system/lib64/libhal.wsm.samsung.so"
DELETE_FROM_WORK_DIR "system" "system/lib64/vendor.samsung.hardware.security.wsm.service-V1-ndk.so"

# Add KnoxPatchHooks
LOG "- Introducing KnoxPatchHooks in /system/system/framework/framework.jar"
RUN_UNICA_PYTHON "system" "system/framework/framework.jar" "$MODPATH/patch_framework.py" || return 1
SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali/android/app/Instrumentation.smali" "replace" \
    'newApplication(Ljava/lang/Class;Landroid/content/Context;)Landroid/app/Application;' \
    'return-object p0' \
    '    invoke-static {p1}, Lio/mesalabs/unica/KnoxPatchHooks;->init(Landroid/content/Context;)V\n\n    return-object p0' \
    > /dev/null
SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali/android/app/Instrumentation.smali" "replace" \
    'newApplication(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Context;)Landroid/app/Application;' \
    'return-object p0' \
    '    invoke-static {p3}, Lio/mesalabs/unica/KnoxPatchHooks;->init(Landroid/content/Context;)V\n\n    return-object p0' \
    > /dev/null
LOG "- Introducing KnoxPatchHooks in /system/system/framework/knoxsdk.jar"
RUN_UNICA_PYTHON "system" "system/framework/knoxsdk.jar" "$MODPATH/patch_knoxsdk.py" || return 1

# Bypass ICD verification
SMALI_PATCH "system" "system/framework/samsungkeystoreutils.jar" \
    "smali/com/samsung/android/security/keystore/AttestParameterSpec.smali" "return" \
    'isVerifiableIntegrity()Z' 'true'
LOG "- Bypassing ICD verification in /system/system/framework/services.jar"
RUN_UNICA_PYTHON "system" "system/framework/services.jar" "$MODPATH/patch_services.py" || return 1
SMALI_PATCH "system" "system/framework/services.jar" \
    "smali/com/android/server/knox/dar/DarManagerService.smali" "return" \
    'isKnoxKeyInstallable()Z' 'true'

# Disable SAK in DarManagerService
SMALI_PATCH "system" "system/framework/services.jar" \
    "smali/com/android/server/knox/dar/DarManagerService.smali" "return" \
    'checkDeviceIntegrity([Ljava/security/cert/Certificate;)Z' 'true'

# Disable DRK in DarManagerService
SMALI_PATCH "system" "system/framework/services.jar" \
    "smali/com/android/server/knox/dar/DarManagerService.smali" "return" \
    'isDeviceRootKeyInstalled()Z' 'true'

# Disable root checks in StorageManagerService
SMALI_PATCH "system" "system/framework/services.jar" \
    "smali/com/android/server/StorageManagerService.smali" "return" \
    'isRootedDevice()Z' 'false'

# Spoof ROT/IntegrityStatus in Knox Matrix
if [ -f "$WORK_DIR/system/system/priv-app/KmxService/KmxService.apk" ]; then
    LOG "- Downloading latest Knox Matrix app"
    DOWNLOAD_FILE "$(GET_GALAXY_STORE_DOWNLOAD_URL "com.samsung.android.kmxservice")" \
        "$WORK_DIR/system/system/priv-app/KmxService/KmxService.apk"
    DECODE_APK "system" "system/priv-app/KmxService/KmxService.apk"
    KMX_APK="$APKTOOL_DIR/system/priv-app/KmxService/KmxService.apk"
    KMX_COMMON_ROT="$(find "$KMX_APK" -type f \
        -path '*/com/samsung/android/kmxservice/common/util/RootOfTrust.smali' -printf '%P\n' -quit)"
    KMX_FABRIC_ROT="$(find "$KMX_APK" -type f \
        -path '*/com/samsung/android/kmxservice/fabrickeystore/keystore/cert/RootOfTrust.smali' -printf '%P\n' -quit)"
    KMX_TRUSTCHAIN_ROT="$(find "$KMX_APK" -type f \
        -path '*/com/samsung/android/kmxservice/sdk/trustchain/util/RootOfTrust.smali' -printf '%P\n' -quit)"
    KMX_COMMON_STATUS="$(find "$KMX_APK" -type f \
        -path '*/com/samsung/android/kmxservice/common/util/IntegrityStatus.smali' -printf '%P\n' -quit)"
    KMX_FABRIC_STATUS="$(find "$KMX_APK" -type f \
        -path '*/com/samsung/android/kmxservice/fabrickeystore/keystore/cert/IntegrityStatus.smali' -printf '%P\n' -quit)"
    KMX_TRUSTCHAIN_STATUS="$(find "$KMX_APK" -type f \
        -path '*/com/samsung/android/kmxservice/sdk/trustchain/util/IntegrityStatus.smali' -printf '%P\n' -quit)"
    [ "$KMX_COMMON_ROT" ] && [ "$KMX_FABRIC_ROT" ] && [ "$KMX_TRUSTCHAIN_ROT" ] && \
        [ "$KMX_COMMON_STATUS" ] && [ "$KMX_FABRIC_STATUS" ] && [ "$KMX_TRUSTCHAIN_STATUS" ] || \
        ABORT "Knox Matrix integrity classes not found"
    SMALI_PATCH "system" "system/priv-app/KmxService/KmxService.apk" \
        "$KMX_COMMON_ROT" "return" \
        'getVerifiedBootState()I' '0'
    SMALI_PATCH "system" "system/priv-app/KmxService/KmxService.apk" \
        "$KMX_COMMON_ROT" "return" \
        'isDeviceLocked()Z' 'true'
    SMALI_PATCH "system" "system/priv-app/KmxService/KmxService.apk" \
        "$KMX_FABRIC_ROT" "return" \
        'getVerifiedBootState()I' '0'
    SMALI_PATCH "system" "system/priv-app/KmxService/KmxService.apk" \
        "$KMX_FABRIC_ROT" "return" \
        'isDeviceLocked()Z' 'true'
    SMALI_PATCH "system" "system/priv-app/KmxService/KmxService.apk" \
        "$KMX_TRUSTCHAIN_ROT" "return" \
        'getVerifiedBootState()I' '0'
    SMALI_PATCH "system" "system/priv-app/KmxService/KmxService.apk" \
        "$KMX_TRUSTCHAIN_ROT" "return" \
        'isDeviceLocked()Z' 'true'
    SMALI_PATCH "system" "system/priv-app/KmxService/KmxService.apk" \
        "$KMX_COMMON_STATUS" "return" \
        'getStatus()I' '0'
    SMALI_PATCH "system" "system/priv-app/KmxService/KmxService.apk" \
        "$KMX_COMMON_STATUS" "return" \
        'isNormal()Z' 'true'
    SMALI_PATCH "system" "system/priv-app/KmxService/KmxService.apk" \
        "$KMX_FABRIC_STATUS" "return" \
        'isNormal()Z' 'true'
    SMALI_PATCH "system" "system/priv-app/KmxService/KmxService.apk" \
        "$KMX_TRUSTCHAIN_STATUS" "return" \
        'getStatus()I' '0'
    SMALI_PATCH "system" "system/priv-app/KmxService/KmxService.apk" \
        "$KMX_TRUSTCHAIN_STATUS" "return" \
        'isNormal()Z' 'true'
    unset KMX_APK KMX_COMMON_ROT KMX_FABRIC_ROT KMX_TRUSTCHAIN_ROT
    unset KMX_COMMON_STATUS KMX_FABRIC_STATUS KMX_TRUSTCHAIN_STATUS
fi
