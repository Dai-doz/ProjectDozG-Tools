.class final Ldev/android/dynamicisland/island/view/Director;
.super Ljava/lang/Object;
.source "Director.java"


# static fields
.field private static final ABSORB_HEIGHT_KICK_DP:F = 40.0f

.field private static final APPEAR_FROM_LEFT_IMPULSE_DP:F = 260.0f

.field private static final APPEAR_HEIGHT_FROM:F = 0.55f

.field private static final APPEAR_IN_MS:J = 0x5aL

.field private static final BLUR_SETTLE_MS:J = 0x140L

.field private static final BUBBLE_FIRST_IN_MS:J = 0xb4L

.field private static final CARD_CONTENT_DELAY_MS:J = 0xe6L

.field private static final CARD_STAGGER_MS:J = 0x46L

.field private static final COLLAPSE_IN_MS:J = 0x14aL

.field private static final FADE_PILL_BLOB_DELAY_MS:J = 0x104L

.field private static final FIRST_CONTENT_IN_MS:J = 0x3cL

.field private static final HIDE_TO_LEFT_IMPULSE_DP:F = 200.0f

.field private static final IN_DELAY_MS:J = 0x3cL

.field private static final LEGACY_APPEAR_IN_MS:J = 0x96L

.field private static final LEGACY_IN_DELAY_MS:J = 0x73L

.field private static final LEGACY_REGROW_DELAY_MS:J = 0x1a4L

.field static final MAX_CARDS:I = 0x4

.field private static final PILL_SETTLE_TIMEOUT_MS:J = 0x4b0L

.field private static final PILL_TAKEOVER_H_DP:F = 12.0f

.field private static final PILL_TAKEOVER_W_DP:F = 40.0f

.field private static final REGROW_DELAY_MS:J = 0x46L

.field private static final SPLIT_AFTER_APPEAR_MS:J = 0xdcL

.field private static final SWIPE_IMPULSE_DP:F = 220.0f


# instance fields
.field private appearedAt:J

.field private final autoCollapse:Ljava/lang/Runnable;

.field private final bodies:Ldev/android/dynamicisland/island/view/BodyFactory;

.field private final fadePillBlob:Ljava/lang/Runnable;

.field private final host:Ldev/android/dynamicisland/island/view/IslandHost;

.field private final m:Ldev/android/dynamicisland/island/view/Metrics;

.field private final mediaFx:Ldev/android/dynamicisland/island/view/MediaFxCache;

.field private final regrowPill:Ljava/lang/Runnable;

.field private final scene:Ldev/android/dynamicisland/island/view/Scene;

.field private final shapes:Ldev/android/dynamicisland/island/view/Shapes;

.field private final sp:Ldev/android/dynamicisland/island/view/Springs;

.field private final startSplit:Ljava/lang/Runnable;

.field private final view:Ldev/android/dynamicisland/island/view/IslandView;


