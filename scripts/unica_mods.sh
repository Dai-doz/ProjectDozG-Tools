#!/bin/bash

UNICA_MODS_ROOT="${UNICA_MODS_ROOT:-$QT_DIR/ProjectDozG/Mods/unica}"

UNICA_AVAILABLE_MODS() {
    # minsos_ai_watermark_rro builds RROs from the APKs present in WORK_DIR, so it
    # must run after mods that add or replace those APKs (e.g. paradigm, wallpaper).
    find "$UNICA_MODS_ROOT" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' |
        awk '{ rank = ($0 == "minsos_ai_watermark_rro") ? 1 : 0; print rank "\t" $0 }' |
        LC_ALL=C sort -k1,1n -k2,2 |
        cut -f2-
}

_UNICA_FEATURE_BOOL() {
    case "$(printf '%s' "$1" | tr '[:lower:]' '[:upper:]')" in
        TRUE|1|YES|ON) echo true ;;
        *) echo false ;;
    esac
}

_UNICA_FEATURE_VALUE() {
    GET_FLOATING_FEATURE_CONFIG "$1" 2>/dev/null | tr -d '\r' | head -n 1
}

APPLY_UNICA_MOD() {
    local MOD="$1" MODPATH="$UNICA_MODS_ROOT/$1"

    if [ ! -d "$MODPATH" ]; then
        echo -e "! UN1CA mod not found: $MOD"
        return 1
    fi
    if [ ! -f "$MODPATH/module.prop" ]; then
        echo -e "! UN1CA mod has no module.prop: $MOD"
        return 1
    fi
    if [ -f "$MODPATH/disable" ]; then
        echo "- UN1CA mod disabled: $MOD"
        return 0
    fi

    SHOW_MODULE_PROP Mods "unica/$MOD"

    (
        set -e
        export MODPATH
        export INDENT_LEVEL=0
        LOG_STEP_IN

        local SKIP_STATIC="false"
        if grep -q '^SKIPUNZIP=1$' "$MODPATH/customize.sh" 2>/dev/null; then
            SKIP_STATIC="true"
        fi

        if [ "$SKIP_STATIC" != "true" ]; then
            local PARTITION LABEL
            for PARTITION in odm product system system_ext vendor; do
                [ -d "$MODPATH/$PARTITION" ] || continue
                LABEL="u:object_r:system_file:s0"
                [ "$PARTITION" = "vendor" ] || [ "$PARTITION" = "odm" ] && LABEL="u:object_r:vendor_file:s0"
                ADD_TO_WORK_DIR "$MODPATH" "$PARTITION" "." 0 0 755 "$LABEL" || exit 1
            done
        fi

        READ_AND_APPLY_PROPS "$MODPATH" || exit 1

        if [ -f "$MODPATH/customize.sh" ]; then
            source "$MODPATH/customize.sh" || exit 1
        fi

        if [ -d "$MODPATH/smali" ]; then
            local TARGET
            while IFS= read -r TARGET; do
                APPLY_SMALI_PATCHES "$MODPATH/smali" "$TARGET" || exit 1
            done < <(find "$MODPATH/smali" -type d \( -name "*.apk" -o -name "*.jar" \) |
                sed "s|$MODPATH/smali/||" | LC_ALL=C sort)
        fi

        LOG_STEP_OUT
    )
}

