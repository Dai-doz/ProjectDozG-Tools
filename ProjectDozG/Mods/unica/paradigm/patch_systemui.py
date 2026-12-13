#!/usr/bin/env python3
import pathlib
import sys

from smali_patcher import SmaliFile, copy_overlay_tree, find_smali


APP_OPS_OLD = """    const-string v0, "com.samsung.sightcare"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/android/systemui/appops/AppOpsControllerImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v3, "android"

    invoke-virtual {v1, v3, v0}, Landroid/content/pm/PackageManager;->checkSignatures(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    return v2

    :cond_0
"""

APP_OPS_NEW = """    const-string v0, "com.samsung.android.sead"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, "android"

    if-eqz v1, :unica_ead_sightcare

    iget-object v1, p0, Lcom/android/systemui/appops/AppOpsControllerImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, v3, v0}, Landroid/content/pm/PackageManager;->checkSignatures(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :unica_ead_hidden

    :unica_ead_sightcare
    const-string v0, "com.samsung.sightcare"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/android/systemui/appops/AppOpsControllerImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, v3, v0}, Landroid/content/pm/PackageManager;->checkSignatures(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    :unica_ead_hidden
    return v2

    :cond_0
"""

SEAD_VIEW_FIELD = (
    ".field public final quickBrightnessSeadView:"
    "Lcom/android/systemui/settings/brightness/QuickBrightnessSeadView;"
)

CONSTRUCTOR_OLD = """    iput-object p2, p0, Lcom/android/systemui/settings/brightness/BrightnessDetailAdapter;->quickSALog:Lcom/android/systemui/settings/brightness/QuickSALog;

    sget-object p1, Lcom/android/systemui/Dependency;->sDependency:Lcom/android/systemui/Dependency;
"""

CONSTRUCTOR_NEW = """    iput-object p2, p0, Lcom/android/systemui/settings/brightness/BrightnessDetailAdapter;->quickSALog:Lcom/android/systemui/settings/brightness/QuickSALog;

    new-instance p1, Lcom/android/systemui/settings/brightness/QuickBrightnessSeadView;

    invoke-direct {p1}, Lcom/android/systemui/settings/brightness/QuickBrightnessSeadView;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/settings/brightness/BrightnessDetailAdapter;->quickBrightnessSeadView:Lcom/android/systemui/settings/brightness/QuickBrightnessSeadView;

    sget-object p1, Lcom/android/systemui/Dependency;->sDependency:Lcom/android/systemui/Dependency;
"""

BRIGHTNESS_ANCHOR = "    :cond_19\n    if-eqz v2, :cond_1c"