# direct methods
.method public static synthetic $r8$lambda$-Q7G010_EK71He9_kJv_9dxo5Bc(Ldev/android/dynamicisland/island/view/Director;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/Director;->startSplitNow()V

    return-void
.end method

.method public static synthetic $r8$lambda$R3mNPeTXCzIuB4WCluan1TVvobI(Ldev/android/dynamicisland/island/view/Director;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/Director;->collapseIfExpanded()V

    return-void
.end method

.method public static synthetic $r8$lambda$cAQc568idDyG6i56_arrqCW6LDY(Ldev/android/dynamicisland/island/view/Director;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/Director;->lambda$new$0()V

    return-void
.end method

.method constructor <init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/view/IslandHost;Ldev/android/dynamicisland/island/view/Metrics;Ldev/android/dynamicisland/island/view/Scene;Ldev/android/dynamicisland/island/view/Shapes;Ldev/android/dynamicisland/island/view/BodyFactory;Ldev/android/dynamicisland/island/view/MediaFxCache;)V
    .registers 9

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    new-instance v0, Ldev/android/dynamicisland/island/view/Director$0;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/island/view/Director$0;-><init>(Ldev/android/dynamicisland/island/view/Director;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->autoCollapse:Ljava/lang/Runnable;

    .line 68
    new-instance v0, Ldev/android/dynamicisland/island/view/Director$1;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/island/view/Director$1;-><init>(Ldev/android/dynamicisland/island/view/Director;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->fadePillBlob:Ljava/lang/Runnable;

    .line 69
    new-instance v0, Ldev/android/dynamicisland/island/view/Director$2;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/island/view/Director$2;-><init>(Ldev/android/dynamicisland/island/view/Director;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->regrowPill:Ljava/lang/Runnable;

    .line 71
    new-instance v0, Ldev/android/dynamicisland/island/view/Director$3;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/island/view/Director$3;-><init>(Ldev/android/dynamicisland/island/view/Director;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->startSplit:Ljava/lang/Runnable;

    .line 76
    iput-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    .line 77
    iput-object p2, p0, Ldev/android/dynamicisland/island/view/Director;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    .line 78
    iput-object p3, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    .line 79
    iput-object p4, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    .line 80
    iget-object p1, p4, Ldev/android/dynamicisland/island/view/Scene;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iput-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    .line 81
    iput-object p5, p0, Ldev/android/dynamicisland/island/view/Director;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    .line 82
    iput-object p6, p0, Ldev/android/dynamicisland/island/view/Director;->bodies:Ldev/android/dynamicisland/island/view/BodyFactory;

    .line 83
    iput-object p7, p0, Ldev/android/dynamicisland/island/view/Director;->mediaFx:Ldev/android/dynamicisland/island/view/MediaFxCache;

    .line 84
    return-void
.end method

.method private appear(Ldev/android/dynamicisland/island/model/IslandItem;Z)V
    .registers 9

    .line 252
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->COMPACT:Ldev/android/dynamicisland/island/view/Mode;

    iput-object v1, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    .line 253
    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v0

    iput-wide v0, p0, Ldev/android/dynamicisland/island/view/Director;->appearedAt:J

    .line 254
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->fadePillBlob:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/IslandView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 255
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->pillBlob:Ldev/android/dynamicisland/island/graphics/Spring;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/graphics/Spring;->snapTo(F)V

    .line 256
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/Metrics;->restWidth()F

    move-result v0

    .line 257
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Springs;->width:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v2, v0}, Ldev/android/dynamicisland/island/graphics/Spring;->snapTo(F)V

    .line 259
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Springs;->height:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v3, v3, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v3, 0x3f0ccccd    # 0.55f

    mul-float/2addr v0, v3

    invoke-virtual {v2, v0}, Ldev/android/dynamicisland/island/graphics/Spring;->snapTo(F)V

    .line 260
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v0, v0, Ldev/android/dynamicisland/island/view/Metrics;->holeD:F

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    .line 263
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    .line 260
    if-lez v0, :cond_4d

    .line 261
    iget-object v0, v3, Ldev/android/dynamicisland/island/view/Springs;->visibility:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/graphics/Spring;->snapTo(F)V

    goto :goto_55

    .line 263
    :cond_4d
    iget-object v0, v3, Ldev/android/dynamicisland/island/view/Springs;->visibility:Ldev/android/dynamicisland/island/graphics/Spring;

    const v3, 0x3e6147ae    # 0.22f

    invoke-virtual {v0, v1, v3, v1}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FFF)V

    .line 265
    :goto_55
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->offsetX:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v0, v2}, Ldev/android/dynamicisland/island/graphics/Spring;->snapTo(F)V

    .line 266
    if-eqz p2, :cond_6d

    .line 267
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->offsetX:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v2, 0x43820000    # 260.0f

    invoke-virtual {v1, v2}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/graphics/Spring;->impulse(F)V

    .line 269
    :cond_6d
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    const/4 v1, 0x0

    iput-object v1, v0, Ldev/android/dynamicisland/island/view/Scene;->mainOut:Ldev/android/dynamicisland/island/view/Layer;

    .line 270
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    new-instance v1, Ldev/android/dynamicisland/island/view/CompactContent;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-direct {v1, v2, p1}, Ldev/android/dynamicisland/island/view/CompactContent;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;)V

    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v2

    invoke-static {}, Ldev/android/dynamicisland/island/view/Director;->legacy()Z

    move-result p1

    if-eqz p1, :cond_88

    const-wide/16 v4, 0x96

    goto :goto_8a

    :cond_88
    const-wide/16 v4, 0x5a

    :goto_8a
    invoke-static {v1, v2, v3, v4, v5}, Ldev/android/dynamicisland/island/view/Layer;->incoming(Ldev/android/dynamicisland/island/view/Content;JJ)Ldev/android/dynamicisland/island/view/Layer;

    move-result-object p1

    if-eqz p2, :cond_92

    const/4 p2, -0x1

    goto :goto_93

    :cond_92
    const/4 p2, 0x0

    :goto_93
    invoke-virtual {p1, p2}, Ldev/android/dynamicisland/island/view/Layer;->slide(I)Ldev/android/dynamicisland/island/view/Layer;

    move-result-object p1

    iput-object p1, v0, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    .line 271
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Springs;->width:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object p2, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Layer;->content:Ldev/android/dynamicisland/island/view/Content;

    invoke-virtual {p2, v0}, Ldev/android/dynamicisland/island/view/Scene;->pillWidthFor(Ldev/android/dynamicisland/island/view/Content;)F

    move-result p2

    sget-object v0, Ldev/android/dynamicisland/island/graphics/Motion;->PILL_GROW:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {p1, p2, v0}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 272
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Springs;->height:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object p2, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget p2, p2, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    sget-object v0, Ldev/android/dynamicisland/island/graphics/Motion;->PILL_DROP:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {p1, p2, v0}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 273
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    iget-object p2, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    invoke-virtual {p2}, Ldev/android/dynamicisland/island/view/Metrics;->compactWindowHeight()I

    move-result p2

    invoke-interface {p1, p2}, Ldev/android/dynamicisland/island/view/IslandHost;->onWindowHeightNeeded(I)V

    .line 274
    return-void
.end method

.method private cardsArrived()Z
    .registers 9

    .line 600
    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v0

    .line 601
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_67

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/android/dynamicisland/island/view/Card;

    .line 602
    iget-boolean v4, v3, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    const/4 v5, 0x0

    if-eqz v4, :cond_66

    iget-boolean v4, v3, Ldev/android/dynamicisland/island/view/Card;->launched:Z

    if-eqz v4, :cond_66

    iget-object v4, v3, Ldev/android/dynamicisland/island/view/Card;->h:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v4}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v4

    iget v6, v3, Ldev/android/dynamicisland/island/view/Card;->targetH:F

    sub-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    iget-object v6, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v7, 0x41400000    # 12.0f

    invoke-virtual {v6, v7}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v6

    cmpl-float v4, v4, v6

    if-gtz v4, :cond_66

    iget-object v4, v3, Ldev/android/dynamicisland/island/view/Card;->w:Ldev/android/dynamicisland/island/graphics/Spring;

    .line 603
    invoke-virtual {v4}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v4

    iget v6, v3, Ldev/android/dynamicisland/island/view/Card;->targetW:F

    sub-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    iget-object v6, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v7, 0x42200000    # 40.0f

    invoke-virtual {v6, v7}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v6

    cmpl-float v4, v4, v6

    if-lez v4, :cond_54

    goto :goto_66

    .line 607
    :cond_54
    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/Director;->pillSettled()Z

    move-result v4

    if-nez v4, :cond_65

    iget-wide v3, v3, Ldev/android/dynamicisland/island/view/Card;->leaveAt:J

    sub-long v3, v0, v3

    const-wide/16 v6, 0x4b0

    cmp-long v3, v3, v6

    if-gez v3, :cond_65

    .line 608
    return v5

    .line 610
    :cond_65
    goto :goto_c

    .line 604
    :cond_66
    :goto_66
    return v5

    .line 611
    :cond_67
    const/4 v0, 0x1

    return v0
.end method

.method private collapseIfExpanded()V
    .registers 3

    .line 89
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->EXPANDED:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v0, v1, :cond_b

    .line 90
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/Director;->collapse()V

    .line 92
    :cond_b
    return-void
.end method

.method private expandedWindowHeight()I
    .registers 6

    .line 523
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/Metrics;->stackTop()F

    move-result v0

    .line 524
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/android/dynamicisland/island/view/Card;

    .line 525
    iget-boolean v3, v2, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    if-nez v3, :cond_2a

    .line 526
    iget v3, v2, Ldev/android/dynamicisland/island/view/Card;->targetCy:F

    iget v2, v2, Ldev/android/dynamicisland/island/view/Card;->targetH:F

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    add-float/2addr v3, v2

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 528
    :cond_2a
    goto :goto_e

    .line 529
    :cond_2b
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    invoke-virtual {v1, v0}, Ldev/android/dynamicisland/island/view/Metrics;->windowHeightFor(F)I

    move-result v0

    return v0
.end method

.method private goHidden(Z)V
    .registers 10

    .line 277
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/Director;->cancelAutoCollapse()V

    .line 278
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->fadePillBlob:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/IslandView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 279
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->pillBlob:Ldev/android/dynamicisland/island/graphics/Spring;

    const v1, 0x3dcccccd    # 0.1f

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v1, v2}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FFF)V

    .line 280
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->EXPANDED:Ldev/android/dynamicisland/island/view/Mode;

    const/4 v3, 0x0

    if-ne v0, v1, :cond_21

    const/4 v0, 0x1

    goto :goto_22

    :cond_21
    move v0, v3

    .line 281
    :goto_22
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v4, Ldev/android/dynamicisland/island/view/Mode;->HIDDEN:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v1, v4, :cond_2b

    .line 282
    return-void

    .line 284
    :cond_2b
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    sget-object v4, Ldev/android/dynamicisland/island/view/Mode;->HIDDEN:Ldev/android/dynamicisland/island/view/Mode;

    iput-object v4, v1, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    .line 285
    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v4

    .line 286
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    if-eqz v1, :cond_4c

    .line 287
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v6, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v6, v6, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    if-eqz p1, :cond_45

    const/4 v7, -0x1

    goto :goto_46

    :cond_45
    move v7, v3

    :goto_46
    invoke-virtual {v6, v4, v5, v7}, Ldev/android/dynamicisland/island/view/Layer;->toOutgoing(JI)Ldev/android/dynamicisland/island/view/Layer;

    move-result-object v6

    iput-object v6, v1, Ldev/android/dynamicisland/island/view/Scene;->mainOut:Ldev/android/dynamicisland/island/view/Layer;

    .line 289
    :cond_4c
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    const/4 v6, 0x0

    iput-object v6, v1, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    .line 290
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Scene;->bubbleIn:Ldev/android/dynamicisland/island/view/Layer;

    if-eqz v1, :cond_63

    .line 291
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v7, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v7, v7, Ldev/android/dynamicisland/island/view/Scene;->bubbleIn:Ldev/android/dynamicisland/island/view/Layer;

    invoke-virtual {v7, v4, v5, v3}, Ldev/android/dynamicisland/island/view/Layer;->toOutgoing(JI)Ldev/android/dynamicisland/island/view/Layer;

    move-result-object v4

    iput-object v4, v1, Ldev/android/dynamicisland/island/view/Scene;->bubbleOut:Ldev/android/dynamicisland/island/view/Layer;

    .line 293
    :cond_63
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iput-object v6, v1, Ldev/android/dynamicisland/island/view/Scene;->bubbleIn:Ldev/android/dynamicisland/island/view/Layer;

    .line 294
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/view/Metrics;->restWidth()F

    move-result v1

    .line 295
    iget-object v4, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/Springs;->width:Ldev/android/dynamicisland/island/graphics/Spring;

    sget-object v5, Ldev/android/dynamicisland/island/graphics/Motion;->PILL_SHRINK:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {v4, v1, v5}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 296
    iget-object v4, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/Springs;->height:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v5, v5, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    invoke-static {v1, v5}, Ljava/lang/Math;->min(FF)F

    move-result v1

    sget-object v5, Ldev/android/dynamicisland/island/graphics/Motion;->PILL_SHRINK:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {v4, v1, v5}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 297
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Springs;->split:Ldev/android/dynamicisland/island/graphics/Spring;

    sget-object v4, Ldev/android/dynamicisland/island/graphics/Motion;->BUBBLE_MERGE:Ldev/android/dynamicisland/island/graphics/Motion;

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v4}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 298
    if-eqz p1, :cond_a3

    .line 299
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Springs;->offsetX:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v4, 0x43480000    # 200.0f

    invoke-virtual {v1, v4}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v1

    neg-float v1, v1

    invoke-virtual {p1, v1}, Ldev/android/dynamicisland/island/graphics/Spring;->impulse(F)V

    .line 301
    :cond_a3
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget p1, p1, Ldev/android/dynamicisland/island/view/Metrics;->holeD:F

    cmpg-float p1, p1, v5

    if-gtz p1, :cond_b5

    .line 302
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Springs;->visibility:Ldev/android/dynamicisland/island/graphics/Spring;

    const v1, 0x3e6147ae    # 0.22f

    invoke-virtual {p1, v5, v1, v2}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FFF)V

    .line 304
    :cond_b5
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 305
    if-eqz v0, :cond_c1

    .line 306
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    invoke-interface {p1, v3}, Ldev/android/dynamicisland/island/view/IslandHost;->onExpandedChanged(Z)V

    .line 308
    :cond_c1
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->notifyHost()V

    .line 309
    return-void
.end method

.method private static inDelay()J
    .registers 2

    .line 631
    invoke-static {}, Ldev/android/dynamicisland/island/view/Director;->legacy()Z

    move-result v0

    if-eqz v0, :cond_9

    const-wide/16 v0, 0x73

    goto :goto_b

    :cond_9
    const-wide/16 v0, 0x3c

    :goto_b
    return-wide v0
.end method

.method private synthetic lambda$new$0()V
    .registers 2

    .line 69
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ldev/android/dynamicisland/island/view/Director;->regrowPill(Z)V

    return-void
.end method

