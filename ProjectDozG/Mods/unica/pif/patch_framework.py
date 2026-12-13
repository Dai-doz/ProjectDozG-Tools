#!/usr/bin/env python3
import pathlib
import re
import sys

from smali_patcher import SmaliFile, find_smali, install_new_smali_tree


def main() -> int:
    framework_dir = sys.argv[1]
    mod_dir = pathlib.Path(__file__).resolve().parent
    install_new_smali_tree(mod_dir / "files/framework.jar", framework_dir)

    ks = SmaliFile(find_smali(framework_dir, "android/security/keystore2/AndroidKeyStoreSpi.smali"))
    sig = "engineGetCertificateChain(Ljava/lang/String;)[Ljava/security/cert/Certificate;"
    if "PlayIntegrityHooks;->onEngineGetCertificateChain()" not in ks.get_method(sig):
        ks.regex_in_method(
            sig,
            r"(\.locals \d+\s+)",
            r"\1invoke-static {}, Lio/mesalabs/unica/PlayIntegrityHooks;->onEngineGetCertificateChain()V\n\n    ",
            label="engineGetCertificateChain PIF hook",
        )
    ks.write()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
