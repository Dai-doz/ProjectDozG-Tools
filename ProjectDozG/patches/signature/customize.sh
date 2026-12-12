#!/bin/bash

source "$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)/scripts/lib/common.sh"

_PATCH_SERVICES_SIGNATURES() {
    if [ "$#" -ne 1 ]; then
        echo -e "Usage: ${FUNCNAME[0]} <EXTRACTED_SERVICES_DIRECTORY>"
        return 1
    fi

    local SERVICES_DIR="$1"
    local CERT_PEM="${QT_DIR}/security/aosp_platform.x509.pem"

    if [ ! -f "$CERT_PEM" ]; then
        echo "- Certificate not found: $CERT_PEM"
        return 1
    fi

    local CERT_SIGNATURE
    CERT_SIGNATURE="$(sed "/CERTIFICATE/d" "$CERT_PEM" | tr -d '\n' | base64 -d | xxd -p -c 0)"
    if [ -z "$CERT_SIGNATURE" ]; then
        echo "- Failed to read the platform certificate: $CERT_PEM"
        return 1
    fi

    python3 "${QT_DIR}/ProjectDozG/patches/signature/patch_services.py" "$SERVICES_DIR" "$CERT_SIGNATURE"
}

_PATCH_CAN_JOIN_SHARED_USER_ID() {
    local SERVICES_DIR="$1"
    local REPLACE_BODY='
    .locals 1
 
    const/4 v0, 0x1
 
    return v0
    '

    local FILE="${SERVICES_DIR}/smali_classes2/com/android/server/pm/PackageManagerServiceUtils.smali"
    local METHOD_NAME=".method public static canJoinSharedUserId(Ljava/lang/String;Landroid/content/pm/SigningDetails;Lcom/android/server/pm/SharedUserSetting;I)Z"

    REPLACE_SMALI_METHOD "$FILE" "$METHOD_NAME" "$REPLACE_BODY"
}

DISABLE_SIGNATURE_VERIFICATION() {
    echo " "

    if [ "$#" -ne 2 ]; then
        echo -e "Usage: ${FUNCNAME[0]} <EXTRACTED_FIRMWARE_DIRECTORY> <EXTRACTED_SERVICES_DIRECTORY>"
        return 1
    fi
    SHOW_MODULE_PROP patches signature

    local EXTRACTED_FIRM_DIR="$1"
    local services="$2"

    echo -e "Disabling signature verification."

    local ANDROID_VERSION
    ANDROID_VERSION=$(GET_PROP "$EXTRACTED_FIRM_DIR" "system" "ro.system.build.version.release")

    echo "Android version: $ANDROID_VERSION"

    case "$ANDROID_VERSION" in
        15)
            _PATCH_CAN_JOIN_SHARED_USER_ID "$services"
            ;;
        16)
            echo "- Applying signature verification patch."
            if ! _PATCH_SERVICES_SIGNATURES "$services"; then
                echo "- Warning: failed to disable signature verification."
            fi
            ;;
        17)
            _PATCH_CAN_JOIN_SHARED_USER_ID "$services"
            echo "- Applying signature verification patch."
            if ! _PATCH_SERVICES_SIGNATURES "$services"; then
                echo "- Warning: failed to disable signature verification."
            fi
            ;;
        *)
            echo "- Unsupported Android version: $ANDROID_VERSION"
            return 0
            ;;
    esac
}

if [ "${BASH_SOURCE[0]}" = "$0" ]; then
    if [ "$#" -eq 0 ]; then
        echo "Usage: $0 <FUNCTION> [ARGS...]"
        echo "Functions: DISABLE_SIGNATURE_VERIFICATION"
        exit 1
    fi
    "$@"
fi
