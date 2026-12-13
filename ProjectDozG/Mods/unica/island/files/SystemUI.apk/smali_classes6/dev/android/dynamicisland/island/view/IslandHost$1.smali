.class Ldev/android/dynamicisland/island/view/IslandHost$1;
.super Ljava/lang/Object;
.source "IslandHost.java"

# interfaces
.implements Ldev/android/dynamicisland/island/view/IslandHost;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/island/view/IslandHost;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public audio()Ldev/android/dynamicisland/island/feedback/AudioLevels;
    .registers 2

    .line 20
    const/4 v0, 0x0

    return-object v0
.end method

.method public hasMinimized()Z
    .registers 2

    .line 25
    const/4 v0, 0x0

    return v0
.end method

.method public onCycle(I)V
    .registers 2

    .line 29
    return-void
.end method

.method public onExpandedChanged(Z)V
    .registers 2

    .line 32
    return-void
.end method

.method public onIslandFrame()V
    .registers 1

    .line 35
    return-void
.end method

.method public onItemAction(Ldev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/model/IslandItem$Action;)V
    .registers 3

    .line 38
    return-void
.end method

.method public onMinimize(Ldev/android/dynamicisland/island/model/IslandItem;)V
    .registers 2

    .line 41
    return-void
.end method

.method public onOpenItem(Ldev/android/dynamicisland/island/model/IslandItem;Landroid/graphics/RectF;)V
    .registers 3

    .line 44
    return-void
.end method

.method public onRestore()V
    .registers 1

    .line 47
    return-void
.end method

.method public onShadeDragEvent(Landroid/view/MotionEvent;)V
    .registers 2

    .line 50
    return-void
.end method

.method public onShadeDragStart(FFJ)V
    .registers 5

    .line 53
    return-void
.end method

.method public onShadeFade(FFFF)Z
    .registers 5

    .line 57
    const/4 p1, 0x0

    return p1
.end method

.method public onWindowHeightNeeded(I)V
    .registers 2

    .line 61
    return-void
.end method
