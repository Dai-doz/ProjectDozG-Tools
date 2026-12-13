.class final Ldev/android/dynamicisland/island/view/Footprint;
.super Ljava/lang/Object;
.source "Footprint.java"


# static fields
.field private static final HIDDEN_TOUCH_HALF_WIDTH_DP:F = 46.0f

.field private static final TOUCH_PAD_DP:F = 4.0f


# instance fields
.field private final host:Ldev/android/dynamicisland/island/view/IslandHost;

.field private final m:Ldev/android/dynamicisland/island/view/Metrics;

.field private final other:Landroid/graphics/RectF;

.field private final pill:Landroid/graphics/RectF;

.field private final scene:Ldev/android/dynamicisland/island/view/Scene;

.field private final shapes:Ldev/android/dynamicisland/island/view/Shapes;

.field private final view:Ldev/android/dynamicisland/island/view/IslandView;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/view/IslandHost;Ldev/android/dynamicisland/island/view/Metrics;Ldev/android/dynamicisland/island/view/Scene;Ldev/android/dynamicisland/island/view/Shapes;)V
    .registers 7

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Footprint;->pill:Landroid/graphics/RectF;

    .line 18
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Footprint;->other:Landroid/graphics/RectF;

    .line 21
    iput-object p1, p0, Ldev/android/dynamicisland/island/view/Footprint;->view:Ldev/android/dynamicisland/island/view/IslandView;

    .line 22
    iput-object p2, p0, Ldev/android/dynamicisland/island/view/Footprint;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    .line 23
    iput-object p3, p0, Ldev/android/dynamicisland/island/view/Footprint;->m:Ldev/android/dynamicisland/island/view/Metrics;

    .line 24
    iput-object p4, p0, Ldev/android/dynamicisland/island/view/Footprint;->scene:Ldev/android/dynamicisland/island/view/Scene;

    .line 25
    iput-object p5, p0, Ldev/android/dynamicisland/island/view/Footprint;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    .line 26
    return-void
.end method

.method private static add(Landroid/graphics/Region;Landroid/graphics/RectF;F)V
    .registers 10

    .line 90
    iget v0, p1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, p2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget v0, p1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, p2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget v0, p1, Landroid/graphics/RectF;->right:F

    add-float/2addr v0, p2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v4

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    add-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result v5

    sget-object v6, Landroid/graphics/Region$Op;->UNION:Landroid/graphics/Region$Op;

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Region;->op(IIIILandroid/graphics/Region$Op;)Z

    .line 91
    return-void
.end method


