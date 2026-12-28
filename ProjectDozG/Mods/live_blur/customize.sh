#!/bin/bash

source "$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)/scripts/lib/common.sh"

# Optional S series blur binaries. Off unless donor/ENABLE exists.
# Put files under donor/ using the same paths as the firmware, for example
# donor/system/bin/surfaceflinger and donor/system/lib64/libandroid_runtime.so
APPLY_DONOR_BLUR() {
    local ROOT="$1/system"
    local DONOR
    DONOR="${BLUR_DONOR_DIR:-$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/donor}"

    [ -f "$DONOR/ENABLE" ] || return 0
    command -v readelf >/dev/null || { echo "- readelf not found, donor blur skipped."; return 0; }

    local FILES=() FILE REL LIB MISSING=""
    while IFS= read -r FILE; do FILES+=("$FILE"); done \
        < <(cd "$DONOR" && find . -type f ! -name ENABLE ! -name '*.md' | sed 's|^\./||' | sort)
    if [ "${#FILES[@]}" -eq 0 ]; then
        echo "- No donor files, donor blur skipped."
        return 0
    fi

    # Every library a donor file asks for must be in the firmware or the donor.
    for REL in "${FILES[@]}"; do
        for LIB in $(readelf -d "$DONOR/$REL" 2>/dev/null | sed -n 's/.*(NEEDED).*\[\(.*\)\]/\1/p'); do
            case "$LIB" in libc.so|libm.so|libdl.so) continue ;; esac
            local DIR FOUND=""
            for DIR in "$ROOT/system/lib64" "$ROOT/system_ext/lib64" "$1/system_ext/lib64" \
                       "$DONOR/system/lib64" "$DONOR/system_ext/lib64"; do
                if [ -e "$DIR/$LIB" ] || [ -L "$DIR/$LIB" ]; then FOUND=1; break; fi
            done
            [ -n "$FOUND" ] || MISSING="$MISSING $LIB"
        done
    done

    if [ -n "$MISSING" ]; then
        echo "- Donor blur skipped, stock files kept. Missing libraries:"
        printf '    %s\n' $MISSING | sort -u
        return 0
    fi

    for REL in "${FILES[@]}"; do
        mkdir -p "$ROOT/$(dirname "$REL")"
        # cat keeps the mode of the file being replaced.
        cat "$DONOR/$REL" > "$ROOT/$REL" || return 1
        echo "- Donor blur file installed: $REL"
    done
}

# Set ENABLE_LIVE_BLUR=False to skip.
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

    APPLY_DONOR_BLUR "$FIRM"
}
