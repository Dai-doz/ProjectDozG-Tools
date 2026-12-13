.class final Ldev/android/dynamicisland/island/view/TouchController;
.super Ljava/lang/Object;
.source "TouchController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/island/view/TouchController$Axis;
    }
.end annotation


# static fields
.field private static final HAPTIC_CONFIRM:I = 0x6

.field private static final HAPTIC_SEEK_DONE:I = 0x4

.field static final MIN_TOUCHABLE_ALPHA:F = 0.4f

.field private static final SWIPE_DOMINANCE:F = 1.2f

.field private static final SWIPE_MIN_DP:F = 26.0f

.field private static final SWIPE_UP_CLOSE_DP:F = 30.0f

.field private static final SWIPE_UP_DISMISS_DP:F = 48.0f

.field private static final TOUCH_MARGIN_DP:F = 6.0f


# instance fields
.field private axis:Ldev/android/dynamicisland/island/view/TouchController$Axis;

.field private final buttons:Ldev/android/dynamicisland/island/view/ButtonPress;

.field private final director:Ldev/android/dynamicisland/island/view/Director;

.field private downCard:Ldev/android/dynamicisland/island/view/Card;

.field private downOnBubble:Z

.field private downOnHole:Z

.field private downOnPill:Z

.field private downX:F

.field private downY:F

.field private dragging:Z

.field private forwardingShade:Z

.field private final host:Ldev/android/dynamicisland/island/view/IslandHost;

.field private ignoreGesture:Z

.field private lastSliderFraction:F

.field private final m:Ldev/android/dynamicisland/island/view/Metrics;

.field private pointerId:I

.field private final scene:Ldev/android/dynamicisland/island/view/Scene;

.field private final shapes:Ldev/android/dynamicisland/island/view/Shapes;

.field private sliderStart:F

.field private final slot:Landroid/graphics/RectF;

.field private final sp:Ldev/android/dynamicisland/island/view/Springs;

.field private stackDragging:Z

.field private final touchSlop:F

.field private final view:Ldev/android/dynamicisland/island/view/IslandView;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/view/IslandHost;Ldev/android/dynamicisland/island/view/Metrics;Ldev/android/dynamicisland/island/view/Scene;Ldev/android/dynamicisland/island/view/Shapes;Ldev/android/dynamicisland/island/view/Director;Ldev/android/dynamicisland/island/view/ButtonPress;)V
    .registers 9

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->slot:Landroid/graphics/RectF;

    .line 56
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->lastSliderFraction:F

    .line 62
    sget-object v0, Ldev/android/dynamicisland/island/view/TouchController$Axis;->UNDECIDED:Ldev/android/dynamicisland/island/view/TouchController$Axis;

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->axis:Ldev/android/dynamicisland/island/view/TouchController$Axis;

    .line 66
    iput-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    .line 67
    iput-object p2, p0, Ldev/android/dynamicisland/island/view/TouchController;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    .line 68
    iput-object p3, p0, Ldev/android/dynamicisland/island/view/TouchController;->m:Ldev/android/dynamicisland/island/view/Metrics;

    .line 69
    iput-object p4, p0, Ldev/android/dynamicisland/island/view/TouchController;->scene:Ldev/android/dynamicisland/island/view/Scene;

    .line 70
    iget-object p2, p4, Ldev/android/dynamicisland/island/view/Scene;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iput-object p2, p0, Ldev/android/dynamicisland/island/view/TouchController;->sp:Ldev/android/dynamicisland/island/view/Springs;

    .line 71
    iput-object p5, p0, Ldev/android/dynamicisland/island/view/TouchController;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    .line 72
    iput-object p6, p0, Ldev/android/dynamicisland/island/view/TouchController;->director:Ldev/android/dynamicisland/island/view/Director;

    .line 73
    iput-object p7, p0, Ldev/android/dynamicisland/island/view/TouchController;->buttons:Ldev/android/dynamicisland/island/view/ButtonPress;

    .line 74
    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->touchSlop:F

    .line 75
    return-void
.end method

.method private cancel(Landroid/view/MotionEvent;)V
    .registers 4

    .line 406
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->forwardingShade:Z

    if-eqz v0, :cond_c

    .line 407
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->forwardingShade:Z

    .line 408
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    invoke-interface {v0, p1}, Ldev/android/dynamicisland/island/view/IslandHost;->onShadeDragEvent(Landroid/view/MotionEvent;)V

    .line 410
    :cond_c
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    const/4 v0, 0x0

    iput-object v0, p1, Ldev/android/dynamicisland/island/view/IslandView;->seekBody:Ldev/android/dynamicisland/island/view/card/MediaBody;

    .line 411
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iput-object v0, p1, Ldev/android/dynamicisland/island/view/IslandView;->sliderBody:Ldev/android/dynamicisland/island/view/card/SliderBody;

    .line 412
    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/TouchController;->releaseStack()V

    .line 413
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->buttons:Ldev/android/dynamicisland/island/view/ButtonPress;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/ButtonPress;->release()V

    .line 414
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Springs;->press:Ldev/android/dynamicisland/island/graphics/Spring;

    const/high16 v0, 0x3f800000    # 1.0f

    sget-object v1, Ldev/android/dynamicisland/island/graphics/Motion;->PRESS_UP:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {p1, v0, v1}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 415
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Springs;->offsetX:Ldev/android/dynamicisland/island/graphics/Spring;

    const/4 v0, 0x0

    sget-object v1, Ldev/android/dynamicisland/island/graphics/Motion;->RUBBER_RELEASE:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {p1, v0, v1}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 416
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v0, Ldev/android/dynamicisland/island/view/Mode;->EXPANDED:Ldev/android/dynamicisland/island/view/Mode;

    if-ne p1, v0, :cond_3f

    .line 417
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->director:Ldev/android/dynamicisland/island/view/Director;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/Director;->postAutoCollapse()V

    .line 419
    :cond_3f
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 420
    return-void
.end method

