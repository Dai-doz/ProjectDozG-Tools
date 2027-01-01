SKIPUNZIP=1

# ro.projectdozg.version is now set unconditionally for every build in
# APPLY_UNICA_MODS (scripts/unica_mods.sh), not just when this mod is picked.
SET_PROP "system" "ro.artisanrom.target" "$TARGET_CODENAME"
SET_PROP "system" "ro.artisanrom.official" "$ROM_IS_OFFICIAL"

if ! $ROM_IS_OFFICIAL; then
    LOG "\033[0;33m! Build is not official. Skipping\033[0m"
    return 0
fi

ADD_TO_WORK_DIR "$MODPATH" "system" "."

DECODE_APK "system" "system/priv-app/SecSettings/SecSettings.apk"

LOG "- Launching ArtisanROM Updates from SecSettings suggestions"
RUN_UNICA_PYTHON "system" "system/priv-app/SecSettings/SecSettings.apk" \
    "$SRC_DIR/ProjectDozG/Mods/unica_mods/patch_fota_suggestion.py" \
    "com.artisan.updater" "com.artisan.updater.SecSettingsActivity"

# Disable stock OTA references
SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
    "smali_classes3/com/samsung/android/settings/softwareupdate/SoftwareUpdateUtils.smali" "return" \
    "isOTAUpgradeAllowed(Landroid/content/Context;)Z" "false"

LOG "- Patching /system/system/etc/security/otacerts.zip"
EVAL "rm \"$WORK_DIR/system/system/etc/security/otacerts.zip\""
EVAL "cd \"$SRC_DIR\"; zip -q \"$WORK_DIR/system/system/etc/security/otacerts.zip\" \"./security/projectdozg_ota.x509.pem\""

# On Android 16/One UI 8.5+ bases the PackageManager only registers preloaded apps
# that are listed in /system/system/etc/sysconfig/allowed-system-preload-apps.xml.
if [ -f "$WORK_DIR/system/system/etc/sysconfig/allowed-system-preload-apps.xml" ] && \
        ! grep -q 'com.artisan.updater' "$WORK_DIR/system/system/etc/sysconfig/allowed-system-preload-apps.xml"; then
    LOG "- Adding com.artisan.updater to the system preload allowlist"
    EVAL "sed -i 's#</config>#\\t<allowed-system-preload package=\"com.artisan.updater\"/>\\n</config>#' \"$WORK_DIR/system/system/etc/sysconfig/allowed-system-preload-apps.xml\""
fi

# Dynamically patch SecSettings
# - Add missing/non-xml files in place
# - Patch existing files
#   - Use the first line of the file to tell sed how to apply the rest of the content
#   - Exception made for files under *res/values* where the "resources" tag gets nuked
while IFS= read -r f; do
    f="${f//$MODPATH\/SecSettings.apk\//}"

    # Files under res/xml (other than res/values) whose first line is a sed
    # address (/pattern/a or /pattern/i) are snippets meant to be merged into
    # an existing file of the same name in the donor APK, not dropped in as
    # a new resource. If the donor doesn't have a file by that name (a
    # different One UI version renamed it, say), cp -a'ing the snippet
    # verbatim would leave literal sed syntax as the resource's content,
    # which aapt2 then fails to compile with a generic, hard-to-trace error.
    # Fail loudly here instead.
    if [[ "$f" == *".xml" ]] && [[ "$f" != *"res/values"* ]] && \
            [ ! -f "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$f" ] && \
            [[ "$(head -n 1 "$MODPATH/SecSettings.apk/$f")" =~ ^/[^/]+/[ai]$ ]]; then
        LOG "! \"$f\" is a merge snippet but the donor SecSettings.apk has no file by that name; refusing to add it as a new resource"
        return 1
    fi

    if [ ! -f "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$f" ] || \
            [[ "$f" != *".xml" ]]; then
        LOG "- Adding \"$f\" to /system/system/priv-app/SecSettings.apk"
        EVAL "mkdir -p \"$(dirname "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$f")\""
        EVAL "cp -a \"$MODPATH/SecSettings.apk/${f//\$/\\$}\" \"$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/${f//\$/\\$}\""
    else
        LOG "- Patching \"$f\" in /system/system/priv-app/SecSettings.apk"
        if [[ "$f" == *"res/values"* ]]; then
            PATCH_INST="/<\/resources>/i"
            CONTENT="$(sed -e "/?xml/d" -e "/resources>/d" "$MODPATH/SecSettings.apk/$f")"
        else
            PATCH_INST="$(head -n 1 "$MODPATH/SecSettings.apk/$f")"
            CONTENT="$(tail -n +2 "$MODPATH/SecSettings.apk/$f")"
        fi
        CONTENT="$(sed -e "s/\"/\\\\\"/g" -e "s/\\$/\\\\$/g" -e "s/ /\\\ /g" -e "s/\\\\n/\\\\\\\\\n/g" <<< "$CONTENT")"
        CONTENT="$(sed -E ':a;N;$!ba;s/\r{0,1}\n/\\n/g' <<< "$CONTENT")"
        EVAL "sed -i \"$PATCH_INST $CONTENT\" \"$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$f\""
    fi
done < <(find "$MODPATH/SecSettings.apk" -type f)