.method private launch(Ldev/android/dynamicisland/island/view/Card;)V
    .registers 6

    .line 635
    const/4 v0, 0x1

    iput-boolean v0, p1, Ldev/android/dynamicisland/island/view/Card;->launched:Z

    .line 636
    iget-boolean v0, p1, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    if-eqz v0, :cond_42

    .line 638
    iget v0, p1, Ldev/android/dynamicisland/island/view/Card;->order:I

    int-to-float v0, v0

    const v1, 0x3dcccccd    # 0.1f

    mul-float/2addr v0, v1

    const v1, 0x3e99999a    # 0.3f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v0, v1, v0

    div-float/2addr v1, v0

    .line 639
    iget-object v0, p1, Ldev/android/dynamicisland/island/view/Card;->cy:Ldev/android/dynamicisland/island/graphics/Spring;

    iget v2, p1, Ldev/android/dynamicisland/island/view/Card;->targetCy:F

    sget-object v3, Ldev/android/dynamicisland/island/graphics/Motion;->CARD_RETURN:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {v3, v1}, Ldev/android/dynamicisland/island/graphics/Motion;->faster(F)Ldev/android/dynamicisland/island/graphics/Motion;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 640
    iget-object v0, p1, Ldev/android/dynamicisland/island/view/Card;->w:Ldev/android/dynamicisland/island/graphics/Spring;

    iget v2, p1, Ldev/android/dynamicisland/island/view/Card;->targetW:F

    sget-object v3, Ldev/android/dynamicisland/island/graphics/Motion;->CARD_FOLD:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {v3, v1}, Ldev/android/dynamicisland/island/graphics/Motion;->faster(F)Ldev/android/dynamicisland/island/graphics/Motion;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 641
    iget-object v0, p1, Ldev/android/dynamicisland/island/view/Card;->h:Ldev/android/dynamicisland/island/graphics/Spring;

    iget p1, p1, Ldev/android/dynamicisland/island/view/Card;->targetH:F

    sget-object v2, Ldev/android/dynamicisland/island/graphics/Motion;->CARD_FOLD:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {v2, v1}, Ldev/android/dynamicisland/island/graphics/Motion;->faster(F)Ldev/android/dynamicisland/island/graphics/Motion;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 642
    goto :goto_5d

    .line 643
    :cond_42
    iget-object v0, p1, Ldev/android/dynamicisland/island/view/Card;->cy:Ldev/android/dynamicisland/island/graphics/Spring;

    iget v1, p1, Ldev/android/dynamicisland/island/view/Card;->targetCy:F

    sget-object v2, Ldev/android/dynamicisland/island/graphics/Motion;->CARD_DROP:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 644
    iget-object v0, p1, Ldev/android/dynamicisland/island/view/Card;->w:Ldev/android/dynamicisland/island/graphics/Spring;

    iget v1, p1, Ldev/android/dynamicisland/island/view/Card;->targetW:F

    sget-object v2, Ldev/android/dynamicisland/island/graphics/Motion;->CARD_WIDEN:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 645
    iget-object v0, p1, Ldev/android/dynamicisland/island/view/Card;->h:Ldev/android/dynamicisland/island/graphics/Spring;

    iget p1, p1, Ldev/android/dynamicisland/island/view/Card;->targetH:F

    sget-object v1, Ldev/android/dynamicisland/island/graphics/Motion;->CARD_GROW:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {v0, p1, v1}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 647
    :goto_5d
    return-void
.end method

