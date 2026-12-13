#!/bin/bash
# Compatibility layer for running UN1CA mod scripts inside ProjectDozG Tools.
# Adapted from UN1CA scripts/utils (GPL-3.0-or-later), Copyright (c) 2025 Salvo Giangreco.

CHECK_NON_EMPTY_PARAM() {
    if [ ! "$2" ]; then
        LOGE "$1 is not set!"
        return 1
    fi
    return 0
}

IS_VALID_PARTITION_NAME() {
    case "$1" in
        system|vendor|product|system_ext|odm|vendor_dlkm|odm_dlkm|system_dlkm) return 0 ;;
        *) return 1 ;;
    esac
}

LOG() {
    echo -e "$(printf '%*s%s' "${INDENT_LEVEL:-0}" "" "$1")"
}

LOGW() {
    echo -e "$1" >&2
}

LOGE() {
    echo -e "! $1" >&2
}

LOG_STEP_IN() {
    [ "$1" = "true" ] && shift
    [ "$1" ] && LOG "$1"
    export INDENT_LEVEL=$((${INDENT_LEVEL:-0} + 2))
}

LOG_STEP_OUT() {
    [ "${INDENT_LEVEL:-0}" -gt 0 ] && export INDENT_LEVEL=$((${INDENT_LEVEL:-0} - 2))
    return 0
}

ABORT() {
    [ "$1" ] && LOGE "$1"
    return 1
}

EVAL() {
    local OUT
    OUT="$(eval "$1" 2>&1)"
    if [ $? -ne 0 ]; then
        LOGE "Command returned a non-zero exit code"
        echo "$1" >&2
        echo "$OUT" >&2
        return 1
    fi
    return 0
}

_unica_system_ext_dir() {
    if [ -d "$WORK_DIR/system_ext" ] && [ ! -L "$WORK_DIR/system_ext" ]; then
        echo "$WORK_DIR/system_ext"
    elif [ -d "$WORK_DIR/system/system_ext" ] && [ ! -L "$WORK_DIR/system/system_ext" ]; then
        echo "$WORK_DIR/system/system_ext"
    else
        echo "$WORK_DIR/system/system/system_ext"
    fi
}

_unica_partition_root() {
    case "$1" in
        system_ext) _unica_system_ext_dir ;;
        *) echo "$WORK_DIR/$1" ;;
    esac
}

_unica_prop_files() {
    case "$1" in
        system) echo "$WORK_DIR/system/system/build.prop" ;;
        vendor) printf '%s\n' "$WORK_DIR/vendor/default.prop" "$WORK_DIR/vendor/build.prop" ;;
        product) echo "$WORK_DIR/product/etc/build.prop" ;;
        system_ext)
            printf '%s\n' "$(_unica_system_ext_dir)/etc/build.prop"
            ;;
        odm) echo "$WORK_DIR/odm/etc/build.prop" ;;
        vendor_dlkm)
            printf '%s\n' "$WORK_DIR/vendor_dlkm/etc/build.prop" \
                "$WORK_DIR/vendor/vendor_dlkm/etc/build.prop"
            ;;
        odm_dlkm) echo "$WORK_DIR/vendor/odm_dlkm/etc/build.prop" ;;
        system_dlkm)
            printf '%s\n' "$WORK_DIR/system_dlkm/etc/build.prop" \
                "$WORK_DIR/system/system/system_dlkm/etc/build.prop"
            ;;
        *) [ -f "$1" ] && echo "$1" ;;
    esac
}

_unica_prop_default_file() {
    case "$1" in
        system) echo "$WORK_DIR/system/system/build.prop" ;;
        vendor) echo "$WORK_DIR/vendor/build.prop" ;;
        product) echo "$WORK_DIR/product/etc/build.prop" ;;
        system_ext) echo "$(_unica_system_ext_dir)/etc/build.prop" ;;
        odm) echo "$WORK_DIR/odm/etc/build.prop" ;;
        *) echo "" ;;
    esac
}

GET_PROP() {
    local FILES PROP
    if [[ "$1" == *".prop" ]]; then
        FILES="$1"
        PROP="$2"
    else
        FILES="$(_unica_prop_files "$1")"
        PROP="$2"
    fi
    CHECK_NON_EMPTY_PARAM "PROP" "$PROP" || return 1

    local f
    while IFS= read -r f; do
        [ -f "$f" ] || continue
        sed -n "s/^$PROP=//p" "$f" | head -n 1
    done <<< "$FILES" | head -n 1
}

SET_PROP() {
    CHECK_NON_EMPTY_PARAM "PARTITION" "$1" || return 1
    CHECK_NON_EMPTY_PARAM "PROP" "$2" || return 1

    local PARTITION="$1" PROP="$2" VALUE="$3"
    local FILES f
    FILES="$(_unica_prop_files "$PARTITION")"
    local FOUND=0

    while IFS= read -r f; do
        [ -f "$f" ] || continue
        grep -q "^$PROP=" "$f" || continue
        FOUND=1
        if [ "$VALUE" = "-d" ] || [ "$VALUE" = "--delete" ]; then
            sed -i "/^$PROP=/d" "$f"
        else
            local ESCAPED="${VALUE//\\/\\\\}"
            ESCAPED="${ESCAPED//&/\\&}"
            ESCAPED="${ESCAPED//|/\\|}"
            sed -i "s|^$PROP=.*|$PROP=$ESCAPED|" "$f"
        fi
    done <<< "$FILES"

    if [ "$FOUND" -eq 0 ] && [ "$VALUE" != "-d" ] && [ "$VALUE" != "--delete" ]; then
        local FILE
        FILE="$(_unica_prop_default_file "$PARTITION")"
        if [ ! -f "$FILE" ]; then
            LOGW "File not found: $FILE"
            return 0
        fi
        echo "$PROP=$VALUE" >> "$FILE"
    fi
}

