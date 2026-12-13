.class Ldev/android/dynamicisland/island/IslandController$1;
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

    .line 117
    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandController$1;->this$0:Ldev/android/dynamicisland/island/IslandController;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 120
    iget-object p1, p0, Ldev/android/dynamicisland/island/IslandController$1;->this$0:Ldev/android/dynamicisland/island/IslandController;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/IslandController;->requestRefresh()V

    .line 121
    return-void
.end method
