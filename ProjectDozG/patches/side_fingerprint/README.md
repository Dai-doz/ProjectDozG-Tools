# Side fingerprint integration

Maps the in-display sensor of the ported firmware to a side-mounted power
button sensor. `patch_framework.py`, `patch_services.py`, and
`patch_systemui.py` edit decoded Smali structurally; no patch program or
`.patch` file runs at build time.

`fingerprint/` keeps the original UN1CA diffs as reference only.
