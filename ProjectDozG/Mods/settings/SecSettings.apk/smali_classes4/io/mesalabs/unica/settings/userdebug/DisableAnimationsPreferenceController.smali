.class public Lio/mesalabs/unica/settings/userdebug/DisableAnimationsPreferenceController;
.super Lcom/android/settings/core/TogglePreferenceController;
.source "DisableAnimationsPreferenceController.java"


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
    .locals 5

    iget-object v0, p0, Lio/mesalabs/unica/settings/userdebug/DisableAnimationsPreferenceController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const-string v3, "animator_duration_scale"

    invoke-static {v0, v3, v2}, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result v3

    cmpl-float v4, v3, v1

    if-lez v4, :not_disabled

    const-string v3, "window_animation_scale"

    invoke-static {v0, v3, v2}, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result v3

    cmpl-float v4, v3, v1

    if-lez v4, :not_disabled

    const-string v3, "transition_animation_scale"

    invoke-static {v0, v3, v2}, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result v3

    cmpl-float v4, v3, v1

    if-lez v4, :not_disabled

    const/4 v0, 0x1

    return v0

    :not_disabled
    const/4 v0, 0x0

    return v0
.end method

.method public setChecked(Z)Z
    .locals 5

    iget-object v0, p0, Lio/mesalabs/unica/settings/userdebug/DisableAnimationsPreferenceController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    if-eqz p1, :off

    const/4 v1, 0x0

    goto :write

    :off
    const/high16 v1, 0x3f800000    # 1.0f

    :write
    const-string v2, "animator_duration_scale"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->putFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)Z

    move-result v3

    const-string v2, "window_animation_scale"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->putFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)Z

    move-result v4

    and-int/2addr v3, v4

    const-string v2, "transition_animation_scale"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->putFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)Z

    move-result v4

    and-int/2addr v3, v4

    return v3
.end method
