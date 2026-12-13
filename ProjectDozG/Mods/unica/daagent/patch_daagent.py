#!/usr/bin/env python3
import re
import sys

from smali_patcher import SmaliFile, find_smali


WHITE_LIST_SMALI = """.class public Lcom/samsung/android/da/daagent/provider/WhiteListApps;
.super Ljava/lang/Object;
.source "WhiteListApps.java"


# static fields
.field public static DUAL_APP_WHITELIST_PACKAGES:[Ljava/lang/String;

.field public static sAppsListCount:I


# direct methods
.method public static refreshWhiteList(Landroid/content/Context;)V
    .locals 7

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v2, "android.intent.category.LAUNCHER"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/16 v2, 0x80

    invoke-virtual {p0, v1, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    sget v3, Lcom/samsung/android/da/daagent/provider/WhiteListApps;->sAppsListCount:I

    if-ne v2, v3, :cond_0

    return-void

    :cond_0
    sput v2, Lcom/samsung/android/da/daagent/provider/WhiteListApps;->sAppsListCount:I

    new-instance v2, Landroid/content/pm/ResolveInfo$DisplayNameComparator;

    invoke-direct {v2, p0}, Landroid/content/pm/ResolveInfo$DisplayNameComparator;-><init>(Landroid/content/pm/PackageManager;)V

    invoke-interface {v1, v2}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ResolveInfo;

    iget-object v1, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v3, v1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit16 v3, v3, 0x81

    const/4 v4, 0x1

    if-nez v3, :cond_2

    move v3, v4

    goto :goto_1

    :cond_2
    move v3, v2

    :goto_1
    iget-object v5, v1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    if-eqz v5, :cond_3

    const-string v6, "com.samsung.android.multiuser.install_only_owner"

    invoke-virtual {v5, v6, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_3

    move v2, v4

    :cond_3
    if-eqz v3, :cond_1

    if-nez v2, :cond_1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    new-array p0, v2, [Ljava/lang/String;

    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    sput-object p0, Lcom/samsung/android/da/daagent/provider/WhiteListApps;->DUAL_APP_WHITELIST_PACKAGES:[Ljava/lang/String;

    return-void
.end method
"""


