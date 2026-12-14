#!/bin/bash

source "$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)/scripts/lib/common.sh"

MERGE_XML_SNIPPET() {
    local TARGET="$1" SNIPPET="$2"
    local INSTRUCTION CONTENT PATTERN
    INSTRUCTION="$(head -n 1 "$SNIPPET")"
    CONTENT="$(tail -n +2 "$SNIPPET")"
    case "$INSTRUCTION" in
        */a) PATTERN="${INSTRUCTION%/a}" ;;
        */i) PATTERN="${INSTRUCTION%/i}" ;;
        *)
            echo -e "! Unsupported XML snippet instruction: $INSTRUCTION"
            return 1
            ;;
    esac
    PATTERN="${PATTERN#/}"
    python3 - "$TARGET" "$PATTERN" "$CONTENT" "${INSTRUCTION: -1}" <<'PY'
import sys

target, pattern, content, mode = sys.argv[1:5]
with open(target) as f:
    lines = f.readlines()
matches = [i for i, line in enumerate(lines) if pattern in line]
if len(matches) != 1:
    raise SystemExit(f"{target}: expected 1 line matching {pattern!r}, found {len(matches)}")
lines.insert(matches[0] + (1 if mode == "a" else 0), content + "\n")
with open(target, "w") as f:
    f.writelines(lines)
PY
}

_SETTINGS_INJECT_SMALI_CODE() {
    local FILE="$1" SIGNATURE="$2" MIN_LOCALS="$3" MIN_REGISTERS="$4" CODE="$5"
    local TMP_FILE="${FILE}.settings_tmp"

    awk -v signature="$SIGNATURE" -v min_locals="$MIN_LOCALS" \
        -v min_registers="$MIN_REGISTERS" -v code="$CODE" '
        function emit_code(    count, lines, i) {
            count = split(code, lines, "\n")
            print ""
            for (i = 1; i <= count; i++) print lines[i]
        }
        index($0, ".method ") == 1 && index($0, signature) > 0 {
            in_method = 1
            methods++
        }
        in_method && /^[[:space:]]*\.locals[[:space:]]+[0-9]+[[:space:]]*$/ {
            line = $0
            sub(/^[[:space:]]*\.locals[[:space:]]+/, "", line)
            count = line + 0
            if (count < min_locals) {
                sub(/[0-9]+/, min_locals, $0)
            }
            print
            emit_code()
            inserted++
            in_method = 0
            next
        }
        in_method && /^[[:space:]]*\.registers[[:space:]]+[0-9]+[[:space:]]*$/ {
            line = $0
            sub(/^[[:space:]]*\.registers[[:space:]]+/, "", line)
            count = line + 0
            if (count < min_registers) {
                sub(/[0-9]+/, min_registers, $0)
            }
            print
            emit_code()
            inserted++
            in_method = 0
            next
        }
        in_method && /^[[:space:]]*\.end method([[:space:]]*)$/ { in_method = 0 }
        { print }
        END {
            if (methods != 1 || inserted != 1) exit 2
        }
    ' "$FILE" > "$TMP_FILE" || {
        rm -f "$TMP_FILE"
        echo "! Could not locate one register declaration in $SIGNATURE ($FILE)"
        return 1
    }
    mv -f "$TMP_FILE" "$FILE"
}

