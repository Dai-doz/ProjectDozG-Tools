# shellcheck shell=bash
# Build preinstalled static RRO overlays in /product/overlay to suppress the visible
# "AI-generated content" label and watermark drawables in Galaxy AI image tools,
# surviving Galaxy Store updates in /data/app.
# C2PA metadata (libC2paDps, minsos_c2pa_lib) is untouched.
#
# This is the only label remover since 12-10 (I-245): minsos_ai_watermark, which decoded and rebuilt the
# four APKs, is gone. Rebuilding re-signed them with the build key, so the Galaxy Store refused every update
# of Drawing Assist and the photo editor (compareSignature result:false; T970 beta9 measured CN=Android on
# SketchBook, PhotoEditor_AIFull, DressRoom and SpriteWallpaper). The overlays leave the APKs Samsung-signed.
# Names checked 12-10 against X810 FZK2, S948N and the Store PhotoEditor 3.9.10.15: all present, none new.
SKIPUNZIP=1

LOG_STEP_IN "- Building static RRO overlays for Galaxy AI watermark suppression"

_WMR_TMP="$(mktemp -d)"
_WMR_AAPT2="$_WMR_TMP/aapt2"
_WMR_FW="$WORK_DIR/system/system/framework/framework-res.apk"
_WMR_JAR="${APKTOOL:-${QT_DIR:-$SRC_DIR}/external-bin/java/apktool.jar}"
_WMR_SIGNAPK="${QT_DIR:-$SRC_DIR}/external-bin/signapk/signapk"

[ -f "$_WMR_FW" ] || ABORT "ai_watermark_rro: missing framework-res.apk at $_WMR_FW"
[ -f "$_WMR_JAR" ] || ABORT "ai_watermark_rro: missing apktool.jar at $_WMR_JAR"
[ -x "$_WMR_SIGNAPK" ] || ABORT "ai_watermark_rro: missing signapk at $_WMR_SIGNAPK"

unzip -p "$_WMR_JAR" prebuilt/linux/aapt2 > "$_WMR_AAPT2" \
    || ABORT "ai_watermark_rro: cannot extract prebuilt/linux/aapt2 from $_WMR_JAR"
chmod +x "$_WMR_AAPT2"

_WMR_ALLOWED=()
_WMR_CERT="aosp"
_WMR_PEM="$SRC_DIR/security/${_WMR_CERT}_platform.x509.pem"
_WMR_PK8="$SRC_DIR/security/${_WMR_CERT}_platform.pk8"
[ -f "$_WMR_PEM" ] && [ -f "$_WMR_PK8" ] || ABORT "ai_watermark_rro: missing signing key ${_WMR_CERT}_platform"

if ! grep -q "^product/overlay " "$WORK_DIR/config/product_fs_config" 2> /dev/null; then
    SET_METADATA "product" "overlay" 0 0 755 "u:object_r:system_file:s0"
fi

# _BUILD_WMR_RRO <donor_rel_apk> <overlay_apk_name> <overlay_pkg> <target_pkg> <strings_csv> <drawables_csv>
_BUILD_WMR_RRO()
{
    local donor_rel="$1"
    local rro_name="$2"
    local overlay_pkg="$3"
    local target_pkg="$4"
    local strings_csv="$5"
    local drawables_csv="$6"

    local donor_apk="$WORK_DIR/system/$donor_rel"
    if [ ! -f "$donor_apk" ]; then
        LOG "- $donor_rel not in this build, skipping $rro_name"
        return 0
    fi

    local bdir="$_WMR_TMP/$rro_name"
    local stage="$_WMR_TMP/stage"
    mkdir -p "$bdir/src/res/values" "$bdir/src/res/drawable" "$bdir/flat" "$stage/product/overlay"

    cat > "$bdir/src/AndroidManifest.xml" <<EOF
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    package="$overlay_pkg"
    android:versionCode="1"
    android:versionName="1.0">
    <uses-sdk android:minSdkVersion="34" android:targetSdkVersion="36" />
    <application android:hasCode="false" />
    <overlay
        android:targetPackage="$target_pkg"
        android:isStatic="true"
        android:priority="100" />
</manifest>
EOF

    "$_WMR_AAPT2" dump resources "$donor_apk" > "$bdir/donor_res.txt" \
        || ABORT "ai_watermark_rro: aapt2 dump failed on $donor_rel"

    # Every locale qualifier on the target strings must also exist in the overlay because
    # AssetManager2::FindEntryInternal only lets an overlay win at equal or better config specificity.
    local locales
    locales="$(python3 - "$bdir/donor_res.txt" "$strings_csv" <<'PY'
import re, sys
res_path = sys.argv[1]
wanted = set(sys.argv[2].split(","))
cur = None
cfgs = set()
with open(res_path, errors="replace") as f:
    for line in f:
        m = re.match(r"^\s*resource\s+0x[0-9a-fA-F]+\s+string/([^\s:]+)", line)
        if m:
            cur = m.group(1)
            continue
        if re.match(r"^\s*resource\s+0x", line):
            cur = None
            continue
        if cur in wanted:
            cm = re.match(r'^\s*\(([^)]+)\)\s+"', line)
            if cm:
                cfgs.add(cm.group(1))
print(" ".join(sorted(cfgs)))
PY
)"

    local s loc d
    local xml_body='<?xml version="1.0" encoding="utf-8"?>'$'\n''<resources>'
    IFS=',' read -ra _s_arr <<< "$strings_csv"
    for s in "${_s_arr[@]}"; do
        xml_body+=$'\n'"    <string name=\"$s\">&#160;</string>"
    done
    xml_body+=$'\n''</resources>'

    printf '%s\n' "$xml_body" > "$bdir/src/res/values/strings.xml"
    for loc in $locales; do
        mkdir -p "$bdir/src/res/values-$loc"
        printf '%s\n' "$xml_body" > "$bdir/src/res/values-$loc/strings.xml"
    done

    local drw_count=0
    IFS=',' read -ra _d_arr <<< "$drawables_csv"
    for d in "${_d_arr[@]}"; do
        [ -n "$d" ] || continue
        cat > "$bdir/src/res/drawable/${d}.xml" <<'EOF'
