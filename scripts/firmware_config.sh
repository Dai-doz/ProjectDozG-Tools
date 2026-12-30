#!/bin/bash

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/lib/common.sh"

INSTALL_FRAMEWORK() {
    echo " "

    if [ "$#" -ne 2 ]; then
        echo -e "Usage: ${FUNCNAME[0]} <APKTOOL_JAR_DIR> <framework-res.apk>"
        return 1
    fi

	local APKTOOL="$1"
    local framework_apk="$2"

	echo -e "Installing: $framework_apk"

	if [ ! -f "$framework_apk" ]; then
        echo -e "- File not found: $framework_apk"
        return 0
    fi

    java -jar "$APKTOOL" install-framework -q "$framework_apk"
}

APPLY_STOCK_CONFIG() {
    echo " "
    if [ "$#" -ne 2 ]; then
        echo -e "Usage: ${FUNCNAME[0]} <STOCK_DEVICE> <EXTRACTED_FIRM_DIR>"
        return 1
    fi

    local STOCK_DEVICE="$1"
    local EXTRACTED_FIRM_DIR="$2"

    local DEVICE_CODENAME="$(GET_DEVICE_CODENAME "$STOCK_DEVICE")"
    local DEVICE_MODEL="$(GET_DEVICE_MODEL "$STOCK_DEVICE")"

	echo -e "Applying $DEVICE_CODENAME device config."

	local SDK="$(GET_PROP "$EXTRACTED_FIRM_DIR" "system" "ro.build.version.sdk_full")"

	if [[ -z "$SDK" ]]; then
        local SDK="$(GET_PROP "$EXTRACTED_FIRM_DIR" "system" ro.build.version.sdk)"
    fi

	if [ -f "${EXTRACTED_FIRM_DIR}/system/system/etc/floating_feature.xml" ]; then
        local TARGET_ROM_FLOATING_FEATURE="${EXTRACTED_FIRM_DIR}/system/system/etc/floating_feature.xml"
    elif [ -f "${EXTRACTED_FIRM_DIR}/vendor/etc/floating_feature.xml" ]; then
        local TARGET_ROM_FLOATING_FEATURE="${EXTRACTED_FIRM_DIR}/vendor/etc/floating_feature.xml"
    else
        echo "- Error: floating_feature.xml not found!"
        return 1
    fi

    if GET_PROP "$EXTRACTED_FIRM_DIR" "system" "ro.system.product.cpu.abilist" >/dev/null 2>&1; then
        local TARGET_ROM_CPU_ABILIST="$(GET_PROP "$EXTRACTED_FIRM_DIR" "system" "ro.system.product.cpu.abilist")"
    elif GET_PROP "$EXTRACTED_FIRM_DIR" "product" "ro.product.cpu.abilist" >/dev/null 2>&1; then
        local TARGET_ROM_CPU_ABILIST="$(GET_PROP "$EXTRACTED_FIRM_DIR" "product" "ro.product.cpu.abilist")"
    else
        echo "- CPU abilist property not found!"
        return 1
    fi

	if [ -z "$STOCK_DEVICE" ] || [ "$STOCK_DEVICE" = "None" ]; then
        echo -e "- No target device is set. Just modifying ROM without any device config."
        return 0
    fi

    if [ ! -f "${DEVICES_DIR}/$DEVICE_CODENAME/config" ]; then
        echo -e "- Config file for $DEVICE_CODENAME not found in $DEVICES_DIR"
        return 1
	fi

    if [ ! -d "${EXTRACTED_FIRM_DIR}/system/system" ]; then
        echo -e "- No usable extracted firmware found"
        return 1
	fi

    if [ -f "${DEVICES_DIR}/$DEVICE_CODENAME/config" ]; then
        echo -e "$DEVICE_CODENAME config found."
        local STOCK_VNDK_VERSION="$(grep -m1 '^STOCK_VNDK_VERSION=' "${DEVICES_DIR}/$DEVICE_CODENAME/config" | cut -d= -f2 | tr -d '\r')"
		local STOCK_DUAL_VNDKS="$(grep -m1 '^STOCK_DUAL_VNDKS=' "${DEVICES_DIR}/$DEVICE_CODENAME/config" | cut -d= -f2 | tr -d '\r')"
        local STOCK_HAS_SEPARATE_SYSTEM_EXT="$(grep -m1 '^STOCK_HAS_SEPARATE_SYSTEM_EXT=' "${DEVICES_DIR}/$DEVICE_CODENAME/config" | cut -d= -f2 | tr -d '\r')"
		local STOCK_DEVICE_CPU_ABILIST="$(grep -m1 '^STOCK_DEVICE_CPU_ABILIST=' "${DEVICES_DIR}/$DEVICE_CODENAME/config" | cut -d= -f2 | tr -d '\r')"
		local STOCK_DEVICE_CHIPSET="$(grep -m1 '^STOCK_DEVICE_CHIPSET=' "${DEVICES_DIR}/$DEVICE_CODENAME/config" | cut -d= -f2 | tr -d '\r')"
		local USE_ALT_SDHMS_APP="$(grep -m1 '^USE_ALT_SDHMS_APP=' "${DEVICES_DIR}/$DEVICE_CODENAME/config" | cut -d= -f2 | tr -d '\r')"
		local STOCK_DEVICE_TYPE="$(grep -m1 '^STOCK_DEVICE_TYPE=' "${DEVICES_DIR}/$DEVICE_CODENAME/config" | cut -d= -f2 | tr -d '\r')"
		local STOCK_HAS_ESIM_SUPPORT="$(grep -m1 '^STOCK_HAS_ESIM_SUPPORT=' "${DEVICES_DIR}/$DEVICE_CODENAME/config" | cut -d= -f2 | tr -d '\r')"
	    local SDHMS_MAX_SUPPORTED_OS_SDK="$(grep -m1 '^SDHMS_MAX_SUPPORTED_OS_SDK=' "${DEVICES_DIR}/$DEVICE_CODENAME/config" | cut -d= -f2 | tr -d '\r')"
		export STOCK_DVFS_FILENAME="$(grep -m1 '^STOCK_DVFS_FILENAME=' "${DEVICES_DIR}/$DEVICE_CODENAME/config" | cut -d= -f2 | tr -d '\r')"
		export STOCK_SIOP_POLICY_FILENAME="$(grep -m1 '^STOCK_SIOP_POLICY_FILENAME=' "${DEVICES_DIR}/$DEVICE_CODENAME/config" | cut -d= -f2 | tr -d '\r')"
    fi

	echo "Stock device VNDK version: $STOCK_VNDK_VERSION"
    export STOCK_ROM_FLOATING_FEATURE="${DEVICES_DIR}/$DEVICE_CODENAME/floating_feature.xml"

	if [ ! -f "$STOCK_ROM_FLOATING_FEATURE" ]; then
        echo "- File not found: STOCK_ROM_FLOATING_FEATURE"
        return 1
    fi

	if [ "$STOCK_DEVICE_CPU_ABILIST" != "$TARGET_ROM_CPU_ABILIST" ]; then
        echo "CPU ABI MISMATCH!"
        echo "STOCK DEVICE CPU ABI: $STOCK_DEVICE_CPU_ABILIST"
        echo "TARGET ROM CPU ABI: $TARGET_ROM_CPU_ABILIST"
        # exit 1
    fi

    # Remove ESIM files if stock device does not support.
    if [ "$STOCK_HAS_ESIM_SUPPORT" = "FALSE" ]; then
        if declare -F REMOVE_ESIM_FILES >/dev/null 2>&1; then
            REMOVE_ESIM_FILES "$EXTRACTED_FIRM_DIR"
        else
            echo "- Warning: REMOVE_ESIM_FILES is not defined, skipping eSIM cleanup."
        fi
    fi

	# ADJUST SYSTEM_EXT PARTITION.
    ADJUST_SYSTEM_EXT "$EXTRACTED_FIRM_DIR"

	# FIX VNDK.
	FIX_VNDK "$EXTRACTED_FIRM_DIR"

	# APPLY EUREKA FIXES.
	PATCH_EUREKA "$EXTRACTED_FIRM_DIR"

	# FIX CAMERA IF NEED
	FIX_CAMERA "$EXTRACTED_FIRM_DIR"

	# Fix samsung device health manager service
    if [ "$USE_ALT_SDHMS_APP" = "TRUE" ]; then
        if [ -n "$SDHMS_MAX_SUPPORTED_OS_SDK" ] && [ "$(echo "$SDK > $SDHMS_MAX_SUPPORTED_OS_SDK" | bc -l)" -eq 1 ]; then
            UPDATE_SDHMS "$EXTRACTED_FIRM_DIR"
        fi
    fi

	# Add Mediatek bluetooth apex
	FIX_BLUETOOTH "$EXTRACTED_FIRM_DIR"

    # Apply stock floating feature.
	APPLY_STOCK_ROM_FLOATING_FEATURE "$STOCK_ROM_FLOATING_FEATURE" "$TARGET_ROM_FLOATING_FEATURE"

    # Fix unsupported BPF error for kernels with BPF lower than 5.10.
    if [ "$USE_UI_8_TETHERING_APEX" = "True" ]; then
        APPLY_TETHERING_APEX "$EXTRACTED_FIRM_DIR"
    fi

    if [ "$STOCK_DEVICE_TYPE" = "jdm" ]; then
	    APPLY_JDM_SPECIAL "$EXTRACTED_FIRM_DIR"
    else
	    rm -rf "${EXTRACTED_FIRM_DIR}/system/system/cameradata/portrait_data"
	fi

	rm -rf "${EXTRACTED_FIRM_DIR}/system/system/etc/init"/rscmgr*.rc
	find "${EXTRACTED_FIRM_DIR}/system/system/media" -maxdepth 1 -type f \( -iname "*.spi" -o -iname "*.qmg" -o -iname "*.txt" \) -delete
	rm -rf "$EXTRACTED_FIRM_DIR"/product/overlay/framework-res*auto_generated_rro_product.apk
	rm -rf ${EXTRACTED_FIRM_DIR}/product/overlay/SystemUI*auto_generated_rro_product.apk
	rm -rf ${EXTRACTED_FIRM_DIR}/product/overlay/TeleService*auto_generated_rro_product.apk

	# Some paths a Stock/ file is about to be placed at may already be a
	# dangling symlink on the donor firmware (e.g. a binary symlinked into
	# an APEX that isn't extracted here). cp refuses to write through those
	# as a safety check, so clear any that are in the way first.
	if [ -d "${DEVICES_DIR}/$DEVICE_CODENAME/Stock" ]; then
		while IFS= read -r -d '' REL; do
			local STOCK_DEST="${EXTRACTED_FIRM_DIR}/${REL#./}"
			if [ -L "$STOCK_DEST" ] && [ ! -e "$STOCK_DEST" ]; then
				rm -f "$STOCK_DEST"
			fi
		done < <(cd "${DEVICES_DIR}/$DEVICE_CODENAME/Stock" && find . -type f -print0)
	fi

	cp -a "${DEVICES_DIR}/$DEVICE_CODENAME/Stock/." "${EXTRACTED_FIRM_DIR}/"

    if [ -d "${DEVICES_DIR}/${DEVICE_CODENAME}/extra" ]; then
        cp -af "${DEVICES_DIR}/${DEVICE_CODENAME}/extra/." "${QT_DIR}/OUT"
    fi

	BUILD_PROP "$EXTRACTED_FIRM_DIR" "system" "ro.product.system.model" "$DEVICE_MODEL"
}