# virtual methods
.method coverage(Landroid/graphics/RectF;)V
    .registers 8

    .line 30
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Footprint;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/view/Shapes;->main(Landroid/graphics/RectF;)V

    .line 31
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Footprint;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->split:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v0

    const v1, 0x3e4ccccd    # 0.2f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_22

    .line 32
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Footprint;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Footprint;->other:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, v1}, Ldev/android/dynamicisland/island/view/Shapes;->bubble(Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    .line 33
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Footprint;->other:Landroid/graphics/RectF;

    invoke-virtual {p1, v0}, Landroid/graphics/RectF;->union(Landroid/graphics/RectF;)V

    .line 35
    :cond_22
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Footprint;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v0, v0, Ldev/android/dynamicisland/island/view/Metrics;->cy:F

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Footprint;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v1, v1, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    .line 36
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Footprint;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v1, v1, Ldev/android/dynamicisland/island/view/Metrics;->cy:F

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Footprint;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v3, v3, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    div-float/2addr v3, v2

    add-float/2addr v1, v3

    .line 37
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Footprint;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_40
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_69

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/android/dynamicisland/island/view/Card;

    .line 38
    iget-object v4, p0, Ldev/android/dynamicisland/island/view/Footprint;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/Footprint;->other:Landroid/graphics/RectF;

    invoke-virtual {v4, v3, v5}, Ldev/android/dynamicisland/island/view/Shapes;->card(Ldev/android/dynamicisland/island/view/Card;Landroid/graphics/RectF;)V

    .line 39
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Footprint;->other:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    cmpg-float v3, v3, v1

    if-gez v3, :cond_68

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Footprint;->other:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    cmpl-float v3, v3, v0

    if-lez v3, :cond_68

    .line 40
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Footprint;->other:Landroid/graphics/RectF;

    invoke-virtual {p1, v3}, Landroid/graphics/RectF;->union(Landroid/graphics/RectF;)V

    .line 42
    :cond_68
    goto :goto_40

    .line 43
    :cond_69
    return-void
.end method

.method restingPill(Landroid/graphics/RectF;)V
    .registers 8

    .line 47
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Footprint;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    if-eqz v0, :cond_1a

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Footprint;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->COMPACT:Ldev/android/dynamicisland/island/view/Mode;

    if-eq v0, v1, :cond_f

    goto :goto_1a

    .line 49
    :cond_f
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Footprint;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->width:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/graphics/Spring;->target()F

    move-result v0

    goto :goto_2a

    .line 48
    :cond_1a
    :goto_1a
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Footprint;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v0, v0, Ldev/android/dynamicisland/island/view/Metrics;->minPillW:F

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Footprint;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v2, 0x42b80000    # 92.0f

    invoke-virtual {v1, v2}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 50
    :goto_2a
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Footprint;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v1, v1, Ldev/android/dynamicisland/island/view/Metrics;->cx:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    sub-float/2addr v1, v0

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Footprint;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v3, v3, Ldev/android/dynamicisland/island/view/Metrics;->cy:F

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/Footprint;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v4, v4, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    div-float/2addr v4, v2

    sub-float/2addr v3, v4

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/Footprint;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v4, v4, Ldev/android/dynamicisland/island/view/Metrics;->cx:F

    add-float/2addr v4, v0

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Footprint;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v0, v0, Ldev/android/dynamicisland/island/view/Metrics;->cy:F

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/Footprint;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v5, v5, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    div-float/2addr v5, v2

    add-float/2addr v0, v5

    invoke-virtual {p1, v1, v3, v4, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 51
    return-void
.end method

.method touchRegion(Landroid/graphics/Region;)V
    .registers 11

    .line 55
    invoke-virtual {p1}, Landroid/graphics/Region;->setEmpty()V

    .line 56
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Footprint;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v1, 0x40800000    # 4.0f

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v0

    .line 57
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Footprint;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v2, Ldev/android/dynamicisland/island/view/Mode;->HIDDEN:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v1, v2, :cond_77

    .line 58
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Footprint;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    invoke-interface {v1}, Ldev/android/dynamicisland/island/view/IslandHost;->hasMinimized()Z

    move-result v1

    if-eqz v1, :cond_76

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Footprint;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-boolean v1, v1, Ldev/android/dynamicisland/island/view/Scene;->suppressed:Z

    if-nez v1, :cond_76

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Footprint;->scene:Ldev/android/dynamicisland/island/view/Scene;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/view/Scene;->shadeAlpha()F

    move-result v1

    const/high16 v2, 0x3f000000    # 0.5f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_76

    .line 59
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Footprint;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v2, 0x42380000    # 46.0f

    invoke-virtual {v1, v2}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v1

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Footprint;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v2, v2, Ldev/android/dynamicisland/island/view/Metrics;->holeD:F

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 60
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Footprint;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v2, v2, Ldev/android/dynamicisland/island/view/Metrics;->cx:F

    sub-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v4

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Footprint;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v2, v2, Ldev/android/dynamicisland/island/view/Metrics;->cy:F

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Footprint;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v3, v3, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v3, v5

    sub-float/2addr v2, v3

    sub-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Footprint;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v3, v3, Ldev/android/dynamicisland/island/view/Metrics;->cx:F

    add-float/2addr v3, v1

    .line 61
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v6

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Footprint;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v1, v1, Ldev/android/dynamicisland/island/view/Metrics;->cy:F

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Footprint;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v3, v3, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    div-float/2addr v3, v5

    add-float/2addr v1, v3

    add-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v7

    sget-object v8, Landroid/graphics/Region$Op;->UNION:Landroid/graphics/Region$Op;

    .line 60
    move-object v3, p1

    move v5, v2

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Region;->op(IIIILandroid/graphics/Region$Op;)Z

    .line 63
    :cond_76
    return-void

    .line 65
    :cond_77
    move-object v3, p1

    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Footprint;->scene:Ldev/android/dynamicisland/island/view/Scene;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/Scene;->visibleAlpha()F

    move-result p1

    const v1, 0x3ecccccd    # 0.4f

    cmpg-float p1, p1, v1

    if-gez p1, :cond_86

    .line 66
    return-void

    .line 68
    :cond_86
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Footprint;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->EXPANDED:Ldev/android/dynamicisland/island/view/Mode;

    if-ne p1, v1, :cond_ad

    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Footprint;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-boolean p1, p1, Ldev/android/dynamicisland/island/view/Scene;->peekOpen:Z

    if-nez p1, :cond_ad

    .line 70
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Footprint;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget p1, p1, Ldev/android/dynamicisland/island/view/Metrics;->screenW:I

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Footprint;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/IslandView;->getHeight()I

    move-result v0

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Footprint;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v1, v1, Ldev/android/dynamicisland/island/view/Metrics;->screenW:I

    mul-int/lit8 v1, v1, 0x3

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {v3, v1, v1, p1, v0}, Landroid/graphics/Region;->set(IIII)Z

    .line 71
    return-void

    .line 73
    :cond_ad
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Footprint;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Footprint;->pill:Landroid/graphics/RectF;

    invoke-virtual {p1, v1}, Ldev/android/dynamicisland/island/view/Shapes;->main(Landroid/graphics/RectF;)V

    .line 74
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Footprint;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->COMPACT:Ldev/android/dynamicisland/island/view/Mode;

    if-eq p1, v1, :cond_ce

    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Footprint;->pill:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p1

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Footprint;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v2, 0x42200000    # 40.0f

    invoke-virtual {v1, v2}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v1

    cmpl-float p1, p1, v1

    if-lez p1, :cond_d3

    .line 75
    :cond_ce
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Footprint;->pill:Landroid/graphics/RectF;

    invoke-static {v3, p1, v0}, Ldev/android/dynamicisland/island/view/Footprint;->add(Landroid/graphics/Region;Landroid/graphics/RectF;F)V

    .line 77
    :cond_d3
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Footprint;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Scene;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Springs;->split:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result p1

    const v1, 0x3f19999a    # 0.6f

    cmpl-float p1, p1, v1

    if-lez p1, :cond_fa

    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Footprint;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->COMPACT:Ldev/android/dynamicisland/island/view/Mode;

    if-ne p1, v1, :cond_fa

    .line 78
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Footprint;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Footprint;->pill:Landroid/graphics/RectF;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Footprint;->other:Landroid/graphics/RectF;

    invoke-virtual {p1, v1, v2}, Ldev/android/dynamicisland/island/view/Shapes;->bubble(Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    .line 79
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Footprint;->other:Landroid/graphics/RectF;

    invoke-static {v3, p1, v0}, Ldev/android/dynamicisland/island/view/Footprint;->add(Landroid/graphics/Region;Landroid/graphics/RectF;F)V

    .line 81
    :cond_fa
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Footprint;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_102
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_11f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/view/Card;

    .line 82
    iget-boolean v2, v1, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    if-nez v2, :cond_11e

    .line 83
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Footprint;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/Footprint;->other:Landroid/graphics/RectF;

    invoke-virtual {v2, v1, v4}, Ldev/android/dynamicisland/island/view/Shapes;->card(Ldev/android/dynamicisland/island/view/Card;Landroid/graphics/RectF;)V

    .line 84
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Footprint;->other:Landroid/graphics/RectF;

    invoke-static {v3, v1, v0}, Ldev/android/dynamicisland/island/view/Footprint;->add(Landroid/graphics/Region;Landroid/graphics/RectF;F)V

    .line 86
    :cond_11e
    goto :goto_102

    .line 87
    :cond_11f
    return-void
.end method
