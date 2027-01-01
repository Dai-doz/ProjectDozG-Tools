#!/bin/bash

set -e

# Required env vars:
# ZIP_PATH, GIT_TOKEN, BUILD_TIME
# Optional OTA env vars: ENABLE_OTA, OTA_DEVICE, OTA_TIMESTAMP, OTA_MANIFEST_URL
# GitHub automatically provides: GITHUB_REPOSITORY

TAG_NAME="${TARGET_DEVICE}-${STOCK_DEVICE}-$(date +%s)"
RELEASE_NAME="${TARGET_DEVICE} Port For ${STOCK_DEVICE}"

OTA_CHANNEL="unofficial"
case "$(printf '%s' "${ROM_IS_OFFICIAL:-false}" | tr '[:upper:]' '[:lower:]')" in
  true|1|yes|on) OTA_CHANNEL="official" ;;
esac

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

# Prints the asset id, or nothing if every attempt failed. GitHub sometimes
# answers large uploads with 502/504, so try again a few times.
upload_release_asset() {
  local FILE="$1" NAME="$2" CONTENT_TYPE="$3"
  local ASSETS="https://api.github.com/repos/${GITHUB_REPOSITORY}/releases/${RELEASE_ID}/assets"
  local ATTEMPT RESPONSE ID OLD
  for ATTEMPT in 1 2 3 4 5; do
    if RESPONSE=$(curl -fsS -X POST \
      "https://uploads.github.com/repos/${GITHUB_REPOSITORY}/releases/${RELEASE_ID}/assets?name=${NAME}" \
      -H "Authorization: token $GIT_TOKEN" \
      -H "Content-Type: ${CONTENT_TYPE}" \
      -T "${FILE}"); then
      ID=$(printf '%s' "$RESPONSE" | jq -r '.id // empty')
      if [ -n "$ID" ]; then
        echo "$ID"
        return 0
      fi
    fi
    [ "$ATTEMPT" -lt 5 ] || break
    echo "Upload of ${NAME} failed, retrying (${ATTEMPT}/5)..." >&2
    sleep $((ATTEMPT * 20))
    # A failed upload can leave a partial asset that blocks the same name.
    OLD=$(curl -fsS -H "Authorization: token $GIT_TOKEN" "${ASSETS}?per_page=100" \
      | jq -r --arg name "$NAME" '.[] | select(.name == $name) | .id') || OLD=""
    if [ -n "$OLD" ]; then
      curl -fsS -X DELETE -H "Authorization: token $GIT_TOKEN" \
        "https://api.github.com/repos/${GITHUB_REPOSITORY}/releases/assets/${OLD}" || true
    fi
  done
}

# Keeps the newest KEEP_RELEASES releases of this port and deletes older ones
# with their tags. 0 keeps everything. Releases that a manifest still points to
# are never deleted.
cleanup_old_releases() {
  local keep="${KEEP_RELEASES:-2}" api="https://api.github.com/repos/${GITHUB_REPOSITORY}"
  local device="${OTA_DEVICE:-$STOCK_DEVICE}" branch path response code used="" list id tag
  [ "$keep" -gt 0 ] || return 0

  for branch in main ota; do
    for path in \
      "official/platform/${device}/ota/${device}.json" \
      "unofficial/platform/${device}/ota/${device}.json" \
      "platform/${device}/ota/${device}.json"; do
      response=$(curl -sS -w '\n%{http_code}' \
        -H "Authorization: token $GIT_TOKEN" \
        -H "Accept: application/vnd.github.raw+json" \
        "${api}/contents/${path}?ref=${branch}") || return 1
      code="${response##*$'\n'}"
      case "$code" in
        200) used+=" $(printf '%s' "$response" | grep -o 'releases/download/[^/"]*' | cut -d/ -f3 | sort -u | tr '\n' ' ')" ;;
        404) ;;
        *) return 1 ;;
      esac
    done
  done

  list=$(curl -fsS -H "Authorization: token $GIT_TOKEN" "${api}/releases?per_page=100") || return 1
  list=$(printf '%s' "$list" | jq -r --arg name "$RELEASE_NAME" --argjson keep "$keep" \
    '[.[] | select(.name == $name and .draft == false)]
     | sort_by(.published_at) | reverse | .[$keep:][] | "\(.id) \(.tag_name)"') || return 1

  while read -r id tag; do
    [ -n "$id" ] && [ "$id" != "$RELEASE_ID" ] || continue
    case " $used " in *" $tag "*) continue ;; esac
    echo "Deleting old release ${tag}..."
    curl -fsS -X DELETE -H "Authorization: token $GIT_TOKEN" "${api}/releases/${id}" || return 1
    curl -fsS -X DELETE -H "Authorization: token $GIT_TOKEN" "${api}/git/refs/tags/${tag}" || return 1
  done <<< "$list"
}

