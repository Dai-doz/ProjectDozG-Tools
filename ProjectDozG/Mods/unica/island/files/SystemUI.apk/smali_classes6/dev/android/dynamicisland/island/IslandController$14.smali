.class public final synthetic Ldev/android/dynamicisland/island/IslandController$14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/IslandController;"
    method = "start"
    proto = "()V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/IslandController;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/IslandController;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandController$14;->f$0:Ldev/android/dynamicisland/island/IslandController;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController$14;->f$0:Ldev/android/dynamicisland/island/IslandController;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/IslandController;->start()V

    return-void
.end method
