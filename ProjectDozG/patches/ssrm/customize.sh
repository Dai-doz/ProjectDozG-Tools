#!/bin/bash

source "$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)/scripts/lib/common.sh"

_PATCH_SSRM_WARNING() {
    local EXTRACTED_FIRM_DIR="$1"

    if [ -z "$EXTRACTED_FIRM_DIR" ]; then
        echo "- Firmware directory not set, skipping SSRM warning patch."
        return 0
    fi

    local SDK_FULL
    SDK_FULL="$(GET_PROP "$EXTRACTED_FIRM_DIR" "system" "ro.build.version.sdk_full")"
    case "$SDK_FULL" in
        37|37.*) ;;
        *)
            echo "- SSRM warning patch only targets SDK 37.x (found: '${SDK_FULL:-unset}'). Using legacy SSRM method only."
            return 0
            ;;
    esac

    local SDHMS_APK="${EXTRACTED_FIRM_DIR}/system/system/priv-app/SamsungDeviceHealthManagerService/SamsungDeviceHealthManagerService.apk"
    if [ ! -f "$SDHMS_APK" ]; then
        SDHMS_APK="$(find "${EXTRACTED_FIRM_DIR}/system" -type f -name 'SamsungDeviceHealthManagerService.apk' 2>/dev/null | sed -n '1p')"
    fi

    if [ -z "${SDHMS_APK:-}" ] || [ ! -f "$SDHMS_APK" ]; then
        echo "- SamsungDeviceHealthManagerService.apk not found, skipping SSRM warning patch."
        return 0
    fi

    local FW_DIR="${QT_DIR}/external-bin/java/apktool/framework"
    local TAG="ONEUI"
    local BASE_WORK="${WORK_DIR:-${QT_DIR}/work}"
    local WORK_TMP="${BASE_WORK}/ssrm_sdhms"
    local OUT_APK="${WORK_TMP}/SamsungDeviceHealthManagerService.apk"
    local FRAMEWORK_RES="${EXTRACTED_FIRM_DIR}/system/system/framework/framework-res.apk"

    rm -rf "$WORK_TMP"
    mkdir -p "$WORK_TMP" "$FW_DIR"

    echo "- Patching SSRM warning in: $SDHMS_APK"

    if [ -f "$FRAMEWORK_RES" ]; then
        _RUN_APKTOOL_QT if -p "$FW_DIR" -t "$TAG" "$FRAMEWORK_RES" >/dev/null 2>&1 || true
    fi

    if ! _RUN_APKTOOL_QT d -f -p "$FW_DIR" -t "$TAG" -o "$WORK_TMP/d" "$SDHMS_APK"; then
        echo "- Failed to decode SamsungDeviceHealthManagerService.apk, skipping."
        rm -rf "$WORK_TMP"
        return 0
    fi

    local MATCHES COUNT MATCH METHOD
    MATCHES="$(grep -RFl --include='*.smali' '"SSRM Warning"' "$WORK_TMP/d" 2>/dev/null || true)"
    COUNT="$(printf '%s\n' "$MATCHES" | sed '/^$/d' | wc -l)"

    if [ "$COUNT" -ne 1 ]; then
        echo "- SSRM warning method not found (matches: $COUNT), skipping."
        rm -rf "$WORK_TMP"
        return 0
    fi

    MATCH="$MATCHES"
    METHOD="$(awk '/^\.method/ { method = $NF } /"SSRM Warning"/ { print method; exit }' "$MATCH")"

    if [ -z "$METHOD" ]; then
        echo "- Failed to resolve the SSRM warning method, skipping."
        rm -rf "$WORK_TMP"
        return 0
    fi

    local NULL_BODY='
    .locals 0

    return-void
    '

    REPLACE_SMALI_METHOD "$MATCH" "$METHOD" "$NULL_BODY"

    if ! _RUN_APKTOOL_QT b -p "$FW_DIR" -o "$OUT_APK" "$WORK_TMP/d"; then
        echo "- Failed to rebuild SamsungDeviceHealthManagerService.apk, keeping original."
        rm -rf "$WORK_TMP"
        return 0
    fi

    if ! _SIGN_APK_QT "$OUT_APK"; then
        echo "- Failed to sign SamsungDeviceHealthManagerService.apk, keeping original."
        rm -rf "$WORK_TMP"
        return 0
    fi

    cp -f "$OUT_APK" "$SDHMS_APK"
    rm -rf "$WORK_TMP"
    echo "- SSRM warning method disabled."
}

