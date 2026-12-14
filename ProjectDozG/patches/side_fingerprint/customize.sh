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
    local FRAMEWORK_JAR="$FRAMEWORK_DIR/framework.jar"
    local PATCH_DIR="${QT_DIR}/ProjectDozG/patches/side_fingerprint"
    local WORK_TMP="${WORK_DIR:-${QT_DIR}/WORK}/side_fingerprint"

    if [ ! -f "$FRAMEWORK_JAR" ]; then
        echo "! framework.jar not found at $FRAMEWORK_JAR"
        return 1
    fi

    rm -rf "$WORK_TMP"
    mkdir -p "$WORK_TMP"
    DECOMPILE "$APKTOOL" "$FRAMEWORK_DIR" "$FRAMEWORK_JAR" "$WORK_TMP" || return 1

    PYTHONPATH="${QT_DIR}/ProjectDozG/Mods/unica_mods${PYTHONPATH:+:$PYTHONPATH}" \
        python3 "$PATCH_DIR/patch_framework.py" "$WORK_TMP/framework" || return 1

    if ! RECOMPILE "$APKTOOL" "$FRAMEWORK_DIR" "$WORK_TMP/framework" "$WORK_TMP"; then
        echo "! Failed to rebuild framework.jar with side fingerprint mapping."
        return 1
    fi

    if [ ! -f "$WORK_TMP/framework.jar" ]; then
        echo "! Rebuilt framework.jar was not produced."
        return 1
    fi

    mv -f "$WORK_TMP/framework.jar" "$FRAMEWORK_JAR" || return 1
    rm -rf "$WORK_TMP/framework"
    echo "- Side fingerprint sensor mapping applied; display FOD is disabled."
}

if [ "${BASH_SOURCE[0]}" = "$0" ]; then
    if [ "$#" -eq 0 ]; then
        echo "Usage: $0 <FUNCTION> [ARGS...]"
        echo "Functions: IS_SIDE_FP_SUPPORTED PATCH_SIDE_FINGERPRINT"
        exit 1
    fi
    "$@"
fi
