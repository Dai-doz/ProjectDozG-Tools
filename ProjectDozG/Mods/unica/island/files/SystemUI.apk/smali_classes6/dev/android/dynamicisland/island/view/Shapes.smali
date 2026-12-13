.class final Ldev/android/dynamicisland/island/view/Shapes;
.super Ljava/lang/Object;
.source "Shapes.java"


# static fields
.field private static final CARD_SQUASH:F = 0.05f

.field private static final CARD_SQUASH_SPEED_DP:F = 1200.0f

.field private static final PILL_SQUASH:F = 0.12f

.field private static final PILL_SQUASH_SPEED_DP:F = 900.0f

.field private static final PILL_STRETCH:F = 0.06f

.field private static final PILL_STRETCH_SPEED_DP:F = 400.0f


# instance fields
.field private final m:Ldev/android/dynamicisland/island/view/Metrics;

.field private final scene:Ldev/android/dynamicisland/island/view/Scene;

.field private final sp:Ldev/android/dynamicisland/island/view/Springs;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/view/Metrics;Ldev/android/dynamicisland/island/view/Scene;)V
    .registers 3

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Ldev/android/dynamicisland/island/view/Shapes;->m:Ldev/android/dynamicisland/island/view/Metrics;

    .line 28
    iput-object p2, p0, Ldev/android/dynamicisland/island/view/Shapes;->scene:Ldev/android/dynamicisland/island/view/Scene;

    .line 29
    iget-object p1, p2, Ldev/android/dynamicisland/island/view/Scene;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iput-object p1, p0, Ldev/android/dynamicisland/island/view/Shapes;->sp:Ldev/android/dynamicisland/island/view/Springs;

    .line 30
    return-void
.end method

.method static clampUnit(F)F
    .registers 2

    .line 33
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/high16 v0, -0x40800000    # -1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method private swipeOffset(Ldev/android/dynamicisland/island/view/Card;)F
    .registers 5

    .line 82
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Shapes;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->stackDx:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v0

    iget v1, p1, Ldev/android/dynamicisland/island/view/Card;->order:I

    int-to-float v1, v1

    const v2, 0x3da3d70a    # 0.08f

    mul-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, v1

    mul-float/2addr v0, v2

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Card;->dx:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result p1

    add-float/2addr v0, p1

    return v0
.end method