.method private layoutCards(Ljava/util/List;)V
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;)V"
        }
    .end annotation

    .line 429
    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/view/Metrics;->cardWidth()F

    move-result v1

    .line 430
    iget-object v2, v0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    invoke-virtual {v2}, Ldev/android/dynamicisland/island/view/Metrics;->stackTop()F

    move-result v2

    .line 431
    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v3

    .line 432
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 433
    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6}, Landroid/graphics/RectF;-><init>()V

    .line 434
    iget-object v7, v0, Ldev/android/dynamicisland/island/view/Director;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    invoke-virtual {v7, v6}, Ldev/android/dynamicisland/island/view/Shapes;->main(Landroid/graphics/RectF;)V

    .line 435
    nop

    .line 436
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const/4 v8, 0x0

    move v9, v8

    :goto_28
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_10e

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 437
    iget-object v11, v0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v12, v10, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ldev/android/dynamicisland/island/view/Scene;->findCard(Ljava/lang/String;)Ldev/android/dynamicisland/island/view/Card;

    move-result-object v11

    .line 438
    iget-object v12, v0, Ldev/android/dynamicisland/island/view/Director;->bodies:Ldev/android/dynamicisland/island/view/BodyFactory;

    invoke-virtual {v12, v10, v1, v8}, Ldev/android/dynamicisland/island/view/BodyFactory;->create(Ldev/android/dynamicisland/island/model/IslandItem;FZ)Ldev/android/dynamicisland/island/view/card/CardBody;

    move-result-object v12

    .line 439
    if-eqz v11, :cond_80

    iget-boolean v13, v11, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    if-eqz v13, :cond_49

    goto :goto_80

    .line 455
    :cond_49
    iput-object v10, v11, Ldev/android/dynamicisland/island/view/Card;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 456
    iget-object v10, v0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v10, v10, Ldev/android/dynamicisland/island/view/IslandView;->seekBody:Ldev/android/dynamicisland/island/view/card/MediaBody;

    if-eqz v10, :cond_64

    iget-object v10, v0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v10, v10, Ldev/android/dynamicisland/island/view/IslandView;->seekBody:Ldev/android/dynamicisland/island/view/card/MediaBody;

    iget-object v13, v11, Ldev/android/dynamicisland/island/view/Card;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    if-ne v10, v13, :cond_64

    instance-of v10, v12, Ldev/android/dynamicisland/island/view/card/MediaBody;

    if-eqz v10, :cond_64

    .line 457
    iget-object v10, v0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    move-object v13, v12

    check-cast v13, Ldev/android/dynamicisland/island/view/card/MediaBody;

    iput-object v13, v10, Ldev/android/dynamicisland/island/view/IslandView;->seekBody:Ldev/android/dynamicisland/island/view/card/MediaBody;

    .line 459
    :cond_64
    iget-object v10, v0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v10, v10, Ldev/android/dynamicisland/island/view/IslandView;->sliderBody:Ldev/android/dynamicisland/island/view/card/SliderBody;

    if-eqz v10, :cond_7d

    iget-object v10, v0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v10, v10, Ldev/android/dynamicisland/island/view/IslandView;->sliderBody:Ldev/android/dynamicisland/island/view/card/SliderBody;

    iget-object v13, v11, Ldev/android/dynamicisland/island/view/Card;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    if-ne v10, v13, :cond_7d

    instance-of v10, v12, Ldev/android/dynamicisland/island/view/card/SliderBody;

    if-eqz v10, :cond_7d

    .line 460
    iget-object v10, v0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    move-object v13, v12

    check-cast v13, Ldev/android/dynamicisland/island/view/card/SliderBody;

    iput-object v13, v10, Ldev/android/dynamicisland/island/view/IslandView;->sliderBody:Ldev/android/dynamicisland/island/view/card/SliderBody;

    .line 462
    :cond_7d
    iput-object v12, v11, Ldev/android/dynamicisland/island/view/Card;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    goto :goto_eb

    .line 440
    :cond_80
    :goto_80
    new-instance v11, Ldev/android/dynamicisland/island/view/Card;

    invoke-direct {v11, v10, v12}, Ldev/android/dynamicisland/island/view/Card;-><init>(Ldev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/view/card/CardBody;)V

    .line 441
    if-nez v9, :cond_af

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v10

    iget-object v13, v0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v13, v13, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    cmpl-float v10, v10, v13

    if-lez v10, :cond_af

    .line 443
    iget-object v10, v11, Ldev/android/dynamicisland/island/view/Card;->cy:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object v13, v0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v13, v13, Ldev/android/dynamicisland/island/view/Metrics;->cy:F

    invoke-virtual {v10, v13}, Ldev/android/dynamicisland/island/graphics/Spring;->snapTo(F)V

    .line 444
    iget-object v10, v11, Ldev/android/dynamicisland/island/view/Card;->w:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v13

    invoke-virtual {v10, v13}, Ldev/android/dynamicisland/island/graphics/Spring;->snapTo(F)V

    .line 445
    iget-object v10, v11, Ldev/android/dynamicisland/island/view/Card;->h:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v13

    invoke-virtual {v10, v13}, Ldev/android/dynamicisland/island/graphics/Spring;->snapTo(F)V

    goto :goto_db

    .line 447
    :cond_af
    iget-object v10, v11, Ldev/android/dynamicisland/island/view/Card;->cy:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object v13, v0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v13, v13, Ldev/android/dynamicisland/island/view/Metrics;->cy:F

    iget-object v14, v0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v14, v14, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    const v15, 0x3e19999a    # 0.15f

    mul-float/2addr v14, v15

    add-float/2addr v13, v14

    invoke-virtual {v10, v13}, Ldev/android/dynamicisland/island/graphics/Spring;->snapTo(F)V

    .line 448
    iget-object v10, v11, Ldev/android/dynamicisland/island/view/Card;->w:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object v13, v0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v13, v13, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    const v14, 0x3fe66666    # 1.8f

    mul-float/2addr v13, v14

    invoke-virtual {v10, v13}, Ldev/android/dynamicisland/island/graphics/Spring;->snapTo(F)V

    .line 449
    iget-object v10, v11, Ldev/android/dynamicisland/island/view/Card;->h:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object v13, v0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v13, v13, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    const v14, 0x3f4ccccd    # 0.8f

    mul-float/2addr v13, v14

    invoke-virtual {v10, v13}, Ldev/android/dynamicisland/island/graphics/Spring;->snapTo(F)V

    .line 451
    :goto_db
    int-to-long v13, v9

    const-wide/16 v15, 0x46

    mul-long/2addr v13, v15

    add-long/2addr v13, v3

    iput-wide v13, v11, Ldev/android/dynamicisland/island/view/Card;->startAt:J

    .line 452
    iget-wide v13, v11, Ldev/android/dynamicisland/island/view/Card;->startAt:J

    const-wide/16 v15, 0xe6

    add-long/2addr v13, v15

    iput-wide v13, v11, Ldev/android/dynamicisland/island/view/Card;->contentStart:J

    .line 453
    add-int/lit8 v9, v9, 0x1

    .line 464
    :goto_eb
    iput v1, v11, Ldev/android/dynamicisland/island/view/Card;->targetW:F

    .line 465
    iget v10, v12, Ldev/android/dynamicisland/island/view/card/CardBody;->h:F

    iput v10, v11, Ldev/android/dynamicisland/island/view/Card;->targetH:F

    .line 466
    iget v10, v12, Ldev/android/dynamicisland/island/view/card/CardBody;->h:F

    const/high16 v13, 0x40000000    # 2.0f

    div-float/2addr v10, v13

    add-float/2addr v10, v2

    iput v10, v11, Ldev/android/dynamicisland/island/view/Card;->targetCy:F

    .line 467
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    iput v10, v11, Ldev/android/dynamicisland/island/view/Card;->order:I

    .line 468
    iput-boolean v8, v11, Ldev/android/dynamicisland/island/view/Card;->launched:Z

    .line 469
    iget v10, v12, Ldev/android/dynamicisland/island/view/card/CardBody;->h:F

    iget-object v12, v0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v12, v12, Ldev/android/dynamicisland/island/view/Metrics;->cardGap:F

    add-float/2addr v10, v12

    add-float/2addr v2, v10

    .line 470
    invoke-interface {v5, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 471
    goto/16 :goto_28

    .line 472
    :cond_10e
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 473
    iget-object v2, v0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_11b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_13c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldev/android/dynamicisland/island/view/Card;

    .line 474
    invoke-interface {v5, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_134

    iget-boolean v7, v6, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    if-nez v7, :cond_134

    .line 475
    invoke-direct {v0, v6, v3, v4}, Ldev/android/dynamicisland/island/view/Director;->startLeaving(Ldev/android/dynamicisland/island/view/Card;J)V

    .line 477
    :cond_134
    iget-boolean v7, v6, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    if-eqz v7, :cond_13b

    .line 478
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 480
    :cond_13b
    goto :goto_11b

    .line 481
    :cond_13c
    iget-object v2, v0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 482
    iget-object v2, v0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v2, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 483
    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 484
    return-void
.end method

.method private static legacy()Z
    .registers 1

    .line 627
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->legacyAnimation()Z

    move-result v0

    return v0
.end method

.method private pillSettled()Z
    .registers 5

    .line 616
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->COMPACT:Ldev/android/dynamicisland/island/view/Mode;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_55

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    if-nez v0, :cond_10

    goto :goto_55

    .line 621
    :cond_10
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->width:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v0

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v3, v3, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    iget-object v3, v3, Ldev/android/dynamicisland/island/view/Layer;->content:Ldev/android/dynamicisland/island/view/Content;

    invoke-virtual {v1, v3}, Ldev/android/dynamicisland/island/view/Scene;->pillWidthFor(Ldev/android/dynamicisland/island/view/Content;)F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-virtual {v1, v3}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_53

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->height:Ldev/android/dynamicisland/island/graphics/Spring;

    .line 622
    invoke-virtual {v0}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v0

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v1, v1, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v3, 0x40800000    # 4.0f

    invoke-virtual {v1, v3}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_53

    goto :goto_54

    :cond_53
    const/4 v2, 0x0

    .line 621
    :goto_54
    return v2

    .line 617
    :cond_55
    :goto_55
    return v2
.end method

.method private pillShown()Z
    .registers 3

    .line 595
    invoke-static {}, Ldev/android/dynamicisland/island/view/Director;->legacy()Z

    move-result v0

    if-nez v0, :cond_20

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->COMPACT:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v0, v1, :cond_20

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->pillBlob:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v0

    const v1, 0x3f7851ec    # 0.97f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1e

    goto :goto_20

    :cond_1e
    const/4 v0, 0x0

    goto :goto_21

    :cond_20
    :goto_20
    const/4 v0, 0x1

    :goto_21
    return v0
.end method

.method private rebuildStack()V
    .registers 3

    .line 348
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/Scene;->stackItems(I)Ljava/util/List;

    move-result-object v0

    .line 349
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_11

    .line 350
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/Director;->collapse()V

    goto :goto_1d

    .line 352
    :cond_11
    invoke-direct {p0, v0}, Ldev/android/dynamicisland/island/view/Director;->layoutCards(Ljava/util/List;)V

    .line 353
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/Director;->expandedWindowHeight()I

    move-result v1

    invoke-interface {v0, v1}, Ldev/android/dynamicisland/island/view/IslandHost;->onWindowHeightNeeded(I)V

    .line 355
    :goto_1d
    return-void
.end method

.method private regrowPill(Z)V
    .registers 5

    .line 408
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->COMPACT:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v0, v1, :cond_5c

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    if-nez v0, :cond_f

    goto :goto_5c

    .line 411
    :cond_f
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->width:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Layer;->content:Ldev/android/dynamicisland/island/view/Content;

    invoke-virtual {v1, v2}, Ldev/android/dynamicisland/island/view/Scene;->pillWidthFor(Ldev/android/dynamicisland/island/view/Content;)F

    move-result v1

    sget-object v2, Ldev/android/dynamicisland/island/graphics/Motion;->PILL_REGROW:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 412
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->height:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v1, v1, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    sget-object v2, Ldev/android/dynamicisland/island/graphics/Motion;->PILL_REGROW:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 413
    if-nez p1, :cond_43

    invoke-static {}, Ldev/android/dynamicisland/island/view/Director;->legacy()Z

    move-result p1

    if-nez p1, :cond_43

    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_56

    .line 414
    :cond_43
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Springs;->split:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->secondary:Ldev/android/dynamicisland/island/model/IslandItem;

    if-eqz v0, :cond_50

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_51

    :cond_50
    const/4 v0, 0x0

    :goto_51
    sget-object v1, Ldev/android/dynamicisland/island/graphics/Motion;->BUBBLE_SPLIT:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {p1, v0, v1}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 416
    :cond_56
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 417
    return-void

    .line 409
    :cond_5c
    :goto_5c
    return-void
.end method

.method private replaceMain(Ldev/android/dynamicisland/island/view/Content;ZII)V
    .registers 9

    .line 179
    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v0

    .line 180
    if-eqz p2, :cond_29

    iget-object p2, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p2, p2, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    if-eqz p2, :cond_29

    .line 181
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    invoke-virtual {v2, v0, v1, p3}, Ldev/android/dynamicisland/island/view/Layer;->toOutgoing(JI)Ldev/android/dynamicisland/island/view/Layer;

    move-result-object p3

    iput-object p3, p2, Ldev/android/dynamicisland/island/view/Scene;->mainOut:Ldev/android/dynamicisland/island/view/Layer;

    .line 182
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    invoke-static {}, Ldev/android/dynamicisland/island/view/Director;->inDelay()J

    move-result-wide v2

    invoke-static {p1, v0, v1, v2, v3}, Ldev/android/dynamicisland/island/view/Layer;->incoming(Ldev/android/dynamicisland/island/view/Content;JJ)Ldev/android/dynamicisland/island/view/Layer;

    move-result-object p1

    invoke-virtual {p1, p4}, Ldev/android/dynamicisland/island/view/Layer;->slide(I)Ldev/android/dynamicisland/island/view/Layer;

    move-result-object p1

    iput-object p1, p2, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    goto :goto_44

    .line 183
    :cond_29
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p2, p2, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    .line 186
    iget-object p3, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    .line 183
    if-nez p2, :cond_3a

    .line 184
    const-wide/16 v2, 0x3c

    invoke-static {p1, v0, v1, v2, v3}, Ldev/android/dynamicisland/island/view/Layer;->incoming(Ldev/android/dynamicisland/island/view/Content;JJ)Ldev/android/dynamicisland/island/view/Layer;

    move-result-object p1

    iput-object p1, p3, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    goto :goto_44

    .line 186
    :cond_3a
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p2, p2, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    invoke-static {p1, p2}, Ldev/android/dynamicisland/island/view/Layer;->shownLike(Ldev/android/dynamicisland/island/view/Content;Ldev/android/dynamicisland/island/view/Layer;)Ldev/android/dynamicisland/island/view/Layer;

    move-result-object p1

    iput-object p1, p3, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    .line 188
    :goto_44
    return-void
.end method

.method private startLeaving(Ldev/android/dynamicisland/island/view/Card;J)V
    .registers 5

    .line 506
    const/4 v0, 0x1

    iput-boolean v0, p1, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    .line 507
    iput-wide p2, p1, Ldev/android/dynamicisland/island/view/Card;->leaveAt:J

    .line 508
    iget-object p2, p1, Ldev/android/dynamicisland/island/view/Card;->h:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {p2}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result p2

    iput p2, p1, Ldev/android/dynamicisland/island/view/Card;->leaveFromH:F

    .line 509
    iget-object p2, p1, Ldev/android/dynamicisland/island/view/Card;->w:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {p2}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result p2

    iput p2, p1, Ldev/android/dynamicisland/island/view/Card;->leaveFromW:F

    .line 510
    const/4 p2, 0x0

    iput-boolean p2, p1, Ldev/android/dynamicisland/island/view/Card;->launched:Z

    .line 511
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget p2, p2, Ldev/android/dynamicisland/island/view/Metrics;->cy:F

    iput p2, p1, Ldev/android/dynamicisland/island/view/Card;->targetCy:F

    .line 512
    invoke-static {}, Ldev/android/dynamicisland/island/view/Director;->legacy()Z

    move-result p2

    if-nez p2, :cond_4f

    iget-object p2, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p2, p2, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object p3, Ldev/android/dynamicisland/island/view/Mode;->COMPACT:Ldev/android/dynamicisland/island/view/Mode;

    if-ne p2, p3, :cond_4f

    iget-object p2, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p2, p2, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    if-eqz p2, :cond_4f

    .line 514
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget p2, p2, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    iget-object p3, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Layer;->content:Ldev/android/dynamicisland/island/view/Content;

    invoke-virtual {p3, v0}, Ldev/android/dynamicisland/island/view/Scene;->pillWidthFor(Ldev/android/dynamicisland/island/view/Content;)F

    move-result p3

    invoke-static {p2, p3}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iput p2, p1, Ldev/android/dynamicisland/island/view/Card;->targetW:F

    .line 515
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget p2, p2, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    iput p2, p1, Ldev/android/dynamicisland/island/view/Card;->targetH:F

    goto :goto_63

    .line 517
    :cond_4f
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget p2, p2, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    const p3, 0x3fcccccd    # 1.6f

    mul-float/2addr p2, p3

    iput p2, p1, Ldev/android/dynamicisland/island/view/Card;->targetW:F

    .line 518
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget p2, p2, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    const p3, 0x3f4ccccd    # 0.8f

    mul-float/2addr p2, p3

    iput p2, p1, Ldev/android/dynamicisland/island/view/Card;->targetH:F

    .line 520
    :goto_63
    return-void
.end method

.method private startSplitNow()V
    .registers 4

    .line 236
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->COMPACT:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v0, v1, :cond_1e

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->secondary:Ldev/android/dynamicisland/island/model/IslandItem;

    if-eqz v0, :cond_1e

    .line 237
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->split:Ldev/android/dynamicisland/island/graphics/Spring;

    const/high16 v1, 0x3f800000    # 1.0f

    sget-object v2, Ldev/android/dynamicisland/island/graphics/Motion;->BUBBLE_SPLIT:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 238
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 240
    :cond_1e
    return-void
.end method

.method private switchCompact(Ldev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/model/IslandItem;I)V
    .registers 9

    .line 153
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_16

    iget-object v2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    iget-object v3, p2, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    invoke-virtual {p1, p2}, Ldev/android/dynamicisland/island/model/IslandItem;->sameCompactLook(Ldev/android/dynamicisland/island/model/IslandItem;)Z

    move-result p1

    if-eqz p1, :cond_16

    move p1, v0

    goto :goto_17

    :cond_16
    move p1, v1

    .line 154
    :goto_17
    if-eqz p1, :cond_24

    .line 155
    new-instance p1, Ldev/android/dynamicisland/island/view/CompactContent;

    iget-object p3, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-direct {p1, p3, p2}, Ldev/android/dynamicisland/island/view/CompactContent;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;)V

    invoke-direct {p0, p1, v1, v1, v1}, Ldev/android/dynamicisland/island/view/Director;->replaceMain(Ldev/android/dynamicisland/island/view/Content;ZII)V

    .line 156
    return-void

    .line 158
    :cond_24
    nop

    .line 159
    nop

    .line 160
    const/4 p1, -0x1

    const/4 v2, 0x2

    if-ne p3, v0, :cond_2e

    .line 161
    nop

    .line 162
    move v1, p1

    move p1, v0

    goto :goto_34

    .line 163
    :cond_2e
    if-ne p3, v2, :cond_33

    .line 164
    nop

    .line 165
    move v1, v0

    goto :goto_34

    .line 163
    :cond_33
    move p1, v1

    .line 167
    :goto_34
    new-instance v3, Ldev/android/dynamicisland/island/view/CompactContent;

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-direct {v3, v4, p2}, Ldev/android/dynamicisland/island/view/CompactContent;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;)V

    invoke-direct {p0, v3, v0, v1, p1}, Ldev/android/dynamicisland/island/view/Director;->replaceMain(Ldev/android/dynamicisland/island/view/Content;ZII)V

    .line 168
    const/high16 p1, 0x435c0000    # 220.0f

    if-ne p3, v0, :cond_51

    .line 169
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object p2, p2, Ldev/android/dynamicisland/island/view/Springs;->offsetX:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object p3, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    invoke-virtual {p3, p1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result p1

    neg-float p1, p1

    invoke-virtual {p2, p1}, Ldev/android/dynamicisland/island/graphics/Spring;->impulse(F)V

    goto :goto_6f

    .line 170
    :cond_51
    nop

    .line 173
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    .line 170
    if-ne p3, v2, :cond_62

    .line 171
    iget-object p2, p2, Ldev/android/dynamicisland/island/view/Springs;->offsetX:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object p3, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    invoke-virtual {p3, p1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result p1

    invoke-virtual {p2, p1}, Ldev/android/dynamicisland/island/graphics/Spring;->impulse(F)V

    goto :goto_6f

    .line 173
    :cond_62
    iget-object p1, p2, Ldev/android/dynamicisland/island/view/Springs;->pulse:Ldev/android/dynamicisland/island/graphics/Spring;

    const p2, 0x3fcccccd    # 1.6f

    invoke-virtual {p1, p2}, Ldev/android/dynamicisland/island/graphics/Spring;->impulse(F)V

    .line 174
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 176
    :goto_6f
    return-void
.end method

.method private updateBubble(Ldev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/model/IslandItem;)V
    .registers 8

    .line 205
    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v0

    .line 206
    const/4 v2, 0x0

    if-nez p2, :cond_29

    .line 207
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Scene;->bubbleIn:Ldev/android/dynamicisland/island/view/Layer;

    if-eqz p1, :cond_19

    .line 208
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p2, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p2, p2, Ldev/android/dynamicisland/island/view/Scene;->bubbleIn:Ldev/android/dynamicisland/island/view/Layer;

    invoke-virtual {p2, v0, v1, v2}, Ldev/android/dynamicisland/island/view/Layer;->toOutgoing(JI)Ldev/android/dynamicisland/island/view/Layer;

    move-result-object p2

    iput-object p2, p1, Ldev/android/dynamicisland/island/view/Scene;->bubbleOut:Ldev/android/dynamicisland/island/view/Layer;

    .line 210
    :cond_19
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    const/4 p2, 0x0

    iput-object p2, p1, Ldev/android/dynamicisland/island/view/Scene;->bubbleIn:Ldev/android/dynamicisland/island/view/Layer;

    .line 211
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Springs;->split:Ldev/android/dynamicisland/island/graphics/Spring;

    const/4 p2, 0x0

    sget-object v0, Ldev/android/dynamicisland/island/graphics/Motion;->BUBBLE_MERGE:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {p1, p2, v0}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 212
    return-void

    .line 214
    :cond_29
    if-eqz p1, :cond_37

    iget-object p1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    iget-object v3, p2, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_37

    const/4 p1, 0x1

    goto :goto_38

    :cond_37
    move p1, v2

    .line 215
    :goto_38
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v3, v3, Ldev/android/dynamicisland/island/view/Scene;->bubbleIn:Ldev/android/dynamicisland/island/view/Layer;

    if-nez v3, :cond_50

    .line 216
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    new-instance v2, Ldev/android/dynamicisland/island/view/BubbleContent;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-direct {v2, v3, p2}, Ldev/android/dynamicisland/island/view/BubbleContent;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;)V

    const-wide/16 v3, 0xb4

    invoke-static {v2, v0, v1, v3, v4}, Ldev/android/dynamicisland/island/view/Layer;->incoming(Ldev/android/dynamicisland/island/view/Content;JJ)Ldev/android/dynamicisland/island/view/Layer;

    move-result-object p2

    iput-object p2, p1, Ldev/android/dynamicisland/island/view/Scene;->bubbleIn:Ldev/android/dynamicisland/island/view/Layer;

    goto :goto_84

    .line 217
    :cond_50
    nop

    .line 220
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    .line 217
    if-eqz p1, :cond_67

    .line 218
    new-instance p1, Ldev/android/dynamicisland/island/view/BubbleContent;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-direct {p1, v2, p2}, Ldev/android/dynamicisland/island/view/BubbleContent;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;)V

    iget-object p2, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p2, p2, Ldev/android/dynamicisland/island/view/Scene;->bubbleIn:Ldev/android/dynamicisland/island/view/Layer;

    invoke-static {p1, p2}, Ldev/android/dynamicisland/island/view/Layer;->shownLike(Ldev/android/dynamicisland/island/view/Content;Ldev/android/dynamicisland/island/view/Layer;)Ldev/android/dynamicisland/island/view/Layer;

    move-result-object p1

    iput-object p1, v3, Ldev/android/dynamicisland/island/view/Scene;->bubbleIn:Ldev/android/dynamicisland/island/view/Layer;

    goto :goto_84

    .line 220
    :cond_67
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Scene;->bubbleIn:Ldev/android/dynamicisland/island/view/Layer;

    invoke-virtual {p1, v0, v1, v2}, Ldev/android/dynamicisland/island/view/Layer;->toOutgoing(JI)Ldev/android/dynamicisland/island/view/Layer;

    move-result-object p1

    iput-object p1, v3, Ldev/android/dynamicisland/island/view/Scene;->bubbleOut:Ldev/android/dynamicisland/island/view/Layer;

    .line 221
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    new-instance v2, Ldev/android/dynamicisland/island/view/BubbleContent;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-direct {v2, v3, p2}, Ldev/android/dynamicisland/island/view/BubbleContent;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;)V

    invoke-static {}, Ldev/android/dynamicisland/island/view/Director;->inDelay()J

    move-result-wide v3

    invoke-static {v2, v0, v1, v3, v4}, Ldev/android/dynamicisland/island/view/Layer;->incoming(Ldev/android/dynamicisland/island/view/Content;JJ)Ldev/android/dynamicisland/island/view/Layer;

    move-result-object p2

    iput-object p2, p1, Ldev/android/dynamicisland/island/view/Scene;->bubbleIn:Ldev/android/dynamicisland/island/view/Layer;

    .line 223
    :goto_84
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object p2, Ldev/android/dynamicisland/island/view/Mode;->COMPACT:Ldev/android/dynamicisland/island/view/Mode;

    if-ne p1, p2, :cond_b6

    .line 224
    iget-wide p1, p0, Ldev/android/dynamicisland/island/view/Director;->appearedAt:J

    sub-long/2addr v0, p1

    .line 225
    invoke-static {}, Ldev/android/dynamicisland/island/view/Director;->legacy()Z

    move-result p1

    if-nez p1, :cond_ab

    const-wide/16 p1, 0xdc

    cmp-long v2, v0, p1

    if-gez v2, :cond_ab

    .line 227
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Director;->startSplit:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Ldev/android/dynamicisland/island/view/IslandView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 228
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Director;->startSplit:Ljava/lang/Runnable;

    sub-long/2addr p1, v0

    invoke-virtual {v2, v3, p1, p2}, Ldev/android/dynamicisland/island/view/IslandView;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_b6

    .line 230
    :cond_ab
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Springs;->split:Ldev/android/dynamicisland/island/graphics/Spring;

    const/high16 p2, 0x3f800000    # 1.0f

    sget-object v0, Ldev/android/dynamicisland/island/graphics/Motion;->BUBBLE_SPLIT:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {p1, p2, v0}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 233
    :cond_b6
    :goto_b6
    return-void
