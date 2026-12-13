#!/usr/bin/env python3
import re
import sys

from smali_patcher import SmaliFile, find_smali


def _strip_reflection_verifiable_integrity(sf: SmaliFile) -> None:
    pattern = re.compile(
        r"\n?[ \t]*const-class [vp]\d+, Lcom/samsung/android/security/keystore/AttestParameterSpec\$Builder;\s+"
        r'const-string(?:/jumbo)? [vp]\d+, "mVerifiableIntegrity"\s+'
        r"invoke-virtual \{[^\}]+\}, Ljava/lang/Class;->getDeclaredField\(Ljava/lang/String;\)Ljava/lang/reflect/Field;\s+"
        r"move-result-object [vp]\d+\s+"
        r"(?:const/4 [vp]\d+, 0x1\s+)?"
        r"invoke-virtual \{[^\}]+\}, Ljava/lang/reflect/Field;->setAccessible\(Z\)V\s+"
        r"sget-object [vp]\d+, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;\s+"
        r"invoke-virtual \{[^\}]+\}, Ljava/lang/reflect/Field;->set\(Ljava/lang/Object;Ljava/lang/Object;\)V\s*",
        re.MULTILINE,
    )
    sf.text = pattern.sub("\n\n    ", sf.text)


def main() -> int:
    services_dir = sys.argv[1]

    for rel in (
        "com/android/server/devicepolicy/DevicePolicyManagerService.smali",
        "com/android/server/pm/UserManagerService.smali",
    ):
        p = find_smali(services_dir, rel, required=False)
        if p is not None:
            sf = SmaliFile(p)
            _strip_reflection_verifiable_integrity(sf)
            sf.write()

    for rel in (
        "com/android/server/knox/dar/DarManagerService.smali",
        "com/samsung/android/ssdid/SemSsdidManagerService.smali",
        "com/samsung/android/security/keystore/AttestationUtils.smali",
    ):
        p = find_smali(services_dir, rel, required=False)
        if p is None:
            continue
        sf = SmaliFile(p)
        sf.text = re.sub(
            r"\n?[ \t]*iput-boolean [vp]\d+, [vp]\d+, Lcom/samsung/android/security/keystore/AttestParameterSpec;->mVerifiableIntegrity:Z\s*\n",
            "\n",
            sf.text,
        )
        sf.text = re.sub(
            r"iget-boolean ([vp]\d+), [vp]\d+, Lcom/samsung/android/security/keystore/AttestParameterSpec;->mVerifiableIntegrity:Z",
            r"const/4 \1, 0x0",
            sf.text,
        )
        sf.write()

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
