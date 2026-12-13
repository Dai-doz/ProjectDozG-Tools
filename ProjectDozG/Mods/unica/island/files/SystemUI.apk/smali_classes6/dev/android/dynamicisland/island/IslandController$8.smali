.class public final synthetic Ldev/android/dynamicisland/island/IslandController$8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/IslandController;"
    method = "lambda$onNotificationsSnapshot$5"
    proto = "(Ljava/util/List;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/IslandController;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/IslandController;Ljava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandController$8;->f$0:Ldev/android/dynamicisland/island/IslandController;

    iput-object p2, p0, Ldev/android/dynamicisland/island/IslandController$8;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController$8;->f$0:Ldev/android/dynamicisland/island/IslandController;

    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandController$8;->f$1:Ljava/util/List;

    invoke-static {v0, v1}, Ldev/android/dynamicisland/island/IslandController;->$r8$lambda$8eInFfn1XzvgIP5qLwtH_-LNsbE(Ldev/android/dynamicisland/island/IslandController;Ljava/util/List;)V

    return-void
.end method