.end method


# virtual methods
.method autoCollapseTask()Ljava/lang/Runnable;
    .registers 2

    .line 95
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->autoCollapse:Ljava/lang/Runnable;

    return-object v0
.end method

.method cancelAutoCollapse()V
    .registers 3

    .line 99
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->autoCollapse:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/IslandView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 100
    return-void
.end method

.method collapse()V
    .registers 8

    .line 364
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->EXPANDED:Ldev/android/dynamicisland/island/view/Mode;

    if-eq v0, v1, :cond_9

    .line 365
    return-void

    .line 367
    :cond_9
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-boolean v0, v0, Ldev/android/dynamicisland/island/view/Scene;->peekOpen:Z

    .line 368
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    const/4 v2, 0x0

    iput-boolean v2, v1, Ldev/android/dynamicisland/island/view/Scene;->peekOpen:Z

    .line 369
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iput-boolean v2, v1, Ldev/android/dynamicisland/island/view/Scene;->held:Z

    .line 370
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/Director;->cancelAutoCollapse()V

    .line 371
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Director;->fadePillBlob:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Ldev/android/dynamicisland/island/view/IslandView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 372
    invoke-static {}, Ldev/android/dynamicisland/island/view/Director;->legacy()Z

    move-result v1

    if-nez v1, :cond_30

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3c

    .line 373
    :cond_30
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Springs;->pillBlob:Ldev/android/dynamicisland/island/graphics/Spring;

    const v3, 0x3dcccccd    # 0.1f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v1, v4, v3, v4}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FFF)V

    .line 377
    :cond_3c
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 378
    if-eqz v0, :cond_48

    .line 379
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    invoke-interface {v1}, Ldev/android/dynamicisland/island/view/IslandHost;->onPeekClosed()V

    .line 381
    :cond_48
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Scene;->primary:Ldev/android/dynamicisland/island/model/IslandItem;

    const/4 v3, 0x1

    if-eqz v1, :cond_b0

    if-eqz v0, :cond_5c

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->primary:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v0, v0, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    sget-object v1, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->PEEK:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    if-ne v0, v1, :cond_5c

    goto :goto_b0

    .line 388
    :cond_5c
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->COMPACT:Ldev/android/dynamicisland/island/view/Mode;

    iput-object v1, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    .line 389
    invoke-virtual {p0, v3}, Ldev/android/dynamicisland/island/view/Director;->collapseCards(Z)V

    .line 390
    new-instance v0, Ldev/android/dynamicisland/island/view/CompactContent;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/Scene;->primary:Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-direct {v0, v1, v4}, Ldev/android/dynamicisland/island/view/CompactContent;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;)V

    invoke-direct {p0, v0, v3, v2, v2}, Ldev/android/dynamicisland/island/view/Director;->replaceMain(Ldev/android/dynamicisland/island/view/Content;ZII)V

    .line 391
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Layer;->content:Ldev/android/dynamicisland/island/view/Content;

    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v3

    const-wide/16 v5, 0x14a

    invoke-static {v1, v3, v4, v5, v6}, Ldev/android/dynamicisland/island/view/Layer;->incoming(Ldev/android/dynamicisland/island/view/Content;JJ)Ldev/android/dynamicisland/island/view/Layer;

    move-result-object v1

    iput-object v1, v0, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    .line 392
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->regrowPill:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/IslandView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 393
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->regrowPill:Ljava/lang/Runnable;

    invoke-static {}, Ldev/android/dynamicisland/island/view/Director;->legacy()Z

    move-result v3

    if-eqz v3, :cond_9b

    const-wide/16 v3, 0x1a4

    goto :goto_9d

    :cond_9b
    const-wide/16 v3, 0x46

    :goto_9d
    invoke-virtual {v0, v1, v3, v4}, Ldev/android/dynamicisland/island/view/IslandView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 394
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 395
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    invoke-interface {v0, v2}, Ldev/android/dynamicisland/island/view/IslandHost;->onExpandedChanged(Z)V

    .line 396
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/IslandView;->notifyHost()V

    .line 397
    return-void

    .line 382
    :cond_b0
    :goto_b0
    invoke-virtual {p0, v3}, Ldev/android/dynamicisland/island/view/Director;->collapseCards(Z)V

    .line 383
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->COMPACT:Ldev/android/dynamicisland/island/view/Mode;

    iput-object v1, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    .line 384
    invoke-direct {p0, v2}, Ldev/android/dynamicisland/island/view/Director;->goHidden(Z)V

    .line 385
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    invoke-interface {v0, v2}, Ldev/android/dynamicisland/island/view/IslandHost;->onExpandedChanged(Z)V

    .line 386
    return-void