PATCH_SSRM() {
    echo " "

    if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
        echo -e "Usage: ${FUNCNAME[0]} <EXTRACTED_SSRM_DIRECTORY> [EXTRACTED_FIRM_DIRECTORY]"
        return 1
    fi
    SHOW_MODULE_PROP patches ssrm

    local SSRM_DIR="$1"
    local EXTRACTED_FIRM_DIR="${2:-${FIRM_DIR:-}}"
    local FILE="$SSRM_DIR/smali/com/android/server/ssrm/Feature.smali"
    local FOUND

    echo -e "Patching SSRM."
    echo -e "- Patching: $FILE"

    if [ ! -f "$FILE" ]; then
        echo "- File name not found: $FILE"
        return 1
    fi

    if [ -n "$STOCK_DVFS_FILENAME" ]; then
        if FOUND=$(grep -E 'const-string [vp][0-9]+, "dvfs_policy_[^"]*"' "$FILE" | sed -n '2p'); then
            if [ -n "$FOUND" ]; then
                echo "- Found DVFS policy: $FOUND"

                sed -i -E \
                    '0,/dvfs_policy_[^"]*/!{
                        s|(const-string [vp][0-9]+, ")dvfs_policy_[^"]*(")|\1'"$STOCK_DVFS_FILENAME"'\2|
                    }' \
                    "$FILE"

                echo "- DVFS policy file name replaced to: ${STOCK_DVFS_FILENAME}"
            else
                echo "- DVFS policy file name not found."
            fi
        fi
    else
        echo "- Stock DVFS policy file name not found."
    fi

    if [ -n "$STOCK_SIOP_POLICY_FILENAME" ]; then
        local SIOP_FULL='siop_[^"_]+_[^"]+'
        local SSRM_DEF='ssrm_default'
        local SIOP_DEF='siop_default'

        if FOUND=$(grep -E "const-string [vp][0-9]+, \"${SIOP_FULL}\"" "$FILE"); then
            echo "- Found SIOP policy: $FOUND"

            sed -i -E \
                "s#(const-string [vp][0-9]+, \")${SIOP_FULL}(\")#\1${STOCK_SIOP_POLICY_FILENAME}\2#" \
                "$FILE"

            echo "- SIOP policy file name replaced to: ${STOCK_SIOP_POLICY_FILENAME}"

        elif FOUND=$(grep -E "const-string [vp][0-9]+, \"${SSRM_DEF}\"" "$FILE"); then
            echo "- Found SSRM default policy: $FOUND"

            sed -i -E \
                "s#(const-string [vp][0-9]+, \")${SSRM_DEF}(\")#\1${STOCK_SIOP_POLICY_FILENAME}\2#" \
                "$FILE"

            echo "- SSRM default policy file name replaced to: ${STOCK_SIOP_POLICY_FILENAME}"

        elif FOUND=$(grep -E "const-string [vp][0-9]+, \"${SIOP_DEF}\"" "$FILE"); then
            echo "- Found SIOP default policy: $FOUND"

            sed -i -E \
                "s#(const-string [vp][0-9]+, \")${SIOP_DEF}(\")#\1${STOCK_SIOP_POLICY_FILENAME}\2#" \
                "$FILE"

            echo "- SIOP default policy file name replaced to: ${STOCK_SIOP_POLICY_FILENAME}"

        else
            echo "- SIOP policy file name not found."
        fi
    else
        echo "- Stock SIOP policy file name not found."
    fi

    _PATCH_SSRM_WARNING "$EXTRACTED_FIRM_DIR"
}

if [ "${BASH_SOURCE[0]}" = "$0" ]; then
    if [ "$#" -eq 0 ]; then
        echo "Usage: $0 <FUNCTION> [ARGS...]"
        echo "Functions: PATCH_SSRM"
        exit 1
    fi
    "$@"
fi