_SETTINGS_APPLY_TEXT_HUNKS() {
    local BRANCH="$1" ARTIFACT="$2" ROOT="$3" MANIFEST="$4" WORK_TMP="$5"
    local RECORD REL_PATH SOURCE_NAME OLD_B64 NEW_B64 TARGET OLD_FILE NEW_FILE OUT_FILE
    OLD_FILE="$WORK_TMP/edit.old"
    NEW_FILE="$WORK_TMP/edit.new"
    OUT_FILE="$WORK_TMP/edit.out"

    jq -e --arg branch "$BRANCH" --arg artifact "$ARTIFACT" \
        '.format == 2 and .branch == $branch and .artifact == $artifact' \
        "$MANIFEST" >/dev/null || {
        echo "! Invalid Settings conversion manifest: $MANIFEST"
        return 1
    }

    while IFS=$'\t' read -r REL_PATH SOURCE_NAME OLD_B64 NEW_B64; do
        [ -n "$REL_PATH" ] || continue
        TARGET="$(find "$ROOT" -type f -path "*/${REL_PATH#*/}" -print -quit)"
        if [ -z "$TARGET" ]; then
            echo "! Settings Smali file not found: $REL_PATH"
            return 1
        fi
        printf '%s' "$OLD_B64" | base64 --decode > "$OLD_FILE" || return 1
        printf '%s' "$NEW_B64" | base64 --decode > "$NEW_FILE" || return 1

        awk -v old_file="$OLD_FILE" -v new_file="$NEW_FILE" '
            function slurp(path, text, line) {
                while ((getline line < path) > 0) text = text line "\n"
                close(path)
                return text
            }
            function count_text(text, needle,    rest, position, count) {
                count = 0
                rest = text
                while ((position = index(rest, needle)) > 0) {
                    count++
                    rest = substr(rest, position + length(needle))
                }
                return count
            }
            BEGIN {
                old = slurp(old_file)
                new = slurp(new_file)
            }
            { text = text $0 "\n" }
            END {
                old_count = count_text(text, old)
                if (old_count == 1) {
                    position = index(text, old)
                    printf "%s%s%s", substr(text, 1, position - 1), new, \
                        substr(text, position + length(old))
                    exit 0
                }
                new_count = count_text(text, new)
                if (old_count == 0 && new_count == 1) {
                    printf "%s", text
                    exit 0
                }
                printf "text anchor mismatch: old=%d new=%d\n", old_count, new_count > "/dev/stderr"
                exit 2
            }
        ' "$TARGET" > "$OUT_FILE" || {
            echo "! Settings edit failed: $ARTIFACT/$REL_PATH ($SOURCE_NAME)"
            return 1
        }
        mv -f "$OUT_FILE" "$TARGET" || return 1
    done < <(jq -r '.edits[] as $edit | $edit.hunks[] | [$edit.path, $edit.source, (.old | @base64), (.new | @base64)] | @tsv' "$MANIFEST")
}

_SETTINGS_INSTALL_OVERLAYS() {
    local ARTIFACT="$1" ROOT="$2" CONVERTED_DIR="$3" MANIFEST="$4"
    local REL_PATH BASE_HASH FINAL_HASH REL_CLASS SOURCE TARGET HASH PREFERRED LAST_DEX

    while IFS=$'\t' read -r REL_PATH BASE_HASH FINAL_HASH; do
        [ -n "$REL_PATH" ] || continue
        REL_CLASS="${REL_PATH#*/}"
        SOURCE="$CONVERTED_DIR/overlays/$REL_CLASS"
        if [ ! -f "$SOURCE" ]; then
            echo "! Converted Settings overlay missing: $SOURCE"
            return 1
        fi
        HASH="$(sha256sum "$SOURCE" | awk '{print $1}')"
        if [ "$HASH" != "$BASE_HASH" ]; then
            echo "! Converted Settings overlay checksum mismatch: $SOURCE"
            return 1
        fi

        TARGET="$(find "$ROOT" -type f -path "*/$REL_CLASS" -print -quit)"
        if [ -n "$TARGET" ]; then
            HASH="$(sha256sum "$TARGET" | awk '{print $1}')"
            if [ "$HASH" != "$BASE_HASH" ] && [ "$HASH" != "$FINAL_HASH" ]; then
                echo "! Existing class conflicts with converted upstream class: $TARGET"
                return 1
            fi
            continue
        fi

        PREFERRED="${REL_PATH%%/*}"
        if [ -d "$ROOT/$PREFERRED" ]; then
            LAST_DEX="$ROOT/$PREFERRED"
        else
            LAST_DEX="$(find "$ROOT" -mindepth 1 -maxdepth 1 -type d \
                \( -name smali -o -name 'smali_classes[0-9]*' \) -print | sort -V | tail -n 1)"
        fi
        if [ -z "$LAST_DEX" ]; then
            echo "! No decoded Smali dex directory in $ROOT"
            return 1
        fi
        TARGET="$LAST_DEX/$REL_CLASS"
        mkdir -p "$(dirname "$TARGET")"
        cp -f "$SOURCE" "$TARGET" || return 1
    done < <(jq -r '.new_classes[] | [.path, .sha256, .final_sha256] | @tsv' "$MANIFEST")
}

