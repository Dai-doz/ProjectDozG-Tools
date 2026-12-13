.class final Ldev/android/dynamicisland/island/view/CardBridge;
.super Ljava/lang/Object;
.source "CardBridge.java"


# static fields
.field private static final BREAK_DP:F = 6.5f

.field private static final BREAK_KICK_DP:F = 34.0f

.field private static final CARD_SPREAD:F = 1.5f

.field private static final MERGE_DP:F = 2.0f

.field private static final MERGE_KICK_DP:F = 26.0f

.field private static final MIN_CARD_HALF_DP:F = 14.0f

.field private static final ROUND_END:F = 0.55f

.field private static final TUCK:F = 0.75f


# instance fields
.field private final bounds:Landroid/graphics/RectF;

.field private cardColor:I

.field private final cardRect:Landroid/graphics/RectF;

.field private final m:Ldev/android/dynamicisland/island/view/Metrics;

.field private final paints:Ldev/android/dynamicisland/island/view/Paints;

.field private final scene:Ldev/android/dynamicisland/island/view/Scene;

.field private final shapes:Ldev/android/dynamicisland/island/view/Shapes;

.field private final stack:Ldev/android/dynamicisland/island/view/StackPainter;

.field private final view:Ldev/android/dynamicisland/island/view/IslandView;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/view/Metrics;Ldev/android/dynamicisland/island/view/Paints;Ldev/android/dynamicisland/island/view/Scene;Ldev/android/dynamicisland/island/view/Shapes;Ldev/android/dynamicisland/island/view/StackPainter;)V
    .registers 8

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/CardBridge;->cardRect:Landroid/graphics/RectF;

    .line 35
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/CardBridge;->bounds:Landroid/graphics/RectF;

    .line 40
    iput-object p1, p0, Ldev/android/dynamicisland/island/view/CardBridge;->view:Ldev/android/dynamicisland/island/view/IslandView;

    .line 41
    iput-object p2, p0, Ldev/android/dynamicisland/island/view/CardBridge;->m:Ldev/android/dynamicisland/island/view/Metrics;

    .line 42
    iput-object p3, p0, Ldev/android/dynamicisland/island/view/CardBridge;->paints:Ldev/android/dynamicisland/island/view/Paints;

    .line 43
    iput-object p4, p0, Ldev/android/dynamicisland/island/view/CardBridge;->scene:Ldev/android/dynamicisland/island/view/Scene;

    .line 44
    iput-object p5, p0, Ldev/android/dynamicisland/island/view/CardBridge;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    .line 45
    iput-object p6, p0, Ldev/android/dynamicisland/island/view/CardBridge;->stack:Ldev/android/dynamicisland/island/view/StackPainter;

    .line 46
    return-void
.end method

