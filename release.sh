#!/bin/bash

set -e

# Required env vars:
# ZIP_PATH, GIT_TOKEN, BUILD_TIME
# Optional OTA env vars: ENABLE_OTA, OTA_DEVICE, OTA_TIMESTAMP, OTA_MANIFEST_URL
# GitHub automatically provides: GITHUB_REPOSITORY

TAG_NAME="${TARGET_DEVICE}-$(date +%s)"
RELEASE_NAME="${TARGET_DEVICE} Port For ${STOCK_DEVICE}"

echo "Uploading to GoFile..."
GOFILE_LINK=$(bash upload.sh "$ZIP_PATH")
echo "🌎 File uploaded here: $GOFILE_LINK"

# File info
FILE_SIZE=$(du -h "$ZIP_PATH" | cut -f1)
FILE_BYTES=$(stat -c '%s' "$ZIP_PATH")
MD5_SUM=$(md5sum "$ZIP_PATH" | awk '{print $1}')

# Release body
RELEASE_BODY="#### 🌎 Download:
$GOFILE_LINK

#### 📊 File Info:
• Size: $FILE_SIZE
• Build Time: $BUILD_TIME
• MD5: $MD5_SUM

#### 📦 Files in the ZIP:
This ZIP contains **${ZIP_FILE_COUNT} files**:
${ZIP_FILE_LIST}

#### 📱 Rom Info:
• Ported For: $STOCK_DEVICE
• Ported From: $TARGET_DEVICE
• Build Version: $BUILD_VERSION
• Android Version: $ANDROID_VERSION
• One UI Version: $ONEUI_VERSION
• SDK Version: $SDK_VERSION
• Security Patch: $SECURITY_PATCH
• CPU ABILIST: $CPU_ABILIST

#### ⚙️ Build Options:
• Filesystem: $OUTPUT_FILESYSTEM
• Compressed IMG: ${COMPRESS_IMG:-none}
• Used OneUI 8 Tethering APEX: $USE_UI_8_TETHERING_APEX
• OTA Updater: ${ENABLE_OTA:-False}
"
if [ -n "${OTA_MANIFEST_URL:-}" ]; then
  RELEASE_BODY+="• OTA Manifest: $OTA_MANIFEST_URL"$'\n'
fi

# Convert to JSON-safe string
JSON_BODY=$(printf '%s' "$RELEASE_BODY" | python3 -c 'import json,sys; print(json.dumps(sys.stdin.read()))')

upload_release_asset() {
  local FILE="$1" NAME="$2" CONTENT_TYPE="$3"
  curl -fsS -X POST \
    "https://uploads.github.com/repos/${GITHUB_REPOSITORY}/releases/${RELEASE_ID}/assets?name=${NAME}" \
    -H "Authorization: token $GIT_TOKEN" \
    -H "Content-Type: ${CONTENT_TYPE}" \
    --data-binary "@${FILE}" | jq -r '.id // empty'
}

cleanup() {
  if [ -n "${OTA_DIR:-}" ]; then
    rm -rf "$OTA_DIR"
  fi
}
trap cleanup EXIT

# Create release as draft; publish after optional OTA assets are uploaded.
RELEASE_ID=""
if [ -n "$GIT_TOKEN" ]; then
  echo "Creating GitHub release..."

  if RESPONSE=$(curl -fsS -X POST "https://api.github.com/repos/${GITHUB_REPOSITORY}/releases" \
    -H "Authorization: token $GIT_TOKEN" \
    -H "Content-Type: application/json" \
    -d "{
      \"tag_name\": \"$TAG_NAME\",
      \"name\": \"$RELEASE_NAME\",
      \"body\": $JSON_BODY,
      \"draft\": true,
      \"prerelease\": false
    }"); then
    RELEASE_ID=$(printf '%s' "$RESPONSE" | jq -r '.id // empty')
    echo "Release created."
  else
    echo "Failed to create GitHub release" >&2
    exit 1
  fi
else
  echo "GIT_TOKEN not found. Skipping release."
fi