_SETTINGS_VERIFY_OVERLAYS() {
    local ROOT="$1" MANIFEST="$2" REL_PATH EXPECTED_HASH TARGET ACTUAL_HASH
    while IFS=$'\t' read -r REL_PATH EXPECTED_HASH; do
        [ -n "$REL_PATH" ] || continue
        TARGET="$(find "$ROOT" -type f -path "*/${REL_PATH#*/}" -print -quit)"
        if [ -z "$TARGET" ]; then
            echo "! Converted Settings class not found after edits: $REL_PATH"
            return 1
        fi
        ACTUAL_HASH="$(sha256sum "$TARGET" | awk '{print $1}')"
        if [ "$ACTUAL_HASH" != "$EXPECTED_HASH" ]; then
            echo "! Converted Settings class did not reach expected content: $TARGET"
            return 1
        fi
    done < <(jq -r '.new_classes[] | [.path, .final_sha256] | @tsv' "$MANIFEST")
}

_SETTINGS_APPLY_GOOGLE_PHOTOS() {
    local ROOT="$1"
    local FILE="$ROOT/smali/android/app/ApplicationPackageManager.smali"
    local TMP_FILE="$FILE.settings_tmp" FIELD ARRAY_INIT HOOK LABEL SUFFIX

    if [ ! -f "$FILE" ]; then
        FILE="$(find "$ROOT" -type f -name ApplicationPackageManager.smali -print -quit)"
    fi
    if [ -z "$FILE" ] || [ ! -f "$FILE" ]; then
        echo "! ApplicationPackageManager.smali not found in $ROOT"
        return 1
    fi
    TMP_FILE="$FILE.settings_tmp"

    FIELD='.field private static final blacklist FEATURES_NEXUS:[Ljava/lang/String;'
    if ! grep -Fqx "$FIELD" "$FILE"; then
        awk -v field="$FIELD" '
            !inserted && /^\.field / { print field; inserted = 1 }
            { print }
            END { if (!inserted) exit 2 }
        ' "$FILE" > "$TMP_FILE" || {
            rm -f "$TMP_FILE"
            echo "! No field section found in $FILE"
            return 1
        }
        mv -f "$TMP_FILE" "$FILE" || return 1
    fi

    if ! grep -Fq -- '->FEATURES_NEXUS:[Ljava/lang/String;' "$FILE"; then
        ARRAY_INIT="$(cat <<'EOF'
    const-string v0, "com.google.android.feature.GOOGLE_BUILD"
    const-string v1, "com.google.android.feature.GOOGLE_EXPERIENCE"
    const-string v2, "com.google.android.apps.photos.NEXUS_PRELOAD"
    const-string v3, "com.google.android.apps.photos.nexus_preload"
    const-string v4, "com.google.android.feature.PIXEL_EXPERIENCE"
    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;
    move-result-object v0
    sput-object v0, Landroid/app/ApplicationPackageManager;->FEATURES_NEXUS:[Ljava/lang/String;
EOF
)"
        _SETTINGS_INJECT_SMALI_CODE "$FILE" '<clinit>()V' 5 5 "$ARRAY_INIT" || return 1
    fi

    if grep -Fq 'persist.sys.unica.gphotos' "$FILE" && \
        grep -Fq 'FEATURES_NEXUS:[Ljava/lang/String;' "$FILE"; then
        return 0
    fi

    LABEL=cond_unica_gphotos_continue
    SUFFIX=1
    while grep -Fq ":$LABEL" "$FILE"; do
        LABEL="cond_unica_gphotos_continue_$SUFFIX"
        SUFFIX=$((SUFFIX + 1))
    done
    HOOK="$(cat <<EOF
    invoke-static {}, Landroid/app/ActivityThread;->currentPackageName()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :$LABEL
    const-string/jumbo v1, "persist.sys.unica.gphotos"
    const/4 v2, 0x1
    invoke-static {v1, v2}, Landroid/os/SemSystemProperties;->getBoolean(Ljava/lang/String;Z)Z
    move-result v1
    if-eqz v1, :$LABEL
    const-string v1, "com.google.android.apps.photos"
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :$LABEL
    sget-object v0, Landroid/app/ApplicationPackageManager;->FEATURES_NEXUS:[Ljava/lang/String;
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v0
    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :$LABEL
    const/4 v2, 0x1
    return v2
    :$LABEL
EOF
)"
    _SETTINGS_INJECT_SMALI_CODE "$FILE" \
        'hasSystemFeature(Ljava/lang/String;I)Z' 3 6 "$HOOK"
}

