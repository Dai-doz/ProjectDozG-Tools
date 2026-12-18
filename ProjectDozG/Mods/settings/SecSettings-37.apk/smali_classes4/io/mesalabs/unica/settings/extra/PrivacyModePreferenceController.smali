.class public Lio/mesalabs/unica/settings/extra/PrivacyModePreferenceController;
.super Lcom/android/settings/core/TogglePreferenceController;
.source "PrivacyModePreferenceController.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 11
    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/TogglePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 12
    return-void
.end method


# virtual methods
.method public getAvailabilityStatus()I
    .registers 2

    .line 16
    const/4 v0, 0x0

    return v0
.end method

.method public isChecked()Z
    .registers 4

    .line 21
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/PrivacyModePreferenceController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "samsung_errorlog_agree"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 23
    if-nez v0, :cond_10

    const/4 v2, 0x1

    :cond_10
    return v2
.end method

.method public setChecked(Z)Z
    .registers 5

    .line 28
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/PrivacyModePreferenceController;->mContext:Landroid/content/Context;

    xor-int/lit8 v1, p1, 0x1

    const/4 v2, 0x1

    xor-int/2addr p1, v2

    invoke-static {v0, v1, p1}, Lcom/samsung/android/settings/security/SecurityUtils;->setDiagnostic(Landroid/content/Context;ZZ)V

    .line 29
    return v2
.end method