SET_PROP_IF_DIFF() {
    CHECK_NON_EMPTY_PARAM "PARTITION" "$1" || return 1
    CHECK_NON_EMPTY_PARAM "PROP" "$2" || return 1
    CHECK_NON_EMPTY_PARAM "EXPECTED" "$3" || return 1

    local CURRENT
    CURRENT="$(GET_PROP "$1" "$2")"
    [ -z "$CURRENT" ] || [ "$CURRENT" = "$3" ] || SET_PROP "$1" "$2" "$3"
}

GET_FLOATING_FEATURE_CONFIG() {
    local FILE
    if [ "$2" ]; then
        FILE="$1"
        shift
    elif [ -f "$WORK_DIR/system/system/etc/floating_feature.xml" ]; then
        FILE="$WORK_DIR/system/system/etc/floating_feature.xml"
    else
        FILE="$WORK_DIR/vendor/etc/floating_feature.xml"
    fi

    CHECK_NON_EMPTY_PARAM "CONFIG" "$1" || return 1
    [ -f "$FILE" ] || { LOGE "File not found: $FILE"; return 1; }

    grep -o -P "(?<=<$1>)[^<]+" "$FILE" 2> /dev/null || true
}

SET_FLOATING_FEATURE_CONFIG() {
    CHECK_NON_EMPTY_PARAM "CONFIG" "$1" || return 1
    CHECK_NON_EMPTY_PARAM "VALUE" "$2" || return 1

    local CONFIG="$1" VALUE="$2"
    local FILE
    if [ -f "$WORK_DIR/system/system/etc/floating_feature.xml" ]; then
        FILE="$WORK_DIR/system/system/etc/floating_feature.xml"
    else
        FILE="$WORK_DIR/vendor/etc/floating_feature.xml"
    fi

    [ -f "$FILE" ] || { LOGE "File not found: $FILE"; return 1; }

    if grep -q "<$CONFIG>" "$FILE"; then
        if [ "$VALUE" = "-d" ] || [ "$VALUE" = "--delete" ]; then
            sed -i "/<$CONFIG>/d" "$FILE"
        else
            sed -i "$(sed -n "/<${CONFIG}>/=" "$FILE") c\\    <${CONFIG}>${VALUE}</${CONFIG}>" "$FILE"
        fi
    elif [ "$VALUE" != "-d" ] && [ "$VALUE" != "--delete" ]; then
        sed -i "/<\/SecFloatingFeatureSet>/d" "$FILE"
        echo "    <${CONFIG}>${VALUE}</${CONFIG}>" >> "$FILE"
        echo "</SecFloatingFeatureSet>" >> "$FILE"
    fi
}

READ_BYTES_AT() {
    CHECK_NON_EMPTY_PARAM "FILE" "$1" || return 1
    CHECK_NON_EMPTY_PARAM "OFFSET" "$2" || return 1
    CHECK_NON_EMPTY_PARAM "BYTES" "$3" || return 1

    [ -f "$1" ] || { LOGE "File not found: $1"; return 1; }

    local READ LENGTH
    READ="$(xxd -p -l "$3" --skip "$2" "$1")"
    LENGTH="${#READ}"
    while [ "$LENGTH" -gt 0 ]; do
        echo -n "${READ:$((LENGTH - 2)):2}"
        LENGTH=$((LENGTH - 2))
    done
    echo ""
}

HEX_PATCH() {
    CHECK_NON_EMPTY_PARAM "FILE" "$1" || return 1
    CHECK_NON_EMPTY_PARAM "FROM" "$2" || return 1
    CHECK_NON_EMPTY_PARAM "TO" "$3" || return 1

    local FILE="$1" FROM="$2" TO="$3"
    [ -f "$FILE" ] || { LOGE "File not found: $FILE"; return 1; }

    FROM="${FROM// /}"
    TO="${TO// /}"
    FROM="$(tr '[:upper:]' '[:lower:]' <<< "$FROM")"
    TO="$(tr '[:upper:]' '[:lower:]' <<< "$TO")"

    if ! xxd -p -c 0 "$FILE" | grep -q "$FROM"; then
        LOGE "No \"$FROM\" match in $FILE"
        return 1
    fi
    if [ "$(echo -n "$FROM" | wc -c)" != "$(echo -n "$TO" | wc -c)" ]; then
        LOGE "Byte strings length must be equal"
        return 1
    fi

    xxd -p -c 0 "$FILE" | sed "s/$FROM/$TO/" | xxd -r -p > "$FILE.tmp"
    mv "$FILE.tmp" "$FILE"
}

DOWNLOAD_FILE() {
    CHECK_NON_EMPTY_PARAM "URL" "$1" || return 1
    CHECK_NON_EMPTY_PARAM "OUTPUT" "$2" || return 1

    mkdir -p "$(dirname "$2")"
    curl -L -f -# -o "$2" "$1"
}

