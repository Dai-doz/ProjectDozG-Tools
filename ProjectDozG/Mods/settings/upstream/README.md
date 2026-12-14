# Upstream Settings patch sources

These branch-specific `.patch` files are kept as source references. The
Settings workflow does not apply this directory, and no patch hunks were run
while adding them.

The UN1CA seventeen and ArtisanROM sixteen-qpr2 Settings APKs use different
smali layouts. Their patch sets stay under separate directories so a patch for
one layout is not applied to the other.

Settings hooks that can be resolved against either APK layout are applied by
`../patch_upstream_settings.py` during `PATCH_SEC_SETTINGS`.
