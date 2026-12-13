.class public final synthetic Ldev/android/dynamicisland/island/IslandController$6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/IslandPlacement;"
    method = "view"
    proto = "()Ldev/android/dynamicisland/island/view/IslandView;"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/IslandPlacement;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/IslandPlacement;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandController$6;->f$0:Ldev/android/dynamicisland/island/IslandPlacement;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController$6;->f$0:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/IslandPlacement;->view()Ldev/android/dynamicisland/island/view/IslandView;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    return-object v0
.end method