GET_GALAXY_STORE_DOWNLOAD_URL() {
    CHECK_NON_EMPTY_PARAM "PACKAGE" "$1" || return 1

    local PACKAGE="$1" DEVICES OS ONEUI SYSTEMID PROTOCOL OUT REQUEST
    DEVICES=("SM-S938B" "SM-S901E" "SM-S938N")
    OS="$(GET_PROP "system" "ro.build.version.sdk")"
    ONEUI="$(GET_PROP "system" "ro.build.version.oneui")"
    SYSTEMID="$(date "+%s")"
    [ -z "$OS" ] && OS="36"
    [ -z "$ONEUI" ] && ONEUI="80000"

    PROTOCOL="<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\" ?>"
    PROTOCOL+="<SamsungProtocol networkType=\"0\" openApiVersion=\"$OS\" deviceModel=\"DEVICE\""
    PROTOCOL+=" mcc=\"262\" mnc=\"01\" csc=\"EUX\" version=\"7.7\" systemId=\"$SYSTEMID\""
    PROTOCOL+=" deviceFeature=\"locale=en_GB||abi32=armeabi-v7a:armeabi||abi64=arm64-v8a||oneUiVersion=$ONEUI\">"
    PROTOCOL+="<request id=\"2303\" numParam=\"2\">"
    PROTOCOL+="<param name=\"stduk\">0</param>"
    PROTOCOL+="<param name=\"productID\">PRODUCTID</param>"
    PROTOCOL+="</request>"
    PROTOCOL+="</SamsungProtocol>"

    local i
    for i in "${DEVICES[@]}"; do
        if [[ "$PACKAGE" =~ ^[+-]?[0-9]+$ ]]; then
            OUT="$PACKAGE"
        else
            OUT="$(curl -L -s "https://vas.samsungapps.com/stub/stubUpdateCheck.as?appId=$PACKAGE&versionCode=0&deviceId=$i&mcc=262&mnc=01&csc=EUX&sdkVer=$OS&oneUiVersion=$ONEUI&systemId=$SYSTEMID")"
            OUT="$(grep -o -P "(?<=<productId>)[^<]+" <<< "$OUT")"
        fi
        [ -z "$OUT" ] && continue

        REQUEST="${PROTOCOL//DEVICE/$i}"
        REQUEST="${REQUEST//PRODUCTID/$OUT}"
        OUT="$(curl -L -s "https://uk-odc.samsungapps.com/ods.as" -H "Content-Type: text/plain" -d "$REQUEST")"
        OUT="$(grep -o -P "(?<=<value name=\"downLoadURI\">)[^<]+" <<< "$OUT")"
        if [ -n "$OUT" ]; then
            echo "${OUT//amp;/}"
            return 0
        fi
    done

    LOGE "No download URI found for app \"$PACKAGE\""
    return 1
}

DECODE_APK() {
    CHECK_NON_EMPTY_PARAM "PARTITION" "$1" || return 1
    CHECK_NON_EMPTY_PARAM "FILE" "$2" || return 1

    local PARTITION="$1" FILE="${2#/}" OUT SRC
    OUT="$APKTOOL_DIR/$PARTITION/${FILE//system\//}"
    [ -d "$OUT" ] && return 0

    SRC="$(_unica_partition_root "$PARTITION")/$FILE"
    if [ ! -f "$SRC" ]; then
        LOGE "File not found: $SRC"
        return 1
    fi

    LOG "- Decoding /$PARTITION/$FILE"
    if ! _RUN_APKTOOL_QT d --no-debug-info -f -p "$UNICA_FW_DIR" -t "$UNICA_FW_TAG" -o "$OUT" "$SRC"; then
        LOGE "Failed to decode /$PARTITION/$FILE"
        rm -rf "$OUT"
        return 1
    fi
    echo "$PARTITION|$FILE|$OUT" >> "$UNICA_DECODED_LIST"
}

APPLY_PATCH() {
    CHECK_NON_EMPTY_PARAM "PARTITION" "$1" || return 1
    CHECK_NON_EMPTY_PARAM "FILE" "$2" || return 1
    CHECK_NON_EMPTY_PARAM "PATCH" "$3" || return 1

    local PARTITION="$1" FILE="${2#/}" PATCH="$3" TARGET
    [ -f "$PATCH" ] || { LOGE "File not found: $PATCH"; return 1; }

    DECODE_APK "$PARTITION" "$FILE" || return 1
    TARGET="$APKTOOL_DIR/$PARTITION/${FILE//system\//}"

    LOG "- Applying \"$(grep '^Subject:' "$PATCH" | sed 's/.*PATCH] //')\" to /$PARTITION/$FILE"
    if ! patch -p1 -d "$TARGET" --forward --dry-run -s < "$PATCH" > /dev/null 2>&1; then
        LOGE "Patch does not match /$PARTITION/$FILE: $PATCH"
        patch -p1 -d "$TARGET" --forward --dry-run < "$PATCH" 2>&1 |
            grep -iE 'FAILED|can.t find|Reversed' | head -n 10 >&2
        return 1
    fi
    patch -p1 -d "$TARGET" --forward --no-backup-if-mismatch -s < "$PATCH" > /dev/null || return 1
}

RUN_UNICA_PYTHON() {
    CHECK_NON_EMPTY_PARAM "PARTITION" "$1" || return 1
    CHECK_NON_EMPTY_PARAM "FILE" "$2" || return 1
    CHECK_NON_EMPTY_PARAM "SCRIPT" "$3" || return 1

    local PARTITION="$1" FILE="${2#/}" SCRIPT="$3" TARGET
    shift 3
    [ -f "$SCRIPT" ] || { LOGE "File not found: $SCRIPT"; return 1; }

    DECODE_APK "$PARTITION" "$FILE" || return 1
    TARGET="$APKTOOL_DIR/$PARTITION/${FILE//system\//}"

    PYTHONPATH="$SRC_DIR/ProjectDozG/Mods/unica_mods${PYTHONPATH:+:$PYTHONPATH}" \
        python3 "$SCRIPT" "$TARGET" "$@" || return 1
}

