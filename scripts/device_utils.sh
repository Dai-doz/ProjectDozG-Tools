#!/bin/bash

# Verify that a device's stock config is present in the in-repo platform/ tree.
# The build uses these files directly instead of downloading them from an
# external repository.
VERIFY_DEVICE_CONFIG() {
    local DEVICE="${1:-}"
    local DEVICES_ROOT="${2:-${DEVICES_DIR:-$(pwd)/platform}}"

    if [ -z "$DEVICE" ] || [ "$DEVICE" = "None" ]; then
        echo "ℹ️ STOCK_DEVICE is set to None."
        return 0
    fi

    local DEVICE_DIR="$DEVICES_ROOT/$DEVICE"

    if [ ! -d "$DEVICE_DIR" ]; then
        echo "❌ Unsupported device '$DEVICE': no local config directory at $DEVICE_DIR" >&2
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
        echo "Add the missing files to platform/$DEVICE before building." >&2
        return 1
    fi

    echo "✅ Device supported: $DEVICE (local config: $DEVICE_DIR)"
}