.method private commitSeek()V
    .registers 7

    .line 372
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->seekBody:Ldev/android/dynamicisland/island/view/card/MediaBody;

    .line 373
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    const/4 v2, 0x0

    iput-object v2, v1, Ldev/android/dynamicisland/island/view/IslandView;->seekBody:Ldev/android/dynamicisland/island/view/card/MediaBody;

    .line 374
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->seekFraction:F

    iget-object v2, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-wide v2, v2, Ldev/android/dynamicisland/island/model/IslandItem;->mediaDuration:J

    long-to-float v2, v2

    mul-float/2addr v1, v2

    float-to-long v1, v1

    .line 375
    iget-object v3, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iput-wide v1, v3, Ldev/android/dynamicisland/island/model/IslandItem;->mediaPosition:J

    .line 376
    iget-object v3, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iput-wide v4, v3, Ldev/android/dynamicisland/island/model/IslandItem;->mediaPositionUpdateTime:J

    .line 377
    iget-object v3, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v3, v3, Ldev/android/dynamicisland/island/model/IslandItem;->mediaSeek:Ljava/util/function/LongConsumer;

    if-eqz v3, :cond_2d

    .line 378
    iget-object v0, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v0, v0, Ldev/android/dynamicisland/island/model/IslandItem;->mediaSeek:Ljava/util/function/LongConsumer;

    invoke-interface {v0, v1, v2}, Ljava/util/function/LongConsumer;->accept(J)V

    .line 380
    :cond_2d
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    const/4 v1, 0x4

    invoke-static {v0, v1}, Ldev/android/dynamicisland/island/feedback/Haptics;->perform(Landroid/view/View;I)V

    .line 381
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->director:Ldev/android/dynamicisland/island/view/Director;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/Director;->postAutoCollapse()V

    .line 382
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/IslandView;->invalidate()V

    .line 383
    return-void
.end method

.method private down(Landroid/view/MotionEvent;)V
    .registers 4

    .line 129
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->ignoreGesture:Z

    .line 130
    sget-object v1, Ldev/android/dynamicisland/island/view/TouchController$Axis;->UNDECIDED:Ldev/android/dynamicisland/island/view/TouchController$Axis;

    iput-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->axis:Ldev/android/dynamicisland/island/view/TouchController$Axis;

    .line 131
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    iput v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->pointerId:I

    .line 132
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/TouchController;->x(Landroid/view/MotionEvent;)F

    move-result v1

    iput v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->downX:F

    .line 133
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/TouchController;->y(Landroid/view/MotionEvent;)F

    move-result p1

    iput p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->downY:F

    .line 134
    iput-boolean v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->dragging:Z

    .line 135
    iput-boolean v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->downOnPill:Z

    .line 136
    iput-boolean v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->downOnBubble:Z

    .line 137
    const/4 p1, 0x0

    iput-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->downCard:Ldev/android/dynamicisland/island/view/Card;

    .line 138
    iput-boolean v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->downOnHole:Z

    .line 139
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v0, Ldev/android/dynamicisland/island/view/Mode;->HIDDEN:Ldev/android/dynamicisland/island/view/Mode;

    if-ne p1, v0, :cond_35

    .line 140
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    invoke-interface {p1}, Ldev/android/dynamicisland/island/view/IslandHost;->hasMinimized()Z

    move-result p1

    iput-boolean p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->downOnHole:Z

    .line 141
    return-void

    .line 143
    :cond_35
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->scene:Ldev/android/dynamicisland/island/view/Scene;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/Scene;->visibleAlpha()F

    move-result p1

    const v0, 0x3ecccccd    # 0.4f

    cmpg-float p1, p1, v0

    if-gez p1, :cond_43

    .line 144
    return-void

    .line 146
    :cond_43
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v0, 0x40c00000    # 6.0f

    invoke-virtual {p1, v0}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result p1

    .line 147
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->EXPANDED:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v0, v1, :cond_57

    .line 148
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/TouchController;->downOnCards(F)V

    goto :goto_5a

    .line 150
    :cond_57
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/TouchController;->downOnIsland(F)V

    .line 152
    :goto_5a
    return-void
.end method

.method private downCardAlive()Z
    .registers 3

    .line 441
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->downCard:Ldev/android/dynamicisland/island/view/Card;

    if-eqz v0, :cond_18

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->downCard:Ldev/android/dynamicisland/island/view/Card;

    iget-boolean v0, v0, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    if-nez v0, :cond_18

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->downCard:Ldev/android/dynamicisland/island/view/Card;

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 v0, 0x1

    goto :goto_19

    :cond_18
    const/4 v0, 0x0

    :goto_19
    return v0
.end method