SMALI_PATCH() {
    CHECK_NON_EMPTY_PARAM "PARTITION" "$1" || return 1
    CHECK_NON_EMPTY_PARAM "FILE" "$2" || return 1
    CHECK_NON_EMPTY_PARAM "SMALI" "$3" || return 1
    CHECK_NON_EMPTY_PARAM "OPERATION" "$4" || return 1

    local PARTITION="$1" FILE="${2#/}" SMALI="$3" OPERATION="$4"
    local METHOD VALUE REPLACEMENT

    IS_VALID_PARTITION_NAME "$PARTITION" || { LOGE "\"$PARTITION\" is not a valid partition name"; return 1; }
    DECODE_APK "$PARTITION" "$FILE" || return 1

    case "$OPERATION" in
        null|remove|replace|replaceall|return|strip) ;;
        *) LOGE "Operation not valid: \"$OPERATION\""; return 1 ;;
    esac

    if [ "$OPERATION" = "replaceall" ]; then
        CHECK_NON_EMPTY_PARAM "VALUE" "$5" || return 1
        VALUE="$5"
        REPLACEMENT="$6"
    elif [ "$OPERATION" != "remove" ]; then
        CHECK_NON_EMPTY_PARAM "METHOD" "$5" || return 1
        METHOD="$5"
        [[ "$METHOD" =~ ^[A-Za-z0-9\$\<\-].*\(.*\).* ]] || { LOGE "Method name not valid: \"$METHOD\""; return 1; }
    fi

    if [ "$OPERATION" = "return" ]; then
        VALUE="$6"
    fi
    if [ "$OPERATION" = "replace" ]; then
        CHECK_NON_EMPTY_PARAM "VALUE" "$6" || return 1
        VALUE="$6"
        REPLACEMENT="$7"
    fi

    local FILE_PATH="$APKTOOL_DIR/$PARTITION/${FILE//system\//}"
    if [ ! -f "$FILE_PATH/$SMALI" ]; then
        local SMALI_REL="$SMALI" RESOLVED=""
        if [[ "$SMALI_REL" == smali/* || "$SMALI_REL" == smali_classes*/* ]]; then
            SMALI_REL="${SMALI_REL#*/}"
        fi
        RESOLVED="$(find "$FILE_PATH" -maxdepth 1 -type d -name 'smali*' | LC_ALL=C sort |
            while IFS= read -r d; do
                if [ -f "$d/$SMALI_REL" ]; then
                    printf '%s\n' "${d#"$FILE_PATH/"}/$SMALI_REL"
                    break
                fi
            done)"
        if [ -n "$RESOLVED" ]; then
            SMALI="$RESOLVED"
        fi
    fi
    if [ ! -f "$FILE_PATH/$SMALI" ]; then
        LOGE "Smali not found: /$PARTITION/$FILE/$SMALI"
        return 1
    elif [ "$OPERATION" = "remove" ]; then
        LOG "- Removing \"$SMALI\" from /$PARTITION/$FILE"
        rm -f "$FILE_PATH/$SMALI"
        return 0
    fi

    if ! grep '^\.method.*' "$FILE_PATH/$SMALI" | grep -q -F -- "$METHOD"; then
        LOGE "Method \"$METHOD\" not found in /$PARTITION/$FILE/$SMALI"
        return 1
    fi

    local BEFORE AFTER
    BEFORE="$(sha1sum "$FILE_PATH/$SMALI")"

    if [ "$OPERATION" = "strip" ]; then
        LOG "- Stripping method \"$METHOD\" in /$PARTITION/$FILE/$SMALI"
        awk -v FN="$METHOD" '
            BEGIN { inside = 0; skip = 0 }
            /^\.method/ && index($0, FN) { inside = 1; next }
            inside && /^\.end method/ { inside = 0; skip = 1; next }
            inside { next }
            { if (skip) { skip = 0; next } print }
        ' "$FILE_PATH/$SMALI" > "$FILE_PATH/$SMALI.tmp" && mv "$FILE_PATH/$SMALI.tmp" "$FILE_PATH/$SMALI"
    elif [ "$OPERATION" = "null" ]; then
        local RET LOC=".locals 0"
        RET="${METHOD#*)}"
        if [ "$RET" != "V" ]; then
            LOGE "Cannot nullify non-void method \"$METHOD\" in /$PARTITION/$FILE/$SMALI"
            return 1
        fi
        RET="return-void"
        LOG "- Nullifying method \"$METHOD\" in /$PARTITION/$FILE/$SMALI"
        awk -v FN="$METHOD" -v LOC="$LOC" -v RET="$RET" '
            BEGIN { inside = 0 }
            /^\.method/ && index($0, FN) { print; print "    " LOC; print "    "; print "    " RET; inside = 1; next }
            inside && /^\.end method/ { print; inside = 0; next }
            inside { next }
            { print }
        ' "$FILE_PATH/$SMALI" > "$FILE_PATH/$SMALI.tmp" && mv "$FILE_PATH/$SMALI.tmp" "$FILE_PATH/$SMALI"
    elif [ "$OPERATION" = "return" ]; then
        local RET REG LOC HEX NUM
        REG="p0"
        LOC=".locals 0"
        if [[ "$(grep '^\.method.*' "$FILE_PATH/$SMALI" | grep -F -- "$METHOD")" == *" static "* ]] && [[ "$METHOD" == *"()"* ]]; then
            REG="v0"
            LOC=".locals 1"
        fi

        RET="${METHOD#*)}"
        if [ "$RET" = "V" ]; then
            LOGE "Cannot change return value of void method \"$METHOD\" in /$PARTITION/$FILE/$SMALI"
            return 1
        elif [ "$RET" = "Ljava/lang/String;" ]; then
            VALUE="\"$VALUE\""
            RET="return-object $REG"
        elif [[ "$RET" =~ ^\[*[ZBCSIJFD]$ ]]; then
            CHECK_NON_EMPTY_PARAM "VALUE" "$VALUE" || return 1
            if [ "$RET" = "Z" ]; then
                [ "$VALUE" = "true" ] && VALUE="0x1"
                [ "$VALUE" = "false" ] && VALUE="0x0"
                if [ "$VALUE" != "0x0" ] && [ "$VALUE" != "0x1" ]; then
                    LOGE "Cannot use a constant value for method \"$METHOD\" in /$PARTITION/$FILE/$SMALI"
                    return 1
                fi
            fi
            if [[ "$VALUE" =~ ^-?[0-9]+$ ]]; then
                VALUE="0x$(printf "%x" "$VALUE")"
            fi
            if [ "$RET" = "J" ]; then
                RET="return-wide $REG"
            else
                RET="return $REG"
            fi
        else
            CHECK_NON_EMPTY_PARAM "VALUE" "$VALUE" || return 1
            [ "$VALUE" = "null" ] && VALUE="0x0"
            if [ "$VALUE" != "0x0" ]; then
                LOGE "Cannot use a constant value for method \"$METHOD\" in /$PARTITION/$FILE/$SMALI"
                return 1
            fi
            RET="return-object $REG"
        fi

        if [[ "$VALUE" =~ ^-?0x[0-9a-fA-F]+$ ]]; then
            if [[ "$VALUE" == -* ]]; then
                HEX="${VALUE#-0x}"
                NUM="$((-16#$HEX))"
            else
                HEX="${VALUE#0x}"
                NUM="$((16#$HEX))"
            fi
            if [[ "$RET" == "return-wide"* ]]; then
                VALUE="const-wide/16 $REG, $VALUE"
            elif [ "$NUM" -gt "-8" ] && [ "$NUM" -lt "8" ]; then
                VALUE="const/4 $REG, $VALUE"
            else
                VALUE="const/16 $REG, $VALUE"
            fi
        elif [[ "$VALUE" =~ ^\".*\"$ ]]; then
            VALUE="const-string $REG, $VALUE"
        else
            LOGE "Return value for method \"$METHOD\" in /$PARTITION/$FILE/$SMALI not valid: \"$VALUE\""
            return 1
        fi

        LOG "- Replacing return value of method \"$METHOD\" in /$PARTITION/$FILE/$SMALI to \"$VALUE\""
        awk -v FN="$METHOD" -v LOC="$LOC" -v VAL="$VALUE" -v RET="$RET" '
            BEGIN { inside = 0 }
            /^\.method/ && index($0, FN) { print; print "    " LOC; print ""; print "    " VAL; print ""; print "    " RET; inside = 1; next }
            inside && /^\.end method/ { print; inside = 0; next }
            inside { next }
            { print }
        ' "$FILE_PATH/$SMALI" > "$FILE_PATH/$SMALI.tmp" && mv "$FILE_PATH/$SMALI.tmp" "$FILE_PATH/$SMALI"
    elif [ "$OPERATION" = "replace" ]; then
        LOG "- Replacing value \"$VALUE\" of method \"$METHOD\" in /$PARTITION/$FILE/$SMALI with \"$REPLACEMENT\""
        awk -v FN="$METHOD" -v STR="$VALUE" -v REP="$REPLACEMENT" '
            BEGIN { inside = 0; isline = (index(REP, "\n") > 0) }
            /^\.method/ && index($0, FN) { inside = 1 }
            inside {
                if (isline) {
                    if (index($0, STR)) { gsub(/\\n/, "\n", REP); print REP; next }
                } else if ($0 ~ /^[[:space:]]*const-string(\/jumbo)?/) {
                    sub("\"" STR "\"", "\"" REP "\"")
                } else {
                    line = $0
                    gsub(/^[ \t]+|[ \t]+$/, "", line)
                    if (line == STR) {
                        match($0, /^[ \t]+/)
                        indent = substr($0, RSTART, RLENGTH)
                        $0 = indent REP
                    }
                }
            }
            inside && /^\.end method/ { inside = 0 }
            { print }
        ' "$FILE_PATH/$SMALI" > "$FILE_PATH/$SMALI.tmp" && mv "$FILE_PATH/$SMALI.tmp" "$FILE_PATH/$SMALI"
    elif [ "$OPERATION" = "replaceall" ]; then
        LOG "- Replacing all occurrences of \"$VALUE\" with \"$REPLACEMENT\" in /$PARTITION/$FILE/$SMALI"
        EVAL "sed -i \"s|$VALUE|$REPLACEMENT|g\" \"$FILE_PATH/${SMALI//$/\\$}\"" || return 1
    fi

    AFTER="$(sha1sum "$FILE_PATH/$SMALI")"
    if [ "$BEFORE" = "$AFTER" ]; then
        LOGE "Failed to patch method \"$METHOD\" in /$PARTITION/$FILE/$SMALI"
        return 1
    fi
    return 0
}

_unica_config_partition() {
    case "$1" in
        "$WORK_DIR/system_ext/"*) echo "system_ext" ;;
        "$WORK_DIR/system_dlkm/"*) echo "system_dlkm" ;;
        "$WORK_DIR/vendor_dlkm/"*) echo "vendor_dlkm" ;;
        "$WORK_DIR/odm_dlkm/"*) echo "odm_dlkm" ;;
        "$WORK_DIR/system/"*) echo "system" ;;
        "$WORK_DIR/vendor/"*) echo "vendor" ;;
        "$WORK_DIR/product/"*) echo "product" ;;
        "$WORK_DIR/odm/"*) echo "odm" ;;
        *) echo "" ;;
    esac
}

