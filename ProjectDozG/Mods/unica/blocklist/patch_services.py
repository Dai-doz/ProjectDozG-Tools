#!/usr/bin/env python3
import re
import sys

from smali_patcher import SmaliFile, find_smali


def main() -> int:
    services_dir = sys.argv[1]

    policy = SmaliFile(find_smali(services_dir, "com/samsung/android/server/pm/install/PackageBlockListPolicy.smali"))
    policy.add_field(".field public static sBlocklist:Ljava/util/HashSet;", section="# static fields")
    policy.write()

    helper = SmaliFile(find_smali(services_dir, "com/android/server/pm/InstallPackageHelper.smali"))

    def patch_blocklist(seg: str) -> str:
        seg, n = re.subn(
            r"sget-object ([vp]\d+), Lcom/samsung/android/server/pm/install/PackageBlockListPolicy;->sIsRduDevice:Ljava/util/concurrent/atomic/AtomicBoolean;\s+"
            r"invoke-virtual \{\1\}, Ljava/util/concurrent/atomic/AtomicBoolean;->get\(\)Z\s+"
            r"move-result \1",
            r"const/4 \1, 0x1",
            seg,
        )
        if n == 0 and "const/4 " not in seg:
            raise RuntimeError("sIsRduDevice check not found")
        seg = seg.replace(
            "Lcom/samsung/android/server/pm/install/PackageBlockListPolicy;->sLduBlocklist:Ljava/util/HashSet;",
            "Lcom/samsung/android/server/pm/install/PackageBlockListPolicy;->sBlocklist:Ljava/util/HashSet;",
        )
        seg = seg.replace('"/system/etc/ldu_blocklist.xml"', '"/system/etc/unica_blocklist.xml"')
        return seg

    # Find method(s) referencing PackageBlockListPolicy;->sLduBlocklist
    changed = False
    for m in re.finditer(r"^[ \t]*\.method\b[^\n]*[ \t]([^\s]+)[ \t]*$", helper.text, re.MULTILINE):
        sig = m.group(1)
        body = helper.get_method(sig)
        if "PackageBlockListPolicy;->sLduBlocklist" in body:
            helper.edit_method(sig, patch_blocklist)
            changed = True
    if not changed:
        raise RuntimeError("InstallPackageHelper: no method referencing sLduBlocklist found")
    helper.write()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
