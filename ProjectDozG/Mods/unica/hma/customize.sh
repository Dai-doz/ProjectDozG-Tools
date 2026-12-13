LOG "- Introducing HideAppListUtils in /system/system/framework/framework.jar"
RUN_UNICA_PYTHON "system" "system/framework/framework.jar" "$MODPATH/patch_framework.py"

LOG "- Introducing HideAppListUtils in /system/system/framework/services.jar"
RUN_UNICA_PYTHON "system" "system/framework/services.jar" "$MODPATH/patch_services.py"
