#!/bin/bash

source "$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)/scripts/lib/common.sh"

IS_EUREKA_SUPPORTED() {
    local EXTRACTED_FIRM_DIR="$1"
    local SDK_FULL
    local CHIPSET="${STOCK_DEVICE_CHIPSET:-}"

    SDK_FULL="$(GET_PROP "$EXTRACTED_FIRM_DIR" "system" "ro.build.version.sdk_full")"
    if [ "$SDK_FULL" != "37.0" ]; then
        echo "- Eureka fixes only target SDK 37.0 (found: '${SDK_FULL:-unset}'). Skipping."
        return 1
    fi

    if [ -z "$CHIPSET" ] && [ -n "${STOCK_DEVICE:-}" ]; then
        CHIPSET="$(grep -m1 '^STOCK_DEVICE_CHIPSET=' "${DEVICES_DIR:-${QT_DIR}/platform}/${STOCK_DEVICE}/config" 2>/dev/null | cut -d= -f2 | tr -d '\r')"
    fi
    if [ "$CHIPSET" != "mssi" ]; then
        echo "- Eureka fixes only target MSSI devices (found: '${CHIPSET:-unset}'). Skipping."
        return 1
    fi

    return 0
}

PATCH_EUREKA() {
    echo " "

    if [ "$#" -ne 1 ]; then
        echo -e "Usage: ${FUNCNAME[0]} <EXTRACTED_FIRM_DIR>"
        return 1
    fi
    SHOW_MODULE_PROP patches eureka

    local EXTRACTED_FIRM_DIR="$1"
    IS_EUREKA_SUPPORTED "$EXTRACTED_FIRM_DIR" || return 0

    local LIB64_DIR="$EXTRACTED_FIRM_DIR/system/system/lib64"
    local PATCH_DIR="${QT_DIR}/ProjectDozG/patches/eureka"
    local LIB

    for LIB in libzygote.dylib.so libion.so; do
        if [ ! -f "$LIB64_DIR/$LIB" ]; then
            echo "! Eureka target not found: $LIB64_DIR/$LIB"
            return 1
        fi
    done

    for LIB in libzygote.dylib.so libion.so; do
        cp -f "$PATCH_DIR/system/lib64/$LIB" "$LIB64_DIR/$LIB" || return 1
        echo "- Replaced $LIB"
    done

    echo "- Eureka fixes applied"
}

if [ "${BASH_SOURCE[0]}" = "$0" ]; then
    if [ "$#" -eq 0 ]; then
        echo "Usage: $0 <FUNCTION> [ARGS...]"
        echo "Functions: IS_EUREKA_SUPPORTED PATCH_EUREKA"
        exit 1
    fi
    "$@"
fi