if [ -n "$RELEASE_ID" ]; then
  if [ "$ENABLE_OTA" = "True" ] || [ "$ENABLE_OTA" = "true" ]; then
    case "${OTA_MANIFEST_URL:-}" in
      "https://github.com/${GITHUB_REPOSITORY}/releases/latest/download/ota-"*.json)
        [ -n "$OTA_DEVICE" ] || { echo "OTA_DEVICE is empty" >&2; exit 1; }
        [ -n "$OTA_TIMESTAMP" ] || { echo "OTA_TIMESTAMP is empty" >&2; exit 1; }

        OTA_SAFE_DEVICE="$(printf '%s' "$OTA_DEVICE" | tr -c 'A-Za-z0-9._-' '_')"
        OTA_SAFE_VERSION="$(printf '%s' "${BUILD_VERSION:-build}" | tr -c 'A-Za-z0-9._-' '_')"
        OTA_PREFIX="${OTA_SAFE_DEVICE}_${OTA_SAFE_VERSION}"
        OTA_DIR="$(mktemp -d)"
        OTA_DD_NAME="dd-${OTA_PREFIX}.xml"
        OTA_MANIFEST_NAME="${OTA_MANIFEST_URL##*/}"

        echo "Preparing OTA assets..."
        split -b 2000M -d -a 3 "$ZIP_PATH" "$OTA_DIR/part."
        PART_INDEX=1
        for PART in "$OTA_DIR/part."*; do
          [ -f "$PART" ] || continue
          mv "$PART" "$OTA_DIR/${OTA_PREFIX}.zip.$(printf '%03d' "$PART_INDEX")"
          PART_INDEX=$((PART_INDEX + 1))
        done

        : > "$OTA_DIR/parts.txt"
        for PART in "$OTA_DIR/${OTA_PREFIX}.zip."*; do
          [ -f "$PART" ] || continue
          PART_NAME="$(basename "$PART")"
          PART_SIZE="$(stat -c '%s' "$PART")"
          echo "Uploading OTA part ${PART_NAME} (${PART_SIZE} bytes)..."
          ASSET_ID=$(upload_release_asset "$PART" "$PART_NAME" "application/octet-stream")
          if [ -z "$ASSET_ID" ]; then
            echo "Failed to upload OTA part: $PART_NAME" >&2
            exit 1
          fi
          printf '%s %s\n' "$PART_NAME" "$PART_SIZE" >> "$OTA_DIR/parts.txt"
        done
        OTA_FIRST_PART="$(head -n 1 "$OTA_DIR/parts.txt" | cut -d' ' -f1)"

        OTA_DEVICE="$OTA_DEVICE" \
        OTA_VERSION="${BUILD_VERSION:-}" \
        OTA_TIMESTAMP="$OTA_TIMESTAMP" \
        OTA_ZIP_BYTES="$FILE_BYTES" \
        OTA_MD5="$MD5_SUM" \
        OTA_DD_NAME="$OTA_DD_NAME" \
        OTA_RELEASE_URL="https://github.com/${GITHUB_REPOSITORY}/releases/download/${TAG_NAME}" \
        OTA_FIRST_PART="$OTA_FIRST_PART" \
        OTA_PARTS_FILE="$OTA_DIR/parts.txt" \
        OTA_DD_PATH="$OTA_DIR/$OTA_DD_NAME" \
        OTA_MANIFEST_PATH="$OTA_DIR/$OTA_MANIFEST_NAME" \
        python3 - <<'PY'
import json
import os
from xml.sax.saxutils import escape

release_url = os.environ["OTA_RELEASE_URL"]
parts = []
with open(os.environ["OTA_PARTS_FILE"]) as f:
    for line in f:
        name, size = line.split()
        parts.append({"url": f"{release_url}/{name}", "size": int(size)})

version = os.environ["OTA_VERSION"]
dd_name = os.environ["OTA_DD_NAME"]
dd = f'''<?xml version="1.0" encoding="UTF-8"?>
<media xmlns="http://www.openmobilealliance.org/xmlns/dd">
  <DDVersion>1.0</DDVersion>
  <name>ProjectDozG {escape(version)}</name>
  <vendor>ProjectDozG</vendor>
  <type>application/octet-stream</type>
  <size>{os.environ["OTA_ZIP_BYTES"]}</size>
  <objectURI>{escape(release_url)}/{escape(os.environ["OTA_FIRST_PART"])}</objectURI>
  <installParam>MD5={os.environ["OTA_MD5"]};mrType=MINOR</installParam>
  <description><![CDATA[<b>ProjectDozG {escape(version)}</b>]]></description>
  <summaryDescription>ProjectDozG {escape(version)}</summaryDescription>
  <descriptionType>html</descriptionType>
</media>
'''
with open(os.environ["OTA_DD_PATH"], "w", encoding="utf-8") as f:
    f.write(dd)

manifest = {
    "device": os.environ["OTA_DEVICE"],
    "builds": [{
        "version": version,
        "timestamp": int(os.environ["OTA_TIMESTAMP"]),
        "dd": f"{release_url}/{dd_name}",
        "parts": parts,
    }],
}
with open(os.environ["OTA_MANIFEST_PATH"], "w", encoding="utf-8") as f:
    json.dump(manifest, f, indent=2)
    f.write("\n")
PY

        echo "Uploading OTA descriptor ${OTA_DD_NAME}..."
        ASSET_ID=$(upload_release_asset "$OTA_DIR/$OTA_DD_NAME" "$OTA_DD_NAME" "application/octet-stream")
        if [ -z "$ASSET_ID" ]; then
          echo "Failed to upload OTA descriptor" >&2
          exit 1
        fi

        echo "Uploading OTA manifest ${OTA_MANIFEST_NAME}..."
        ASSET_ID=$(upload_release_asset "$OTA_DIR/$OTA_MANIFEST_NAME" "$OTA_MANIFEST_NAME" "application/octet-stream")
        if [ -z "$ASSET_ID" ]; then
          echo "Failed to upload OTA manifest" >&2
          exit 1
        fi
        ;;
      "")
        echo "OTA manifest URL is empty; skipping OTA upload."
        ;;
      *)
        echo "OTA manifest URL is external; skipping OTA upload."
        ;;
    esac
  fi

  echo "Publishing GitHub release..."
  curl -fsS -X PATCH \
    "https://api.github.com/repos/${GITHUB_REPOSITORY}/releases/${RELEASE_ID}" \
    -H "Authorization: token $GIT_TOKEN" \
    -H "Content-Type: application/json" \
    -d '{"draft": false}' > /dev/null
fi