_SETTINGS_APPLY_UPSTREAM_EDITS() {
    local BRANCH="$1" ARTIFACT="$2" ROOT="$3"
    local CONVERTED_DIR="$QT_DIR/ProjectDozG/Mods/settings/upstream/converted/$BRANCH/$ARTIFACT"
    local MANIFEST="$CONVERTED_DIR/direct_edits.json"
    local WORK_TMP="$4" SPECIAL TOTAL_EDITS

    if [ ! -f "$MANIFEST" ]; then
        echo "! Converted Settings manifest missing: $MANIFEST"
        return 1
    fi
    _SETTINGS_INSTALL_OVERLAYS "$ARTIFACT" "$ROOT" "$CONVERTED_DIR" "$MANIFEST" || return 1
    _SETTINGS_APPLY_TEXT_HUNKS "$BRANCH" "$ARTIFACT" "$ROOT" "$MANIFEST" "$WORK_TMP" || return 1
    _SETTINGS_VERIFY_OVERLAYS "$ROOT" "$MANIFEST" || return 1

    while IFS= read -r SPECIAL; do
        case "$SPECIAL" in
            google_photos) [ "$ARTIFACT" = framework ] && _SETTINGS_APPLY_GOOGLE_PHOTOS "$ROOT" || return 1 ;;
            *) echo "! Unsupported converted Settings edit: $SPECIAL"; return 1 ;;
        esac
    done < <(jq -r '.special_edits[]?' "$MANIFEST")
}

PATCH_SETTINGS_FRAMEWORK_SERVICES() {
    if [ "$#" -ne 2 ]; then
        echo -e "Usage: ${FUNCNAME[0]} <EXTRACTED_FIRM_DIR> <SDK_FULL>"
        return 1
    fi

    local EXTRACTED_FIRM_DIR="$1" SDK_FULL="$2" UPSTREAM_BRANCH FRAMEWORK_DIR
    case "$SDK_FULL" in
        36.1) UPSTREAM_BRANCH="sixteen-qpr2" ;;
        37|37.*) UPSTREAM_BRANCH="seventeen" ;;
        *)
            echo "- No framework/services Settings edits for SDK '${SDK_FULL:-unset}'. Skipping."
            return 0
            ;;
    esac

    FRAMEWORK_DIR="$EXTRACTED_FIRM_DIR/system/system/framework"
    local FRAMEWORK_JAR="$FRAMEWORK_DIR/framework.jar"
    local SERVICES_JAR="$FRAMEWORK_DIR/services.jar"
    local BASE_WORK="${WORK_DIR:-${QT_DIR}/WORK}"
    local WORK_TMP="$BASE_WORK/settings_framework_services"
    local DECODE_DIR="$WORK_TMP/decoded" REBUILD_DIR="$WORK_TMP/rebuilt"
    local CHECK_ARTIFACT

    for CHECK_ARTIFACT in "$FRAMEWORK_JAR" "$SERVICES_JAR"; do
        if [ ! -f "$CHECK_ARTIFACT" ]; then
            echo "! Settings upstream artifact not found: $CHECK_ARTIFACT"
            return 1
        fi
    done

    rm -rf "$WORK_TMP"
    mkdir -p "$DECODE_DIR" "$REBUILD_DIR"
    DECOMPILE "$APKTOOL" "$FRAMEWORK_DIR" "$FRAMEWORK_JAR" "$DECODE_DIR" || {
        rm -rf "$WORK_TMP"
        return 1
    }
    DECOMPILE "$APKTOOL" "$FRAMEWORK_DIR" "$SERVICES_JAR" "$DECODE_DIR" || {
        rm -rf "$WORK_TMP"
        return 1
    }

    _SETTINGS_APPLY_UPSTREAM_EDITS "$UPSTREAM_BRANCH" framework "$DECODE_DIR/framework" "$WORK_TMP" || {
        rm -rf "$WORK_TMP"
        return 1
    }
    _SETTINGS_APPLY_UPSTREAM_EDITS "$UPSTREAM_BRANCH" services "$DECODE_DIR/services" "$WORK_TMP" || {
        rm -rf "$WORK_TMP"
        return 1
    }

    RECOMPILE "$APKTOOL" "$FRAMEWORK_DIR" "$DECODE_DIR/framework" "$REBUILD_DIR" || {
        rm -rf "$WORK_TMP"
        return 1
    }
    RECOMPILE "$APKTOOL" "$FRAMEWORK_DIR" "$DECODE_DIR/services" "$REBUILD_DIR" || {
        rm -rf "$WORK_TMP"
        return 1
    }
    if [ ! -f "$REBUILD_DIR/framework.jar" ] || [ ! -f "$REBUILD_DIR/services.jar" ]; then
        echo "! Settings upstream edits did not produce both rebuilt framework jars."
        rm -rf "$WORK_TMP"
        return 1
    fi

    mv -f "$REBUILD_DIR/framework.jar" "$FRAMEWORK_JAR" || {
        rm -rf "$WORK_TMP"
        return 1
    }
    mv -f "$REBUILD_DIR/services.jar" "$SERVICES_JAR" || {
        rm -rf "$WORK_TMP"
        return 1
    }
    rm -rf "$WORK_TMP"
    echo "- Settings upstream framework/services edits applied ($UPSTREAM_BRANCH)."
}