_unica_escape_fc() {
    local STRING="$1" c
    for c in . + '[' ']' '*' '?' '^' '$'; do
        STRING="${STRING//"$c"/\\$c}"
    done
    printf '%s' "$STRING"
}

_unica_norm_mode() {
    printf '%04d' "$((10#${1#0}))" 2>/dev/null || printf '%s' "$1"
}

_unica_meta_entry() {
    local SOURCE="$1" PARTITION="$2" TARGET="$3" CONFIG_PART="$4"
    local FS_CONFIG="$5" FILE_CONTEXTS="$6" IS_TOP="$7"
    local USER="$8" GROUP="$9" MODE="${10}" LABEL="${11}"

    local ENTRY="${TARGET#"$WORK_DIR"/}"
    local SKEY="${ENTRY//system\/system\//system/}"
    local SRC_FS SRC_FC LINE FS_LINE FC_LINE

    SRC_FS="$SOURCE/fs_config-$PARTITION"
    [ -f "$SRC_FS" ] || SRC_FS="$SOURCE/fs_config-$CONFIG_PART"
    SRC_FC="$SOURCE/file_context-$PARTITION"
    [ -f "$SRC_FC" ] || SRC_FC="$SOURCE/file_context-$CONFIG_PART"

    if [ "$IS_TOP" = "true" ] && [ -n "$USER" ] && [ -n "$GROUP" ] && [ -n "$MODE" ]; then
        FS_LINE="$ENTRY $(printf '%s' "$USER") $(printf '%s' "$GROUP") $(_unica_norm_mode "$MODE") capabilities=0x0"
    elif [ -f "$SRC_FS" ]; then
        LINE="$(awk -v k="$SKEY" '$1 == k { print; exit }' "$SRC_FS")"
        [ -n "$LINE" ] && FS_LINE="$ENTRY ${LINE#* }"
    fi

    if [ -z "$FS_LINE" ]; then
        local M="0644"
        if [ -d "$TARGET" ]; then M="0755"; else
            case "$ENTRY" in */bin/*) M="0755" ;; esac
        fi
        local G="0"
        case "$CONFIG_PART" in vendor|odm|vendor_dlkm|odm_dlkm) G="2000" ;; esac
        FS_LINE="$ENTRY 0 $G $M capabilities=0x0"
    fi

    if ! grep -q -F "$ENTRY " "$FS_CONFIG" 2> /dev/null; then
        printf '%s\n' "$FS_LINE" >> "$FS_CONFIG"
    fi

    local ESC_ENTRY="/$(_unica_escape_fc "$ENTRY")"
    if [ "$IS_TOP" = "true" ] && [ -n "$LABEL" ]; then
        FC_LINE="$ESC_ENTRY $LABEL"
    elif [ -f "$SRC_FC" ]; then
        LINE="$(K="$ESC_ENTRY" awk '$1 == ENVIRON["K"] { print; exit }' "$SRC_FC")"
        if [ -z "$LINE" ]; then
            LINE="$(K="/$SKEY" awk '
                { p = $1; gsub(/\\/, "", p); if (p == ENVIRON["K"]) { print; exit } }
            ' "$SRC_FC")"
        fi
        [ -n "$LINE" ] && FC_LINE="$ESC_ENTRY ${LINE#* }"
    fi

    if [ -z "$FC_LINE" ]; then
        local DEFAULT_LABEL="u:object_r:system_file:s0"
        case "$CONFIG_PART" in vendor|odm|vendor_dlkm|odm_dlkm) DEFAULT_LABEL="u:object_r:vendor_file:s0" ;; esac
        FC_LINE="$ESC_ENTRY $DEFAULT_LABEL"
    fi

    if ! grep -q -F "$ESC_ENTRY " "$FILE_CONTEXTS" 2> /dev/null; then
        printf '%s\n' "$FC_LINE" >> "$FILE_CONTEXTS"
    fi
}

_unica_apply_metadata() {
    local SOURCE="$1" PARTITION="$2" TARGET="$3" FROM="$4"
    local USER="$5" GROUP="$6" MODE="$7" LABEL="$8"

    TARGET="${TARGET%/.}"
    local CONFIG_PART
    CONFIG_PART="$(_unica_config_partition "$TARGET")"
    [ -n "$CONFIG_PART" ] || return 0

    local FS_CONFIG="$WORK_DIR/config/${CONFIG_PART}_fs_config"
    local FILE_CONTEXTS="$WORK_DIR/config/${CONFIG_PART}_file_contexts"
    mkdir -p "$WORK_DIR/config"
    touch "$FS_CONFIG" "$FILE_CONTEXTS"

    if [ -n "$FROM" ] && [ -d "$FROM" ]; then
        FROM="${FROM%/.}"
        local ITEM ITEM_DST
        while IFS= read -r ITEM; do
            ITEM_DST="$TARGET${ITEM#"$FROM"}"
            if [ "$ITEM" = "$FROM" ]; then
                _unica_meta_entry "$SOURCE" "$PARTITION" "$ITEM_DST" "$CONFIG_PART" \
                    "$FS_CONFIG" "$FILE_CONTEXTS" true "$USER" "$GROUP" "$MODE" "$LABEL"
            else
                _unica_meta_entry "$SOURCE" "$PARTITION" "$ITEM_DST" "$CONFIG_PART" \
                    "$FS_CONFIG" "$FILE_CONTEXTS" false "" "" "" ""
            fi
        done < <(find "$FROM")
    else
        _unica_meta_entry "$SOURCE" "$PARTITION" "$TARGET" "$CONFIG_PART" \
            "$FS_CONFIG" "$FILE_CONTEXTS" true "$USER" "$GROUP" "$MODE" "$LABEL"
    fi
}

ADD_TO_WORK_DIR() {
    CHECK_NON_EMPTY_PARAM "SOURCE" "$1" || return 1
    CHECK_NON_EMPTY_PARAM "PARTITION" "$2" || return 1
    CHECK_NON_EMPTY_PARAM "FILE" "$3" || return 1

    local SOURCE="$1" PARTITION="$2" FILE="${3#/}"
    local USER="$4" GROUP="$5" MODE="$6" LABEL="$7" SRC DST META_SRC=""

    if [ ! -d "$SOURCE" ]; then
        if [[ "$SOURCE" == */* ]]; then
            SOURCE="$FW_DIR/${SOURCE/\//_}"
        else
            SOURCE="$SRC_DIR/prebuilts/samsung/$SOURCE"
        fi
    fi
    [ -d "$SOURCE" ] || { LOGE "Folder not found: $SOURCE"; return 1; }
    IS_VALID_PARTITION_NAME "$PARTITION" || { LOGE "\"$PARTITION\" is not a valid partition name"; return 1; }

    case "$PARTITION" in
        system)
            if [ -d "$SOURCE/system/system" ]; then
                SRC="$SOURCE/system/$FILE"
                DST="$WORK_DIR/system/$FILE"
            else
                FILE="${FILE#system/}"
                SRC="$SOURCE/system/$FILE"
                DST="$WORK_DIR/system/system/$FILE"
            fi
            ;;
        system_ext)
            if [ -d "$SOURCE/system_ext" ]; then
                SRC="$SOURCE/system_ext/$FILE"
            elif [ -d "$SOURCE/system/system/system_ext" ]; then
                SRC="$SOURCE/system/system/system_ext/$FILE"
            else
                SRC="$SOURCE/system/system_ext/$FILE"
            fi
            DST="$(_unica_partition_root system_ext)/$FILE"
            ;;
        *)
            SRC="$SOURCE/$PARTITION/$FILE"
            DST="$WORK_DIR/$PARTITION/$FILE"
            ;;
    esac

    mkdir -p "$(dirname "$DST")"
    if [ ! -e "$SRC" ] && [ ! -L "$SRC" ] && [ -e "$SRC.00" ]; then
        LOG "- Adding $(sed -e "s|$WORK_DIR||" -e "s|/\.||" <<< "$DST") from ${SOURCE//$SRC_DIR\//}"
        cat "$SRC."[0-9][0-9] > "$DST"
    elif [ ! -e "$SRC" ] && [ ! -L "$SRC" ]; then
        LOGE "File not found: $SRC"
        return 1
    elif [ -d "$SRC" ]; then
        mkdir -p "$DST"
        cp -a "$SRC/." "$DST/"
        META_SRC="$SRC"
    else
        cp -a -f "$SRC" "$DST"
        META_SRC="$SRC"
    fi

    _unica_apply_metadata "$SOURCE" "$PARTITION" "$DST" "$META_SRC" \
        "$USER" "$GROUP" "$MODE" "$LABEL"
    return 0
}

