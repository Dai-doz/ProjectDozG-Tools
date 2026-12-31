# Ported from ProjectUI9 (github.com/minhmc2007/ProjectUI9), module/patches/oneui9/
# launcher-unlock-animation. Adds an unlock-animation controller (with iOS-style
# and ColorOS 17-style profiles) to TouchWizHome and wires it into the launcher's
# unlock callback so the home screen plays the animation when the device unlocks.
#
# patch_launcher.py copies the new classes from files/ and edits the existing
# methods by signature, so no context-based .patch files are needed.

TOUCHWIZ_PARTITION="system"
TOUCHWIZ_FILE="system/priv-app/TouchWizHome_2017/TouchWizHome_2017.apk"

RUN_UNICA_PYTHON "$TOUCHWIZ_PARTITION" "$TOUCHWIZ_FILE" \
    "$MODPATH/patch_launcher.py" || return 1

# The patched smali invalidates any prebuilt odex/vdex TouchWizHome shipped
# with; UNICA_REBUILD_ARTIFACTS only cleans up the rebuilt APK's own sibling
# .oat/.prof/.bprof, not Samsung's oat/<arch>/ subdirectory, so drop those
# explicitly (same as ProjectUI9's own manifest does for this target).
DELETE_FROM_WORK_DIR "$TOUCHWIZ_PARTITION" \
    "system/priv-app/TouchWizHome_2017/oat/arm64/TouchWizHome_2017.odex"
DELETE_FROM_WORK_DIR "$TOUCHWIZ_PARTITION" \
    "system/priv-app/TouchWizHome_2017/oat/arm64/TouchWizHome_2017.vdex"

unset TOUCHWIZ_PARTITION TOUCHWIZ_FILE