def main() -> int:
    da_dir = sys.argv[1]

    wl_path = find_smali(da_dir, "com/samsung/android/da/daagent/provider/WhiteListApps.smali")
    wl_path.write_text(WHITE_LIST_SMALI)

    # DualAppProvider: remove CHINA_SALES_CODES fallback loop and guard null whitelist array
    provider = SmaliFile(find_smali(da_dir, "com/samsung/android/da/daagent/provider/DualAppProvider.smali"))
    provider_patched = False
    for m in re.finditer(r"^[ \t]*\.method\b[^\n]*[ \t]([^\s]+)[ \t]*$", provider.text, re.MULTILINE):
        sig = m.group(1)
        seg = provider.get_method(sig)
        if "CHINA_SALES_CODES" not in seg:
            continue

        def patch_provider(body: str) -> str:
            updated, n = re.subn(
                r"(sget-object ([vp]\d+), Lcom/samsung/android/da/daagent/provider/WhiteListApps;->DUAL_APP_WHITELIST_PACKAGES:\[Ljava/lang/String;\s+)"
                r"sget-object ([vp]\d+), Lcom/samsung/android/da/daagent/utils/DAUtility;->mSalesCode:Ljava/lang/String;.*?"
                r"array-length \3, \2",
                r"\1if-nez \2, :cond_9001\n\n    const/4 \3, 0x0\n\n    goto :goto_9001\n\n    :cond_9001\n    array-length \3, \2\n\n    :goto_9001",
                body,
                count=1,
                flags=re.DOTALL,
            )
            if n != 1:
                raise RuntimeError("DualAppProvider: CHINA_SALES_CODES block not matched")
            return updated

        provider.edit_method(sig, patch_provider)
        provider_patched = True
    if not provider_patched:
        raise RuntimeError("DualAppProvider: CHINA_SALES_CODES reference not found")
    provider.write()

    # DualAppIntentReceiver: move updateWhitelistAppsInSystemServer and watch PACKAGE_ADDED/REMOVED
    receiver = SmaliFile(find_smali(da_dir, "com/samsung/android/da/daagent/receiver/DualAppIntentReceiver.smali"))
    for m in re.finditer(r"^[ \t]*\.method\b[^\n]*[ \t]([^\s]+)[ \t]*$", receiver.text, re.MULTILINE):
        sig = m.group(1)
        seg = receiver.get_method(sig)
        if "SendSaLogService;->schedule" not in seg:
            continue

        def patch_receiver(body: str) -> str:
            updated, n1 = re.subn(
                r"(if-eqz [vp]\d+, :cond_\w+\s+)"
                r"(invoke-static \{([vp]\d+)\}, Lcom/samsung/android/da/daagent/service/SendSaLogService;->schedule\(Landroid/content/Context;\)V)",
                r"\1invoke-static {\3}, Lcom/samsung/android/da/daagent/utils/DAUtility;->updateWhitelistAppsInSystemServer(Landroid/content/Context;)V\n\n    \2",
                body,
                count=1,
            )
            if n1 != 1:
                raise RuntimeError("DualAppIntentReceiver: SendSaLogService->schedule hook site not found")
            updated = re.sub(
                r"\n[ \t]*invoke-static \{[vp]\d+\}, Lcom/samsung/android/da/daagent/utils/DAUtility;->updateWhitelistAppsInSystemServer\(Landroid/content/Context;\)V\s*\n\s*(new-instance [vp]\d+, Landroid/os/Bundle;)",
                r"\n\n    \1",
                updated,
                count=1,
            )
            updated, n2 = re.subn(
                r"(move-result ([vp]\d+)\s+)"
                r"if-eqz \2, (:cond_\w+\s+)"
                r"invoke-static \{([vp]\d+)\}, Lcom/samsung/android/da/daagent/utils/DAUtility;->updateWhitelistAppsInSystemServer\(Landroid/content/Context;\)V",
                r'\1if-nez \2, :cond_9001\n\n    const-string \2, "android.intent.action.PACKAGE_ADDED"\n\n    invoke-virtual {\2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n    move-result \2\n\n    if-nez \2, :cond_9001\n\n    const-string \2, "android.intent.action.PACKAGE_REMOVED"\n\n    invoke-virtual {\2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n    move-result \2\n\n    if-eqz \2, :cond_9002\n\n    :cond_9001\n    invoke-static {\4}, Lcom/samsung/android/da/daagent/utils/DAUtility;->updateWhitelistAppsInSystemServer(Landroid/content/Context;)V\n\n    :cond_9002',
                updated,
                count=1,
            )
            if n2 != 1:
                raise RuntimeError("DualAppIntentReceiver: PACKAGE_ADDED/REMOVED hook site not found")
            return updated

        receiver.edit_method(sig, patch_receiver)
    receiver.write()

    # DAUtility: refresh dynamic whitelist and drop CHINA_SALES_CODES branch
    utility = SmaliFile(find_smali(da_dir, "com/samsung/android/da/daagent/utils/DAUtility.smali"))
    utility_patched = False
    for m in re.finditer(r"^[ \t]*\.method\b[^\n]*[ \t]([^\s]+)[ \t]*$", utility.text, re.MULTILINE):
        sig = m.group(1)
        seg = utility.get_method(sig)
        if "DUAL_APP_WHITELIST_PACKAGES" not in seg or "CHINA_SALES_CODES" not in seg:
            continue

        def patch_utility(body: str) -> str:
            updated, n = re.subn(
                r"(sget-object ([vp]\d+), Lcom/samsung/android/da/daagent/provider/WhiteListApps;->DUAL_APP_WHITELIST_PACKAGES:\[Ljava/lang/String;\s+const/4 ([vp]\d+), 0x0\s+)"
                r"sget-object [vp]\d+, Lcom/samsung/android/da/daagent/utils/DAUtility;->mSalesCode:Ljava/lang/String;.*?"
                r"(array-length [vp]\d+, \2)",
                r"invoke-static {p0}, Lcom/samsung/android/da/daagent/provider/WhiteListApps;->refreshWhiteList(Landroid/content/Context;)V\n\n    \1\4",
                body,
                count=1,
                flags=re.DOTALL,
            )
            if n != 1:
                raise RuntimeError("DAUtility: CHINA_SALES_CODES block not matched")
            return updated

        utility.edit_method(sig, patch_utility)
        utility_patched = True
    if not utility_patched:
        raise RuntimeError("DAUtility: CHINA_SALES_CODES reference not found")
    utility.write()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
