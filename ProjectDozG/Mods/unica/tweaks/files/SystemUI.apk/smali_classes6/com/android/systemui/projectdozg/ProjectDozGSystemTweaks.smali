.class public final Lcom/android/systemui/projectdozg/ProjectDozGSystemTweaks;
.super Ljava/lang/Object;
.source "ProjectDozGSystemTweaks.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isEnabled(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x0

    if-eqz p0, :done

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, p1, v0}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    if-eqz p0, :done

    const/4 v0, 0x1
    :try_end_0
    goto :done

    :catch_0
    move-exception p0

    const/4 v0, 0x0
    :done
    return v0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
.end method

.method public static isCarrierTextHidden(Landroid/content/Context;)Z
    .locals 1

    const-string v0, "projectdozg_hide_carrier_text"

    invoke-static {p0, v0}, Lcom/android/systemui/projectdozg/ProjectDozGSystemTweaks;->isEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static isLowBatteryWarningSuppressed(Landroid/content/Context;)Z
    .locals 1

    const-string v0, "projectdozg_suppress_low_battery_warning"

    invoke-static {p0, v0}, Lcom/android/systemui/projectdozg/ProjectDozGSystemTweaks;->isEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static isScreenshotAnimationDisabled(Landroid/content/Context;)Z
    .locals 1

    const-string v0, "projectdozg_disable_screenshot_animation"

    invoke-static {p0, v0}, Lcom/android/systemui/projectdozg/ProjectDozGSystemTweaks;->isEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static isScreenshotSoundMuted(Landroid/content/Context;)Z
    .locals 1

    const-string v0, "projectdozg_mute_screenshot_sound"

    invoke-static {p0, v0}, Lcom/android/systemui/projectdozg/ProjectDozGSystemTweaks;->isEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static isScreenshotVibrationMuted(Landroid/content/Context;)Z
    .locals 1

    const-string v0, "projectdozg_mute_screenshot_vibration"

    invoke-static {p0, v0}, Lcom/android/systemui/projectdozg/ProjectDozGSystemTweaks;->isEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method
