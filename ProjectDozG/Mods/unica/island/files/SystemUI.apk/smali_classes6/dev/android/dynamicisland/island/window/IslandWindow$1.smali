.class public final synthetic Ldev/android/dynamicisland/island/window/IslandWindow$1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/window/IslandWindow;"
    method = "onPreDraw"
    proto = "()Z"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/window/IslandWindow;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/window/IslandWindow;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/window/IslandWindow$1;->f$0:Ldev/android/dynamicisland/island/window/IslandWindow;

    return-void
.end method


# virtual methods
.method public final onPreDraw()Z
    .registers 2

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow$1;->f$0:Ldev/android/dynamicisland/island/window/IslandWindow;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/window/IslandWindow;->onPreDraw()Z

    move-result v0

    return v0
.end method
