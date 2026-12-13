.class public interface abstract Ldev/android/dynamicisland/island/view/IslandHost;
.super Ljava/lang/Object;
.source "IslandHost.java"


# static fields
.field public static final NONE:Ldev/android/dynamicisland/island/view/IslandHost;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 17
    new-instance v0, Ldev/android/dynamicisland/island/view/IslandHost$1;

    invoke-direct {v0}, Ldev/android/dynamicisland/island/view/IslandHost$1;-><init>()V

    sput-object v0, Ldev/android/dynamicisland/island/view/IslandHost;->NONE:Ldev/android/dynamicisland/island/view/IslandHost;

    return-void
.end method


# virtual methods
.method public abstract audio()Ldev/android/dynamicisland/island/feedback/AudioLevels;
.end method

.method public abstract hasMinimized()Z
.end method

.method public abstract onCycle(I)V
.end method

.method public abstract onExpandedChanged(Z)V
.end method

.method public abstract onIslandFrame()V
.end method

.method public abstract onItemAction(Ldev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/model/IslandItem$Action;)V
.end method

.method public abstract onMinimize(Ldev/android/dynamicisland/island/model/IslandItem;)V
.end method

.method public abstract onOpenItem(Ldev/android/dynamicisland/island/model/IslandItem;Landroid/graphics/RectF;)V
.end method

.method public onPeekClosed()V
    .registers 1

    .line 14
    return-void
.end method

.method public abstract onRestore()V
.end method

.method public abstract onShadeDragEvent(Landroid/view/MotionEvent;)V
.end method

.method public abstract onShadeDragStart(FFJ)V
.end method

.method public abstract onShadeFade(FFFF)Z
.end method

.method public abstract onWindowHeightNeeded(I)V
.end method
