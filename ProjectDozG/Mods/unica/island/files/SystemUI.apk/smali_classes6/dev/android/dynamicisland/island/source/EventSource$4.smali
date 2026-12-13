.class Ldev/android/dynamicisland/island/source/EventSource$4;
.super Landroid/hardware/camera2/CameraManager$TorchCallback;
.source "EventSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/android/dynamicisland/island/source/EventSource;->startToggles()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/android/dynamicisland/island/source/EventSource;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/source/EventSource;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 175
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/EventSource$4;->this$0:Ldev/android/dynamicisland/island/source/EventSource;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraManager$TorchCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onTorchModeChanged(Ljava/lang/String;Z)V
    .registers 4

    .line 179
    :try_start_0
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/EventSource$4;->this$0:Ldev/android/dynamicisland/island/source/EventSource;

    invoke-virtual {v0, p1, p2}, Ldev/android/dynamicisland/island/source/EventSource;->onTorch(Ljava/lang/String;Z)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 182
    goto :goto_c

    .line 180
    :catchall_6
    move-exception p1

    .line 181
    const-string p2, "EventSource.torch"

    invoke-static {p2, p1}, Ldev/android/dynamicisland/xposed/XLog;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 183
    :goto_c
    return-void
.end method
