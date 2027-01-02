.class public Lio/mesalabs/unica/settings/ui/DisableScreenshotAnimationPreferenceController;
.super Lcom/android/settings/core/TogglePreferenceController;
.source "DisableScreenshotAnimationPreferenceController.java"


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
    .locals 3

    iget-object v0, p0, Lio/mesalabs/unica/settings/ui/DisableScreenshotAnimationPreferenceController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "projectdozg_disable_screenshot_animation"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :off

    const/4 v2, 0x1

    return v2

    :off
    const/4 v2, 0x0

    return v2
.end method

.method public setChecked(Z)Z
    .locals 3

    iget-object v0, p0, Lio/mesalabs/unica/settings/ui/DisableScreenshotAnimationPreferenceController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "projectdozg_disable_screenshot_animation"

    if-eqz p1, :off

    const/4 v2, 0x1

    goto :write

    :off
    const/4 v2, 0x0

    :write
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v0

    return v0
.end method