.method private downOnCards(F)V
    .registers 7

    .line 155
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/view/Card;

    .line 156
    iget-boolean v2, v1, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    if-nez v2, :cond_33

    .line 157
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/TouchController;->slot:Landroid/graphics/RectF;

    invoke-virtual {v2, v1, v3}, Ldev/android/dynamicisland/island/view/Shapes;->card(Ldev/android/dynamicisland/island/view/Card;Landroid/graphics/RectF;)V

    .line 158
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->slot:Landroid/graphics/RectF;

    neg-float v3, p1

    invoke-virtual {v2, v3, v3}, Landroid/graphics/RectF;->inset(FF)V

    .line 159
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->slot:Landroid/graphics/RectF;

    iget v3, p0, Ldev/android/dynamicisland/island/view/TouchController;->downX:F

    iget v4, p0, Ldev/android/dynamicisland/island/view/TouchController;->downY:F

    invoke-virtual {v2, v3, v4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_33

    .line 160
    iput-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->downCard:Ldev/android/dynamicisland/island/view/Card;

    .line 163
    :cond_33
    goto :goto_8

    .line 164
    :cond_34
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->downCard:Ldev/android/dynamicisland/island/view/Card;

    const/4 v0, 0x1

    if-nez p1, :cond_47

    .line 166
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-boolean p1, p1, Ldev/android/dynamicisland/island/view/Scene;->peekOpen:Z

    if-nez p1, :cond_44

    .line 167
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->director:Ldev/android/dynamicisland/island/view/Director;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/Director;->collapse()V

    .line 169
    :cond_44
    iput-boolean v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->ignoreGesture:Z

    .line 170
    return-void

    .line 172
    :cond_47
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->director:Ldev/android/dynamicisland/island/view/Director;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/Director;->cancelAutoCollapse()V

    .line 173
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->downCard:Ldev/android/dynamicisland/island/view/Card;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->slot:Landroid/graphics/RectF;

    invoke-virtual {p1, v1, v2}, Ldev/android/dynamicisland/island/view/Shapes;->card(Ldev/android/dynamicisland/island/view/Card;Landroid/graphics/RectF;)V

    .line 174
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->downCard:Ldev/android/dynamicisland/island/view/Card;

    invoke-virtual {p1, v1}, Ldev/android/dynamicisland/island/view/Shapes;->contentLeft(Ldev/android/dynamicisland/island/view/Card;)F

    move-result p1

    .line 175
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->downCard:Ldev/android/dynamicisland/island/view/Card;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Card;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    instance-of v1, v1, Ldev/android/dynamicisland/island/view/card/MediaBody;

    if-eqz v1, :cond_98

    .line 176
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->downCard:Ldev/android/dynamicisland/island/view/Card;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Card;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    check-cast v1, Ldev/android/dynamicisland/island/view/card/MediaBody;

    .line 177
    iget v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->downX:F

    sub-float/2addr v2, p1

    iget v3, p0, Ldev/android/dynamicisland/island/view/TouchController;->downY:F

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/TouchController;->slot:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    sub-float/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Ldev/android/dynamicisland/island/view/card/MediaBody;->onSeekBar(FF)Z

    move-result v2

    if-eqz v2, :cond_98

    .line 178
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iput-object v1, v2, Ldev/android/dynamicisland/island/view/IslandView;->seekBody:Ldev/android/dynamicisland/island/view/card/MediaBody;

    .line 179
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget v3, p0, Ldev/android/dynamicisland/island/view/TouchController;->downX:F

    sub-float/2addr v3, p1

    invoke-virtual {v1, v3}, Ldev/android/dynamicisland/island/view/card/MediaBody;->fractionAt(F)F

    move-result v1

    iput v1, v2, Ldev/android/dynamicisland/island/view/IslandView;->seekFraction:F

    .line 180
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/view/IslandView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 181
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/view/IslandView;->invalidate()V

    .line 184
    :cond_98
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->downCard:Ldev/android/dynamicisland/island/view/Card;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Card;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    instance-of v1, v1, Ldev/android/dynamicisland/island/view/card/SliderBody;

    if-eqz v1, :cond_dc

    .line 185
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->downCard:Ldev/android/dynamicisland/island/view/Card;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Card;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    check-cast v1, Ldev/android/dynamicisland/island/view/card/SliderBody;

    .line 186
    iget v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->downX:F

    sub-float/2addr v2, p1

    iget v3, p0, Ldev/android/dynamicisland/island/view/TouchController;->downY:F

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/TouchController;->slot:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    sub-float/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Ldev/android/dynamicisland/island/view/card/SliderBody;->onSlider(FF)Z

    move-result v2

    if-eqz v2, :cond_dc

    .line 188
    invoke-virtual {v1}, Ldev/android/dynamicisland/island/view/card/SliderBody;->shownValue()F

    move-result v2

    iput v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->sliderStart:F

    .line 189
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iput-object v1, v2, Ldev/android/dynamicisland/island/view/IslandView;->sliderBody:Ldev/android/dynamicisland/island/view/card/SliderBody;

    .line 190
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget v3, p0, Ldev/android/dynamicisland/island/view/TouchController;->sliderStart:F

    iput v3, v2, Ldev/android/dynamicisland/island/view/IslandView;->sliderFraction:F

    .line 191
    iget v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->sliderStart:F

    invoke-virtual {v1, v2}, Ldev/android/dynamicisland/island/view/card/SliderBody;->snapped(F)F

    move-result v1

    iput v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->lastSliderFraction:F

    .line 192
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/view/IslandView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 193
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/IslandView;->invalidate()V

    .line 196
    :cond_dc
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->seekBody:Ldev/android/dynamicisland/island/view/card/MediaBody;

    if-nez v0, :cond_10f

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->sliderBody:Ldev/android/dynamicisland/island/view/card/SliderBody;

    if-nez v0, :cond_10f

    .line 197
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->downCard:Ldev/android/dynamicisland/island/view/Card;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Card;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    iget v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->downX:F

    sub-float/2addr v1, p1

    iget p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->downY:F

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->slot:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr p1, v2

    invoke-virtual {v0, v1, p1}, Ldev/android/dynamicisland/island/view/card/CardBody;->hit(FF)Ldev/android/dynamicisland/island/view/card/Btn;

    move-result-object p1

    .line 198
    if-eqz p1, :cond_10f

    .line 199
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->buttons:Ldev/android/dynamicisland/island/view/ButtonPress;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->downCard:Ldev/android/dynamicisland/island/view/Card;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Card;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-virtual {v0, p1, v1}, Ldev/android/dynamicisland/island/view/ButtonPress;->press(Ldev/android/dynamicisland/island/view/card/Btn;Ldev/android/dynamicisland/island/model/IslandItem;)V

    .line 200
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 201
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->invalidate()V

    .line 204
    :cond_10f
    return-void
.end method

.method private downOnIsland(F)V
    .registers 5

    .line 207
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->slot:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/Shapes;->main(Landroid/graphics/RectF;)V

    .line 208
    iget v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->downX:F

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->slot:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, p1

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_35

    iget v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->downX:F

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->slot:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    add-float/2addr v1, p1

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_35

    iget v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->downY:F

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->slot:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, p1

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_35

    iget v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->downY:F

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->slot:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v1, p1

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_35

    const/4 v0, 0x1

    goto :goto_36

    :cond_35
    const/4 v0, 0x0

    :goto_36
    iput-boolean v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->downOnPill:Z

    .line 210
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->downOnPill:Z

    if-nez v0, :cond_65

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->split:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v0

    const v1, 0x3f19999a    # 0.6f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_65

    .line 211
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    .line 212
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->slot:Landroid/graphics/RectF;

    invoke-virtual {v1, v2, v0}, Ldev/android/dynamicisland/island/view/Shapes;->bubble(Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    .line 213
    neg-float p1, p1

    invoke-virtual {v0, p1, p1}, Landroid/graphics/RectF;->inset(FF)V

    .line 214
    iget p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->downX:F

    iget v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->downY:F

    invoke-virtual {v0, p1, v1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    iput-boolean p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->downOnBubble:Z

    .line 216
    :cond_65
    iget-boolean p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->downOnPill:Z

    if-nez p1, :cond_6d

    iget-boolean p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->downOnBubble:Z

    if-eqz p1, :cond_7e

    .line 217
    :cond_6d
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Springs;->press:Ldev/android/dynamicisland/island/graphics/Spring;

    const v0, 0x3f70a3d7    # 0.94f

    sget-object v1, Ldev/android/dynamicisland/island/graphics/Motion;->PRESS_DOWN:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {p1, v0, v1}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 218
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 220
    :cond_7e
    return-void
.end method

.method private dragReleased(ZFF)V
    .registers 6

    .line 386
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->COMPACT:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v0, v1, :cond_44

    if-eqz p1, :cond_44

    .line 387
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    const/4 p3, 0x6

    invoke-static {p1, p3}, Ldev/android/dynamicisland/island/feedback/Haptics;->perform(Landroid/view/View;I)V

    .line 388
    const/4 p1, 0x0

    cmpg-float p1, p2, p1

    if-gez p1, :cond_31

    .line 389
    iget-boolean p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->downOnBubble:Z

    if-eqz p1, :cond_21

    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Scene;->secondary:Ldev/android/dynamicisland/island/model/IslandItem;

    if-eqz p1, :cond_21

    const/4 p1, 0x1

    goto :goto_22

    :cond_21
    const/4 p1, 0x0

    .line 390
    :goto_22
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/TouchController;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    iget-object p3, p0, Ldev/android/dynamicisland/island/view/TouchController;->scene:Ldev/android/dynamicisland/island/view/Scene;

    if-eqz p1, :cond_2b

    iget-object p1, p3, Ldev/android/dynamicisland/island/view/Scene;->secondary:Ldev/android/dynamicisland/island/model/IslandItem;

    goto :goto_2d

    :cond_2b
    iget-object p1, p3, Ldev/android/dynamicisland/island/view/Scene;->primary:Ldev/android/dynamicisland/island/model/IslandItem;

    :goto_2d
    invoke-interface {p2, p1}, Ldev/android/dynamicisland/island/view/IslandHost;->onMinimize(Ldev/android/dynamicisland/island/model/IslandItem;)V

    .line 391
    goto :goto_78

    :cond_31
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    invoke-interface {p1}, Ldev/android/dynamicisland/island/view/IslandHost;->hasMinimized()Z

    move-result p1

    .line 394
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/TouchController;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    .line 391
    if-eqz p1, :cond_3f

    .line 392
    invoke-interface {p2}, Ldev/android/dynamicisland/island/view/IslandHost;->onRestore()V

    goto :goto_78

    .line 394
    :cond_3f
    const/4 p1, -0x1

    invoke-interface {p2, p1}, Ldev/android/dynamicisland/island/view/IslandHost;->onCycle(I)V

    goto :goto_78

    .line 396
    :cond_44
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object p2, Ldev/android/dynamicisland/island/view/Mode;->EXPANDED:Ldev/android/dynamicisland/island/view/Mode;

    if-ne p1, p2, :cond_68

    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->axis:Ldev/android/dynamicisland/island/view/TouchController$Axis;

    sget-object p2, Ldev/android/dynamicisland/island/view/TouchController$Axis;->VERTICAL:Ldev/android/dynamicisland/island/view/TouchController$Axis;

    if-ne p1, p2, :cond_68

    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 p2, 0x42400000    # 48.0f

    invoke-virtual {p1, p2}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result p1

    neg-float p1, p1

    cmpg-float p1, p3, p1

    if-gez p1, :cond_68

    .line 397
    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/TouchController;->releaseStack()V

    .line 398
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->director:Ldev/android/dynamicisland/island/view/Director;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/Director;->collapse()V

    goto :goto_78

    .line 399
    :cond_68
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object p2, Ldev/android/dynamicisland/island/view/Mode;->EXPANDED:Ldev/android/dynamicisland/island/view/Mode;

    if-ne p1, p2, :cond_78

    .line 400
    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/TouchController;->releaseStack()V

    .line 401
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->director:Ldev/android/dynamicisland/island/view/Director;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/Director;->postAutoCollapse()V

    .line 403
    :cond_78
    :goto_78
    return-void
.end method

.method private dragStack(FF)V
    .registers 8

    .line 275
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->axis:Ldev/android/dynamicisland/island/view/TouchController$Axis;

    sget-object v1, Ldev/android/dynamicisland/island/view/TouchController$Axis;->UNDECIDED:Ldev/android/dynamicisland/island/view/TouchController$Axis;

    if-ne v0, v1, :cond_19

    .line 276
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_15

    sget-object v0, Ldev/android/dynamicisland/island/view/TouchController$Axis;->HORIZONTAL:Ldev/android/dynamicisland/island/view/TouchController$Axis;

    goto :goto_17

    :cond_15
    sget-object v0, Ldev/android/dynamicisland/island/view/TouchController$Axis;->VERTICAL:Ldev/android/dynamicisland/island/view/TouchController$Axis;

    :goto_17
    iput-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->axis:Ldev/android/dynamicisland/island/view/TouchController$Axis;

    .line 278
    :cond_19
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->stackDragging:Z

    .line 279
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->axis:Ldev/android/dynamicisland/island/view/TouchController$Axis;

    sget-object v2, Ldev/android/dynamicisland/island/view/TouchController$Axis;->HORIZONTAL:Ldev/android/dynamicisland/island/view/TouchController$Axis;

    if-ne v1, v2, :cond_71

    .line 280
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/TouchController;->downCard:Ldev/android/dynamicisland/island/view/Card;

    iget-object p2, p2, Ldev/android/dynamicisland/island/view/Card;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    iget p2, p2, Ldev/android/dynamicisland/island/view/card/CardBody;->w:F

    const v1, 0x3f0ccccd    # 0.55f

    mul-float/2addr p2, v1

    invoke-static {p1, p2}, Ldev/android/dynamicisland/island/graphics/Easing;->rubber(FF)F

    move-result p1

    .line 281
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/TouchController;->downCard:Ldev/android/dynamicisland/island/view/Card;

    iget-object p2, p2, Ldev/android/dynamicisland/island/view/Card;->dx:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {p2, p1}, Ldev/android/dynamicisland/island/graphics/Spring;->snapTo(F)V

    .line 282
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/TouchController;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p2, p2, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_3f
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_70

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/view/Card;

    .line 283
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->downCard:Ldev/android/dynamicisland/island/view/Card;

    if-eq v1, v2, :cond_6f

    iget-boolean v2, v1, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    if-nez v2, :cond_6f

    .line 284
    iget-object v2, v1, Ldev/android/dynamicisland/island/view/Card;->dx:Ldev/android/dynamicisland/island/graphics/Spring;

    const v3, 0x3df5c28f    # 0.12f

    mul-float/2addr v3, p1

    iget v1, v1, Ldev/android/dynamicisland/island/view/Card;->order:I

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/TouchController;->downCard:Ldev/android/dynamicisland/island/view/Card;

    iget v4, v4, Ldev/android/dynamicisland/island/view/Card;->order:I

    sub-int/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    add-int/2addr v1, v0

    int-to-float v1, v1

    div-float/2addr v3, v1

    const/high16 v1, 0x3e800000    # 0.25f

    const v4, 0x3f4ccccd    # 0.8f

    invoke-virtual {v2, v3, v1, v4}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FFF)V

    .line 286
    :cond_6f
    goto :goto_3f

    .line 287
    :cond_70
    goto :goto_b7

    :cond_71
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-virtual {v1, v2}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v1

    neg-float v1, v1

    cmpg-float v1, p2, v1

    if-gez v1, :cond_89

    .line 289
    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/TouchController;->releaseStack()V

    .line 290
    iput-boolean v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->ignoreGesture:Z

    .line 291
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->director:Ldev/android/dynamicisland/island/view/Director;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/Director;->collapse()V

    .line 292
    return-void

    .line 294
    :cond_89
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->stackDy:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/4 v2, 0x0

    cmpl-float v2, p2, v2

    if-lez v2, :cond_97

    const/high16 v2, 0x42b40000    # 90.0f

    goto :goto_99

    :cond_97
    const/high16 v2, 0x42700000    # 60.0f

    :goto_99
    invoke-virtual {v1, v2}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v1

    invoke-static {p2, v1}, Ldev/android/dynamicisland/island/graphics/Easing;->rubber(FF)F

    move-result p2

    invoke-virtual {v0, p2}, Ldev/android/dynamicisland/island/graphics/Spring;->snapTo(F)V

    .line 295
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/TouchController;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object p2, p2, Ldev/android/dynamicisland/island/view/Springs;->stackDx:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v1, 0x41c00000    # 24.0f

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v0

    invoke-static {p1, v0}, Ldev/android/dynamicisland/island/graphics/Easing;->rubber(FF)F

    move-result p1

    invoke-virtual {p2, p1}, Ldev/android/dynamicisland/island/graphics/Spring;->snapTo(F)V

    .line 297
    :goto_b7
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 298
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->invalidate()V

    .line 299
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->notifyHost()V

    .line 300
    return-void
.end method

.method private finishSlider()V
    .registers 4

    .line 353
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->sliderBody:Ldev/android/dynamicisland/island/view/card/SliderBody;

    .line 354
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    const/4 v2, 0x0

    iput-object v2, v1, Ldev/android/dynamicisland/island/view/IslandView;->sliderBody:Ldev/android/dynamicisland/island/view/card/SliderBody;

    .line 355
    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->lastSliderFraction:F

    .line 356
    if-eqz v0, :cond_3c

    .line 358
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->sliderFraction:F

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/card/SliderBody;->snapped(F)F

    move-result v1

    .line 359
    iget-object v2, v0, Ldev/android/dynamicisland/island/view/card/SliderBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iput v1, v2, Ldev/android/dynamicisland/island/model/IslandItem;->sliderValue:F

    .line 360
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/card/SliderBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v0, v0, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    iput-object v0, v2, Ldev/android/dynamicisland/island/view/IslandView;->sliderSettleKey:Ljava/lang/String;

    .line 361
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->sliderFraction:F

    iput v2, v0, Ldev/android/dynamicisland/island/view/IslandView;->sliderSettleFrom:F

    .line 362
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iput v1, v0, Ldev/android/dynamicisland/island/view/IslandView;->sliderSettleTo:F

    .line 363
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v1

    iput-wide v1, v0, Ldev/android/dynamicisland/island/view/IslandView;->sliderSettleStart:J

    .line 364
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 366
    :cond_3c
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->director:Ldev/android/dynamicisland/island/view/Director;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/Director;->postAutoCollapse()V

    .line 367
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/IslandView;->invalidate()V

    .line 368
    return-void
.end method

.method private handOverToShade(Landroid/view/MotionEvent;)V
    .registers 7

    .line 265
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->forwardingShade:Z

    .line 266
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->press:Ldev/android/dynamicisland/island/graphics/Spring;

    const/high16 v1, 0x3f800000    # 1.0f

    sget-object v2, Ldev/android/dynamicisland/island/graphics/Motion;->PRESS_UP:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 267
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->offsetX:Ldev/android/dynamicisland/island/graphics/Spring;

    const/4 v1, 0x0

    sget-object v2, Ldev/android/dynamicisland/island/graphics/Motion;->RUBBER_RELEASE:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 268
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 269
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    iget v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->downX:F

    iget v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->downY:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v3

    invoke-interface {v0, v1, v2, v3, v4}, Ldev/android/dynamicisland/island/view/IslandHost;->onShadeDragStart(FFJ)V

    .line 270
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    invoke-interface {v0, p1}, Ldev/android/dynamicisland/island/view/IslandHost;->onShadeDragEvent(Landroid/view/MotionEvent;)V

    .line 271
    return-void
.end method

.method private move(Landroid/view/MotionEvent;)V
    .registers 8

    .line 225
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->forwardingShade:Z

    if-eqz v0, :cond_a

    .line 226
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    invoke-interface {v0, p1}, Ldev/android/dynamicisland/island/view/IslandHost;->onShadeDragEvent(Landroid/view/MotionEvent;)V

    .line 227
    return-void

    .line 229
    :cond_a
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->sliderBody:Ldev/android/dynamicisland/island/view/card/SliderBody;

    if-eqz v0, :cond_3b

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->downCard:Ldev/android/dynamicisland/island/view/Card;

    if-eqz v0, :cond_3b

    .line 230
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->sliderBody:Ldev/android/dynamicisland/island/view/card/SliderBody;

    iget v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->sliderStart:F

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/TouchController;->x(Landroid/view/MotionEvent;)F

    move-result p1

    iget v3, p0, Ldev/android/dynamicisland/island/view/TouchController;->downX:F

    sub-float/2addr p1, v3

    invoke-virtual {v1, v2, p1}, Ldev/android/dynamicisland/island/view/card/SliderBody;->valueAfterDrag(FF)F

    move-result p1

    iput p1, v0, Ldev/android/dynamicisland/island/view/IslandView;->sliderFraction:F

    .line 231
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/IslandView;->sliderBody:Ldev/android/dynamicisland/island/view/card/SliderBody;

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/TouchController;->tellSlider(Ldev/android/dynamicisland/island/view/card/SliderBody;)V

    .line 232
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 233
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->invalidate()V

    .line 234
    return-void

    .line 236
    :cond_3b
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->seekBody:Ldev/android/dynamicisland/island/view/card/MediaBody;

    if-eqz v0, :cond_69

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->downCard:Ldev/android/dynamicisland/island/view/Card;

    if-eqz v0, :cond_69

    .line 237
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->seekBody:Ldev/android/dynamicisland/island/view/card/MediaBody;

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/TouchController;->x(Landroid/view/MotionEvent;)F

    move-result p1

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/TouchController;->downCard:Ldev/android/dynamicisland/island/view/Card;

    invoke-virtual {v2, v3}, Ldev/android/dynamicisland/island/view/Shapes;->contentLeft(Ldev/android/dynamicisland/island/view/Card;)F

    move-result v2

    sub-float/2addr p1, v2

    invoke-virtual {v1, p1}, Ldev/android/dynamicisland/island/view/card/MediaBody;->fractionAt(F)F

    move-result p1

    iput p1, v0, Ldev/android/dynamicisland/island/view/IslandView;->seekFraction:F

    .line 238
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 239
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->invalidate()V

    .line 240
    return-void

    .line 242
    :cond_69
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/TouchController;->x(Landroid/view/MotionEvent;)F

    move-result v0

    iget v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->downX:F

    sub-float/2addr v0, v1

    .line 243
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/TouchController;->y(Landroid/view/MotionEvent;)F

    move-result v1

    iget v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->downY:F

    sub-float/2addr v1, v2

    .line 244
    iget-boolean v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->dragging:Z

    const/4 v3, 0x1

    if-nez v2, :cond_a2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v4, p0, Ldev/android/dynamicisland/island/view/TouchController;->touchSlop:F

    cmpl-float v2, v2, v4

    if-gtz v2, :cond_90

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v4, p0, Ldev/android/dynamicisland/island/view/TouchController;->touchSlop:F

    cmpl-float v2, v2, v4

    if-lez v2, :cond_a2

    .line 245
    :cond_90
    iput-boolean v3, p0, Ldev/android/dynamicisland/island/view/TouchController;->dragging:Z

    .line 246
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->buttons:Ldev/android/dynamicisland/island/view/ButtonPress;

    invoke-virtual {v2}, Ldev/android/dynamicisland/island/view/ButtonPress;->release()V

    .line 247
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Springs;->press:Ldev/android/dynamicisland/island/graphics/Spring;

    const/high16 v4, 0x3f800000    # 1.0f

    sget-object v5, Ldev/android/dynamicisland/island/graphics/Motion;->PRESS_UP:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {v2, v4, v5}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 249
    :cond_a2
    iget-boolean v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->dragging:Z

    if-nez v2, :cond_a7

    .line 250
    return-void

    .line 252
    :cond_a7
    iget-boolean v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->downOnPill:Z

    if-nez v2, :cond_b1

    iget-boolean v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->downOnBubble:Z

    if-eqz v2, :cond_b0

    goto :goto_b1

    :cond_b0
    const/4 v3, 0x0

    .line 253
    :cond_b1
    :goto_b1
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v4, Ldev/android/dynamicisland/island/view/Mode;->EXPANDED:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v2, v4, :cond_c3

    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/TouchController;->downCardAlive()Z

    move-result v2

    if-eqz v2, :cond_c3

    .line 254
    invoke-direct {p0, v0, v1}, Ldev/android/dynamicisland/island/view/TouchController;->dragStack(FF)V

    goto :goto_117

    .line 255
    :cond_c3
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v4, Ldev/android/dynamicisland/island/view/Mode;->COMPACT:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v2, v4, :cond_e3

    if-eqz v3, :cond_e3

    iget v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->touchSlop:F

    cmpl-float v2, v1, v2

    if-lez v2, :cond_e3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_e3

    .line 256
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/TouchController;->handOverToShade(Landroid/view/MotionEvent;)V

    goto :goto_117

    .line 257
    :cond_e3
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->COMPACT:Ldev/android/dynamicisland/island/view/Mode;

    if-ne p1, v1, :cond_117

    if-eqz v3, :cond_117

    .line 258
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Springs;->offsetX:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-static {v0}, Ljava/lang/Math;->signum(F)F

    move-result v1

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {v2, v3}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v3, 0x3e3851ec    # 0.18f

    mul-float/2addr v0, v3

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float/2addr v1, v0

    invoke-virtual {p1, v1}, Ldev/android/dynamicisland/island/graphics/Spring;->snapTo(F)V

    .line 259
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->invalidate()V

    .line 260
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->notifyHost()V

    .line 262
    :cond_117
    :goto_117
    return-void
.end method

.method private releaseStack()V
    .registers 5

    .line 424
    sget-object v0, Ldev/android/dynamicisland/island/view/TouchController$Axis;->UNDECIDED:Ldev/android/dynamicisland/island/view/TouchController$Axis;

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->axis:Ldev/android/dynamicisland/island/view/TouchController$Axis;

    .line 425
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_35

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/view/Card;

    .line 426
    iget-object v3, v1, Ldev/android/dynamicisland/island/view/Card;->dx:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v3}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v3

    cmpl-float v3, v3, v2

    if-nez v3, :cond_2d

    iget-object v3, v1, Ldev/android/dynamicisland/island/view/Card;->dx:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v3}, Ldev/android/dynamicisland/island/graphics/Spring;->target()F

    move-result v3

    cmpl-float v3, v3, v2

    if-eqz v3, :cond_34

    .line 427
    :cond_2d
    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Card;->dx:Ldev/android/dynamicisland/island/graphics/Spring;

    sget-object v3, Ldev/android/dynamicisland/island/graphics/Motion;->RUBBER_RELEASE:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {v1, v2, v3}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 429
    :cond_34
    goto :goto_c

    .line 430
    :cond_35
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->stackDragging:Z

    const/4 v1, 0x0

    if-nez v0, :cond_54

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->stackDx:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v0

    cmpl-float v0, v0, v2

    if-nez v0, :cond_54

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->stackDy:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v0

    cmpl-float v0, v0, v2

    if-nez v0, :cond_54

    const/4 v0, 0x1

    goto :goto_55

    :cond_54
    move v0, v1

    .line 431
    :goto_55
    if-nez v0, :cond_6b

    .line 432
    iput-boolean v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->stackDragging:Z

    .line 433
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->stackDx:Ldev/android/dynamicisland/island/graphics/Spring;

    sget-object v1, Ldev/android/dynamicisland/island/graphics/Motion;->RUBBER_RELEASE:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {v0, v2, v1}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 434
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->stackDy:Ldev/android/dynamicisland/island/graphics/Spring;

    sget-object v1, Ldev/android/dynamicisland/island/graphics/Motion;->RUBBER_RELEASE:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {v0, v2, v1}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 436
    :cond_6b
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 437
    return-void