.end method

.method collapseCards(Z)V
    .registers 9

    .line 488
    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v0

    .line 489
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Springs;->stackDx:Ldev/android/dynamicisland/island/graphics/Spring;

    const/4 v3, 0x0

    const v4, 0x3e99999a    # 0.3f

    const v5, 0x3f666666    # 0.9f

    invoke-virtual {v2, v3, v4, v5}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FFF)V

    .line 490
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Springs;->stackDy:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v2, v3, v4, v5}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FFF)V

    .line 491
    nop

    .line 492
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_23
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_36

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/android/dynamicisland/island/view/Card;

    .line 493
    iget-boolean v4, v4, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    if-nez v4, :cond_35

    .line 494
    add-int/lit8 v3, v3, 0x1

    .line 496
    :cond_35
    goto :goto_23

    .line 497
    :cond_36
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_61

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/android/dynamicisland/island/view/Card;

    .line 498
    iget-boolean v5, v4, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    if-nez v5, :cond_60

    .line 499
    if-eqz p1, :cond_5a

    iget v5, v4, Ldev/android/dynamicisland/island/view/Card;->order:I

    if-nez v5, :cond_5a

    const/4 v5, 0x1

    if-le v3, v5, :cond_5a

    const-wide/16 v5, 0x46

    goto :goto_5c

    :cond_5a
    const-wide/16 v5, 0x0

    .line 500
    :goto_5c
    add-long/2addr v5, v0

    invoke-direct {p0, v4, v5, v6}, Ldev/android/dynamicisland/island/view/Director;->startLeaving(Ldev/android/dynamicisland/island/view/Card;J)V

    .line 502
    :cond_60
    goto :goto_3e

    .line 503
    :cond_61
    return-void
.end method

.method expand(Ljava/util/List;J)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;J)V"
        }
    .end annotation

    .line 315
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 316
    return-void

    .line 318
    :cond_7
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->EXPANDED:Ldev/android/dynamicisland/island/view/Mode;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_13

    move v0, v2

    goto :goto_14

    :cond_13
    move v0, v3

    .line 319
    :goto_14
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    sget-object v4, Ldev/android/dynamicisland/island/view/Mode;->EXPANDED:Ldev/android/dynamicisland/island/view/Mode;

    iput-object v4, v1, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    .line 320
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/Director;->layoutCards(Ljava/util/List;)V

    .line 321
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Springs;->width:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/view/Metrics;->restWidth()F

    move-result v1

    sget-object v4, Ldev/android/dynamicisland/island/graphics/Motion;->PILL_GATHER:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {p1, v1, v4}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 322
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Springs;->height:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/view/Metrics;->restWidth()F

    move-result v1

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v4, v4, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    invoke-static {v1, v4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    sget-object v4, Ldev/android/dynamicisland/island/graphics/Motion;->PILL_GATHER:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {p1, v1, v4}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 323
    if-nez v0, :cond_5b

    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    if-eqz p1, :cond_5b

    .line 324
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v4

    invoke-virtual {v1, v4, v5, v3}, Ldev/android/dynamicisland/island/view/Layer;->toOutgoing(JI)Ldev/android/dynamicisland/island/view/Layer;

    move-result-object v1

    iput-object v1, p1, Ldev/android/dynamicisland/island/view/Scene;->mainOut:Ldev/android/dynamicisland/island/view/Layer;

    .line 326
    :cond_5b
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Springs;->split:Ldev/android/dynamicisland/island/graphics/Spring;

    sget-object v1, Ldev/android/dynamicisland/island/graphics/Motion;->BUBBLE_MERGE:Ldev/android/dynamicisland/island/graphics/Motion;

    const/4 v3, 0x0

    invoke-virtual {p1, v3, v1}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 327
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Springs;->offsetX:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {p1, v3}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(F)V

    .line 328
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->fadePillBlob:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Ldev/android/dynamicisland/island/view/IslandView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 329
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->fadePillBlob:Ljava/lang/Runnable;

    const-wide/16 v3, 0x104

    invoke-virtual {p1, v1, v3, v4}, Ldev/android/dynamicisland/island/view/IslandView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 330
    const-wide/16 v3, 0x0

    cmp-long p1, p2, v3

    if-lez p1, :cond_83

    goto :goto_87

    :cond_83
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->autoCollapseMs()J

    move-result-wide p2

    :goto_87
    invoke-virtual {p0, p2, p3}, Ldev/android/dynamicisland/island/view/Director;->scheduleAutoCollapse(J)V

    .line 331
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/Director;->expandedWindowHeight()I

    move-result p2

    invoke-interface {p1, p2}, Ldev/android/dynamicisland/island/view/IslandHost;->onWindowHeightNeeded(I)V

    .line 332
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 333
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleTick()V

    .line 334
    if-nez v0, :cond_aa

    .line 335
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    invoke-interface {p1, v2}, Ldev/android/dynamicisland/island/view/IslandHost;->onExpandedChanged(Z)V

    .line 336
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    const/4 p2, 0x6

    invoke-static {p1, p2}, Ldev/android/dynamicisland/island/feedback/Haptics;->perform(Landroid/view/View;I)V

    .line 338
    :cond_aa
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->notifyHost()V

    .line 339
    return-void
.end method

.method expandFromPill()V
    .registers 4

    .line 359
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    const/4 v1, 0x0

    iput-boolean v1, v0, Ldev/android/dynamicisland/island/view/Scene;->peekOpen:Z

    .line 360
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/Scene;->stackItems(I)Ljava/util/List;

    move-result-object v0

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->autoCollapseMs()J

    move-result-wide v1

    invoke-virtual {p0, v0, v1, v2}, Ldev/android/dynamicisland/island/view/Director;->expand(Ljava/util/List;J)V

    .line 361
    return-void
.end method

.method fadePillBlobNow()V
    .registers 5

    .line 420
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->EXPANDED:Ldev/android/dynamicisland/island/view/Mode;

    if-eq v0, v1, :cond_9

    .line 421
    return-void

    .line 423
    :cond_9
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->pillBlob:Ldev/android/dynamicisland/island/graphics/Spring;

    const v1, 0x3e6147ae    # 0.22f

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v2}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FFF)V

    .line 424
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 425
    return-void