update_ota_manifest() {
  local path="$1" content_url http_code current_sha attempt
  echo "Updating OTA manifest ${path}..."
  content_url="https://api.github.com/repos/${GITHUB_REPOSITORY}/contents/${path}"
  for attempt in 1 2 3 4 5; do
    http_code=$(curl -sS -o "$OTA_DIR/contents.json" -w '%{http_code}' \
      -H "Authorization: token $GIT_TOKEN" \
      "${content_url}?ref=ota")
    current_sha=""
    if [ "$http_code" = "200" ]; then
      current_sha="$(jq -r '.sha // empty' "$OTA_DIR/contents.json")"
    elif [ "$http_code" != "404" ]; then
      echo "Failed to read ${path} (HTTP ${http_code})" >&2
      cat "$OTA_DIR/contents.json" >&2
      return 1
    fi

    OTA_MANIFEST_PATH="$OTA_MANIFEST_PATH" \
    OTA_SHA="$current_sha" \
    OTA_MESSAGE="ota: update ${OTA_DEVICE} manifest for ${BUILD_VERSION:-$TAG_NAME}" \
    python3 - "$OTA_DIR/update.json" <<'PY'
import base64
import json
import os
import sys

with open(os.environ["OTA_MANIFEST_PATH"], "rb") as f:
    content = base64.b64encode(f.read()).decode("ascii")
payload = {
    "message": os.environ["OTA_MESSAGE"],
    "content": content,
    "branch": "ota",
}
sha = os.environ.get("OTA_SHA", "")
if sha:
    payload["sha"] = sha
with open(sys.argv[1], "w", encoding="utf-8") as f:
    json.dump(payload, f)
PY

    http_code=$(curl -sS -o "$OTA_DIR/update-response.json" -w '%{http_code}' -X PUT \
      "$content_url" \
      -H "Authorization: token $GIT_TOKEN" \
      -H "Content-Type: application/json" \
      --data-binary @"$OTA_DIR/update.json")
    # 409 means another build committed to ota first. Read again and retry.
    if [ "$http_code" = "409" ] && [ "$attempt" -lt 5 ]; then
      echo "ota changed, retrying manifest update (${attempt}/5)..."
      sleep $((attempt * 3))
      continue
    fi
    if [ "$http_code" != "200" ] && [ "$http_code" != "201" ]; then
      echo "Failed to update ${path} (HTTP ${http_code})" >&2
      cat "$OTA_DIR/update-response.json" >&2
      return 1
    fi
    echo "Updated ${path}."
    return 0
  done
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

OTA_PLATFORM_PATH=""
if [ -n "$RELEASE_ID" ]; then
  if [ "$ENABLE_OTA" = "True" ] || [ "$ENABLE_OTA" = "true" ]; then
    if [ -z "${OTA_MANIFEST_URL:-}" ]; then
      echo "OTA manifest URL is empty; skipping OTA upload."
    elif [ -n "${OTA_DEVICE:-}" ] && [ "$OTA_MANIFEST_URL" = "https://raw.githubusercontent.com/${GITHUB_REPOSITORY}/ota/${OTA_CHANNEL}/platform/${OTA_DEVICE}/ota/${OTA_DEVICE}.json" ]; then
      [ -n "$OTA_TIMESTAMP" ] || { echo "OTA_TIMESTAMP is empty" >&2; exit 1; }
      OTA_PLATFORM_PATH="${OTA_CHANNEL}/platform/${OTA_DEVICE}/ota/${OTA_DEVICE}.json"

      OTA_SAFE_DEVICE="$(printf '%s' "$OTA_DEVICE" | tr -c 'A-Za-z0-9._-' '_')"
      OTA_SAFE_VERSION="$(printf '%s' "${BUILD_VERSION:-build}" | tr -c 'A-Za-z0-9._-' '_')"
      OTA_PREFIX="${OTA_SAFE_DEVICE}_${OTA_SAFE_VERSION}"
      OTA_DIR="$(mktemp -d)"
      OTA_DD_NAME="dd-${OTA_PREFIX}.xml"
      OTA_MANIFEST_PATH="$OTA_DIR/manifest.json"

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

      OTA_COMMITS_FILE="$OTA_DIR/commits.json"
      OTA_PREV_MANIFEST="$OTA_DIR/previous-manifest.json"
      OTA_PREV_TAG=""
      if curl -fsS -H "Authorization: token $GIT_TOKEN" \
        -H "Accept: application/vnd.github.raw+json" \
        "https://api.github.com/repos/${GITHUB_REPOSITORY}/contents/${OTA_PLATFORM_PATH}?ref=ota" \
        -o "$OTA_PREV_MANIFEST" 2>/dev/null; then
        OTA_PREV_TAG="$(python3 - "$OTA_PREV_MANIFEST" <<'PY'
import json
import sys

try:
    with open(sys.argv[1], encoding="utf-8") as f:
        builds = json.load(f).get("builds", [])
except Exception:
    builds = []
for build in builds:
    dd = build.get("dd", "") if isinstance(build, dict) else ""
    marker = "/releases/download/"
    if marker in dd:
        print(dd.split(marker, 1)[1].split("/", 1)[0])
        break
PY
)"
      fi
      OTA_HEAD_SHA="${GITHUB_SHA:-$(git rev-parse HEAD 2>/dev/null || true)}"
      if [ -n "$OTA_HEAD_SHA" ]; then
        if [ -n "$OTA_PREV_TAG" ]; then
          curl -fsS -H "Authorization: token $GIT_TOKEN" \
            -H "Accept: application/vnd.github+json" \
            "https://api.github.com/repos/${GITHUB_REPOSITORY}/compare/${OTA_PREV_TAG}...${OTA_HEAD_SHA}" \
            -o "$OTA_COMMITS_FILE" 2>/dev/null || rm -f "$OTA_COMMITS_FILE"
        fi
        if [ ! -s "$OTA_COMMITS_FILE" ]; then
          curl -fsS -H "Authorization: token $GIT_TOKEN" \
            -H "Accept: application/vnd.github+json" \
            "https://api.github.com/repos/${GITHUB_REPOSITORY}/commits?sha=${OTA_HEAD_SHA}&per_page=10" \
            -o "$OTA_COMMITS_FILE" 2>/dev/null || rm -f "$OTA_COMMITS_FILE"
        fi
      fi

      OTA_DEVICE="$OTA_DEVICE" \
      OTA_VERSION="${BUILD_VERSION:-}" \
      OTA_TIMESTAMP="$OTA_TIMESTAMP" \
      OTA_ZIP_BYTES="$FILE_BYTES" \
      OTA_MD5="$MD5_SUM" \
      OTA_DD_NAME="$OTA_DD_NAME" \
      OTA_RELEASE_URL="https://github.com/${GITHUB_REPOSITORY}/releases/download/${TAG_NAME}" \
      OTA_RELEASE_PAGE_URL="https://github.com/${GITHUB_REPOSITORY}/releases/tag/${TAG_NAME}" \
      OTA_FIRST_PART="$OTA_FIRST_PART" \
      OTA_PARTS_FILE="$OTA_DIR/parts.txt" \
      OTA_COMMITS_FILE="$OTA_COMMITS_FILE" \
      OTA_DD_PATH="$OTA_DIR/$OTA_DD_NAME" \
      OTA_MANIFEST_PATH="$OTA_MANIFEST_PATH" \
      python3 - <<'PY'
