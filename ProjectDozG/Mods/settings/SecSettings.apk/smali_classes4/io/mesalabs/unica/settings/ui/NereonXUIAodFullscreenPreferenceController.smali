.class public Lio/mesalabs/unica/settings/ui/NereonXUIAodFullscreenPreferenceController;
.super Lcom/android/settings/core/TogglePreferenceController;
.source "NereonXUIAodFullscreenPreferenceController.java"


# instance fields
.field public mRebootDialog:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/TogglePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getAvailabilityStatus()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isChecked()Z
    .locals 1

    const-string p0, "persist.sys.unica.aod_fullscreen"

    const/4 v0, 0x1

    invoke-static {p0, v0}, Landroid/os/SemSystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public isControllable()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public setChecked(Z)Z
    .locals 2

    const-string v0, "persist.sys.unica.aod_fullscreen"

    invoke-static {p1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/os/SemSystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lio/mesalabs/unica/settings/ui/NereonXUIAodFullscreenPreferenceController;->mRebootDialog:Landroidx/appcompat/app/AlertDialog;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/settingslib/core/AbstractPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lio/mesalabs/unica/utils/Utils;->createRebootDialog(Landroid/content/Context;)Landroidx/appcompat/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lio/mesalabs/unica/settings/ui/NereonXUIAodFullscreenPreferenceController;->mRebootDialog:Landroidx/appcompat/app/AlertDialog;

    :cond_0
    iget-object p0, p0, Lio/mesalabs/unica/settings/ui/NereonXUIAodFullscreenPreferenceController;->mRebootDialog:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    const/4 p0, 0x1

    return p0
.end method