.end method

.method peek(Ldev/android/dynamicisland/island/model/IslandItem;J)V
    .registers 6

    .line 342
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    const/4 v1, 0x1

    iput-boolean v1, v0, Ldev/android/dynamicisland/island/view/Scene;->peekOpen:Z

    .line 343
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Ldev/android/dynamicisland/island/view/Director;->expand(Ljava/util/List;J)V

    .line 344
    return-void
.end method

.method postAutoCollapse()V
    .registers 5

    .line 112
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-boolean v0, v0, Ldev/android/dynamicisland/island/view/Scene;->held:Z

    if-nez v0, :cond_11

    .line 113
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->autoCollapse:Ljava/lang/Runnable;

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->autoCollapseMs()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Ldev/android/dynamicisland/island/view/IslandView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 115
    :cond_11
    return-void
.end method

.method refreshBubble()V
    .registers 5

    .line 201
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    new-instance v1, Ldev/android/dynamicisland/island/view/BubbleContent;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v3, v3, Ldev/android/dynamicisland/island/view/Scene;->secondary:Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-direct {v1, v2, v3}, Ldev/android/dynamicisland/island/view/BubbleContent;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;)V

    invoke-static {v1}, Ldev/android/dynamicisland/island/view/Layer;->shown(Ldev/android/dynamicisland/island/view/Content;)Ldev/android/dynamicisland/island/view/Layer;

    move-result-object v1

    iput-object v1, v0, Ldev/android/dynamicisland/island/view/Scene;->bubbleIn:Ldev/android/dynamicisland/island/view/Layer;

    .line 202
    return-void
.end method

.method refreshMain()V
    .registers 5

    .line 192
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->primary:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 193
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    if-nez v2, :cond_18

    .line 194
    new-instance v2, Ldev/android/dynamicisland/island/view/CompactContent;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-direct {v2, v3, v0}, Ldev/android/dynamicisland/island/view/CompactContent;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;)V

    invoke-static {v2}, Ldev/android/dynamicisland/island/view/Layer;->shown(Ldev/android/dynamicisland/island/view/Content;)Ldev/android/dynamicisland/island/view/Layer;

    move-result-object v0

    goto :goto_27

    .line 195
    :cond_18
    new-instance v2, Ldev/android/dynamicisland/island/view/CompactContent;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-direct {v2, v3, v0}, Ldev/android/dynamicisland/island/view/CompactContent;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;)V

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    invoke-static {v2, v0}, Ldev/android/dynamicisland/island/view/Layer;->shownLike(Ldev/android/dynamicisland/island/view/Content;Ldev/android/dynamicisland/island/view/Layer;)Ldev/android/dynamicisland/island/view/Layer;

    move-result-object v0

    :goto_27
    iput-object v0, v1, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    .line 196
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->width:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Layer;->content:Ldev/android/dynamicisland/island/view/Content;

    invoke-virtual {v1, v2}, Ldev/android/dynamicisland/island/view/Scene;->pillWidthFor(Ldev/android/dynamicisland/island/view/Content;)F

    move-result v1

    sget-object v2, Ldev/android/dynamicisland/island/graphics/Motion;->PILL_RESIZE:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 197
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->height:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v1, v1, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    sget-object v2, Ldev/android/dynamicisland/island/graphics/Motion;->PILL_RESIZE:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 198
    return-void
.end method

.method regrowPillNow()V
    .registers 2

    .line 400
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ldev/android/dynamicisland/island/view/Director;->regrowPill(Z)V

    .line 401
    return-void
.end method

.method reveal()V
    .registers 3

    .line 246
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->HIDDEN:Ldev/android/dynamicisland/island/view/Mode;

    iput-object v1, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    .line 247
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    const/4 v1, 0x0

    iput v1, v0, Ldev/android/dynamicisland/island/view/Scene;->keptWidth:F

    .line 248
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->primary:Ldev/android/dynamicisland/island/model/IslandItem;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Ldev/android/dynamicisland/island/view/Director;->appear(Ldev/android/dynamicisland/island/model/IslandItem;Z)V

    .line 249
    return-void
.end method

.method scheduleAutoCollapse(J)V
    .registers 5

    .line 104
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->autoCollapse:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/IslandView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 105
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-boolean v0, v0, Ldev/android/dynamicisland/island/view/Scene;->held:Z

    if-nez v0, :cond_14

    .line 106
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->autoCollapse:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p1, p2}, Ldev/android/dynamicisland/island/view/IslandView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 108
    :cond_14
    return-void
.end method

