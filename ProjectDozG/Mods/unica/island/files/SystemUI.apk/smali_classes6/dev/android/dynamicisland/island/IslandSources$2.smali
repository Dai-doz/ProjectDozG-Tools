.class public final synthetic Ldev/android/dynamicisland/island/IslandSources$2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/IslandSources;"
    method = "lambda$new$1"
    proto = "(Landroid/os/Handler;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/os/Handler;


# direct methods
.method public synthetic constructor <init>(Landroid/os/Handler;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandSources$2;->f$0:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandSources$2;->f$0:Landroid/os/Handler;

    invoke-static {v0}, Ldev/android/dynamicisland/island/IslandSources;->lambda$new$1(Landroid/os/Handler;)V

    return-void
.end method
