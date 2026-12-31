#!/system/bin/sh
# Runs the ProjectUI9 boot animation worker from the ROM instead of a root module.
H=/system/etc/unica_bootanim
export BOOTANIM_MODULE_DIR=/data/unica_bootanim
export BOOTANIM_BIN_DIR=$H/bin
export BOOTANIM_REQUEST_DIR=/data/user_de/0/com.android.settings/files/projectdozg-bootanim
. $H/bootanim.sh

case "$1" in
    apply)
        # Runs before anything is mounted, so /system/media is still the ROM's own.
        rm -rf "$BOOTANIM_STOCK_DIR"
        bootanim_capture_stock_snapshot || bootanim_log "no stock snapshot"
        bootanim_check_custom_pair || exit 0
        for f in bootsamsung.qmg bootsamsungloop.qmg; do
            mount -o bind "$BOOTANIM_MEDIA_DIR/$f" "/system/media/$f" || bootanim_log "mount failed: $f"
        done
        ;;
    watch)
        app=/data/user_de/0/com.android.settings
        while [ ! -d $app ]; do sleep 2; done
        if [ ! -d $app/files ]; then
            mkdir $app/files && chown 1000:1000 $app/files && chmod 771 $app/files &&
                chcon u:object_r:system_app_data_file:s0 $app/files
        fi
        bootanim_ensure_dirs
        bootanim_cleanup_stale
        sh $H/bootanim-worker.sh
        exec inotifyd $H/bootanim-worker.sh "$BOOTANIM_REQUEST_DIR:nmwy"
        ;;
esac