.method stepCards(FJ)Z
    .registers 14

    .line 539
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 540
    return v1

    .line 542
    :cond_c
    nop

    .line 543
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    move v3, v1

    .line 569
    :goto_18
    iget-object v4, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    .line 543
    if-ltz v0, :cond_119

    .line 544
    iget-object v4, v4, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/android/dynamicisland/island/view/Card;

    .line 545
    iget-boolean v5, v4, Ldev/android/dynamicisland/island/view/Card;->launched:Z

    if-nez v5, :cond_38

    iget-boolean v5, v4, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    if-eqz v5, :cond_2f

    iget-wide v5, v4, Ldev/android/dynamicisland/island/view/Card;->leaveAt:J

    goto :goto_31

    :cond_2f
    iget-wide v5, v4, Ldev/android/dynamicisland/island/view/Card;->startAt:J

    :goto_31
    cmp-long v5, p2, v5

    if-ltz v5, :cond_38

    .line 546
    invoke-direct {p0, v4}, Ldev/android/dynamicisland/island/view/Director;->launch(Ldev/android/dynamicisland/island/view/Card;)V

    .line 549
    :cond_38
    iget-boolean v5, v4, Ldev/android/dynamicisland/island/view/Card;->launched:Z

    xor-int/2addr v5, v2

    iget-object v6, v4, Ldev/android/dynamicisland/island/view/Card;->cy:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v6, p1}, Ldev/android/dynamicisland/island/graphics/Spring;->step(F)Z

    move-result v6

    or-int/2addr v5, v6

    iget-object v6, v4, Ldev/android/dynamicisland/island/view/Card;->w:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v6, p1}, Ldev/android/dynamicisland/island/graphics/Spring;->step(F)Z

    move-result v6

    or-int/2addr v5, v6

    iget-object v6, v4, Ldev/android/dynamicisland/island/view/Card;->h:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v6, p1}, Ldev/android/dynamicisland/island/graphics/Spring;->step(F)Z

    move-result v6

    or-int/2addr v5, v6

    iget-object v6, v4, Ldev/android/dynamicisland/island/view/Card;->dx:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v6, p1}, Ldev/android/dynamicisland/island/graphics/Spring;->step(F)Z

    move-result v6

    or-int/2addr v5, v6

    .line 550
    if-eqz v5, :cond_5b

    .line 551
    iput-wide p2, v4, Ldev/android/dynamicisland/island/view/Card;->blurOnAt:J

    .line 554
    :cond_5b
    if-nez v5, :cond_6a

    iget-wide v5, v4, Ldev/android/dynamicisland/island/view/Card;->blurOnAt:J

    sub-long v5, p2, v5

    const-wide/16 v7, 0x140

    cmp-long v5, v5, v7

    if-gez v5, :cond_68

    goto :goto_6a

    :cond_68
    move v5, v1

    goto :goto_6b

    :cond_6a
    :goto_6a
    move v5, v2

    :goto_6b
    or-int/2addr v3, v5

    .line 555
    iget-boolean v5, v4, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    if-eqz v5, :cond_f8

    iget-boolean v5, v4, Ldev/android/dynamicisland/island/view/Card;->launched:Z

    if-eqz v5, :cond_f8

    iget-object v5, v4, Ldev/android/dynamicisland/island/view/Card;->cy:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v5}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v5

    iget v6, v4, Ldev/android/dynamicisland/island/view/Card;->targetCy:F

    sub-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    iget-object v6, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v7, 0x40800000    # 4.0f

    invoke-virtual {v6, v7}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v6

    cmpg-float v5, v5, v6

    if-gez v5, :cond_f8

    .line 556
    invoke-static {}, Ldev/android/dynamicisland/island/view/Director;->legacy()Z

    move-result v5

    if-eqz v5, :cond_a6

    iget-object v5, v4, Ldev/android/dynamicisland/island/view/Card;->h:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v5}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v5

    iget-object v6, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v6, v6, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    const v7, 0x3f733333    # 0.95f

    mul-float/2addr v6, v7

    cmpg-float v5, v5, v6

    if-gez v5, :cond_f8

    goto :goto_f6

    :cond_a6
    iget-object v5, v4, Ldev/android/dynamicisland/island/view/Card;->h:Ldev/android/dynamicisland/island/graphics/Spring;

    .line 557
    invoke-virtual {v5}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v5

    iget v6, v4, Ldev/android/dynamicisland/island/view/Card;->targetH:F

    sub-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    iget-object v6, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v7, 0x40400000    # 3.0f

    invoke-virtual {v6, v7}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v6

    cmpg-float v5, v5, v6

    if-gez v5, :cond_f8

    iget-object v5, v4, Ldev/android/dynamicisland/island/view/Card;->w:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v5}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v5

    iget v6, v4, Ldev/android/dynamicisland/island/view/Card;->targetW:F

    sub-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    iget-object v6, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-virtual {v6, v7}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v6

    cmpg-float v5, v5, v6

    if-gez v5, :cond_f8

    .line 558
    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/Director;->pillSettled()Z

    move-result v5

    const-wide/16 v6, 0x4b0

    if-nez v5, :cond_e8

    iget-wide v8, v4, Ldev/android/dynamicisland/island/view/Card;->leaveAt:J

    sub-long v8, p2, v8

    cmp-long v5, v8, v6

    if-lez v5, :cond_f8

    .line 559
    :cond_e8
    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/Director;->pillShown()Z

    move-result v5

    if-nez v5, :cond_f6

    iget-wide v8, v4, Ldev/android/dynamicisland/island/view/Card;->leaveAt:J

    sub-long v8, p2, v8

    cmp-long v5, v8, v6

    if-lez v5, :cond_f8

    :cond_f6
    :goto_f6
    move v5, v2

    goto :goto_f9

    :cond_f8
    move v5, v1

    .line 560
    :goto_f9
    if-eqz v5, :cond_110

    .line 561
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v5, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 562
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/Scene;->blur:Ldev/android/dynamicisland/island/view/BlurSink;

    if-eqz v5, :cond_115

    .line 563
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/Scene;->blur:Ldev/android/dynamicisland/island/view/BlurSink;

    invoke-interface {v5, v4}, Ldev/android/dynamicisland/island/view/BlurSink;->release(Ljava/lang/Object;)V

    goto :goto_115

    .line 565
    :cond_110
    iget-boolean v4, v4, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    if-eqz v4, :cond_115

    .line 566
    move v3, v2

    .line 543
    :cond_115
    :goto_115
    add-int/lit8 v0, v0, -0x1

    goto/16 :goto_18

    .line 569
    :cond_119
    iget-object p1, v4, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object p2, Ldev/android/dynamicisland/island/view/Mode;->COMPACT:Ldev/android/dynamicisland/island/view/Mode;

    if-ne p1, p2, :cond_13e

    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Springs;->pillBlob:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/graphics/Spring;->target()F

    move-result p1

    const/high16 p2, 0x3f800000    # 1.0f

    cmpg-float p1, p1, p2

    if-gez p1, :cond_13e

    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/Director;->cardsArrived()Z

    move-result p1

    if-eqz p1, :cond_13e

    .line 570
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Springs;->pillBlob:Ldev/android/dynamicisland/island/graphics/Spring;

    const p3, 0x3da3d70a    # 0.08f

    invoke-virtual {p1, p2, p3, p2}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FFF)V

    .line 571
    goto :goto_13f

    .line 573
    :cond_13e
    move v2, v3

    :goto_13f
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_196

    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object p2, Ldev/android/dynamicisland/island/view/Mode;->EXPANDED:Ldev/android/dynamicisland/island/view/Mode;

    if-eq p1, p2, :cond_196

    .line 574
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    iget-object p2, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    invoke-virtual {p2}, Ldev/android/dynamicisland/island/view/Metrics;->compactWindowHeight()I

    move-result p2

    invoke-interface {p1, p2}, Ldev/android/dynamicisland/island/view/IslandHost;->onWindowHeightNeeded(I)V

    .line 575
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object p2, Ldev/android/dynamicisland/island/view/Mode;->COMPACT:Ldev/android/dynamicisland/island/view/Mode;

    if-ne p1, p2, :cond_196

    .line 576
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object p2, p0, Ldev/android/dynamicisland/island/view/Director;->regrowPill:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Ldev/android/dynamicisland/island/view/IslandView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 577
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/Director;->regrowPillNow()V

    .line 578
    invoke-static {}, Ldev/android/dynamicisland/island/view/Director;->legacy()Z

    move-result p1

    .line 583
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    .line 578
    if-eqz p1, :cond_18e

    .line 579
    iget-object p1, p2, Ldev/android/dynamicisland/island/view/Springs;->pulse:Ldev/android/dynamicisland/island/graphics/Spring;

    const p2, 0x3fb33333    # 1.4f

    invoke-virtual {p1, p2}, Ldev/android/dynamicisland/island/graphics/Spring;->impulse(F)V

    .line 581
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Springs;->height:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object p2, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 p3, 0x42200000    # 40.0f

    invoke-virtual {p2, p3}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result p2

    invoke-virtual {p1, p2}, Ldev/android/dynamicisland/island/graphics/Spring;->impulse(F)V

    goto :goto_196

    .line 583
    :cond_18e
    iget-object p1, p2, Ldev/android/dynamicisland/island/view/Springs;->pulse:Ldev/android/dynamicisland/island/graphics/Spring;

    const p2, 0x3f4ccccd    # 0.8f

    invoke-virtual {p1, p2}, Ldev/android/dynamicisland/island/graphics/Spring;->impulse(F)V

    .line 587
    :cond_196
    :goto_196
    return v2
.end method

.method update(Ljava/util/List;I)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;I)V"
        }
    .end annotation

    .line 121
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->primary:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 122
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Scene;->secondary:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 123
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Scene;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 124
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Scene;->items:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 125
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Director;->mediaFx:Ldev/android/dynamicisland/island/view/MediaFxCache;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v3, v3, Ldev/android/dynamicisland/island/view/Scene;->items:Ljava/util/List;

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/Scene;->minimized:Ljava/util/List;

    invoke-virtual {v2, v3, v4}, Ldev/android/dynamicisland/island/view/MediaFxCache;->retainFor(Ljava/util/List;Ljava/util/List;)V

    .line 126
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v3, :cond_2f

    move-object v3, v4

    goto :goto_35

    :cond_2f
    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/android/dynamicisland/island/model/IslandItem;

    :goto_35
    iput-object v3, v2, Ldev/android/dynamicisland/island/view/Scene;->primary:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 127
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    const/4 v6, 0x1

    if-le v3, v6, :cond_47

    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v4, p1

    check-cast v4, Ldev/android/dynamicisland/island/model/IslandItem;

    :cond_47
    iput-object v4, v2, Ldev/android/dynamicisland/island/view/Scene;->secondary:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 128
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Scene;->primary:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 129
    nop

    .line 136
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    .line 129
    if-nez p1, :cond_62

    .line 130
    iget-object p1, v2, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v0, Ldev/android/dynamicisland/island/view/Mode;->EXPANDED:Ldev/android/dynamicisland/island/view/Mode;

    if-ne p1, v0, :cond_5b

    .line 131
    invoke-virtual {p0, v5}, Ldev/android/dynamicisland/island/view/Director;->collapseCards(Z)V

    .line 133
    :cond_5b
    if-ne p2, v6, :cond_5e

    move v5, v6

    :cond_5e
    invoke-direct {p0, v5}, Ldev/android/dynamicisland/island/view/Director;->goHidden(Z)V

    .line 134
    return-void

    .line 136
    :cond_62
    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v3, Ldev/android/dynamicisland/island/view/Mode;->EXPANDED:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v2, v3, :cond_6c

    .line 137
    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/Director;->rebuildStack()V

    goto :goto_a1

    .line 138
    :cond_6c
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v3, Ldev/android/dynamicisland/island/view/Mode;->HIDDEN:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v2, v3, :cond_7c

    .line 139
    const/4 v0, 0x2

    if-ne p2, v0, :cond_78

    move v5, v6

    :cond_78
    invoke-direct {p0, p1, v5}, Ldev/android/dynamicisland/island/view/Director;->appear(Ldev/android/dynamicisland/island/model/IslandItem;Z)V

    goto :goto_a1

    .line 141
    :cond_7c
    invoke-direct {p0, v0, p1, p2}, Ldev/android/dynamicisland/island/view/Director;->switchCompact(Ldev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/model/IslandItem;I)V

    .line 142
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Springs;->width:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object p2, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Layer;->content:Ldev/android/dynamicisland/island/view/Content;

    invoke-virtual {p2, v0}, Ldev/android/dynamicisland/island/view/Scene;->pillWidthFor(Ldev/android/dynamicisland/island/view/Content;)F

    move-result p2

    sget-object v0, Ldev/android/dynamicisland/island/graphics/Motion;->PILL_RESIZE:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {p1, p2, v0}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 143
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Springs;->height:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object p2, p0, Ldev/android/dynamicisland/island/view/Director;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget p2, p2, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    sget-object v0, Ldev/android/dynamicisland/island/graphics/Motion;->PILL_RESIZE:Ldev/android/dynamicisland/island/graphics/Motion;

    invoke-virtual {p1, p2, v0}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V

    .line 145
    :goto_a1
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Scene;->secondary:Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-direct {p0, v1, p1}, Ldev/android/dynamicisland/island/view/Director;->updateBubble(Ldev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/model/IslandItem;)V

    .line 146
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 147
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleTick()V

    .line 148
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Director;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->notifyHost()V

    .line 149
    return-void
.end method
