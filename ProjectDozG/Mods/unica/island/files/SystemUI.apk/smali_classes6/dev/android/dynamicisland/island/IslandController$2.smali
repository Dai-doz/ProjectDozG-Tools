.class Ldev/android/dynamicisland/island/IslandController$2;
.super Landroid/content/BroadcastReceiver;
.source "IslandController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/android/dynamicisland/island/IslandController;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/android/dynamicisland/island/IslandController;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/IslandController;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 128
    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandController$2;->this$0:Ldev/android/dynamicisland/island/IslandController;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 131
    const-string p1, "com.android.settings"

    invoke-virtual {p0}, Ldev/android/dynamicisland/island/IslandController$2;->getSentFromPackage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    .line 132
    return-void

    .line 134
    :cond_d
    invoke-static {p2}, Ldev/android/dynamicisland/settings/ModuleSettings;->applyPlacementPreview(Landroid/content/Intent;)V

    .line 135
    iget-object p1, p0, Ldev/android/dynamicisland/island/IslandController$2;->this$0:Ldev/android/dynamicisland/island/IslandController;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/IslandController;->requestRefresh()V

    .line 136
    return-void
.end method
