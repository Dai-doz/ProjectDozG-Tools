#!/usr/bin/env python3
import sys

from smali_patcher import SmaliFile, find_smali


def main() -> int:
    services_dir = sys.argv[1]

    knox_guard = SmaliFile(
        find_smali(services_dir, "com/samsung/android/knoxguard/service/KnoxGuardSeService.smali")
    )
    knox_guard.replace_method_body(
        "<init>(Landroid/content/Context;)V",
        """    .locals 0

    invoke-direct {p0}, Lcom/samsung/android/knoxguard/IKnoxGuardManager$Stub;-><init>()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/samsung/android/knoxguard/service/KnoxGuardSeService;->mConnectivityManagerService:Landroid/net/ConnectivityManager;

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "KnoxGuard is unsupported"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0""",
    )
    knox_guard.write()

    # Android 17 registers KnoxGuard 3.0 as well. Keep the Binder service
    # publishable for framework clients, but omit the vendor initialisation
    # that the Exynos 990 vendor/kernel cannot provide.
    path = find_smali(
        services_dir,
        "com/samsung/android/knoxguard30/service/KnoxGuard30Service.smali",
        required=False,
    )
    if path is None:
        print("KnoxGuard 3.0 service is absent; only KnoxGuardSeService disabled")
        return 0

    knox_guard30 = SmaliFile(path)
    body = knox_guard30.get_method("<init>(Landroid/content/Context;)V")
    if "getStateAndSetToKGSystemProperty" in body:
        knox_guard30.replace_method_body(
            "<init>(Landroid/content/Context;)V",
            """    .locals 0

    invoke-direct {p0}, Lcom/samsung/android/knoxguard/IKnoxGuardManager$Stub;-><init>()V

    return-void""",
        )
    elif "invoke-direct {p0}, Lcom/samsung/android/knoxguard/IKnoxGuardManager$Stub;-><init>()V" not in body:
        raise RuntimeError("Unsupported KnoxGuard 3.0 constructor layout")
    knox_guard30.write()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
