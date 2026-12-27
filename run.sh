#!/bin/bash

if [ "$#" -lt 4 ]; then
    echo "Usage: $0 <STOCK_DEVICE> <TARGET_DEVICE> <USE_UI_8_TETHERING_APEX> <OUTPUT_FILESYSTEM> [ENABLE_OTA]"
    exit 1
fi

# Device info
export STOCK_DEVICE="$1"
export TARGET_DEVICE="$2"
export USE_UI_8_TETHERING_APEX="$3"
export OUTPUT_FILESYSTEM="$4"
export ENABLE_OTA="${5:-${ENABLE_OTA:-False}}"
export UNICA_MODS="${UNICA_MODS:-none}"

# Directories
export FIRM_DIR="$(pwd)/FW/$TARGET_DEVICE"
export OUT_DIR="$(pwd)/OUT"
export WORK_DIR="$(pwd)/WORK"
export APKTOOL="$(pwd)/external-bin/java/apktool.jar"
export DEVICES_DIR="$(pwd)/platform"

# Source
source "$(pwd)/scripts/debloat.sh"
source "$(pwd)/scripts/device_utils.sh"
source "$(pwd)/scripts/ProjectDozG.sh"

# Device configs are vendored in platform/ and verified locally.
VERIFY_DEVICE_CONFIG "$STOCK_DEVICE" "$DEVICES_DIR" || exit 1

EXTRACT_FIRMWARE "$FIRM_DIR"
EXTRACT_SUPER_IMG "$FIRM_DIR"
EXTRACT_FIRMWARE_IMG "$FIRM_DIR" "all"

DECODE_CSC "$FIRM_DIR" "$WORK_DIR"
DEBLOAT "$FIRM_DIR"
DEBLOAT_SAMSUNG_BIXBY_APPS "$FIRM_DIR"
DEBLOAT_SAMSUNG_DEX_APPS "$FIRM_DIR"

APPLY_STOCK_CONFIG "$STOCK_DEVICE" "$FIRM_DIR"
PATCH_SELINUX "$FIRM_DIR"
DISABLE_SECURITY "$FIRM_DIR"
ADD_SAMSUNG_FLAGSHIP_APPS "$FIRM_DIR"
APPLY_CUSTOM_FEATURES "$FIRM_DIR"
INSTALL_FRAMEWORK "$APKTOOL" "$FIRM_DIR/system/system/framework/framework-res.apk"
PATCH_SIDE_FINGERPRINT "$FIRM_DIR"

DECOMPILE "$APKTOOL" "$FIRM_DIR/system/system/framework" "$FIRM_DIR/system/system/framework/ssrm.jar" "$WORK_DIR"
DECOMPILE "$APKTOOL" "$FIRM_DIR/system/system/framework" "$FIRM_DIR/system/system/framework/services.jar" "$WORK_DIR"

PATCH_SSRM "$WORK_DIR/ssrm" "$FIRM_DIR"
PATCH_FLAG_SECURE "$FIRM_DIR" "$WORK_DIR/services"
PATCH_SECURE_FOLDER "$FIRM_DIR" "$WORK_DIR/services"
DISABLE_SIGNATURE_VERIFICATION "$FIRM_DIR" "$WORK_DIR/services"

RECOMPILE "$APKTOOL" "$FIRM_DIR/system/system/framework" "$WORK_DIR/ssrm" "$WORK_DIR"
RECOMPILE "$APKTOOL" "$FIRM_DIR/system/system/framework" "$WORK_DIR/services" "$WORK_DIR"
mv -f "$WORK_DIR"/*.jar "$FIRM_DIR/system/system/framework/"

PATCH_BT_LIB "$FIRM_DIR" "$WORK_DIR"

B_ID="$(grep -m1 '^ro.system.build.id=' "$FIRM_DIR/system/system/build.prop" | cut -d= -f2 | tr -d '\r')"
B_V="$(grep -m1 '^ro.system.build.version.incremental=' "$FIRM_DIR/system/system/build.prop" | cut -d= -f2 | tr -d '\r')"
BUILD_PROP "$FIRM_DIR" "system" "ro.build.display.id" "ProjectDozG Tool+ Paradigm                                                  ${B_ID} ${B_V}"
BUILD_PROP "$FIRM_DIR" "product" "ro.build.display.id" "ProjectDozG Tool+ Paradigm                                                  ${B_ID} ${B_V}"

APPLY_UNICA_MODS "$FIRM_DIR" || exit 1

OTA_DEVICE="$(GET_PROP "$FIRM_DIR" "system" "ro.product.device" || true)"
[ -n "$OTA_DEVICE" ] || OTA_DEVICE="$(GET_PROP "$FIRM_DIR" "system" "ro.product.vendor.device" || true)"
[ -n "$OTA_DEVICE" ] || OTA_DEVICE="$(GET_PROP "$FIRM_DIR" "system" "ro.product.system.device" || true)"
[ -n "$OTA_DEVICE" ] || OTA_DEVICE="$(GET_PROP "$FIRM_DIR" "product" "ro.product.device" || true)"
[ -n "$OTA_DEVICE" ] || OTA_DEVICE="$STOCK_DEVICE"

BUILD_PROP "$FIRM_DIR" "system" "ro.unica.version" "Action-tools"
BUILD_PROP "$FIRM_DIR" "system" "ro.unica.codename" "Paradigm"
BUILD_PROP "$FIRM_DIR" "system" "ro.unica.device" "$OTA_DEVICE"
BUILD_PROP "$FIRM_DIR" "system" "ro.product.device" "m3q"
BUILD_PROP "$FIRM_DIR" "system" "persist.bluetooth.a2dp_offload.disabled" "true"
BUILD_PROP "$FIRM_DIR" "system" "persist.sys.unica.vulkan" "false"
BUILD_PROP "$FIRM_DIR" "system" "persist.sys.unica.bootsound" "true"

BUILD_IMG "$FIRM_DIR" "system" "$OUTPUT_FILESYSTEM" "$OUT_DIR"
BUILD_IMG "$FIRM_DIR" "product" "$OUTPUT_FILESYSTEM" "$OUT_DIR"
BUILD_IMG "$FIRM_DIR" "system_ext" "$OUTPUT_FILESYSTEM" "$OUT_DIR"