PATCH_SEC_SETTINGS() {
    echo " "
    echo -e "Patch SecSettings"
    echo -e "Processing..."

    if [ "$#" -ne 1 ]; then
        echo -e "Usage: ${FUNCNAME[0]} <EXTRACTED_FIRM_DIR>"
        return 1
    fi
    SHOW_MODULE_PROP Mods settings

    local EXTRACTED_FIRM_DIR="$1"
    local SDK_FULL OVERLAY_DIR
    SDK_FULL="$(GET_PROP "$EXTRACTED_FIRM_DIR" "system" "ro.build.version.sdk_full")"

    case "$SDK_FULL" in
        36.1) OVERLAY_DIR="SecSettings.apk" ;;
        37|37.*) OVERLAY_DIR="SecSettings-37.apk" ;;
        *)
            echo -e "- SecSettings patch only targets ro.build.version.sdk_full=36.1 or 37.x (found: '${SDK_FULL:-unset}'). Skipping."
            return 0
            ;;
    esac

    PATCH_SETTINGS_FRAMEWORK_SERVICES "$EXTRACTED_FIRM_DIR" "$SDK_FULL" || return 1

    local TARGET_DIR="${EXTRACTED_FIRM_DIR}/system/system/priv-app/SecSettings"
    local INPUT_APK="${TARGET_DIR}/SecSettings.apk"
    local MOD_DIR="${QT_DIR}/ProjectDozG/Mods/settings/${OVERLAY_DIR}"
    local APKTOOL_JAR="${QT_DIR}/external-bin/java/apktool.jar"
    local FW_DIR="${QT_DIR}/external-bin/java/apktool/framework"
    local SIGNAPK_JAR="${QT_DIR}/external-bin/signapk/signapk.jar"
    local SIGNAPK_BIN="${QT_DIR}/external-bin/signapk/signapk"
    local CERT_PEM="${QT_DIR}/security/aosp_platform.x509.pem"
    local KEY_PK8="${QT_DIR}/security/aosp_platform.pk8"
    local TAG="ONEUI"
    local BASE_WORK="${WORK_DIR:-${QT_DIR}/work}"
    local WORK_TMP="${BASE_WORK}/secsettings_tmp"
    local OUT_APK="${WORK_TMP}/SecSettings_patched.apk"

    if [ ! -f "$INPUT_APK" ]; then
        echo -e "! Warning: SecSettings.apk not found at $INPUT_APK. Skipping."
        return 0
    fi

    if [ ! -d "$MOD_DIR" ]; then
        echo -e "! Warning: Settings mod directory not found at $MOD_DIR. Skipping."
        return 0
    fi

    rm -rf "$WORK_TMP"
    mkdir -p "$WORK_TMP" "$FW_DIR"


    echo "- Found extracted SecSettings.apk: $INPUT_APK"
    _RUN_APKTOOL_QT if -p "$FW_DIR" -t "$TAG" "${EXTRACTED_FIRM_DIR}/system/system/framework/framework-res.apk" >/dev/null 2>&1 || true
    echo "[-] Decoding SecSettings..."
    _RUN_APKTOOL_QT d -f -p "$FW_DIR" -t "$TAG" -o "$WORK_TMP/d" "$INPUT_APK"

    [ -d "$MOD_DIR/smali_classes4" ] && {
        mkdir -p "$WORK_TMP/d/smali_classes4"
        cp -a "$MOD_DIR/smali_classes4/." "$WORK_TMP/d/smali_classes4/"
    }

    for d in layout drawable drawable-nodpi; do
        [ -d "$MOD_DIR/res/$d" ] && {
            mkdir -p "$WORK_TMP/d/res/$d"
            cp -a "$MOD_DIR/res/$d/." "$WORK_TMP/d/res/$d/"
        }
    done

    for xml_file in unica_top_settings.xml unica_extra_settings.xml unica_ui_settings.xml artisanrom_about_settings.xml unica_spoof_settings.xml; do
        if [ -f "$MOD_DIR/res/xml/$xml_file" ]; then
            mkdir -p "$WORK_TMP/d/res/xml"
            cp "$MOD_DIR/res/xml/$xml_file" "$WORK_TMP/d/res/xml/"
        fi
    done

    if [ -f "$MOD_DIR/AndroidManifest.xml" ]; then
        tail -n +2 "$MOD_DIR/AndroidManifest.xml" > "$WORK_TMP/manifest_snippet"
        sed -i '/<\/application>/{
            r '"$WORK_TMP/manifest_snippet"'
            a\<\/application>
            d
        }' "$WORK_TMP/d/AndroidManifest.xml"
    fi

    if [ -f "$MOD_DIR/res/xml/sec_top_level_settings.xml" ] && [ -f "$WORK_TMP/d/res/xml/sec_top_level_settings.xml" ]; then
        MERGE_XML_SNIPPET "$WORK_TMP/d/res/xml/sec_top_level_settings.xml" \
            "$MOD_DIR/res/xml/sec_top_level_settings.xml" || return 1
    fi

    for f in "$MOD_DIR"/res/values/*.xml; do
        [ -f "$f" ] || continue
        n=$(basename "$f")
        if [ -f "$WORK_TMP/d/res/values/$n" ]; then
            sed -e '/?xml/d' -e '/<\/\?resources>/d' "$f" > "$WORK_TMP/e_$n"
            sed -i '/<\/resources>/{
                r '"$WORK_TMP/e_$n"'
                a\</resources>
                d
            }' "$WORK_TMP/d/res/values/$n"
        else
            mkdir -p "$WORK_TMP/d/res/values"
            cp "$f" "$WORK_TMP/d/res/values/$n"
        fi
    done

    for dir in "$MOD_DIR"/res/values-*; do
        [ ! -d "$dir" ] && continue
        loc=$(basename "$dir")
        [ ! -f "$WORK_TMP/d/res/$loc/strings.xml" ] && continue
        sed -e '/?xml/d' -e '/<\/\?resources>/d' "$dir/strings.xml" > "$WORK_TMP/e_$loc"
        sed -i '/<\/resources>/{
            r '"$WORK_TMP/e_$loc"'
            a\</resources>
            d
        }' "$WORK_TMP/d/res/$loc/strings.xml"
    done

    for smali_dir in "$MOD_DIR"/smali "$MOD_DIR"/smali_classes*; do
        [ -d "$smali_dir" ] || continue
        smali_name="$(basename "$smali_dir")"
        mkdir -p "$WORK_TMP/d/$smali_name"
        cp -a "$smali_dir/." "$WORK_TMP/d/$smali_name/"
    done
    unset smali_dir smali_name

    echo "[-] Applying DexModePreferenceController dynamic patch..."
    DEX_CONTROLLER="$(find "$WORK_TMP/d" -type f -name 'DexModePreferenceController.smali' | sed -n '1p')"
    if [ -n "${DEX_CONTROLLER:-}" ]; then
        python3 -c '
import re, sys
filepath = sys.argv[1]
with open(filepath, "r", encoding="utf-8") as f:
    content = f.read()
pattern = re.compile(r"(\.method\s+(?:[^ \n]+\s+)*getAvailabilityStatus\(\)I.*?\.end method)", re.DOTALL)
def replacement(match):
    header_match = re.search(r"(\.method\s+[^ \n]+(?: [^ \n]+)*\s+getAvailabilityStatus\(\)I)", match.group(1))
    header = header_match.group(1) if header_match else ".method public getAvailabilityStatus()I"
    return f"""{header}
    .registers 1

    const/4 v0, 0x0

    return v0
.end method"""
new_content, count = pattern.subn(replacement, content)
if count > 0:
    with open(filepath, "w", encoding="utf-8") as f:
        f.write(new_content)
' "$DEX_CONTROLLER"
    fi

    MOD_SOFTWARE_XML="$MOD_DIR/res/xml/sec_software_info_settings.xml"
    if [ -f "$MOD_SOFTWARE_XML" ]; then
        target_xml=""
        for candidate in sec_software_info_settings.xml sec_software_info.xml sec_about_device_software_info.xml software_info.xml; do
            if [ -f "$WORK_TMP/d/res/xml/$candidate" ]; then
                target_xml="$WORK_TMP/d/res/xml/$candidate"
                break
            fi
        done

        if [ -n "$target_xml" ]; then
            python3 -c '
import re, sys
target_file, mod_file = sys.argv[1], sys.argv[2]
with open(target_file, "r", encoding="utf-8", errors="ignore") as tf:
    target_content = tf.read()
with open(mod_file, "r", encoding="utf-8", errors="ignore") as mf:
    mod_content = mf.read()

tag_pattern = re.compile(r"(<[a-zA-Z0-9\._:]+\s+[^>]*android:key=\"([^\"]+)\"[^>]*(?:/>|</[a-zA-Z0-9\._:]+>))", re.DOTALL)
mod_items = tag_pattern.findall(mod_content)

logo_tag = None
other_items = []
for full_tag, key_name in mod_items:
    if key_name == "od_logo":
        logo_tag = full_tag
    else:
        other_items.append((full_tag, key_name))

for full_tag, key_name in other_items:
    item_pattern = re.compile(r"<[a-zA-Z0-9\._:]+\s+[^>]*android:key=\"" + re.escape(key_name) + r"\"[^>]*(?:/>|</[a-zA-Z0-9\._:]+>)", re.DOTALL)
    if item_pattern.search(target_content):
        target_content = item_pattern.sub(full_tag, target_content)
    else:
        screen_match = re.search(r"(<PreferenceScreen[^>]*>)", target_content, re.DOTALL)
        if screen_match:
            open_tag = screen_match.group(1)
            target_content = target_content.replace(open_tag, open_tag + f"\n    {full_tag}", 1)

if logo_tag:
    logo_pattern = re.compile(r"\s*<[a-zA-Z0-9\._:]+\s+[^>]*android:key=\"od_logo\"[^>]*(?:/>|</[a-zA-Z0-9\._:]+>)", re.DOTALL)
    target_content = logo_pattern.sub("", target_content)
    screen_match = re.search(r"(<PreferenceScreen[^>]*>)", target_content, re.DOTALL)
    if screen_match:
        open_tag = screen_match.group(1)
        target_content = target_content.replace(open_tag, open_tag + f"\n    {logo_tag}", 1)

with open(target_file, "w", encoding="utf-8") as tf:
    tf.write(target_content)
' "$target_xml" "$MOD_SOFTWARE_XML"
        fi
    fi

    CHOOSE_LOCK_FRAGMENT="$(find "$WORK_TMP/d" -type f -name 'ChooseLockPassword\$ChooseLockPasswordFragment.smali' | sed -n '1p')"
    if [ -n "${CHOOSE_LOCK_FRAGMENT:-}" ]; then
        python3 -c '
import re, sys
filepath = sys.argv[1]
with open(filepath, "r", encoding="utf-8") as f:
    content = f.read()

p1 = re.compile(r"(\.method\s+.*?handleNext\$2\(\)V.*?\.end method)", re.DOTALL)
content, _ = p1.subn(lambda m: re.subn(r"0x6", "0x4", m.group(1))[0], content)

p2 = re.compile(r"(\.method\s+.*?setAutoPinConfirmOption\(IZ\)V.*?\.end method)", re.DOTALL)
content, _ = p2.subn(lambda m: re.subn(r"0x6", "0x4", m.group(1))[0], content)

with open(filepath, "w", encoding="utf-8") as f:
    f.write(content)
' "$CHOOSE_LOCK_FRAGMENT"
    fi

    SEC_DEVICE_UTILS="$(find "$WORK_TMP/d" -type f -name 'SecDeviceInfoUtils.smali' | sed -n '1p')"
    if [ -n "${SEC_DEVICE_UTILS:-}" ]; then
        python3 -c '
import re, sys
filepath = sys.argv[1]
with open(filepath, "r", encoding="utf-8") as f:
    content = f.read()

if "sIsImeiRevealed" not in content:
    content = content.replace(".class", "\n.field public static sIsImeiRevealed:Z\n.class", 1)

pattern = re.compile(r"(\.method.*?getImei\(.*?\).*?\.locals \d+)(.*?)(?=\.end method)", re.DOTALL)
def patch_sec_imei(match):
    header, body = match.group(1), match.group(2)
    if "sIsImeiRevealed" in body:
        return match.group(0)
    toggle_logic = """
    sget-boolean v0, Lcom/samsung/android/settings/deviceinfo/SecDeviceInfoUtils;->sIsImeiRevealed:Z
    if-nez v0, :cond_real_imei
    const-string v0, "Tap to view IMEI"
    return-object v0
    :cond_real_imei
"""
    return header + toggle_logic + body

content, _ = pattern.subn(patch_sec_imei, content)
with open(filepath, "w", encoding="utf-8") as f:
    f.write(content)
' "$SEC_DEVICE_UTILS"
    fi

    IMEI_INFO_CTRL="$(find "$WORK_TMP/d" -type f -name 'ImeiInfoPreferenceController.smali' | sed -n '1p')"
    if [ -n "${IMEI_INFO_CTRL:-}" ]; then
        python3 -c '
import re, sys
filepath = sys.argv[1]
with open(filepath, "r", encoding="utf-8") as f:
    content = f.read()

tree_click_pattern = re.compile(r"(\.method public handlePreferenceTreeClick\(Landroidx/preference/Preference;\)Z[^\n]*\n\s*\.locals\s+)(\d+)(.*?)(?=\.end method)", re.DOTALL)
def patch_tree_click(match):
    prefix, locals_val, body = match.group(1), int(match.group(2)), match.group(3)
    new_locals = max(locals_val, 2)
    hook_code = """
    sget-boolean v0, Lcom/samsung/android/settings/deviceinfo/SecDeviceInfoUtils;->sIsImeiRevealed:Z
    if-nez v0, :cond_already_revealed
    const/4 v0, 0x1
    sput-boolean v0, Lcom/samsung/android/settings/deviceinfo/SecDeviceInfoUtils;->sIsImeiRevealed:Z
    invoke-virtual {p0, p1}, Lcom/samsung/android/settings/deviceinfo/imei/ImeiInfoPreferenceController;->updateState(Landroidx/preference/Preference;)V
    const/4 v0, 0x1
    return v0
    :cond_already_revealed
"""
    return prefix + str(new_locals) + hook_code + body

if tree_click_pattern.search(content):
    content, _ = tree_click_pattern.subn(patch_tree_click, content)
else:
    content += """
.method public handlePreferenceTreeClick(Landroidx/preference/Preference;)Z
    .locals 2
    sget-boolean v0, Lcom/samsung/android/settings/deviceinfo/SecDeviceInfoUtils;->sIsImeiRevealed:Z
    if-nez v0, :cond_already_revealed
    const/4 v0, 0x1
    sput-boolean v0, Lcom/samsung/android/settings/deviceinfo/SecDeviceInfoUtils;->sIsImeiRevealed:Z
    invoke-virtual {p0, p1}, Lcom/samsung/android/settings/deviceinfo/imei/ImeiInfoPreferenceController;->updateState(Landroidx/preference/Preference;)V
    const/4 v0, 0x1
    return v0
    :cond_already_revealed
    invoke-super {p0, p1}, Lcom/android/settings/core/BasePreferenceController;->handlePreferenceTreeClick(Landroidx/preference/Preference;)Z
    move-result v0
    return v0
.end method
"""

with open(filepath, "w", encoding="utf-8") as f:
    f.write(content)
' "$IMEI_INFO_CTRL"
    fi

    python3 "$QT_DIR/ProjectDozG/Mods/settings/patch_upstream_settings.py" \
        "$WORK_TMP/d" "$EXTRACTED_FIRM_DIR" || { rm -rf "$WORK_TMP"; return 1; }

    local INTELLIGENCE_APK="${EXTRACTED_FIRM_DIR}/system/system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk"
    if [ -f "$INTELLIGENCE_APK" ]; then
        local INTELLIGENCE_WORK="$WORK_TMP/intelligence"
        local INTELLIGENCE_OUT="$WORK_TMP/SecSettingsIntelligence_patched.apk"
        _RUN_APKTOOL_QT d -f -p "$FW_DIR" -t "$TAG" \
            -o "$INTELLIGENCE_WORK/d" "$INTELLIGENCE_APK" || { rm -rf "$WORK_TMP"; return 1; }
        python3 "$QT_DIR/ProjectDozG/Mods/settings/patch_upstream_settings.py" \
            --intelligence "$INTELLIGENCE_WORK/d" || { rm -rf "$WORK_TMP"; return 1; }
        _RUN_APKTOOL_QT b -p "$FW_DIR" -o "$INTELLIGENCE_OUT" \
            "$INTELLIGENCE_WORK/d" || { rm -rf "$WORK_TMP"; return 1; }
        _SIGN_APK_QT "$INTELLIGENCE_OUT" || { rm -rf "$WORK_TMP"; return 1; }
        cp -f "$INTELLIGENCE_OUT" "$INTELLIGENCE_APK"
    fi

    _RUN_APKTOOL_QT b -p "$FW_DIR" -o "$OUT_APK" "$WORK_TMP/d"
    _SIGN_APK_QT "$OUT_APK" || { rm -rf "$WORK_TMP"; return 1; }
    cp -f "$OUT_APK" "$INPUT_APK"

    rm -rf "$WORK_TMP"
    echo "[-] Done patching extracted SecSettings.apk: $INPUT_APK"
}

if [ "${BASH_SOURCE[0]}" = "$0" ]; then
    if [ "$#" -eq 0 ]; then
        echo "Usage: $0 <FUNCTION> [ARGS...]"
        echo "Functions: PATCH_SEC_SETTINGS"
        exit 1
    fi
    "$@"
fi
