.class public Lio/mesalabs/unica/settings/extra/DeepSleepPreferenceController;
.super Lcom/android/settings/core/TogglePreferenceController;
.source "DeepSleepPreferenceController.java"


# instance fields
.field private mRebootDialog:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 16
    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/TogglePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 17
    return-void
.end method


# virtual methods
.method public getAvailabilityStatus()I
    .registers 2

    .line 21
    const/4 v0, 0x0

    return v0
.end method

.method public isChecked()Z
    .registers 3

    .line 26
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/DeepSleepPreferenceController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "cached_apps_freezer"

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 28
    const-string v1, "enabled"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public setChecked(Z)Z
    .registers 4

    .line 33
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/DeepSleepPreferenceController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 34
    if-eqz p1, :cond_b

    const-string p1, "enabled"

    goto :goto_d

    :cond_b
    const-string p1, "disabled"

    .line 33
    :goto_d
    const-string v1, "cached_apps_freezer"

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 35
    iget-object p1, p0, Lio/mesalabs/unica/settings/extra/DeepSleepPreferenceController;->mRebootDialog:Landroidx/appcompat/app/AlertDialog;

    if-nez p1, :cond_1e

    .line 36
    iget-object p1, p0, Lio/mesalabs/unica/settings/extra/DeepSleepPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lio/mesalabs/unica/utils/Utils;->createRebootDialog(Landroid/content/Context;)Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lio/mesalabs/unica/settings/extra/DeepSleepPreferenceController;->mRebootDialog:Landroidx/appcompat/app/AlertDialog;

    .line 38
    :cond_1e
    iget-object p1, p0, Lio/mesalabs/unica/settings/extra/DeepSleepPreferenceController;->mRebootDialog:Landroidx/appcompat/app/AlertDialog;

    if-eqz p1, :cond_27

    .line 39
    iget-object p1, p0, Lio/mesalabs/unica/settings/extra/DeepSleepPreferenceController;->mRebootDialog:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->show()V

    .line 41
    :cond_27
    const/4 p1, 0x1

    return p1
.end method
