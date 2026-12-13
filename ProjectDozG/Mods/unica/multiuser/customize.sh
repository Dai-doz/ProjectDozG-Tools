LOG "- Enabling multi-user support in /system/system/framework/framework.jar"
RUN_UNICA_PYTHON "system" "system/framework/framework.jar" "$MODPATH/patch_framework.py"
