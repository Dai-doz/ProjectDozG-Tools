#!/bin/bash

source "$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)/scripts/lib/common.sh"
source "$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)/scripts/device_utils.sh"

# Set ENABLE_FULL_AOD=False to skip.
APPLY_FULL_AOD() {
    if [ "$#" -ne 1 ]; then
        echo -e "Usage: ${FUNCNAME[0]} <EXTRACTED_FIRM_DIR>"
        return 1
    fi

    case "${ENABLE_FULL_AOD:-True}" in
        [Ff]alse|FALSE|0) echo "- Full screen AOD disabled."; return 0 ;;
    esac

    SHOW_MODULE_PROP Mods full_aod

    local FIRM="$1"
    local FF="$FIRM/system/system/etc/floating_feature.xml"
    [ -f "$FF" ] || FF="$FIRM/vendor/etc/floating_feature.xml"
    if [ ! -f "$FF" ]; then
        echo "- Error: floating_feature.xml not found!"
        return 1
    fi

    local CODENAME STOCK_FF
    CODENAME="$(GET_DEVICE_CODENAME "$STOCK_DEVICE")"
    STOCK_FF="${DEVICES_DIR}/${CODENAME}/floating_feature.xml"

    # Devices without stock AOD (for example LCD models) are left alone.
    local KEY="SEC_FLOATING_FEATURE_FRAMEWORK_CONFIG_AOD_ITEM"
    if [ ! -f "$STOCK_FF" ] || ! grep -q "<${KEY}>" "$STOCK_FF"; then
        echo "- Stock device has no AOD, skipping."
        return 0
    fi

    UPDATE_FLOATING_FEATURE "$FF" "SEC_FLOATING_FEATURE_LCD_CONFIG_AOD_FULLSCREEN" "1"

    # Leave the AOD item line untouched on Android 14 and older.
    local SDK
    SDK="$(GET_PROP "$FIRM" "system" "ro.build.version.sdk")"
    if [ "${SDK:-0}" -lt 35 ]; then
        return 0
    fi

    # Keep the base AOD version, add clock transition and the stock sensor flag.
    local ITEMS
    ITEMS="$(GET_FF_VALUE "$KEY" "$FF")"
    [ -n "$ITEMS" ] || ITEMS="$(GET_FF_VALUE "$KEY" "$STOCK_FF")"
    case ",$ITEMS," in *,clocktransition,*) ;; *) ITEMS="$ITEMS,clocktransition" ;; esac
    if grep "<${KEY}>" "$STOCK_FF" | grep -q cameralightsensor; then
        case ",$ITEMS," in *,cameralightsensor,*) ;; *) ITEMS="$ITEMS,cameralightsensor" ;; esac
    fi
    UPDATE_FLOATING_FEATURE "$FF" "$KEY" "$ITEMS"
}