<?xml version="1.0" encoding="utf-8"?>
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="0.1px"
    android:height="0.1px"
    android:viewportWidth="0.1"
    android:viewportHeight="0.1">
    <path
        android:fillColor="#00000000"
        android:pathData="M0,0h1v1h-1z" />
</vector>
EOF
        drw_count=$((drw_count + 1))
    done

    "$_WMR_AAPT2" compile --dir "$bdir/src/res" -o "$bdir/flat/res.zip" \
        || ABORT "ai_watermark_rro: aapt2 compile failed for $rro_name"
    "$_WMR_AAPT2" link \
        --no-resource-deduping \
        --no-resource-removal \
        -I "$_WMR_FW" \
        --manifest "$bdir/src/AndroidManifest.xml" \
        -o "$bdir/unaligned.apk" \
        "$bdir/flat/res.zip" \
        || ABORT "ai_watermark_rro: aapt2 link failed for $rro_name"

    zipalign -f -p 4 "$bdir/unaligned.apk" "$bdir/aligned.apk" \
        || ABORT "ai_watermark_rro: zipalign failed for $rro_name"
    "$_WMR_SIGNAPK" "$_WMR_PEM" "$_WMR_PK8" "$bdir/aligned.apk" "$stage/product/overlay/$rro_name" \
        || ABORT "ai_watermark_rro: signapk failed for $rro_name"

    ADD_TO_WORK_DIR "$stage" "product" "overlay/$rro_name" 0 0 644 "u:object_r:system_file:s0"

    local out_apk="$WORK_DIR/product/overlay/$rro_name"
    [ -s "$out_apk" ] || ABORT "ai_watermark_rro: $rro_name missing from product/overlay"
    grep -q -a "APK Sig Block 42" "$out_apk" \
        || ABORT "ai_watermark_rro: $rro_name has no APK Signature Scheme v2 block"
    grep -q "^product/overlay/${rro_name} 0 0 0644 " "$WORK_DIR/config/product_fs_config" \
        || ABORT "ai_watermark_rro: missing product_fs_config entry for $rro_name"
    grep -q -F "/product/overlay/${rro_name//./\\.} u:object_r:system_file:s0" "$WORK_DIR/config/product_file_contexts" \
        || ABORT "ai_watermark_rro: missing product_file_contexts entry for $rro_name"

    "$_WMR_AAPT2" dump resources "$out_apk" > "$bdir/out_res.txt" \
        || ABORT "ai_watermark_rro: aapt2 dump readback failed for $rro_name"
    local loc_cnt=$(( $(wc -w <<< "$locales") + 1 ))
    for s in "${_s_arr[@]}"; do
        grep -q "string/${s}$" "$bdir/out_res.txt" \
            || ABORT "ai_watermark_rro: $rro_name missing string/$s"
    done
    if [ "$drw_count" -gt 0 ]; then
        grep -q "type drawable .* entryCount=${drw_count}$" "$bdir/out_res.txt" \
            || ABORT "ai_watermark_rro: $rro_name drawable count mismatch (expected $drw_count)"
    fi

    LOG "- $rro_name -> $target_pkg (${#_s_arr[@]} strings x $loc_cnt configs, $drw_count drawables)"
    _WMR_ALLOWED+=("$overlay_pkg")
}

