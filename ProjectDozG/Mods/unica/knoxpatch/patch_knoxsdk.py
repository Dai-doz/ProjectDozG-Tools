#!/usr/bin/env python3
import sys

from smali_patcher import SmaliFile, find_smali


def main() -> int:
    knoxsdk_dir = sys.argv[1]
    edm = SmaliFile(find_smali(knoxsdk_dir, "com/samsung/android/knox/EnterpriseDeviceManager.smali"))
    edm.replace_method_body(
        "getAPILevel()I",
        """    .locals 1

    invoke-static {}, Lio/mesalabs/unica/KnoxPatchHooks;->onEDMGetAPILevel()I

    move-result v0

    return v0""",
    )
    edm.write()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
