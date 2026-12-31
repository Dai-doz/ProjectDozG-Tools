# Custom boot animation by minhmc2007 (github.com/minhmc2007/ProjectUI9)
URL="https://github.com/minhmc2007/ProjectUI9/releases/download/v9.0-rc14/projectui-9.0.zip"
SHA256="65c67b4d3b1934784be049794570005776b830cce361c71304fc51d137578938"
TMP="$(mktemp -d)"

LOG "- Downloading the ProjectUI9 boot animation runtime"
curl -fL -s --retry 3 -o "$TMP/projectdozg.zip" "$URL" || { LOGE "Download failed: $URL"; return 1; }
echo "$SHA256  $TMP/projectdozg.zip" | sha256sum -c --status || { LOGE "Checksum mismatch"; return 1; }
unzip -q "$TMP/projectdozg.zip" "runtime/*" "lib/bootanim.sh" -d "$TMP" || return 1

ADD_BOOTANIM_FILE() { # source, destination under /system, mode, label
    mkdir -p "$(dirname "$WORK_DIR/system/system/$2")"
    cp "$1" "$WORK_DIR/system/system/$2" || return 1
    SET_METADATA "system" "system/$2" 0 0 "$3" "u:object_r:$4:s0"
}

D="etc/unica_bootanim"
mkdir -p "$WORK_DIR/system/system/$D/bin"
SET_METADATA "system" "system/$D" 0 0 755 "u:object_r:system_file:s0"
SET_METADATA "system" "system/$D/bin" 0 0 755 "u:object_r:system_file:s0"
ADD_BOOTANIM_FILE "$TMP/lib/bootanim.sh" "$D/bootanim.sh" 644 system_file || return 1
ADD_BOOTANIM_FILE "$TMP/runtime/lib/bootanim-worker.sh" "$D/bootanim-worker.sh" 755 system_file || return 1
for f in ffmpeg ffprobe openqmg; do
    ADD_BOOTANIM_FILE "$TMP/runtime/bin/$f" "$D/bin/$f" 755 system_file || return 1
done
ADD_BOOTANIM_FILE "$MODPATH/files/unica_bootanim.sh" "bin/unica_bootanim.sh" 755 unica_bootanim_exec || return 1
ADD_BOOTANIM_FILE "$MODPATH/files/unica_bootanim.rc" "etc/init/unica_bootanim.rc" 644 system_file || return 1
rm -rf "$TMP"

SEPOLICY="$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"
if ! grep -q "(type unica_bootanim)" "$SEPOLICY"; then
    sed -i \
        -e "/^(typeattributeset exec_type\b/ s/))/ unica_bootanim_exec ))/" \
        -e "/^(typeattributeset file_type\b/ s/))/ unica_bootanim_exec ))/" \
        -e "/^(typeattributeset system_file_type\b/ s/))/ unica_bootanim_exec ))/" \
        -e "/^(typeattributeset domain\b/ s/))/ unica_bootanim ))/" \
        "$SEPOLICY"
    cat <<'CIL' >> "$SEPOLICY"
; Added by unica/custom_bootanim
(type unica_bootanim)
(roletype object_r unica_bootanim)
(type unica_bootanim_exec)
(roletype object_r unica_bootanim_exec)
(typetransition init unica_bootanim_exec process unica_bootanim)
(allow init unica_bootanim (process (transition noatsecure rlimitinh siginh)))
(allow init unica_bootanim_exec (file (read open execute getattr map)))
(allow unica_bootanim unica_bootanim_exec (file (entrypoint read open execute getattr map)))
(typepermissive unica_bootanim)
CIL
fi

unset URL SHA256 TMP D SEPOLICY
unset -f ADD_BOOTANIM_FILE
