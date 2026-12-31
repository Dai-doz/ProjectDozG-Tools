.class public final Lcom/android/systemui/projectdozg/ProjectDozGStatusBarReceiver;
.super Landroid/content/BroadcastReceiver;
.source "ProjectDozGStatusBarReceiver.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    :try_start_0
    if-eqz p2, :return_ok

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :return_ok

    const-string v1, "com.projectdozg.action.STATUS_BAR_STYLE_CHANGED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :check_restart

    invoke-static {p1}, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->reloadStyle(Landroid/content/Context;)V

    return-void

    :check_restart
    const-string v1, "com.projectdozg.action.RESTART_SYSTEMUI"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :return_ok

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarRestartRunnable;

    invoke-direct {v1}, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarRestartRunnable;-><init>()V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :return_ok
    return-void
    :try_end_0

    :catchall_0
    move-exception v0

    const-string v1, "ProjectDozGStatusBar"

    const-string v2, "receiver failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
.end method