import json
import os
import re
from xml.sax.saxutils import escape

release_url = os.environ["OTA_RELEASE_URL"]
release_page_url = os.environ["OTA_RELEASE_PAGE_URL"]
parts = []
with open(os.environ["OTA_PARTS_FILE"]) as f:
    for line in f:
        name, size = line.split()
        parts.append({"url": f"{release_url}/{name}", "size": int(size)})

version = os.environ["OTA_VERSION"]
dd_name = os.environ["OTA_DD_NAME"]

messages = []
commits_path = os.environ.get("OTA_COMMITS_FILE", "")
if commits_path and os.path.exists(commits_path):
    try:
        with open(commits_path, encoding="utf-8") as f:
            data = json.load(f)
        if isinstance(data, dict):
            messages = [c.get("commit", {}).get("message", "")
                        for c in data.get("commits", []) if isinstance(c, dict)]
            messages.reverse()
        elif isinstance(data, list):
            messages = [c.get("commit", {}).get("message", "")
                        for c in data if isinstance(c, dict)]
    except Exception:
        messages = []

entries = []

def humanize(text):
    text = " ".join(text.split())
    text = re.sub(r"^[A-Za-z0-9_./-]+:\s*", "", text)
    if text:
        text = text[0].upper() + text[1:]
    return text