# virtual methods
.method bubble(Landroid/graphics/RectF;Landroid/graphics/RectF;)V
    .registers 8

    .line 52
    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 53
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Shapes;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Springs;->split:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v1

    .line 54
    const v2, 0x3f3851ec    # 0.72f

    mul-float/2addr v2, v0

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Shapes;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v3, v3, Ldev/android/dynamicisland/island/view/Metrics;->bubbleR:F

    invoke-static {v1}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result v4

    invoke-static {v2, v3, v4}, Ldev/android/dynamicisland/island/graphics/Easing;->lerp(FFF)F

    move-result v2

    .line 55
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Shapes;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v3, v3, Ldev/android/dynamicisland/island/view/Metrics;->bubbleGap:F

    add-float/2addr v3, v0

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/Shapes;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v4, v4, Ldev/android/dynamicisland/island/view/Metrics;->bubbleR:F

    add-float/2addr v3, v4

    .line 56
    mul-float/2addr v3, v1

    iget v1, p1, Landroid/graphics/RectF;->right:F

    sub-float/2addr v1, v0

    add-float/2addr v3, v1

    .line 57
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result p1

    .line 58
    sub-float v0, v3, v2

    sub-float v1, p1, v2

    add-float/2addr v3, v2

    add-float/2addr p1, v2

    invoke-virtual {p2, v0, v1, v3, p1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 59
    return-void
.end method

.method card(Ldev/android/dynamicisland/island/view/Card;Landroid/graphics/RectF;)V
    .registers 13

    .line 63
    iget-object v0, p1, Ldev/android/dynamicisland/island/view/Card;->h:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 64
    iget-object v2, p1, Ldev/android/dynamicisland/island/view/Card;->w:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v2}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v2

    iget-object v3, p1, Ldev/android/dynamicisland/island/view/Card;->h:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v3}, Ldev/android/dynamicisland/island/graphics/Spring;->velocity()F

    move-result v3

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/Shapes;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v5, 0x44960000    # 1200.0f

    invoke-virtual {v4, v5}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v4

    div-float/2addr v3, v4

    invoke-static {v3}, Ldev/android/dynamicisland/island/view/Shapes;->clampUnit(F)F

    move-result v3

    const v4, 0x3d4ccccd    # 0.05f

    mul-float/2addr v3, v4

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v3, v4, v3

    mul-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 65
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Shapes;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v3, v3, Ldev/android/dynamicisland/island/view/Metrics;->cx:F

    const/high16 v5, 0x40000000    # 2.0f

    div-float v6, v2, v5

    sub-float/2addr v3, v6

    .line 66
    iget-object v6, p0, Ldev/android/dynamicisland/island/view/Shapes;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v6, v6, Ldev/android/dynamicisland/island/view/Metrics;->screenW:I

    int-to-float v6, v6

    cmpg-float v6, v2, v6

    if-gez v6, :cond_5e

    .line 67
    iget-object v6, p0, Ldev/android/dynamicisland/island/view/Shapes;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v6, v6, Ldev/android/dynamicisland/island/view/Metrics;->screenW:I

    int-to-float v6, v6

    iget-object v7, p0, Ldev/android/dynamicisland/island/view/Shapes;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v7, v7, Ldev/android/dynamicisland/island/view/Metrics;->cardMargin:F

    sub-float/2addr v6, v7

    sub-float/2addr v6, v2

    invoke-static {v3, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    iget-object v7, p0, Ldev/android/dynamicisland/island/view/Shapes;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v7, v7, Ldev/android/dynamicisland/island/view/Metrics;->cardMargin:F

    invoke-static {v7, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v6, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 69
    :cond_5e
    iget-object v6, p1, Ldev/android/dynamicisland/island/view/Card;->cy:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v6}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v6

    div-float v5, v0, v5

    sub-float/2addr v6, v5

    .line 70
    iget-boolean v5, p1, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    if-nez v5, :cond_9d

    .line 71
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/Shapes;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/Springs;->stackDy:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v5}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v5

    .line 72
    iget-object v7, p0, Ldev/android/dynamicisland/island/view/Shapes;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v8, 0x41200000    # 10.0f

    invoke-virtual {v7, v8}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v7

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v8

    const v9, 0x3da3d70a    # 0.08f

    mul-float/2addr v8, v9

    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F

    move-result v7

    .line 73
    iget v8, p1, Ldev/android/dynamicisland/island/view/Card;->order:I

    int-to-float v8, v8

    const v9, 0x3e23d70a    # 0.16f

    mul-float/2addr v8, v9

    add-float/2addr v8, v4

    mul-float/2addr v8, v5

    cmpg-float v4, v5, v1

    if-gtz v4, :cond_95

    move v1, v7

    :cond_95
    sub-float/2addr v8, v1

    add-float/2addr v6, v8

    .line 74
    add-float/2addr v0, v7

    .line 75
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/Shapes;->swipeOffset(Ldev/android/dynamicisland/island/view/Card;)F

    move-result p1

    add-float/2addr v3, p1

    .line 77
    :cond_9d
    add-float/2addr v2, v3

    add-float/2addr v0, v6

    invoke-virtual {p2, v3, v6, v2, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 78
    return-void
.end method

.method contentLeft(Ldev/android/dynamicisland/island/view/Card;)F
    .registers 6

    .line 87
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Shapes;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget-object v1, p1, Ldev/android/dynamicisland/island/view/Card;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    iget v1, v1, Ldev/android/dynamicisland/island/view/card/CardBody;->w:F

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/Metrics;->centredLeft(F)F

    move-result v0

    .line 88
    iget-boolean v1, p1, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    if-eqz v1, :cond_f

    goto :goto_2a

    :cond_f
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Shapes;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Springs;->stackDx:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v1

    iget v2, p1, Ldev/android/dynamicisland/island/view/Card;->order:I

    int-to-float v2, v2

    const v3, 0x3da3d70a    # 0.08f

    mul-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v3, v2

    mul-float/2addr v1, v3

    add-float/2addr v0, v1

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Card;->dx:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result p1

    add-float/2addr v0, p1

    :goto_2a
    return v0
.end method

.method expansion(Ldev/android/dynamicisland/island/view/Card;)F
    .registers 5

    .line 93
    iget-object v0, p1, Ldev/android/dynamicisland/island/view/Card;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    iget v0, v0, Ldev/android/dynamicisland/island/view/card/CardBody;->h:F

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Shapes;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v1, v1, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    const/high16 v2, 0x3f800000    # 1.0f

    add-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 94
    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Card;->h:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result p1

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Shapes;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v1, v1, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    sub-float/2addr p1, v1

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Shapes;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v1, v1, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    sub-float/2addr v0, v1

    div-float/2addr p1, v0

    invoke-static {p1}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result p1

    return p1
.end method

.method main(Landroid/graphics/RectF;)V
    .registers 8

    .line 38
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Shapes;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->width:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 39
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Shapes;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Springs;->height:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v2}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 40
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Shapes;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Springs;->width:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v2}, Ldev/android/dynamicisland/island/graphics/Spring;->velocity()F

    move-result v2

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Shapes;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v4, 0x44610000    # 900.0f

    invoke-virtual {v3, v4}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v3

    div-float/2addr v2, v3

    invoke-static {v2}, Ldev/android/dynamicisland/island/view/Shapes;->clampUnit(F)F

    move-result v2

    const v3, 0x3df5c28f    # 0.12f

    mul-float/2addr v2, v3

    .line 41
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Shapes;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v3, v3, Ldev/android/dynamicisland/island/view/Springs;->height:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v3}, Ldev/android/dynamicisland/island/graphics/Spring;->velocity()F

    move-result v3

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/Shapes;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v5, 0x43c80000    # 400.0f

    invoke-virtual {v4, v5}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v4

    div-float/2addr v3, v4

    invoke-static {v3}, Ldev/android/dynamicisland/island/view/Shapes;->clampUnit(F)F

    move-result v3

    const v4, 0x3d75c28f    # 0.06f

    mul-float/2addr v3, v4

    .line 42
    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v2, v4, v2

    mul-float/2addr v1, v2

    .line 43
    sub-float/2addr v4, v3

    mul-float/2addr v0, v4

    .line 44
    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 45
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Shapes;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v2, v2, Ldev/android/dynamicisland/island/view/Metrics;->cx:F

    const/high16 v3, 0x40000000    # 2.0f

    div-float v4, v0, v3

    sub-float/2addr v2, v4

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/Shapes;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/Springs;->offsetX:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v4}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v4

    add-float/2addr v2, v4

    .line 46
    iget-object v4, p0, Ldev/android/dynamicisland/island/view/Shapes;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v4, v4, Ldev/android/dynamicisland/island/view/Metrics;->cy:F

    div-float v3, v1, v3

    sub-float/2addr v4, v3

    .line 47
    add-float/2addr v0, v2

    add-float/2addr v1, v4

    invoke-virtual {p1, v2, v4, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 48
    return-void
.end method

.method topmostCard()Ldev/android/dynamicisland/island/view/Card;
    .registers 6

    .line 99
    nop

    .line 100
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Shapes;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/android/dynamicisland/island/view/Card;

    .line 101
    if-eqz v1, :cond_28

    iget-object v3, v2, Ldev/android/dynamicisland/island/view/Card;->cy:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v3}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v3

    iget-object v4, v1, Ldev/android/dynamicisland/island/view/Card;->cy:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v4}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v4

    cmpg-float v3, v3, v4

    if-gez v3, :cond_29

    .line 102
    :cond_28
    move-object v1, v2

    .line 104
    :cond_29
    goto :goto_a

    .line 105
    :cond_2a
    return-object v1
.end method
