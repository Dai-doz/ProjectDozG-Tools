.class public Lio/mesalabs/unica/settings/userdebug/LoggerPreferenceController;
.super Lcom/android/settings/core/TogglePreferenceController;
.source "LoggerPreferenceController.java"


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

    iget-object v0, p0, Lio/mesalabs/unica/settings/userdebug/LoggerPreferenceController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "unica_userdebug_logger"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :off

    invoke-static {}, Lio/mesalabs/unica/settings/userdebug/UserdebugLoggerService;->isRunning()Z

    move-result v0

    return v0

    :off
    const/4 v2, 0x0

    return v2
.end method

.method public setChecked(Z)Z
    .locals 5

    iget-object v0, p0, Lio/mesalabs/unica/settings/userdebug/LoggerPreferenceController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz p1, :value_ready

    const/4 v2, 0x1

    :value_ready
    const-string v3, "unica_userdebug_logger"

    invoke-static {v1, v3, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :fail

    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    const-class v4, Lio/mesalabs/unica/settings/userdebug/UserdebugLoggerService;

    invoke-virtual {v2, v0, v4}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object v2

    if-eqz p1, :stop

    :try_start_0
    invoke-virtual {v0, v2}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :success

    :catch_0
    move-exception v0

    const/4 v2, 0x0

    invoke-static {v1, v3, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :fail

    :stop
    invoke-virtual {v0, v2}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z

    :success
    const/4 v0, 0x1

    return v0

    :fail
    const/4 v0, 0x0

    return v0
.end method
