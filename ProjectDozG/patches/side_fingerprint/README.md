# Side fingerprint integration

The build applies converted Smali text edits and new-class overlays from
`converted/`. It does not invoke a patch program or read `.patch` files at
build time.

`convert_archive.py` is a maintainer utility that regenerates the converted
edits from the archived UN1CA Settings, services, and SystemUI diffs. The
framework changes use `patch_framework.py`, which locates the sensor
assignment in the decoded class and updates every matching assignment.

`apply_direct_edits.py` also performs the extra interface changes and removes
obsolete generated classes that UN1CA's `customize.sh` applies alongside the
four artifact diffs.