DELETE_FROM_WORK_DIR() {
    CHECK_NON_EMPTY_PARAM "PARTITION" "$1" || return 1
    CHECK_NON_EMPTY_PARAM "FILE" "$2" || return 1

    local PARTITION="$1" FILE="${2#/}" PATH_FILE
    IS_VALID_PARTITION_NAME "$PARTITION" || { LOGE "\"$PARTITION\" is not a valid partition name"; return 1; }

    PATH_FILE="$(_unica_partition_root "$PARTITION")/$FILE"
    if [ ! -e "$PATH_FILE" ] && [ ! -L "$PATH_FILE" ]; then
        LOGW "File not found: $PATH_FILE"
        return 0
    fi
    rm -rf "$PATH_FILE"

    local CONFIG_PART ENTRY ESC
    CONFIG_PART="$(_unica_config_partition "$PATH_FILE")"
    if [ -n "$CONFIG_PART" ]; then
        ENTRY="${PATH_FILE#"$WORK_DIR"/}"
        ESC="/$(_unica_escape_fc "$ENTRY")"
        awk -v p="$ENTRY" '$1 != p && index($1, p "/") != 1' \
            "$WORK_DIR/config/${CONFIG_PART}_fs_config" > "$WORK_DIR/config/${CONFIG_PART}_fs_config.tmp" &&
            mv -f "$WORK_DIR/config/${CONFIG_PART}_fs_config.tmp" "$WORK_DIR/config/${CONFIG_PART}_fs_config"
        P="$ESC" awk '$1 != ENVIRON["P"] && index($1, ENVIRON["P"] "/") != 1' \
            "$WORK_DIR/config/${CONFIG_PART}_file_contexts" > "$WORK_DIR/config/${CONFIG_PART}_file_contexts.tmp" &&
            mv -f "$WORK_DIR/config/${CONFIG_PART}_file_contexts.tmp" "$WORK_DIR/config/${CONFIG_PART}_file_contexts"
    fi
    return 0
}

