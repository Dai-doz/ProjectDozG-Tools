LOG "- Allowing all apps in Dual Messenger (/system/system/app/DAAgent/DAAgent.apk)"
RUN_UNICA_PYTHON "system" "system/app/DAAgent/DAAgent.apk" "$MODPATH/patch_daagent.py"