DECODE_CSC() {
    echo " "

    if [ "$#" -ne 2 ]; then
        echo -e "Usage: ${FUNCNAME[0]} <EXTRACTED_FIRM_DIR> <OUT_DIR>"
        return 1
    fi

    echo -e "-Decoding CSC - odm, optics."

    if ! command -v java >/dev/null 2>&1; then
        echo -e "- Java is not installed."
        return 1
    fi

    local FW_DIR="$1"
	local OUT_DIR="$2"

    if [ -d "${FW_DIR}/odm/etc/omc" ]; then
        rm -rf "${OUT_DIR}/odm_decoded"

        echo "- Decoding odm/etc/omc in ${OUT_DIR}"

        java -jar "$omc_decoder" \
            -i "${FW_DIR}/odm/etc/omc" \
            -o "${OUT_DIR}/odm_decoded" \
            >/dev/null 2>&1 || {
                echo -e "- Failed decoding odm/etc/omc."
            }
	else
	     echo "- No odm found."
    fi

    if [ -d "${FW_DIR}/optics" ]; then
        rm -rf "${OUT_DIR}/optics_decoded"

        echo "- Decoding optics in ${OUT_DIR}"

        java -jar "$omc_decoder" \
            -i "${FW_DIR}/optics" \
            -o "${OUT_DIR}/optics_decoded" \
            >/dev/null 2>&1 || {
                echo -e "- Failed decoding optics."
            }
	else
	     echo "- No optics found."
    fi
}

