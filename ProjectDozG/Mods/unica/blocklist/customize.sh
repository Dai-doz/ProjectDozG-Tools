DELETE_FROM_WORK_DIR "system" "system/etc/ldu_blocklist.xml"

LOG "- Applying custom PackageBlockListPolicy to /system/system/framework/services.jar"
RUN_UNICA_PYTHON "system" "system/framework/services.jar" "$MODPATH/patch_services.py"
