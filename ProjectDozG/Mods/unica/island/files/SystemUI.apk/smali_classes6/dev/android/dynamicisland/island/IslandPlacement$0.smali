.class public final synthetic Ldev/android/dynamicisland/island/IslandPlacement$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/IslandPlacement;"
    method = "createWindowWithoutStatusBar"
    proto = "()V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/IslandPlacement;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/IslandPlacement;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandPlacement$0;->f$0:Ldev/android/dynamicisland/island/IslandPlacement;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement$0;->f$0:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-static {v0}, Ldev/android/dynamicisland/island/IslandPlacement;->$r8$lambda$nD7BrT12fgmoYCfnwpfamI1dAIw(Ldev/android/dynamicisland/island/IslandPlacement;)V

    return-void
.end method
