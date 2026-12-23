#!/bin/bash

# Verify that a device's stock config is present in the in-repo platform/ tree.
# The build uses these files directly instead of downloading them from an
# external repository.
GET_DEVICE_CODENAME() {
    case "${1:-}" in
        SM-A127F|a12s) printf 'a12s\n' ;;
        SM-A225F|a22) printf 'a22\n' ;;
        SM-N960F|crownlte) printf 'crownlte\n' ;;
        ''|None) printf 'None\n' ;;
        *) printf '%s\n' "$1" ;;
    esac
}

GET_DEVICE_MODEL() {
    case "${1:-}" in
        SM-A127F|a12s) printf 'SM-A127F\n' ;;
        SM-A225F|a22) printf 'SM-A225F\n' ;;
        SM-N960F|crownlte) printf 'SM-N960F\n' ;;
        ''|None) printf 'None\n' ;;
        *) printf '%s\n' "$1" ;;
    esac
}

VERIFY_DEVICE_CONFIG() {
    local DEVICE="${1:-}"
    local DEVICES_ROOT="${2:-${DEVICES_DIR:-$(pwd)/platform}}"

    if [ -z "$DEVICE" ] || [ "$DEVICE" = "None" ]; then
        echo "ℹ️ STOCK_DEVICE is set to None."
        return 0
    fi

    local DEVICE_CODENAME="$(GET_DEVICE_CODENAME "$DEVICE")"
    local DEVICE_DIR="$DEVICES_ROOT/$DEVICE_CODENAME"

    if [ ! -d "$DEVICE_DIR" ]; then
        echo "❌ Unsupported device '$DEVICE' (profile '$DEVICE_CODENAME'): no local config directory at $DEVICE_DIR" >&2
        return 1
    fi

    local MISSING=0
    local ITEM
    for ITEM in config floating_feature.xml Stock; do
        if [ ! -e "$DEVICE_DIR/$ITEM" ]; then
            echo "❌ Missing $DEVICE_DIR/$ITEM" >&2
            MISSING=1
        fi
    done

    if [ "$MISSING" -ne 0 ]; then
        echo "Add the missing files to platform/$DEVICE_CODENAME before building." >&2
        return 1
    fi

    echo "✅ Device supported: $DEVICE_CODENAME (local config: $DEVICE_DIR)"
}
