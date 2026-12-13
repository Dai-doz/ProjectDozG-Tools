LOG "- Introducing PlayIntegrityHooks in /system/system/framework/framework.jar"
RUN_UNICA_PYTHON "system" "system/framework/framework.jar" "$MODPATH/patch_framework.py"

SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali/android/app/Instrumentation.smali" "replace" \
    'newApplication(Ljava/lang/Class;Landroid/content/Context;)Landroid/app/Application;' \
    'return-object p0' \
    '    invoke-static {p1}, Lio/mesalabs/unica/PlayIntegrityHooks;->setProps(Landroid/content/Context;)V\n\n    return-object p0' \
    > /dev/null
SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali/android/app/Instrumentation.smali" "replace" \
    'newApplication(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Context;)Landroid/app/Application;' \
    'return-object p0' \
    '    invoke-static {p3}, Lio/mesalabs/unica/PlayIntegrityHooks;->setProps(Landroid/content/Context;)V\n\n    return-object p0' \
    > /dev/null

LOG "- Introducing PlayIntegrityHooks in /system/system/framework/services.jar"
RUN_UNICA_PYTHON "system" "system/framework/services.jar" "$MODPATH/patch_services.py"

KEYBOX_HOOKS="$(find "$APKTOOL_DIR/system/framework/framework.jar" \
    -path '*/io/mesalabs/unica/KeyboxImitationHooks.smali' -print -quit)"
if [ ! "$KEYBOX_HOOKS" ]; then
    PIF_HOOKS="$(find "$APKTOOL_DIR/system/framework/framework.jar" \
        -path '*/io/mesalabs/unica/PlayIntegrityHooks.smali' -printf '%P\n' -quit)"
    SMALI_PATCH "system" "system/framework/framework.jar" \
        "$PIF_HOOKS" "return" \
        'shouldBlockKeyAttestation()Z' 'true'
fi
unset KEYBOX_HOOKS PIF_HOOKS
