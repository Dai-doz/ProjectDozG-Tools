# Upstream Settings sources

The branch-specific `.patch` files under `sixteen-qpr2` and `seventeen` are
archived references. The ROM build does not execute or read them.

Framework and `services.jar` edits are stored as direct text-replacement
manifests and Smali overlays under `converted/`. `customize.sh` selects the
matching branch from `ro.build.version.sdk_full`, decompiles both jars, and
applies those converted edits before rebuilding them. The later services
workflow can then apply its other service edits to the already updated jar.

To regenerate the checked-in converted data after changing the archived
sources, run:

```sh
python3 ProjectDozG/Mods/settings/convert_framework_services.py
```

The Settings APK's existing UN1CA hook edits remain in
`../patch_upstream_settings.py` and are applied during `PATCH_SEC_SETTINGS`.