for message in messages:
    lines = message.replace("\r\n", "\n").replace("\r", "\n").strip().splitlines()
    if not lines:
        continue
    subject = humanize(lines[0])
    body_lines = [
        line.strip() for line in lines[1:]
        if line.strip() and not re.match(
            r"^(co-authored-by|signed-off-by|reviewed-by|change-id):",
            line.strip(), re.IGNORECASE)
    ]
    body = humanize(" ".join(body_lines))
    note = body or subject
    if not note or note.lower().startswith("merge "):
        continue
    entries.append(note)

if entries:
    summary = entries[0]
    bullets = "<br>".join(f"• {escape(note)}" for note in entries)
else:
    summary = f"ProjectDozG {version}"
    bullets = f"• ProjectDozG {escape(version)}"
description = (
    f"{bullets}<br><br>"
    f"Learn more: {escape(release_page_url)}"
)

dd = f'''<?xml version="1.0" encoding="UTF-8"?>
<media xmlns="http://www.openmobilealliance.org/xmlns/dd">
  <DDVersion>1.0</DDVersion>
  <name>ProjectDozG {escape(version)}</name>
  <vendor>ProjectDozG</vendor>
  <type>application/octet-stream</type>
  <size>{os.environ["OTA_ZIP_BYTES"]}</size>
  <objectURI>{escape(release_url)}/{escape(os.environ["OTA_FIRST_PART"])}</objectURI>
  <installParam>MD5={os.environ["OTA_MD5"]};mrType=MINOR</installParam>
  <description><![CDATA[{description}]]></description>
  <summaryDescription>{escape(summary)}</summaryDescription>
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
    else
      echo "OTA manifest URL is external; skipping OTA upload."
    fi
  fi

  echo "Publishing GitHub release..."
  curl -fsS -X PATCH \
    "https://api.github.com/repos/${GITHUB_REPOSITORY}/releases/${RELEASE_ID}" \
    -H "Authorization: token $GIT_TOKEN" \
    -H "Content-Type: application/json" \
    -d '{"draft": false}' > /dev/null

  if [ -n "$OTA_PLATFORM_PATH" ]; then
    # Manifest commits go to their own branch to keep main's history clean.
    OTA_API="https://api.github.com/repos/${GITHUB_REPOSITORY}"
    if ! curl -fsS -o /dev/null -H "Authorization: token $GIT_TOKEN" "${OTA_API}/git/ref/heads/ota" 2>/dev/null; then
      echo "Creating ota branch..."
      # No parent commit and no source files: the branch holds manifests only.
      TREE_SHA="$(jq -n --arg path "$OTA_PLATFORM_PATH" --rawfile content "$OTA_MANIFEST_PATH" \
        '{tree: [{path: $path, mode: "100644", type: "blob", content: $content}]}' \
        | curl -fsS -X POST "${OTA_API}/git/trees" -H "Authorization: token $GIT_TOKEN" --data-binary @- \
        | jq -r '.sha // empty')"
      [ -n "$TREE_SHA" ] || { echo "Failed to create ota tree" >&2; exit 1; }
      COMMIT_SHA="$(jq -n --arg tree "$TREE_SHA" '{message: "ota: create manifest branch", tree: $tree, parents: []}' \
        | curl -fsS -X POST "${OTA_API}/git/commits" -H "Authorization: token $GIT_TOKEN" --data-binary @- \
        | jq -r '.sha // empty')"
      [ -n "$COMMIT_SHA" ] || { echo "Failed to create ota commit" >&2; exit 1; }
      # A parallel matrix build may create it first, so check again on failure.
      curl -fsS -o /dev/null -X POST "${OTA_API}/git/refs" \
        -H "Authorization: token $GIT_TOKEN" \
        -H "Content-Type: application/json" \
        -d "{\"ref\": \"refs/heads/ota\", \"sha\": \"${COMMIT_SHA}\"}" \
        || curl -fsS -o /dev/null -H "Authorization: token $GIT_TOKEN" "${OTA_API}/git/ref/heads/ota" \
        || { echo "Failed to create ota branch" >&2; exit 1; }
    fi

    update_ota_manifest "$OTA_PLATFORM_PATH" || exit 1
    # Keep the old flat path updated for builds made before the channel split.
    if [ "$OTA_CHANNEL" = "official" ]; then
      update_ota_manifest "platform/${OTA_DEVICE}/ota/${OTA_DEVICE}.json" || exit 1
    fi
  fi

  cleanup_old_releases || echo "Warning: could not remove old releases." >&2
fi