BRIGHTNESS_EAD = """    :cond_19
    iget-object v5, v0, Lcom/android/systemui/settings/brightness/BrightnessDetailAdapter;->quickBrightnessSeadView:Lcom/android/systemui/settings/brightness/QuickBrightnessSeadView;

    if-eqz v5, :unica_ead_extra_brightness

    move-object v6, v3

    check-cast v6, Landroid/view/ViewGroup;

    new-instance v7, Lcom/android/systemui/settings/brightness/BrightnessDetailAdapter$initBrightnessDetail$8;

    invoke-direct {v7, v0}, Lcom/android/systemui/settings/brightness/BrightnessDetailAdapter$initBrightnessDetail$8;-><init>(Lcom/android/systemui/settings/brightness/BrightnessDetailAdapter;)V

    invoke-virtual {v7, v6}, Lcom/android/systemui/settings/brightness/BrightnessDetailAdapter$initBrightnessDetail$8;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v1, v6}, Lcom/android/systemui/qs/SecQSSwitchPreference;->inflateSwitch(Landroid/content/Context;Landroid/view/ViewGroup;)Lcom/android/systemui/qs/SecQSSwitchPreference;

    move-result-object v7

    if-eqz v7, :unica_ead_extra_brightness

    const v8, 0x7f0a0df6

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v8

    instance-of v11, v8, Landroid/widget/TextView;

    if-eqz v11, :unica_ead_title_cast

    const/4 v8, 0x0

    goto :unica_ead_title_ready

    :unica_ead_title_cast
    check-cast v8, Landroid/widget/TextView;

    :unica_ead_title_ready
    if-eqz v8, :unica_ead_summary

    const v11, 0x7f130349

    invoke-virtual {v1, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v11, 0x7f071182

    invoke-static {v8, v11, v10, v9}, Lcom/android/systemui/FontSizeUtils;->updateFontSize(Landroid/widget/TextView;IFF)V

    :unica_ead_summary
    const v11, 0x7f0a0dfd

    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    if-eqz v8, :unica_ead_switch

    const v11, 0x7f130348

    invoke-virtual {v1, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v11, 0x0

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setVisibility(I)V

    const v11, 0x7f071196

    invoke-static {v8, v11, v10, v9}, Lcom/android/systemui/FontSizeUtils;->updateFontSize(Landroid/widget/TextView;IFF)V

    :unica_ead_switch
    const v11, 0x7f0a0dfe

    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroidx/appcompat/widget/SwitchCompat;

    if-eqz v8, :unica_ead_extra_brightness

    sget v11, Lcom/android/systemui/settings/brightness/QuickBrightnessSeadView;->$r8$clinit:I

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v11

    const-string v12, "ead_enabled"

    const/4 v13, 0x0

    const/4 v14, -0x2

    invoke-static {v11, v12, v13, v14}, Landroid/provider/Settings$System;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v11

    const/4 v12, 0x1

    if-ne v11, v12, :unica_ead_unchecked

    const/4 v11, 0x1

    goto :unica_ead_set_checked

    :unica_ead_unchecked
    const/4 v11, 0x0

    :unica_ead_set_checked
    invoke-virtual {v8, v11}, Landroidx/appcompat/widget/SwitchCompat;->setChecked(Z)V

    new-instance v11, Lcom/android/systemui/settings/brightness/QuickBrightnessSeadView$initBrightnessDetail$1$1$1;

    invoke-direct {v11, v5, v7, v1}, Lcom/android/systemui/settings/brightness/QuickBrightnessSeadView$initBrightnessDetail$1$1$1;-><init>(Lcom/android/systemui/settings/brightness/QuickBrightnessSeadView;Lcom/android/systemui/qs/SecQSSwitchPreference;Landroid/content/Context;)V

    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v6, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :unica_ead_extra_brightness
"""


def patch_app_ops(ui_dir: pathlib.Path) -> None:
    app_ops = SmaliFile(
        find_smali(ui_dir, "com/android/systemui/appops/AppOpsControllerImpl.smali")
    )
    sig = "isUserVisible(Ljava/lang/String;Ljava/lang/String;)Z"
    segment = app_ops.get_method(sig)
    if "com.samsung.android.sead" in segment:
        if "unica_ead_hidden" not in segment:
            raise RuntimeError("AppOpsControllerImpl: unexpected partial EAD patch")
        return
    app_ops.replace_in_method(sig, APP_OPS_OLD, APP_OPS_NEW, label="isUserVisible EAD")
    app_ops.write()


def patch_brightness(ui_dir: pathlib.Path) -> None:
    detail = SmaliFile(
        find_smali(
            ui_dir,
            "com/android/systemui/settings/brightness/BrightnessDetailAdapter.smali",
        )
    )
    detail.add_field(SEAD_VIEW_FIELD)

    if "new-instance p1, Lcom/android/systemui/settings/brightness/QuickBrightnessSeadView;" in detail.text:
        if "unica_ead_extra_brightness" not in detail.text:
            raise RuntimeError("BrightnessDetailAdapter: unexpected partial EAD patch")
    elif "unica_ead_extra_brightness" in detail.text:
        raise RuntimeError("BrightnessDetailAdapter: view exists without constructor patch")
    else:
        detail.replace(
            CONSTRUCTOR_OLD,
            CONSTRUCTOR_NEW,
            label="BrightnessDetailAdapter constructor EAD",
        )
        detail.replace_in_method(
            "createDetailView(Landroid/content/Context;Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;",
            BRIGHTNESS_ANCHOR,
            BRIGHTNESS_EAD + "\n    if-eqz v2, :cond_1c",
            label="createDetailView EAD",
        )
    detail.write()


def main() -> int:
    ui_dir = pathlib.Path(sys.argv[1])
    mod_dir = pathlib.Path(__file__).resolve().parent
    copy_overlay_tree(mod_dir / "files/SystemUI.apk", ui_dir)
    patch_app_ops(ui_dir)
    patch_brightness(ui_dir)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