APPLY_UNICA_MODS() {
    if [ "$#" -lt 1 ]; then
        echo -e "Usage: ${FUNCNAME[0]} <EXTRACTED_FIRM_DIR> [mod ...]"
        return 1
    fi

    local FIRM_DIR="$1"
    shift

    if [ ! -d "$FIRM_DIR" ]; then
        echo -e "! Firmware directory not found: $FIRM_DIR"
        return 1
    fi

    local REQUESTED="$*"
    [ -n "$REQUESTED" ] || REQUESTED="${UNICA_MODS:-}"

    local -a MODS=()
    if [ -n "$REQUESTED" ]; then
        read -r -a MODS <<< "${REQUESTED//,/ }"
    fi

    local -a SELECTED=()
    local MOD
    for MOD in "${MODS[@]}"; do
        case "$MOD" in
            all|ALL)
                mapfile -t SELECTED < <(UNICA_AVAILABLE_MODS)
                break
                ;;
            none|NONE)
                SELECTED=()
                break
                ;;
            *)
                SELECTED+=("$MOD")
                ;;
        esac
    done

    if [ "$(_UNICA_FEATURE_BOOL "${ENABLE_OTA:-false}")" = "true" ]; then
        local HAS_FOTA=false
        for MOD in "${SELECTED[@]}"; do
            [ "$MOD" = "fotaagent" ] && HAS_FOTA=true
        done
        $HAS_FOTA || SELECTED+=("fotaagent")
    fi

    # choidujour and updater add alternative update apps that patch the same
    # SecSettings resources and update entry. Keep updater, which ProjectDozG
    # Settings expects, when both were requested (including UNICA_MODS=all).
    local HAS_UPDATER=false
    for MOD in "${SELECTED[@]}"; do
        [ "$MOD" = "updater" ] && HAS_UPDATER=true
    done
    if $HAS_UPDATER; then
        local -a FILTERED=()
        for MOD in "${SELECTED[@]}"; do
            if [ "$MOD" = "choidujour" ]; then
                echo "- Skipping choidujour: superseded by updater."
            else
                FILTERED+=("$MOD")
            fi
        done
        SELECTED=("${FILTERED[@]}")
    fi

    # Always apply the DeX/Wireless DeX/cast SystemUI crash fix. It's a
    # correctness fix for a real crash, not an optional feature, so it
    # shouldn't need to be requested via UNICA_MODS (same reasoning as
    # fotaagent above, just not tied to a feature flag).
    local HAS_DEX_FIX=false
    for MOD in "${SELECTED[@]}"; do
        [ "$MOD" = "fix_dex_navbar_crash" ] && HAS_DEX_FIX=true
    done
    $HAS_DEX_FIX || SELECTED+=("fix_dex_navbar_crash")

    if [ "${#SELECTED[@]}" -eq 0 ]; then
        echo "- No UN1CA mods requested."
        return 0
    fi

    local MOD_WORK="${WORK_DIR:-$QT_DIR/WORK}/unica_mods"

    (
        source "$QT_DIR/ProjectDozG/Mods/unica_mods/compat.sh"

        export SRC_DIR="$QT_DIR"
        export WORK_DIR="$FIRM_DIR"
        export APKTOOL_DIR="$MOD_WORK/apktool"
        export UNICA_DECODED_LIST="$MOD_WORK/decoded.list"
        export UNICA_BUILD_DIR="$MOD_WORK/out"
        export UNICA_FW_DIR="$MOD_WORK/framework"
        export UNICA_FW_TAG="ONEUI"
        export FW_DIR="$MOD_WORK/fw"
        export OUT_DIR="${OUT_DIR:-$QT_DIR/OUT}"

        rm -rf "$MOD_WORK"
        mkdir -p "$APKTOOL_DIR" "$UNICA_BUILD_DIR" "$UNICA_FW_DIR" "$FW_DIR"
        : > "$UNICA_DECODED_LIST"

        local SDK
        SDK="$(GET_PROP "system" "ro.build.version.sdk")"
        [ -n "$SDK" ] || SDK="$(GET_PROP "system" "ro.system.build.version.sdk")"
        [ -n "$SDK" ] || SDK="36"

        export SOURCE_PLATFORM_SDK_VERSION="${SOURCE_PLATFORM_SDK_VERSION:-$SDK}"
        export TARGET_PLATFORM_SDK_VERSION="${TARGET_PLATFORM_SDK_VERSION:-$SDK}"

        export TARGET_CODENAME="${TARGET_CODENAME:-$(GET_PROP "system" "ro.product.device")}"
        [ -n "$TARGET_CODENAME" ] || TARGET_CODENAME="$(GET_PROP "system" "ro.product.vendor.device")"
        [ -n "$TARGET_CODENAME" ] || TARGET_CODENAME="$(GET_PROP "system" "ro.product.system.device")"

        export TARGET_PLATFORM="${TARGET_PLATFORM:-$(GET_PROP "system" "ro.board.platform")}"
        [ -n "$TARGET_PLATFORM" ] || TARGET_PLATFORM="$(GET_PROP "system" "ro.hardware")"

        export TARGET_PRODUCT_SHIPPING_API_LEVEL="${TARGET_PRODUCT_SHIPPING_API_LEVEL:-$(GET_PROP "system" "ro.product.first_api_level")}"
        [ -n "$TARGET_PRODUCT_SHIPPING_API_LEVEL" ] || TARGET_PRODUCT_SHIPPING_API_LEVEL="$SDK"
        export SOURCE_PRODUCT_SHIPPING_API_LEVEL="${SOURCE_PRODUCT_SHIPPING_API_LEVEL:-$TARGET_PRODUCT_SHIPPING_API_LEVEL}"

        if [ -d "$FIRM_DIR/system_ext" ] && [ ! -L "$FIRM_DIR/system_ext" ]; then
            export TARGET_OS_BUILD_SYSTEM_EXT_PARTITION="true"
        else
            export TARGET_OS_BUILD_SYSTEM_EXT_PARTITION="false"
        fi
        if [ -z "$TARGET_OS_SINGLE_SYSTEM_IMAGE" ]; then
            case "$(printf '%s' "$TARGET_PLATFORM" | tr '[:upper:]' '[:lower:]')" in
                *exynos*|essi*) TARGET_OS_SINGLE_SYSTEM_IMAGE="essi" ;;
                *) TARGET_OS_SINGLE_SYSTEM_IMAGE="qssi" ;;
            esac
        fi
        export TARGET_OS_SINGLE_SYSTEM_IMAGE

        export TARGET_AUDIO_SUPPORT_ACH_RINGTONE="${TARGET_AUDIO_SUPPORT_ACH_RINGTONE:-$(_UNICA_FEATURE_BOOL "$(_UNICA_FEATURE_VALUE SEC_FLOATING_FEATURE_AUDIO_SUPPORT_ACH_RINGTONE)")}"
        if [ "$TARGET_AUDIO_SUPPORT_ACH_RINGTONE" = "false" ]; then
            [ -n "$(find "$FIRM_DIR/system/system/media/audio/ringtones" -type f -name 'ACH_*' -print -quit 2>/dev/null)" ] &&
                TARGET_AUDIO_SUPPORT_ACH_RINGTONE="true"
        fi
        export TARGET_LCD_SUPPORT_MDNIE_HW="${TARGET_LCD_SUPPORT_MDNIE_HW:-$(_UNICA_FEATURE_BOOL "$(_UNICA_FEATURE_VALUE SEC_FLOATING_FEATURE_LCD_SUPPORT_MDNIE_HW)")}"
        export TARGET_COMMON_SUPPORT_DYN_RESOLUTION_CONTROL="${TARGET_COMMON_SUPPORT_DYN_RESOLUTION_CONTROL:-$(_UNICA_FEATURE_BOOL "$(_UNICA_FEATURE_VALUE SEC_FLOATING_FEATURE_COMMON_SUPPORT_DYN_RESOLUTION_CONTROL)")}"
        export TARGET_SECURITY_CONFIG_ESE_CHIP_VENDOR="${TARGET_SECURITY_CONFIG_ESE_CHIP_VENDOR:-$(_UNICA_FEATURE_VALUE SEC_FLOATING_FEATURE_SECURITY_CONFIG_ESE_CHIP_VENDOR)}"
        export TARGET_SECURITY_CONFIG_ESE_COS_NAME="${TARGET_SECURITY_CONFIG_ESE_COS_NAME:-$(_UNICA_FEATURE_VALUE SEC_FLOATING_FEATURE_SECURITY_CONFIG_ESE_COS_NAME)}"
        [ -n "$TARGET_SECURITY_CONFIG_ESE_CHIP_VENDOR" ] || TARGET_SECURITY_CONFIG_ESE_CHIP_VENDOR="none"
        [ -n "$TARGET_SECURITY_CONFIG_ESE_COS_NAME" ] || TARGET_SECURITY_CONFIG_ESE_COS_NAME="none"

        export BETA="${BETA:-false}"
        export DEBUG="${DEBUG:-false}"
        export ROM_IS_OFFICIAL="$(_UNICA_FEATURE_BOOL "${ROM_IS_OFFICIAL:-false}")"
        # ProjectDozG/configs/version.sh only fills in ROM_VERSION when it
        # isn't already exported, so a caller-provided ROM_VERSION still wins.
        source "${QT_DIR}/ProjectDozG/configs/version.sh"
        export ROM_VERSION="${ROM_VERSION:-ProjectDozG}"
        # Shown on the About phone page; set unconditionally so it doesn't
        # depend on which (if any) OTA-app mod was picked.
        SET_PROP "system" "ro.projectdozg.version" "$ROM_VERSION"

        local TARGET_MODEL="${TARGET_DEVICE:-$TARGET_CODENAME}"
        [ -n "$TARGET_MODEL" ] || TARGET_MODEL="$(GET_PROP "product" "ro.product.model")"
        [ -n "$TARGET_MODEL" ] || TARGET_MODEL="UNKNOWN"
        local TARGET_CSC="${TARGET_DEVICE_CSC_OR_DOWNLOAD_LINK:-}"
        if ! [[ "$TARGET_CSC" =~ ^[A-Za-z0-9]{3}$ ]]; then
            TARGET_CSC="$(GET_PROP "system" "ro.csc.sales_code")"
        fi
        [ -n "$TARGET_CSC" ] || TARGET_CSC="$(GET_PROP "product" "ro.csc.sales_code")"
        [ -n "$TARGET_CSC" ] || TARGET_CSC="BUILD"

        export TARGET_FIRMWARE="$TARGET_MODEL/$TARGET_CSC"
        export TARGET_FIRMWARE_PATH="${TARGET_MODEL}_${TARGET_CSC}"
        export SOURCE_FIRMWARE="${SOURCE_FIRMWARE:-$TARGET_FIRMWARE}"
        ln -sfn "$FIRM_DIR" "$FW_DIR/$TARGET_FIRMWARE_PATH"

        if [ ! -f "$FIRM_DIR/system/system/framework/framework-res.apk" ]; then
            LOGE "framework-res.apk not found in $FIRM_DIR/system/system/framework"
            exit 1
        fi
        _RUN_APKTOOL_QT if -p "$UNICA_FW_DIR" -t "$UNICA_FW_TAG" \
            "$FIRM_DIR/system/system/framework/framework-res.apk" > /dev/null || {
            LOGE "Failed to install framework-res.apk in apktool"
            exit 1
        }

        echo " "
        echo "- Applying UN1CA mods: ${SELECTED[*]}"
        for MOD in "${SELECTED[@]}"; do
            APPLY_UNICA_MOD "$MOD" || exit 1
        done

        UNICA_REBUILD_ARTIFACTS || exit 1
    )
}
