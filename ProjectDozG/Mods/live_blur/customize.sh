#!/bin/bash

source "$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)/scripts/lib/common.sh"

# Uses the blur support already in the base firmware's SurfaceFlinger.
# No binaries are replaced. Set ENABLE_LIVE_BLUR=False to skip.
APPLY_LIVE_BLUR() {
    if [ "$#" -ne 1 ]; then
        echo -e "Usage: ${FUNCNAME[0]} <EXTRACTED_FIRM_DIR>"
        return 1
    fi

    case "${ENABLE_LIVE_BLUR:-True}" in
        [Ff]alse|FALSE|0) echo "- Live blur disabled."; return 0 ;;
    esac

    SHOW_MODULE_PROP Mods live_blur

    local FIRM="$1"
    local FF="$FIRM/system/system/etc/floating_feature.xml"
    [ -f "$FF" ] || FF="$FIRM/vendor/etc/floating_feature.xml"
    if [ ! -f "$FF" ]; then
        echo "- Error: floating_feature.xml not found!"
        return 1
    fi

    UPDATE_FLOATING_FEATURE "$FF" "SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_3D_SURFACE_TRANSITION_FLAG" "TRUE"

    # product is loaded after vendor, so it wins over a stock vendor value.
    local PARTITION
    for PARTITION in system product; do
        BUILD_PROP "$FIRM" "$PARTITION" "ro.surface_flinger.supports_background_blur" "1"
    done
}