.end method

.method private tap(FF)V
    .registers 6

    .line 445
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->COMPACT:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v0, v1, :cond_e

    .line 446
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->director:Ldev/android/dynamicisland/island/view/Director;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/Director;->expandFromPill()V

    .line 447
    return-void

    .line 449
    :cond_e
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->EXPANDED:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v0, v1, :cond_71

    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/TouchController;->downCardAlive()Z

    move-result v0

    if-nez v0, :cond_1d

    goto :goto_71

    .line 452
    :cond_1d
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->downCard:Ldev/android/dynamicisland/island/view/Card;

    .line 453
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->slot:Landroid/graphics/RectF;

    invoke-virtual {v1, v0, v2}, Ldev/android/dynamicisland/island/view/Shapes;->card(Ldev/android/dynamicisland/island/view/Card;Landroid/graphics/RectF;)V

    .line 454
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/Card;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    invoke-virtual {v2, v0}, Ldev/android/dynamicisland/island/view/Shapes;->contentLeft(Ldev/android/dynamicisland/island/view/Card;)F

    move-result v2

    sub-float/2addr p1, v2

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->slot:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr p2, v2

    invoke-virtual {v1, p1, p2}, Ldev/android/dynamicisland/island/view/card/CardBody;->hit(FF)Ldev/android/dynamicisland/island/view/card/Btn;

    move-result-object p1

    .line 455
    if-eqz p1, :cond_5d

    .line 456
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    const/4 v1, 0x6

    invoke-static {p2, v1}, Ldev/android/dynamicisland/island/feedback/Haptics;->perform(Landroid/view/View;I)V

    .line 457
    iget-object p2, p1, Ldev/android/dynamicisland/island/view/card/Btn;->run:Ljava/lang/Runnable;

    if-eqz p2, :cond_4a

    .line 458
    iget-object p1, p1, Ldev/android/dynamicisland/island/view/card/Btn;->run:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_57

    .line 459
    :cond_4a
    iget-object p2, p1, Ldev/android/dynamicisland/island/view/card/Btn;->action:Ldev/android/dynamicisland/island/model/IslandItem$Action;

    if-eqz p2, :cond_57

    .line 460
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/TouchController;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Card;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/card/Btn;->action:Ldev/android/dynamicisland/island/model/IslandItem$Action;

    invoke-interface {p2, v0, p1}, Ldev/android/dynamicisland/island/view/IslandHost;->onItemAction(Ldev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/model/IslandItem$Action;)V

    .line 462
    :cond_57
    :goto_57
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->director:Ldev/android/dynamicisland/island/view/Director;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/Director;->postAutoCollapse()V

    .line 463
    return-void

    .line 465
    :cond_5d
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    iget-object p2, v0, Ldev/android/dynamicisland/island/view/Card;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->slot:Landroid/graphics/RectF;

    invoke-direct {v0, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    invoke-interface {p1, p2, v0}, Ldev/android/dynamicisland/island/view/IslandHost;->onOpenItem(Ldev/android/dynamicisland/island/model/IslandItem;Landroid/graphics/RectF;)V

    .line 466
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->director:Ldev/android/dynamicisland/island/view/Director;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/Director;->collapse()V

    .line 467
    return-void

    .line 450
    :cond_71
    :goto_71
    return-void
.end method

.method private tellSlider(Ldev/android/dynamicisland/island/view/card/SliderBody;)V
    .registers 4

    .line 340
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->sliderFraction:F

    invoke-virtual {p1, v0}, Ldev/android/dynamicisland/island/view/card/SliderBody;->snapped(F)F

    move-result v0

    .line 341
    iget v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->lastSliderFraction:F

    cmpl-float v1, v0, v1

    if-nez v1, :cond_f

    .line 342
    return-void

    .line 344
    :cond_f
    iput v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->lastSliderFraction:F

    .line 345
    iget-object v1, p1, Ldev/android/dynamicisland/island/view/card/SliderBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iput v0, v1, Ldev/android/dynamicisland/island/model/IslandItem;->sliderValue:F

    .line 346
    iget-object v1, p1, Ldev/android/dynamicisland/island/view/card/SliderBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->sliderChange:Ljava/util/function/Consumer;

    if-eqz v1, :cond_26

    .line 347
    iget-object p1, p1, Ldev/android/dynamicisland/island/view/card/SliderBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object p1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->sliderChange:Ljava/util/function/Consumer;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 349
    :cond_26
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    const/4 v0, 0x4

    invoke-static {p1, v0}, Ldev/android/dynamicisland/island/feedback/Haptics;->perform(Landroid/view/View;I)V

    .line 350
    return-void
.end method

.method private up(Landroid/view/MotionEvent;)V
    .registers 9

    .line 305
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->forwardingShade:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    .line 306
    iput-boolean v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->forwardingShade:Z

    .line 307
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    invoke-interface {v0, p1}, Ldev/android/dynamicisland/island/view/IslandHost;->onShadeDragEvent(Landroid/view/MotionEvent;)V

    .line 308
    return-void

    .line 310
    :cond_d
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->sliderBody:Ldev/android/dynamicisland/island/view/card/SliderBody;

    if-eqz v0, :cond_17

    .line 311
    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/TouchController;->finishSlider()V

    .line 312
    return-void

    .line 314
    :cond_17
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->seekBody:Ldev/android/dynamicisland/island/view/card/MediaBody;

    if-eqz v0, :cond_21

    .line 315
    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/TouchController;->commitSeek()V

    .line 316
    return-void

    .line 318
    :cond_21
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->buttons:Ldev/android/dynamicisland/island/view/ButtonPress;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/ButtonPress;->release()V

    .line 319
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->press:Ldev/android/dynamicisland/island/graphics/Spring;

    const/high16 v2, 0x3f800000    # 1.0f

    sget-object v3, Ldev/android/dynamicisland/island/graphics/Motion;->PRESS_UP:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {v0, v2, v3}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 320
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->offsetX:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v0

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-eqz v0, :cond_47

    .line 321
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->offsetX:Ldev/android/dynamicisland/island/graphics/Spring;

    sget-object v3, Ldev/android/dynamicisland/island/graphics/Motion;->RUBBER_RELEASE:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {v0, v2, v3}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 323
    :cond_47
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 324
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/TouchController;->x(Landroid/view/MotionEvent;)F

    move-result v0

    iget v3, p0, Ldev/android/dynamicisland/island/view/TouchController;->downX:F

    sub-float/2addr v0, v3

    .line 325
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/TouchController;->y(Landroid/view/MotionEvent;)F

    move-result v3

    iget v4, p0, Ldev/android/dynamicisland/island/view/TouchController;->downY:F

    sub-float/2addr v3, v4

    .line 326
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v4

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/TouchController;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v6, 0x41d00000    # 26.0f

    invoke-virtual {v5, v6}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v5

    cmpl-float v4, v4, v5

    if-lez v4, :cond_7b

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const v6, 0x3f99999a    # 1.2f

    mul-float/2addr v5, v6

    cmpl-float v4, v4, v5

    if-lez v4, :cond_7b

    const/4 v1, 0x1

    .line 327
    :cond_7b
    iget-boolean v4, p0, Ldev/android/dynamicisland/island/view/TouchController;->downOnHole:Z

    if-eqz v4, :cond_8f

    .line 328
    if-eqz v1, :cond_85

    cmpl-float p1, v0, v2

    if-gtz p1, :cond_89

    :cond_85
    iget-boolean p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->dragging:Z

    if-nez p1, :cond_a2

    .line 329
    :cond_89
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    invoke-interface {p1}, Ldev/android/dynamicisland/island/view/IslandHost;->onRestore()V

    goto :goto_a2

    .line 331
    :cond_8f
    iget-boolean v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->dragging:Z

    if-eqz v2, :cond_97

    .line 332
    invoke-direct {p0, v1, v0, v3}, Ldev/android/dynamicisland/island/view/TouchController;->dragReleased(ZFF)V

    goto :goto_a2

    .line 334
    :cond_97
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/TouchController;->x(Landroid/view/MotionEvent;)F

    move-result v0

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/TouchController;->y(Landroid/view/MotionEvent;)F

    move-result p1

    invoke-direct {p0, v0, p1}, Ldev/android/dynamicisland/island/view/TouchController;->tap(FF)V

    .line 336
    :cond_a2
    :goto_a2
    return-void
.end method

.method private x(Landroid/view/MotionEvent;)F
    .registers 3

    .line 79
    iget v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->pointerId:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    .line 80
    if-gez v0, :cond_9

    const/4 v0, 0x0

    :cond_9
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    return p1
.end method

.method private y(Landroid/view/MotionEvent;)F
    .registers 3

    .line 84
    iget v0, p0, Ldev/android/dynamicisland/island/view/TouchController;->pointerId:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    .line 85
    if-gez v0, :cond_9

    const/4 v0, 0x0

    :cond_9
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    return p1
.end method


# virtual methods
.method handle(Landroid/view/MotionEvent;)Z
    .registers 5

    .line 89
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 90
    const/4 v1, 0x1

    if-eqz v0, :cond_14

    iget-boolean v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->ignoreGesture:Z

    if-eqz v2, :cond_14

    .line 91
    if-eq v0, v1, :cond_10

    const/4 p1, 0x3

    if-ne v0, p1, :cond_13

    .line 92
    :cond_10
    const/4 p1, 0x0

    iput-boolean p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->ignoreGesture:Z

    .line 94
    :cond_13
    return v1

    .line 96
    :cond_14
    packed-switch v0, :pswitch_data_50

    :pswitch_17
    goto :goto_4e

    .line 107
    :pswitch_18
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iget v2, p0, Ldev/android/dynamicisland/island/view/TouchController;->pointerId:I

    if-ne v0, v2, :cond_4e

    .line 108
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/TouchController;->up(Landroid/view/MotionEvent;)V

    .line 109
    iput-boolean v1, p0, Ldev/android/dynamicisland/island/view/TouchController;->ignoreGesture:Z

    goto :goto_4e

    .line 116
    :pswitch_2a
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v0, Ldev/android/dynamicisland/island/view/Mode;->EXPANDED:Ldev/android/dynamicisland/island/view/Mode;

    if-ne p1, v0, :cond_4e

    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-boolean p1, p1, Ldev/android/dynamicisland/island/view/Scene;->peekOpen:Z

    if-nez p1, :cond_4e

    .line 117
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/TouchController;->director:Ldev/android/dynamicisland/island/view/Director;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/Director;->collapse()V

    goto :goto_4e

    .line 113
    :pswitch_3e
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/TouchController;->cancel(Landroid/view/MotionEvent;)V

    .line 114
    goto :goto_4e

    .line 104
    :pswitch_42
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/TouchController;->move(Landroid/view/MotionEvent;)V

    .line 105
    goto :goto_4e

    .line 101
    :pswitch_46
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/TouchController;->up(Landroid/view/MotionEvent;)V

    .line 102
    goto :goto_4e

    .line 98
    :pswitch_4a
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/TouchController;->down(Landroid/view/MotionEvent;)V

    .line 99
    nop

    .line 123
    :cond_4e
    :goto_4e
    return v1

    nop

    :pswitch_data_50
    .packed-switch 0x0
        :pswitch_4a
        :pswitch_46
        :pswitch_42
        :pswitch_3e
        :pswitch_2a
        :pswitch_17
        :pswitch_18
    .end packed-switch
.end method
