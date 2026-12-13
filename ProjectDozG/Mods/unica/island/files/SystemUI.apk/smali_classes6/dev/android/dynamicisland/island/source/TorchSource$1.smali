.class Ldev/android/dynamicisland/island/source/TorchSource$1;
.super Landroid/hardware/camera2/CameraManager$TorchCallback;
.source "TorchSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/android/dynamicisland/island/source/TorchSource;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/android/dynamicisland/island/source/TorchSource;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/source/TorchSource;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 84
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/TorchSource$1;->this$0:Ldev/android/dynamicisland/island/source/TorchSource;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraManager$TorchCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onTorchModeChanged(Ljava/lang/String;Z)V
    .registers 4

    .line 87
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/TorchSource$1;->this$0:Ldev/android/dynamicisland/island/source/TorchSource;

    invoke-static {v0}, Ldev/android/dynamicisland/island/source/TorchSource;->-$$Nest$fgetcameraId(Ldev/android/dynamicisland/island/source/TorchSource;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 88
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/TorchSource$1;->this$0:Ldev/android/dynamicisland/island/source/TorchSource;

    invoke-static {p1, p2}, Ldev/android/dynamicisland/island/source/TorchSource;->-$$Nest$monMode(Ldev/android/dynamicisland/island/source/TorchSource;Z)V

    .line 90
    :cond_11
    return-void
.end method

.method public onTorchStrengthLevelChanged(Ljava/lang/String;I)V
    .registers 4

    .line 94
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/TorchSource$1;->this$0:Ldev/android/dynamicisland/island/source/TorchSource;

    invoke-static {v0}, Ldev/android/dynamicisland/island/source/TorchSource;->-$$Nest$fgetcameraId(Ldev/android/dynamicisland/island/source/TorchSource;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 95
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/TorchSource$1;->this$0:Ldev/android/dynamicisland/island/source/TorchSource;

    invoke-static {p1, p2}, Ldev/android/dynamicisland/island/source/TorchSource;->-$$Nest$monLevel(Ldev/android/dynamicisland/island/source/TorchSource;I)V

    .line 97
    :cond_11
    return-void
.end method
