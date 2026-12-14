# Upstream Settings sources

The branch-specific `.patch` files under `sixteen-qpr2` and `seventeen` are
archived references. The ROM build does not execute or read them.

Framework and `services.jar` edits are stored as direct text-replacement
manifests and Smali overlays under `converted/`. `customize.sh` selects the
matching branch from `ro.build.version.sdk_full`, decompiles both jars, and
applies those converted edits before rebuilding them. The later services
workflow can then apply its other service edits to the already updated jar.
The Google Photos feature hook is inserted by class and method structure
because Samsung builds move the relevant static initializer code.

The framework/services path in `customize.sh` applies the checked-in manifests
and overlays with shell tools; it does not invoke a Python or Perl patcher or
execute the archived diffs.

The Settings APK's existing UN1CA hook edits remain in
`../patch_upstream_settings.py` and are applied during `PATCH_SEC_SETTINGS`.
