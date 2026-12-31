.class public final Lcom/android/systemui/projectdozg/ProjectDozGStatusBarRestartRunnable;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "ProjectDozGStatusBarRestartRunnable.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    :try_start_0
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V
    :try_end_0
    goto :done

    :catchall_0
    move-exception v0

    const-string v1, "ProjectDozGStatusBar"

    const-string v2, "restart failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :done
    return-void
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
.end method
