.class public final Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutUtils;
.super Ljava/lang/Object;
.source "ProjectDozGAboutUtils.java"

# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getResourceId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    if-eqz p0, :zero

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, p2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0

    :zero
    const/4 v0, 0x0

    return v0
.end method

.method public static initStockDeviceImageIfNeeded(Lcom/samsung/android/settings/deviceinfo/aboutphone/DeviceInfoHeader;)V
    .locals 1

    if-eqz p0, :ret

    invoke-static {}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutUtils;->isColorOsStyleEnabled()Z

    move-result v0

    if-nez v0, :ret

    invoke-virtual {p0}, Lcom/samsung/android/settings/deviceinfo/aboutphone/DeviceInfoHeader;->initDeviceImage()V

    :ret
    return-void
.end method

.method public static initStockInfoChartIfNeeded(Lcom/samsung/android/settings/deviceinfo/aboutphone/DeviceInfoHeader;)V
    .locals 1

    if-eqz p0, :ret

    invoke-static {}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutUtils;->isColorOsStyleEnabled()Z

    move-result v0

    if-nez v0, :ret

    invoke-virtual {p0}, Lcom/samsung/android/settings/deviceinfo/aboutphone/DeviceInfoHeader;->initInfoChart()V

    :ret
    return-void
.end method

.method public static isColorOsStyleEnabled()Z
    .locals 2

    const-string v0, "persist.sys.unica.about_coloros"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/SemSystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static resolveAboutMorePreferenceScreenResId(Landroid/content/Context;)I
    .locals 2

    const-string v0, "projectdozg_about_more"

    const-string v1, "xml"

    invoke-static {p0, v0, v1}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutUtils;->getResourceId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static resolveAboutPreferenceScreenResId(Landroid/content/Context;)I
    .locals 2

    invoke-static {}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutUtils;->isColorOsStyleEnabled()Z

    move-result v0

    if-eqz v0, :stock

    const-string v0, "projectdozg_about_coloros"

    const-string v1, "xml"

    invoke-static {p0, v0, v1}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutUtils;->getResourceId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :stock

    return v0

    :stock
    const-string v0, "sec_my_device_info"

    const-string v1, "xml"

    invoke-static {p0, v0, v1}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutUtils;->getResourceId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static resolveHeaderLayout(Landroid/content/Context;)I
    .locals 2

    invoke-static {}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutUtils;->isColorOsStyleEnabled()Z

    move-result v0

    if-eqz v0, :stock

    const-string v0, "projectdozg_about_header"

    const-string v1, "layout"

    invoke-static {p0, v0, v1}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutUtils;->getResourceId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :stock

    return v0

    :stock
    const-string v0, "sec_device_info_settings_header"

    const-string v1, "layout"

    invoke-static {p0, v0, v1}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutUtils;->getResourceId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method
