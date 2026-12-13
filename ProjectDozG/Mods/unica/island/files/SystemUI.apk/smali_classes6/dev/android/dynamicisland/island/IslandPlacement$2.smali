.class public final synthetic Ldev/android/dynamicisland/island/IslandPlacement$2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/IslandPlacement;"
    method = "lambda$new$0"
    proto = "(Landroid/os/Handler;Landroid/view/View;IIIIIIII)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/IslandPlacement;

.field public final synthetic f$1:Landroid/os/Handler;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/IslandPlacement;Landroid/os/Handler;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandPlacement$2;->f$0:Ldev/android/dynamicisland/island/IslandPlacement;

    iput-object p2, p0, Ldev/android/dynamicisland/island/IslandPlacement$2;->f$1:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public final onLayoutChange(Landroid/view/View;IIIIIIII)V
    .registers 21

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement$2;->f$0:Ldev/android/dynamicisland/island/IslandPlacement;

    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandPlacement$2;->f$1:Landroid/os/Handler;

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    invoke-static/range {v0 .. v10}, Ldev/android/dynamicisland/island/IslandPlacement;->$r8$lambda$253kZWReGfHBBobHdphLzBd4_78(Ldev/android/dynamicisland/island/IslandPlacement;Landroid/os/Handler;Landroid/view/View;IIIIIIII)V

    return-void
.end method
