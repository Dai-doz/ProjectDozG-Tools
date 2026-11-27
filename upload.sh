#!/bin/bash

set -euo pipefail

if [ "$#" -lt 1 ] || [ -z "$1" ]; then
    echo "ERROR: No file specified!" >&2
    exit 1
fi

FILE="$1"

if [ ! -f "$FILE" ]; then
    echo "ERROR: File not found: $FILE" >&2
    exit 1
fi

# Pick the GoFile server closest to the runner.
SERVER=$(curl -fsSL https://api.gofile.io/servers | jq -r '.data.servers[0].name // empty')
if [ -z "$SERVER" ]; then
    echo "ERROR: Could not determine a GoFile server" >&2
    exit 1
fi

# Keep the progress meter on stderr so stdout stays a single clean URL.
RESPONSE=$(curl -fsS -# -F "file=@$FILE" "https://${SERVER}.gofile.io/uploadFile")
LINK=$(printf '%s' "$RESPONSE" | jq -r '.data.downloadPage // empty')
if [ -z "$LINK" ]; then
    echo "ERROR: Upload failed or no download link was returned" >&2
    printf '%s\n' "$RESPONSE" >&2
    exit 1
fi

printf '%s\n' "$LINK"
