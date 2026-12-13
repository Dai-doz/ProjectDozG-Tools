.class final Ldev/android/dynamicisland/island/view/SecondTicker;
.super Ljava/lang/Object;
.source "SecondTicker.java"


# static fields
.field private static final SLACK_MS:J = 0x8L


# instance fields
.field private posted:Z

.field private final scene:Ldev/android/dynamicisland/island/view/Scene;

.field private final stack:Ldev/android/dynamicisland/island/view/StackPainter;

.field private final tick:Ljava/lang/Runnable;

.field private final view:Ldev/android/dynamicisland/island/view/IslandView;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/view/Scene;Ldev/android/dynamicisland/island/view/StackPainter;)V
    .registers 5

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Ldev/android/dynamicisland/island/view/SecondTicker$0;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/island/view/SecondTicker$0;-><init>(Ldev/android/dynamicisland/island/view/SecondTicker;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->tick:Ljava/lang/Runnable;

    .line 23
    iput-object p1, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->view:Ldev/android/dynamicisland/island/view/IslandView;

    .line 24
    iput-object p2, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->scene:Ldev/android/dynamicisland/island/view/Scene;

    .line 25
    iput-object p3, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->stack:Ldev/android/dynamicisland/island/view/StackPainter;

    .line 26
    return-void
.end method

.method private firstChronometer()Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 5

    .line 97
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    if-eqz v0, :cond_1d

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Layer;->content:Ldev/android/dynamicisland/island/view/Content;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Content;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v0, v0, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    sget-object v1, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->CHRONOMETER:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    if-ne v0, v1, :cond_1d

    .line 98
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Layer;->content:Ldev/android/dynamicisland/island/view/Content;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Content;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    return-object v0

    .line 100
    :cond_1d
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_25
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/view/Card;

    .line 101
    iget-object v2, v1, Ldev/android/dynamicisland/island/view/Card;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v2, v2, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    sget-object v3, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->CHRONOMETER:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    if-ne v2, v3, :cond_3c

    .line 102
    iget-object v0, v1, Ldev/android/dynamicisland/island/view/Card;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    return-object v0

    .line 104
    :cond_3c
    goto :goto_25

    .line 105
    :cond_3d
    const/4 v0, 0x0

    return-object v0
.end method

.method private needed()Z
    .registers 7

    .line 78
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->HIDDEN:Ldev/android/dynamicisland/island/view/Mode;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_5f

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/IslandView;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_12

    goto :goto_5f

    .line 81
    :cond_12
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    const/4 v1, 0x1

    if-eqz v0, :cond_28

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Layer;->content:Ldev/android/dynamicisland/island/view/Content;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Content;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v0, v0, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    sget-object v3, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->CHRONOMETER:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    if-ne v0, v3, :cond_28

    .line 82
    return v1

    .line 84
    :cond_28
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_30
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/android/dynamicisland/island/view/Card;

    .line 85
    iget-object v3, v3, Ldev/android/dynamicisland/island/view/Card;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 86
    iget-object v4, v3, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    sget-object v5, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->CHRONOMETER:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    if-eq v4, v5, :cond_59

    .line 87
    invoke-virtual {v3}, Ldev/android/dynamicisland/island/model/IslandItem;->hasChronometer()Z

    move-result v4

    if-eqz v4, :cond_4e

    iget v4, v3, Ldev/android/dynamicisland/island/model/IslandItem;->chronoPosition:I

    if-nez v4, :cond_59

    :cond_4e
    iget-boolean v4, v3, Ldev/android/dynamicisland/island/model/IslandItem;->isMedia:Z

    if-eqz v4, :cond_57

    iget-boolean v3, v3, Ldev/android/dynamicisland/island/model/IslandItem;->playing:Z

    if-eqz v3, :cond_57

    goto :goto_59

    :cond_57
    move v3, v2

    goto :goto_5a

    :cond_59
    :goto_59
    move v3, v1

    .line 89
    :goto_5a
    if-eqz v3, :cond_5d

    .line 90
    return v1

    .line 92
    :cond_5d
    goto :goto_30

    .line 93
    :cond_5e
    return v2

    .line 79
    :cond_5f
    :goto_5f
    return v2
.end method

.method private remeasureChronometer()V
    .registers 4

    .line 66
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    .line 67
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v2, Ldev/android/dynamicisland/island/view/Mode;->COMPACT:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v1, v2, :cond_3e

    if-eqz v0, :cond_3e

    iget-object v1, v0, Ldev/android/dynamicisland/island/view/Layer;->content:Ldev/android/dynamicisland/island/view/Content;

    instance-of v1, v1, Ldev/android/dynamicisland/island/view/CompactContent;

    if-nez v1, :cond_15

    goto :goto_3e

    .line 70
    :cond_15
    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Layer;->content:Ldev/android/dynamicisland/island/view/Content;

    check-cast v0, Ldev/android/dynamicisland/island/view/CompactContent;

    .line 71
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/CompactContent;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    sget-object v2, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->CHRONOMETER:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    if-ne v1, v2, :cond_3d

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/CompactContent;->remeasure()Z

    move-result v1

    if-eqz v1, :cond_3d

    .line 72
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Scene;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Springs;->width:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->scene:Ldev/android/dynamicisland/island/view/Scene;

    invoke-virtual {v2, v0}, Ldev/android/dynamicisland/island/view/Scene;->pillWidthFor(Ldev/android/dynamicisland/island/view/Content;)F

    move-result v0

    sget-object v2, Ldev/android/dynamicisland/island/graphics/Motion;->PILL_RESIZE:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {v1, v0, v2}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 73
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 75
    :cond_3d
    return-void

    .line 68
    :cond_3e
    :goto_3e
    return-void
.end method


# virtual methods
.method cancel()V
    .registers 3

    .line 43
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/IslandView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 44
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->posted:Z

    .line 45
    return-void
.end method

.method onTick()V
    .registers 3

    .line 49
    const/4 v0, 0x0

    :try_start_1
    iput-boolean v0, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->posted:Z

    .line 50
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->scene:Ldev/android/dynamicisland/island/view/Scene;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/Scene;->frozenByShade()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 51
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/SecondTicker;->schedule()V

    .line 52
    return-void

    .line 54
    :cond_f
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->stack:Ldev/android/dynamicisland/island/view/StackPainter;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/StackPainter;->placeBlurs()V

    .line 55
    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/SecondTicker;->remeasureChronometer()V

    .line 56
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/IslandView;->invalidate()V

    .line 57
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/SecondTicker;->schedule()V
    :try_end_1f
    .catchall {:try_start_1 .. :try_end_1f} :catchall_20

    .line 61
    goto :goto_29

    .line 58
    :catchall_20
    move-exception v0

    .line 59
    const-string v1, "IslandView.onSecondTick"

    invoke-static {v1, v0}, Ldev/android/dynamicisland/xposed/XLog;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 60
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/SecondTicker;->schedule()V

    .line 62
    :goto_29
    return-void
.end method

.method schedule()V
    .registers 10

    .line 30
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->posted:Z

    if-nez v0, :cond_31

    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/SecondTicker;->needed()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_31

    .line 33
    :cond_b
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->posted:Z

    .line 34
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 35
    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/SecondTicker;->firstChronometer()Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v2

    .line 36
    const-wide/16 v3, 0x8

    const-wide/16 v5, 0x3e8

    if-eqz v2, :cond_25

    .line 37
    iget-wide v7, v2, Ldev/android/dynamicisland/island/model/IslandItem;->chronoBase:J

    sub-long/2addr v7, v0

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->floorMod(JJ)J

    move-result-wide v0

    add-long/2addr v0, v3

    goto :goto_29

    .line 38
    :cond_25
    rem-long/2addr v0, v5

    sub-long/2addr v5, v0

    add-long v0, v5, v3

    .line 39
    :goto_29
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/SecondTicker;->tick:Ljava/lang/Runnable;

    invoke-virtual {v2, v3, v0, v1}, Ldev/android/dynamicisland/island/view/IslandView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 40
    return-void

    .line 31
    :cond_31
    :goto_31
    return-void
.end method
