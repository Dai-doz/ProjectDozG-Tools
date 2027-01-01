.class public Lio/mesalabs/unica/settings/userdebug/UserdebugLoggerService;
.super Landroid/app/Service;
.source "UserdebugLoggerService.java"


# static fields
.field private static final CHANNEL_ID:Ljava/lang/String; = "projectdozg_logger"

.field private static final LOG_DIR:Ljava/lang/String; = "/sdcard/ProjectDozG/logs"

.field private static final NOTIFICATION_ID:I = 0x5052

.field private static sProcess:Ljava/lang/Process;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method private createNotificationChannel()V
    .locals 4

    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "projectdozg_logger"

    const-string v2, "ProjectDozG Logger"

    const/4 v3, 0x2

    invoke-direct {v0, v1, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const-string v1, "Saves device logs to /sdcard/ProjectDozG/logs"

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    const-string v1, "notification"

    invoke-virtual {p0, v1}, Landroid/app/Service;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    if-eqz v1, :done

    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :done
    return-void
.end method

.method public static isRunning()Z
    .locals 1

    sget-object v0, Lio/mesalabs/unica/settings/userdebug/UserdebugLoggerService;->sProcess:Ljava/lang/Process;

    if-eqz v0, :not_running

    invoke-virtual {v0}, Ljava/lang/Process;->isAlive()Z

    move-result v0

    return v0

    :not_running
    const/4 v0, 0x0

    return v0
.end method

.method private startLogger()V
    .locals 8

    sget-object v0, Lio/mesalabs/unica/settings/userdebug/UserdebugLoggerService;->sProcess:Ljava/lang/Process;

    if-eqz v0, :start

    invoke-virtual {v0}, Ljava/lang/Process;->isAlive()Z

    move-result v0

    if-eqz v0, :already

    :start
    new-instance v0, Ljava/io/File;

    const-string v1, "/sdcard/ProjectDozG/logs"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    new-instance v1, Ljava/io/File;

    const-string v2, "logcat.log"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v0, 0x5

    new-array v2, v0, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "/system/bin/logcat"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "-v"

    aput-object v4, v2, v3

    const/4 v3, 0x2

    const-string v4, "threadtime"

    aput-object v4, v2, v3

    const/4 v3, 0x3

    const-string v4, "-f"

    aput-object v4, v2, v3

    const/4 v3, 0x4

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v2

    sput-object v2, Lio/mesalabs/unica/settings/userdebug/UserdebugLoggerService;->sProcess:Ljava/lang/Process;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :already

    :catch_0
    move-exception v0

    :already
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .locals 0

    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    invoke-direct {p0}, Lio/mesalabs/unica/settings/userdebug/UserdebugLoggerService;->createNotificationChannel()V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    sget-object v0, Lio/mesalabs/unica/settings/userdebug/UserdebugLoggerService;->sProcess:Ljava/lang/Process;

    if-eqz v0, :done

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    const/4 v0, 0x0

    sput-object v0, Lio/mesalabs/unica/settings/userdebug/UserdebugLoggerService;->sProcess:Ljava/lang/Process;

    :done
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 4

    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    new-instance v0, Landroid/app/Notification$Builder;

    const-string v1, "projectdozg_logger"

    invoke-direct {v0, p0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/app/Service;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "ic_unica_settings_extra"

    const-string v3, "drawable"

    invoke-virtual {p0}, Landroid/app/Service;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v2, v3, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v0

    const-string v1, "ProjectDozG Logger"

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    const-string v1, "Saving logs to /sdcard/ProjectDozG/logs/logcat.log"

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    const/16 v1, 0x5052

    invoke-virtual {p0, v1, v0}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;)V

    invoke-direct {p0}, Lio/mesalabs/unica/settings/userdebug/UserdebugLoggerService;->startLogger()V

    const/4 v0, 0x1

    return v0
.end method
