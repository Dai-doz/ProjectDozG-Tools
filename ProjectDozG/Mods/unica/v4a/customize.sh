# https://github.com/likelikeslike/ViPERFX_RE/blob/dev/module/post-fs-data.sh
# https://github.com/likelikeslike/ViPERFX_RE/blob/dev/module/common/install.sh

LOG_STEP_IN "- Adding ViPER4Android-RE v2.1.0"

ADD_TO_WORK_DIR "$SRC_DIR/ProjectDozG/Mods/unica/v4a" "vendor" "lib/soundfx/libv4a_re.so" 0 0 644 "u:object_r:vendor_file:s0"
ADD_TO_WORK_DIR "$SRC_DIR/ProjectDozG/Mods/unica/v4a" "vendor" "lib64/soundfx/libv4a_re.so" 0 0 644 "u:object_r:vendor_file:s0"

# Same config search as upstream common/install.sh (/odm /system /vendor)
CFGS_PATHS=("$WORK_DIR/system" "$WORK_DIR/vendor")
[ -d "$WORK_DIR/odm" ] && CFGS_PATHS+=("$WORK_DIR/odm")
CFGS="$(find "${CFGS_PATHS[@]}" -type f \( -name "*audio_effects*.conf" -o -name "*audio_effects*.xml" \))"

for f in ${CFGS}; do
    case "$f" in
        *.conf)
            sed -i "/v4a_standard_re {/,/}/d" "$f"
            sed -i "/v4a_re {/,/}/d" "$f"
            sed -i "s/^effects {/effects {\n  v4a_standard_re {\n    library v4a_re\n    uuid 90380da3-8536-4744-a6a3-5731970e640f\n  }/g" "$f"
            sed -i "s/^libraries {/libraries {\n  v4a_re {\n    path \/vendor\/lib\/soundfx\/libv4a_re.so\n  }/g" "$f"
            ;;
        *.xml)
            sed -i "/v4a_standard_re/d" "$f"
            sed -i "/v4a_re/d" "$f"
            sed -i "/<libraries>/ a\        <library name=\"v4a_re\" path=\"libv4a_re.so\"\/>" "$f"
            sed -i "/<effects>/ a\        <effect name=\"v4a_standard_re\" library=\"v4a_re\" uuid=\"90380da3-8536-4744-a6a3-5731970e640f\"\/>" "$f"
            ;;
    esac
done

V4A_APK="https://github.com/likelikeslike/ViPER4Android/releases/download/2.1.0/ViPER4Android-2.1.0.apk"
APK_PATH="system/preload/Viper4AndroidFX-RE/com.llsl.viper4android==/base.apk"

DOWNLOAD_FILE "$V4A_APK" "$WORK_DIR/system/$APK_PATH"

while IFS= read -r i; do
    i="${i//$WORK_DIR\/system\//}"

    if [ -d "$WORK_DIR/system/$i" ]; then
        SET_METADATA "system" "$i" 0 0 755 "u:object_r:system_file:s0"
    else
        SET_METADATA "system" "$i" 0 0 644 "u:object_r:system_file:s0"
    fi

    if [[ "$i" == *".apk" ]] && \
            ! grep -q "$i" "$WORK_DIR/system/system/etc/vpl_apks_count_list.txt"; then
        LOG "- Adding \"$i\" to /system/system/etc/vpl_apks_count_list.txt"
        EVAL "echo \"$i\" >> \"$WORK_DIR/system/system/etc/vpl_apks_count_list.txt\""
    fi
done <<< "$(find "$WORK_DIR/system/system/preload")"

LOG_STEP_OUT