GET_DEVICE_CONFIG() {
    if [ "$#" -ne 2 ]; then
        echo -e "Usage: ${FUNCNAME[0]} <STOCK_DEVICE> <KEY>"
        return 1
    fi

    local DEVICE_CODENAME="$(GET_DEVICE_CODENAME "$1")"
    local CONFIG="${DEVICES_DIR}/$DEVICE_CODENAME/config"

    [ -f "$CONFIG" ] || return 0
    grep -m1 "^${2}=" "$CONFIG" | cut -d= -f2- | tr -d '\r"'"'"
}

# Select the kernel-specific vendor.img and odm.img for the supported stock profiles.
GET_STOCK_KERNEL_VERSION() {
    case "$(GET_DEVICE_CODENAME "${1:-}")" in
        a12s) printf '5.10\n' ;;
        a22) printf '4.14\n' ;;
        *) printf 'none\n' ;;
    esac
}

FETCH_STOCK_VENDOR_ODM() {
    echo " "

    if [ "$#" -ne 2 ]; then
        echo -e "Usage: ${FUNCNAME[0]} <STOCK_DEVICE> <OUT_DIR>"
        return 1
    fi

    local DEVICE="$(GET_DEVICE_CODENAME "$1")"
    local OUT="$2"
    local KERNEL="$(GET_STOCK_KERNEL_VERSION "$DEVICE")"

    if [ "$KERNEL" = "none" ]; then
        echo "- No kernel-specific vendor/odm for stock profile '$DEVICE'. Skipping."
        return 0
    fi

    local SOURCE_DIR="${QT_DIR}/prebuilts/kernels/${DEVICE}/${KERNEL}"

    echo "Adding $DEVICE $KERNEL vendor and odm."
    mkdir -p "$OUT"

    for part in vendor odm; do
        if [ ! -f "${SOURCE_DIR}/${part}.img" ]; then
            echo "- Required kernel image not found: ${SOURCE_DIR}/${part}.img"
            return 1
        fi

        cp -f "${SOURCE_DIR}/${part}.img" "$OUT/${part}.img"

        # BUILD_SUPER_IMG / lpmake needs raw images
        if [ "$(DETECT_FILESYSTEM "$OUT/${part}.img")" = "sparse" ]; then
            echo "- ${part}.img is sparse, converting to raw"
            simg2img "$OUT/${part}.img" "$OUT/${part}.img.raw" && mv -f "$OUT/${part}.img.raw" "$OUT/${part}.img" || return 1
        fi
    done
}