# NOTE (I-231): Galaxy Store PhotoEditor (3.9.10.15) carries a 2nd "AI-generated content" string
# not present in donor 3.9.10.8. Append its name to the PhotoEditor strings list once confirmed via pm path.
_BUILD_WMR_RRO \
    "system/priv-app/PhotoEditor_AIFull/PhotoEditor_AIFull.apk" \
    "MinsosPhotoEditorAiWatermarkOverlay.apk" \
    "com.minsos.overlay.photoretouching.aiwatermark" \
    "com.sec.android.mimage.photoretouching" \
    "watermark_text_global,watermark_text_cn" \
    "intelligence_watermark_logo,painting_watermark_3,painting_watermark_3_cn,painting_watermark_6,painting_watermark_6_cn,painting_watermark_12,painting_watermark_12_cn,painting_watermark_96,painting_watermark_96_cn"

_BUILD_WMR_RRO \
    "system/app/SketchBook/SketchBook.apk" \
    "MinsosSketchBookAiWatermarkOverlay.apk" \
    "com.minsos.overlay.sketchbook.aiwatermark" \
    "com.samsung.android.app.sketchbook" \
    "ai_drawing_watermark_text,ai_drawing_watermark_text_chn" \
    "ai_drawing_watermark,ai_drawing_watermark_chn,intelligence_watermark_logo"

_BUILD_WMR_RRO \
    "system/priv-app/DressRoom/DressRoom.apk" \
    "MinsosDressRoomAiWatermarkOverlay.apk" \
    "com.minsos.overlay.dressroom.aiwatermark" \
    "com.samsung.android.app.dressroom" \
    "ai_generated,ai_generated_content" \
    "gen_wallpaper_watermark,gen_wallpaper_watermark_zproject"

_BUILD_WMR_RRO \
    "system/priv-app/SpriteWallpaper/SpriteWallpaper.apk" \
    "MinsosSpriteWallpaperAiWatermarkOverlay.apk" \
    "com.minsos.overlay.spritewallpaper.aiwatermark" \
    "com.samsung.android.wallpaper.live" \
    "ai_watermark_msg" \
    "intelligence_watermark_logo,intelligence_watermark_logo_zproject"

# Samsung's PackageManager skips any system preload not named in an <allowed-system-preload> entry
# (InstallPackageHelper.processParseResult, PMRune.PM_ALLOWED_SYSTEM_PRELOAD_APPS): T970 beta9 12-10 logged
# "Package is not in allowed list : com.minsos.overlay.sketchbook.aiwatermark" and `dumpsys package` could not
# find it, so the overlay never applied. Same fix as y2q fw_gpu_preload (10-04): a sysconfig file listing them.
if [ "${#_WMR_ALLOWED[@]}" -gt 0 ]; then
    _WMR_SC="system/etc/sysconfig/minsos-ai-watermark-rro.xml"
    mkdir -p "$_WMR_TMP/sc/system/etc/sysconfig"
    {
        echo '<?xml version="1.0" encoding="utf-8"?>'
        echo '<!-- MinsOS: let the static AI-label RROs from minsos_ai_watermark_rro load (I-245) -->'
        echo '<config>'
        for _p in "${_WMR_ALLOWED[@]}"; do
            echo "    <allowed-system-preload package=\"$_p\"/>"
        done
        echo '</config>'
    } > "$_WMR_TMP/sc/$_WMR_SC"
    ADD_TO_WORK_DIR "$_WMR_TMP/sc" "system" "$_WMR_SC" 0 0 644 "u:object_r:system_file:s0"
    cmp -s "$_WMR_TMP/sc/$_WMR_SC" "$WORK_DIR/system/$_WMR_SC"         || ABORT "ai_watermark_rro: $_WMR_SC did not land in work_dir"
    grep -q "^system/${_WMR_SC} 0 0 0644 " "$WORK_DIR/config/system_fs_config"         || ABORT "ai_watermark_rro: $_WMR_SC has no 0 0 0644 fs_config entry"
    grep -q '^/system/system/etc/sysconfig/minsos-ai-watermark-rro.* u:object_r:system_file:s0$' "$WORK_DIR/config/system_file_contexts"         || ABORT "ai_watermark_rro: $_WMR_SC has no system_file label"
    [ "$(grep -c '<allowed-system-preload ' "$WORK_DIR/system/$_WMR_SC")" = "${#_WMR_ALLOWED[@]}" ]         || ABORT "ai_watermark_rro: $_WMR_SC entry count is not ${#_WMR_ALLOWED[@]}"
    LOG "- ${#_WMR_ALLOWED[@]} overlay package(s) added to allowed-system-preload"
    unset _WMR_SC _p
fi

rm -rf "$_WMR_TMP"
unset -f _BUILD_WMR_RRO
unset _WMR_ALLOWED _WMR_TMP _WMR_AAPT2 _WMR_FW _WMR_JAR _WMR_SIGNAPK _WMR_CERT _WMR_PEM _WMR_PK8
LOG_STEP_OUT