SET_METADATA() {
    CHECK_NON_EMPTY_PARAM "PARTITION" "$1" || return 1
    CHECK_NON_EMPTY_PARAM "FILE" "$2" || return 1
    CHECK_NON_EMPTY_PARAM "USER" "$3" || return 1
    CHECK_NON_EMPTY_PARAM "GROUP" "$4" || return 1
    CHECK_NON_EMPTY_PARAM "MODE" "$5" || return 1
    CHECK_NON_EMPTY_PARAM "LABEL" "$6" || return 1

    local PARTITION="$1" FILE="${2#/}" USER="$3" GROUP="$4" MODE="$5" LABEL="$6"
    local TARGET CONFIG_PART ENTRY ESC FS_CONFIG FILE_CONTEXTS

    case "$PARTITION" in
        system)
            if [ "${FILE#system/}" != "$FILE" ]; then
                TARGET="$WORK_DIR/system/$FILE"
            else
                TARGET="$WORK_DIR/system/system/$FILE"
            fi
            ;;
        system_ext) TARGET="$(_unica_system_ext_dir)/$FILE" ;;
        *) TARGET="$WORK_DIR/$PARTITION/$FILE" ;;
    esac

    CONFIG_PART="$(_unica_config_partition "$TARGET")"
    [ -n "$CONFIG_PART" ] || return 0
    FS_CONFIG="$WORK_DIR/config/${CONFIG_PART}_fs_config"
    FILE_CONTEXTS="$WORK_DIR/config/${CONFIG_PART}_file_contexts"
    mkdir -p "$WORK_DIR/config"
    touch "$FS_CONFIG" "$FILE_CONTEXTS"

    ENTRY="${TARGET#"$WORK_DIR"/}"
    ESC="/$(_unica_escape_fc "$ENTRY")"

    sed -i "\|^$ENTRY |d" "$FS_CONFIG"
    printf '%s %s %s %s capabilities=0x0\n' "$ENTRY" "$USER" "$GROUP" "$(_unica_norm_mode "$MODE")" >> "$FS_CONFIG"
    sed -i "\|^$ESC |d" "$FILE_CONTEXTS"
    printf '%s %s\n' "$ESC" "$LABEL" >> "$FILE_CONTEXTS"
    return 0
}