.method private wobble(F)V
    .registers 4

    .line 84
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/CardBridge;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->height:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/CardBridge;->m:Ldev/android/dynamicisland/island/view/Metrics;

    invoke-virtual {v1, p1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result p1

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/graphics/Spring;->impulse(F)V

    .line 85
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/CardBridge;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 86
    return-void
.end method


# virtual methods
.method draw(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/graphics/LiquidBridge;)V
    .registers 12

    .line 90
    iget-boolean v0, p2, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->hasBridge:Z

    if-eqz v0, :cond_39

    .line 91
    iget-object v0, p2, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->bridge:Landroid/graphics/Path;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/CardBridge;->bounds:Landroid/graphics/RectF;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 92
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/CardBridge;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Paints;->shape:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/LinearGradient;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CardBridge;->bounds:Landroid/graphics/RectF;

    iget v3, v2, Landroid/graphics/RectF;->top:F

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CardBridge;->bounds:Landroid/graphics/RectF;

    iget v5, v2, Landroid/graphics/RectF;->bottom:F

    iget v7, p0, Ldev/android/dynamicisland/island/view/CardBridge;->cardColor:I

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/high16 v6, -0x1000000

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 93
    iget-object v0, p2, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->bridge:Landroid/graphics/Path;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/CardBridge;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Paints;->shape:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 94
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/CardBridge;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Paints;->shape:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 96
    :cond_39
    iget-boolean v0, p2, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->hasTopStub:Z

    const/high16 v1, -0x1000000

    if-eqz v0, :cond_4f

    .line 97
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/CardBridge;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Paints;->shape:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 98
    iget-object v0, p2, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->topStub:Landroid/graphics/Path;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CardBridge;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Paints;->shape:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 100
    :cond_4f
    iget-boolean v0, p2, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->hasBottomStub:Z

    if-eqz v0, :cond_6c

    .line 101
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/CardBridge;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Paints;->shape:Landroid/graphics/Paint;

    iget v2, p0, Ldev/android/dynamicisland/island/view/CardBridge;->cardColor:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 102
    iget-object p2, p2, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->bottomStub:Landroid/graphics/Path;

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/CardBridge;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Paints;->shape:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 103
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/CardBridge;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Paints;->shape:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 105
    :cond_6c
    return-void
.end method

.method update(JLandroid/graphics/RectF;F)Ldev/android/dynamicisland/island/graphics/LiquidBridge;
    .registers 19

    .line 54
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/CardBridge;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/Shapes;->topmostCard()Ldev/android/dynamicisland/island/view/Card;

    move-result-object v0

    .line 55
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/CardBridge;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_22

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/android/dynamicisland/island/view/Card;

    .line 56
    if-eq v2, v0, :cond_21

    .line 57
    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Card;->bridge:Ldev/android/dynamicisland/island/graphics/LiquidBridge;

    invoke-virtual {v2}, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->reset()V

    .line 59
    :cond_21
    goto :goto_e

    .line 60
    :cond_22
    if-eqz v0, :cond_e8

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_30

    goto/16 :goto_e8

    .line 63
    :cond_30
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/CardBridge;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CardBridge;->cardRect:Landroid/graphics/RectF;

    invoke-virtual {v1, v0, v2}, Ldev/android/dynamicisland/island/view/Shapes;->card(Ldev/android/dynamicisland/island/view/Card;Landroid/graphics/RectF;)V

    .line 64
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    sub-float v1, v1, p4

    const/4 v3, 0x0

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 65
    const v4, 0x3f0ccccd    # 0.55f

    mul-float v4, v4, p4

    add-float v10, v1, v4

    .line 66
    sub-float v1, v10, v1

    .line 67
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    mul-float v5, p4, p4

    mul-float/2addr v1, v1

    sub-float/2addr v5, v1

    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F

    move-result v1

    float-to-double v5, v1

    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    double-to-float v1, v5

    add-float/2addr v4, v1

    const/high16 v1, 0x3f400000    # 0.75f

    sub-float v9, v4, v1

    .line 68
    iget-object v4, p0, Ldev/android/dynamicisland/island/view/CardBridge;->cardRect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    div-float/2addr v4, v2

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/CardBridge;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v5, v5, Ldev/android/dynamicisland/island/view/Metrics;->cardRadius:F

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 69
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/CardBridge;->cardRect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    div-float/2addr v5, v2

    sub-float/2addr v5, v4

    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/high16 v4, 0x3fc00000    # 1.5f

    mul-float/2addr v4, v10

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/CardBridge;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {v5, v6}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v13

    .line 70
    iget-object v5, v0, Ldev/android/dynamicisland/island/view/Card;->bridge:Ldev/android/dynamicisland/island/graphics/LiquidBridge;

    .line 71
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/CardBridge;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v4, 0x40d00000    # 6.5f

    invoke-virtual {v3, v4}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v3

    iput v3, v5, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->breakDistance:F

    .line 72
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/CardBridge;->m:Ldev/android/dynamicisland/island/view/Metrics;

    invoke-virtual {v3, v2}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v2

    iput v2, v5, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->mergeDistance:F

    .line 73
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->centerX()F

    move-result v8

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CardBridge;->cardRect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v11

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CardBridge;->cardRect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    add-float v12, v2, v1

    move-wide v6, p1

    invoke-virtual/range {v5 .. v13}, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->update(JFFFFFF)I

    move-result v1

    .line 74
    const/4 v2, 0x1

    if-ne v1, v2, :cond_c5

    .line 75
    const/high16 v1, 0x42080000    # 34.0f

    invoke-direct {p0, v1}, Ldev/android/dynamicisland/island/view/CardBridge;->wobble(F)V

    goto :goto_cd

    .line 76
    :cond_c5
    const/4 v2, 0x2

    if-ne v1, v2, :cond_cd

    .line 77
    const/high16 v1, 0x41d00000    # 26.0f

    invoke-direct {p0, v1}, Ldev/android/dynamicisland/island/view/CardBridge;->wobble(F)V

    .line 79
    :cond_cd
    :goto_cd
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/CardBridge;->stack:Ldev/android/dynamicisland/island/view/StackPainter;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CardBridge;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    invoke-virtual {v2, v0}, Ldev/android/dynamicisland/island/view/Shapes;->expansion(Ldev/android/dynamicisland/island/view/Card;)F

    move-result v2

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/CardBridge;->stack:Ldev/android/dynamicisland/island/view/StackPainter;

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/CardBridge;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    invoke-virtual {v4, v0}, Ldev/android/dynamicisland/island/view/Shapes;->expansion(Ldev/android/dynamicisland/island/view/Card;)F

    move-result v4

    invoke-virtual {v3, v0, v4}, Ldev/android/dynamicisland/island/view/StackPainter;->blurFraction(Ldev/android/dynamicisland/island/view/Card;F)F

    move-result v0

    invoke-virtual {v1, v2, v0}, Ldev/android/dynamicisland/island/view/StackPainter;->fillColor(FF)I

    move-result v0

    iput v0, p0, Ldev/android/dynamicisland/island/view/CardBridge;->cardColor:I

    .line 80
    return-object v5

    .line 61
    :cond_e8
    :goto_e8
    const/4 v0, 0x0

    return-object v0
.end method
