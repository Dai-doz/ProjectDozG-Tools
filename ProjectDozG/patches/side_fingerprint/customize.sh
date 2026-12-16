#!/bin/bash

source "$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)/scripts/lib/common.sh"

IS_SIDE_FP_SUPPORTED() {
    local EXTRACTED_FIRM_DIR="$1"
    local SDK_FULL

    SDK_FULL="$(GET_PROP "$EXTRACTED_FIRM_DIR" "system" "ro.build.version.sdk_full")"
    if [ "$SDK_FULL" != "37.0" ]; then
        echo "- Side fingerprint mapping only targets SDK 37.0 (found: '${SDK_FULL:-unset}'). Skipping."
        return 1
    fi

    case "${STOCK_DEVICE:-}" in
        SM-A055F|SM-A065F|SM-A127F|SM-A225F)
            return 0
            ;;
        *)
            echo "- Side fingerprint mapping is not enabled for stock device '${STOCK_DEVICE:-unset}'. Skipping."
            return 1
            ;;
    esac
}

PATCH_SIDE_FINGERPRINT() {
    echo " "

    if [ "$#" -ne 1 ]; then
        echo -e "Usage: ${FUNCNAME[0]} <EXTRACTED_FIRM_DIR>"
        return 1
    fi
    SHOW_MODULE_PROP patches side_fingerprint

    local EXTRACTED_FIRM_DIR="$1"
    IS_SIDE_FP_SUPPORTED "$EXTRACTED_FIRM_DIR" || return 0

    local FRAMEWORK_DIR="$EXTRACTED_FIRM_DIR/system/system/framework"
    local FRAMEWORK_RES="$FRAMEWORK_DIR/framework-res.apk"
    local FRAMEWORK_JAR="$FRAMEWORK_DIR/framework.jar"
    local SERVICES_JAR="$FRAMEWORK_DIR/services.jar"
    local SYSTEMUI_APK="$EXTRACTED_FIRM_DIR/system_ext/priv-app/SystemUI/SystemUI.apk"
    local SYSTEM_EXT_DIR="$(GET_SYSTEM_EXT_DIR "$EXTRACTED_FIRM_DIR")"
    local PATCH_DIR="${QT_DIR}/ProjectDozG/patches/side_fingerprint"
    local WORK_TMP="${WORK_DIR:-${QT_DIR}/WORK}/side_fingerprint"
    local DECODE_DIR="$WORK_TMP/decoded"
    local REBUILD_DIR="$WORK_TMP/rebuilt"

    if [ ! -f "$SYSTEMUI_APK" ] && [ -n "$SYSTEM_EXT_DIR" ] && \
        [ -f "$SYSTEM_EXT_DIR/priv-app/SystemUI/SystemUI.apk" ]; then
        SYSTEMUI_APK="$SYSTEM_EXT_DIR/priv-app/SystemUI/SystemUI.apk"
    fi
    if [ ! -f "$SYSTEMUI_APK" ]; then
        for SYSTEMUI_APK in \
            "$EXTRACTED_FIRM_DIR/system/system_ext/priv-app/SystemUI/SystemUI.apk" \
            "$EXTRACTED_FIRM_DIR/system/system/system_ext/priv-app/SystemUI/SystemUI.apk" \
            "$EXTRACTED_FIRM_DIR/system/priv-app/SystemUI/SystemUI.apk" \
            "$EXTRACTED_FIRM_DIR/system/system/priv-app/SystemUI/SystemUI.apk"; do
            [ -f "$SYSTEMUI_APK" ] && break
        done
    fi
    if [ ! -f "$SYSTEMUI_APK" ]; then
        local FOUND_SYSTEMUI
        FOUND_SYSTEMUI="$(find "$EXTRACTED_FIRM_DIR" -type f \
            -path '*/system_ext/priv-app/SystemUI/SystemUI.apk' -print -quit)"
        [ -n "$FOUND_SYSTEMUI" ] && SYSTEMUI_APK="$FOUND_SYSTEMUI"
    fi

    local ARTIFACT
    for ARTIFACT in "$FRAMEWORK_RES" "$FRAMEWORK_JAR" "$SERVICES_JAR" "$SYSTEMUI_APK"; do
        if [ ! -f "$ARTIFACT" ]; then
            echo "! Side fingerprint artifact not found: $ARTIFACT"
            return 1
        fi
    done

    local APKTOOL_FW_DIR="$WORK_TMP/framework"
    rm -rf "$WORK_TMP"
    mkdir -p "$DECODE_DIR" "$REBUILD_DIR" "$APKTOOL_FW_DIR"
    # Without an installed 1.apk, apktool extracts its built-in framework into
    # --frame-path. That mismatches stock resources and makes aapt2 reject
    # private framework references when SystemUI is rebuilt.
    java -jar "$APKTOOL" if -p "$APKTOOL_FW_DIR" "$FRAMEWORK_RES" >/dev/null || {
        echo "! Failed to install stock framework for side fingerprint mapping."
        return 1
    }
    DECOMPILE "$APKTOOL" "$APKTOOL_FW_DIR" "$FRAMEWORK_JAR" "$DECODE_DIR" || return 1
    DECOMPILE "$APKTOOL" "$APKTOOL_FW_DIR" "$SERVICES_JAR" "$DECODE_DIR" || return 1
    DECOMPILE "$APKTOOL" "$APKTOOL_FW_DIR" "$SYSTEMUI_APK" "$DECODE_DIR" || return 1

    PYTHONPATH="${QT_DIR}/ProjectDozG/Mods/unica_mods${PYTHONPATH:+:$PYTHONPATH}" \
        python3 "$PATCH_DIR/patch_framework.py" "$DECODE_DIR/framework" || return 1
    PYTHONPATH="${QT_DIR}/ProjectDozG/Mods/unica_mods${PYTHONPATH:+:$PYTHONPATH}" \
        python3 "$PATCH_DIR/patch_services.py" "$DECODE_DIR/services" || return 1
    PYTHONPATH="${QT_DIR}/ProjectDozG/Mods/unica_mods${PYTHONPATH:+:$PYTHONPATH}" \
        python3 "$PATCH_DIR/patch_systemui.py" "$DECODE_DIR/SystemUI" || return 1

    local DECODED
    for DECODED in framework services SystemUI; do
        if ! RECOMPILE "$APKTOOL" "$APKTOOL_FW_DIR" "$DECODE_DIR/$DECODED" "$REBUILD_DIR"; then
            echo "! Failed to rebuild $DECODED with side fingerprint mapping."
            return 1
        fi
    done

    local OUTPUT
    for OUTPUT in \
        "$REBUILD_DIR/framework.jar" \
        "$REBUILD_DIR/services.jar" \
        "$REBUILD_DIR/SystemUI.apk"; do
        if [ ! -f "$OUTPUT" ]; then
            echo "! Rebuilt side fingerprint artifact was not produced: $OUTPUT"
            return 1
        fi
    done

    mv -f "$REBUILD_DIR/framework.jar" "$FRAMEWORK_JAR" || return 1
    mv -f "$REBUILD_DIR/services.jar" "$SERVICES_JAR" || return 1
    mv -f "$REBUILD_DIR/SystemUI.apk" "$SYSTEMUI_APK" || return 1
    rm -rf "$WORK_TMP"
    echo "- Side fingerprint support applied to framework, services, and SystemUI; display FOD is disabled."
}

if [ "${BASH_SOURCE[0]}" = "$0" ]; then
    if [ "$#" -eq 0 ]; then
        echo "Usage: $0 <FUNCTION> [ARGS...]"
        echo "Functions: IS_SIDE_FP_SUPPORTED PATCH_SIDE_FINGERPRINT"
        exit 1
    fi
    "$@"
fi