READ_AND_APPLY_PROPS() {
    local MODPATH="$1" f PARTITION l
    while IFS= read -r f; do
        PARTITION="$(basename "$f" | sed 's/.prop//')"
        IS_VALID_PARTITION_NAME "$PARTITION" || continue
        while IFS= read -r l; do
            [[ "$l" == "#"* ]] || [ -z "$l" ] && continue
            if grep -q -F "=" <<< "$l"; then
                if [ -z "$(cut -d "=" -f 2- -s <<< "$l")" ]; then
                    SET_PROP "$PARTITION" "$(cut -d "=" -f 1 -s <<< "$l")" --delete
                else
                    SET_PROP "$PARTITION" "$(cut -d "=" -f 1 -s <<< "$l")" "$(cut -d "=" -f 2- -s <<< "$l")"
                fi
            else
                LOGE "Malformed string in $f: \"$l\""
                return 1
            fi
        done < "$f"
    done < <(find "$MODPATH" -maxdepth 1 -type f -name "*.prop")
    return 0
}

_APPLY_SMALI_PATCH_TARGET() {
    local PATCHES_PATH="$1" TARGET="$2" PARTITION FILE p
    PARTITION="$(cut -d "/" -f 1 -s <<< "$TARGET")"
    IS_VALID_PARTITION_NAME "$PARTITION" || { LOGE "\"$PARTITION\" is not a valid partition name"; return 1; }
    FILE="$TARGET"
    [[ "$PARTITION" != "system" ]] && FILE="$(cut -d "/" -f 2- -s <<< "$FILE")"
    while IFS= read -r p; do
        APPLY_PATCH "$PARTITION" "$FILE" "$p" || return 1
    done < <(find "$PATCHES_PATH/$TARGET" -type f -name "*.patch" | sort -n)
    return 0
}

APPLY_SMALI_PATCHES() {
    local PATCHES_PATH="$1"
    if [ "$2" ]; then
        _APPLY_SMALI_PATCH_TARGET "$PATCHES_PATH" "$2"
        return $?
    fi

    local TARGET
    while IFS= read -r TARGET; do
        _APPLY_SMALI_PATCH_TARGET "$PATCHES_PATH" "$TARGET" || return 1
    done < <(find "$PATCHES_PATH" -type d \( -name "*.apk" -o -name "*.jar" \) | sed "s|$PATCHES_PATH/||" | LC_ALL=C sort)
    return 0
}

UNICA_REBUILD_ARTIFACTS() {
    [ -s "$UNICA_DECODED_LIST" ] || return 0

    local PART FILE OUT TMP DEST RC=0
    while IFS='|' read -r PART FILE OUT; do
        [ -d "$OUT" ] || continue

        DEST="$(_unica_partition_root "$PART")/$FILE"
        if [ ! -e "$DEST" ]; then
            LOGW "Skipping rebuild of deleted /$PART/$FILE"
            rm -rf "$OUT"
            continue
        fi

        TMP="$UNICA_BUILD_DIR/$PART/${FILE//\//_}"
        mkdir -p "$(dirname "$TMP")"

        LOG "- Rebuilding /$PART/$FILE"
        if ! _RUN_APKTOOL_QT b -p "$UNICA_FW_DIR" -o "$TMP" "$OUT"; then
            LOGE "Failed to rebuild /$PART/$FILE"
            RC=1
            continue
        fi

        case "$TMP" in
            *.apk) _SIGN_APK_QT "$TMP" || { LOGE "Failed to sign $TMP"; RC=1; continue; } ;;
            *.jar)
                if command -v zipalign > /dev/null 2>&1; then
                    zipalign -f -p 4 "$TMP" "$TMP.aligned" > /dev/null 2>&1 && mv -f "$TMP.aligned" "$TMP"
                fi
                ;;
        esac

        cp -f "$TMP" "$DEST"
        rm -rf "${DEST%.*}.oat" "${DEST}.prof" "${DEST}.bprof"
        rm -rf "$OUT"
    done < <(sort -u "$UNICA_DECODED_LIST")

    return "$RC"
}