COPY_STOCK_KERNEL() {
    if [ "$#" -ne 2 ]; then
        echo -e "Usage: ${FUNCNAME[0]} <STOCK_DEVICE> <OUT_DIR>"
        return 1
    fi

    local DEVICE="$(GET_DEVICE_CODENAME "$1")"
    local OUT="$2"
    local SOURCE_DIR="${DEVICES_DIR}/${DEVICE}/patches/kernel"
    local FILE FOUND=""

    # Copy whatever this device has. The installer flashes boot.img and dtbo.img.
    for FILE in boot.img dtbo.img kernel.zip; do
        [ -s "${SOURCE_DIR}/${FILE}" ] || continue
        mkdir -p "$OUT"
        cp -f "${SOURCE_DIR}/${FILE}" "$OUT/$FILE" || return 1
        echo "Added $DEVICE kernel file: $FILE"
        FOUND=1
    done

    if [ -z "$FOUND" ]; then
        echo "- No kernel files for profile '$DEVICE'. Skipping."
        return 0
    fi

    # Lets the installer refuse to flash these on another model (SM-A225F -> A225).
    if [[ "$1" =~ ^SM-([A-Z][0-9]{3}) ]]; then
        echo "${BASH_REMATCH[1]}" > "$OUT/kernel_model.txt"
    fi
}

if [ "${BASH_SOURCE[0]}" = "$0" ]; then
    if [ "$#" -eq 0 ]; then
        echo "Usage: $0 <FUNCTION> [ARGS...]"
        echo "Functions: INSTALL_FRAMEWORK APPLY_STOCK_CONFIG DECODE_CSC GET_DEVICE_CONFIG GET_STOCK_KERNEL_VERSION FETCH_STOCK_VENDOR_ODM COPY_STOCK_KERNEL"
        exit 1
    fi
    "$@"
fi
