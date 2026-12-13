#!/usr/bin/env python3
import sys

from smali_patcher import SmaliFile, find_smali


def main() -> int:
    settings_dir, pkg_name, activity_name = sys.argv[1], sys.argv[2], sys.argv[3]
    activity = SmaliFile(find_smali(settings_dir, "com/android/settings/Settings$FOTASuggestionActivity.smali"))
    activity.replace_method_body(
        "onCreate(Landroid/os/Bundle;)V",
        f"""    .locals 4

    invoke-super {{p0, p1}}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "{pkg_name}"

    invoke-static {{p0, v0}}, Lcom/samsung/android/settings/PkgUtils;->isPackageEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Landroid/content/Intent;

    invoke-direct {{v0}}, Landroid/content/Intent;-><init>()V

    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "{pkg_name}"

    const-string v3, "{activity_name}"

    invoke-direct {{v1, v2, v3}}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {{v0, v1}}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const-string v1, "from_settings"

    const/4 v2, 0x1

    invoke-virtual {{v0, v1, v2}}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {{p0, v0}}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_0
    invoke-virtual {{p0}}, Landroid/app/Activity;->finish()V

    return-void""",
    )
    activity.write()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
