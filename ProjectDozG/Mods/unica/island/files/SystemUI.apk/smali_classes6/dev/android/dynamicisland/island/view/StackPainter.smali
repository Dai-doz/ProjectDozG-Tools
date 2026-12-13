.class final Ldev/android/dynamicisland/island/view/StackPainter;
.super Ljava/lang/Object;
.source "StackPainter.java"


# static fields
.field private static final CARD_MATERIAL_FROM:F = 0.35f

.field private static final CONTENT_RISE_DP:F = 10.0f

.field private static final CONTENT_SCALE_FROM:F = 0.95f

.field private static final FOLD_FADE_TO:F = 0.38f

.field private static final GLASS_FROM:F = 0.1f

.field private static final LEAVING_CONTENT_ELAPSED_MS:J = 0x1fffffffffffffffL

.field private static final LEAVING_CONTENT_FADE_MS:F = 90.0f

.field private static final MORPH_OUTLINE:I = 0x70ffffff

.field private static final NECK_FADE_FROM_DP:F = 4.0f

.field private static final NECK_FADE_RANGE_DP:F = 6.0f

.field private static final OPEN_FADE_TO:F = 0.25f


# instance fields
.field private final clip:Landroid/graphics/Path;

.field private drawFailureLogged:Z

.field private final gooLower:Landroid/graphics/RectF;

.field private final gooPath:Landroid/graphics/Path;

.field private final gooUpper:Landroid/graphics/RectF;

.field private final inner:Landroid/graphics/RectF;

.field private final m:Ldev/android/dynamicisland/island/view/Metrics;

.field private final paints:Ldev/android/dynamicisland/island/view/Paints;

.field private rim:Landroid/graphics/Shader;

.field private rimAlpha:F

.field private rimBase:I

.field private rimHeight:F

.field private rimSettle:F

.field private rimTop:F

.field private final scene:Ldev/android/dynamicisland/island/view/Scene;

.field private final shapes:Ldev/android/dynamicisland/island/view/Shapes;

.field private final slot:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/view/Metrics;Ldev/android/dynamicisland/island/view/Paints;Ldev/android/dynamicisland/island/view/Scene;Ldev/android/dynamicisland/island/view/Shapes;)V
    .registers 7

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->clip:Landroid/graphics/Path;

    .line 48
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->inner:Landroid/graphics/RectF;

    .line 49
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->slot:Landroid/graphics/RectF;

    .line 50
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->gooUpper:Landroid/graphics/RectF;

    .line 51
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->gooLower:Landroid/graphics/RectF;

    .line 52
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->gooPath:Landroid/graphics/Path;

    .line 57
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->rimHeight:F

    .line 58
    const/high16 v1, 0x7fc00000    # Float.NaN

    iput v1, p0, Ldev/android/dynamicisland/island/view/StackPainter;->rimTop:F

    .line 59
    iput v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->rimAlpha:F

    .line 60
    iput v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->rimSettle:F

    .line 65
    iput-object p1, p0, Ldev/android/dynamicisland/island/view/StackPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    .line 66
    iput-object p2, p0, Ldev/android/dynamicisland/island/view/StackPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    .line 67
    iput-object p3, p0, Ldev/android/dynamicisland/island/view/StackPainter;->scene:Ldev/android/dynamicisland/island/view/Scene;

    .line 68
    iput-object p4, p0, Ldev/android/dynamicisland/island/view/StackPainter;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    .line 69
    return-void
.end method

.method static contentAlpha(Ldev/android/dynamicisland/island/view/Card;JF)F
    .registers 7

    .line 73
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    if-eqz v0, :cond_2b

    .line 74
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->legacyAnimation()Z

    move-result p3

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p3, :cond_19

    .line 75
    iget-wide v1, p0, Ldev/android/dynamicisland/island/view/Card;->leaveAt:J

    sub-long/2addr p1, v1

    long-to-float p0, p1

    const/high16 p1, 0x42b40000    # 90.0f

    div-float/2addr p0, p1

    invoke-static {p0}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result p0

    sub-float/2addr v0, p0

    return v0

    .line 79
    :cond_19
    invoke-static {p0}, Ldev/android/dynamicisland/island/view/StackPainter;->foldProgress(Ldev/android/dynamicisland/island/view/Card;)F

    move-result p0

    const p1, 0x3ec28f5c    # 0.38f

    div-float/2addr p0, p1

    invoke-static {p0}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result p0

    invoke-static {p0}, Ldev/android/dynamicisland/island/graphics/Easing;->easeInOut(F)F

    move-result p0

    sub-float/2addr v0, p0

    return v0

    .line 81
    :cond_2b
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->legacyAnimation()Z

    move-result v0

    if-nez v0, :cond_39

    .line 83
    const/high16 p0, 0x3e800000    # 0.25f

    div-float/2addr p3, p0

    invoke-static {p3}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result p0

    return p0

    .line 85
    :cond_39
    const v0, 0x3f59999a    # 0.85f

    sub-float/2addr p3, v0

    const v0, 0x3e19999a    # 0.15f

    div-float/2addr p3, v0

    invoke-static {p3}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result p3

    iget-wide v0, p0, Ldev/android/dynamicisland/island/view/Card;->contentStart:J

    sub-long/2addr p1, v0

    long-to-float p0, p1

    const/high16 p1, 0x43160000    # 150.0f

    div-float/2addr p0, p1

    invoke-static {p0}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result p0

    mul-float/2addr p3, p0

    return p3
.end method

.method private drawGooBetween(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/view/Card;Ldev/android/dynamicisland/island/view/Card;)V
    .registers 15

    .line 191
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/StackPainter;->gooUpper:Landroid/graphics/RectF;

    invoke-virtual {v0, p2, v1}, Ldev/android/dynamicisland/island/view/Shapes;->card(Ldev/android/dynamicisland/island/view/Card;Landroid/graphics/RectF;)V

    .line 192
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/StackPainter;->gooLower:Landroid/graphics/RectF;

    invoke-virtual {v0, p3, v1}, Ldev/android/dynamicisland/island/view/Shapes;->card(Ldev/android/dynamicisland/island/view/Card;Landroid/graphics/RectF;)V

    .line 193
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->gooUpper:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/StackPainter;->gooLower:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1d

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->gooUpper:Landroid/graphics/RectF;

    goto :goto_1f

    :cond_1d
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->gooLower:Landroid/graphics/RectF;

    .line 194
    :goto_1f
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/StackPainter;->gooUpper:Landroid/graphics/RectF;

    if-ne v0, v1, :cond_26

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/StackPainter;->gooLower:Landroid/graphics/RectF;

    goto :goto_28

    :cond_26
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/StackPainter;->gooUpper:Landroid/graphics/RectF;

    .line 195
    :goto_28
    iget v2, v1, Landroid/graphics/RectF;->top:F

    iget v3, v0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v2, v3

    .line 196
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/StackPainter;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    invoke-virtual {v3, p2}, Ldev/android/dynamicisland/island/view/Shapes;->expansion(Ldev/android/dynamicisland/island/view/Card;)F

    move-result p2

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/StackPainter;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    invoke-virtual {v3, p3}, Ldev/android/dynamicisland/island/view/Shapes;->expansion(Ldev/android/dynamicisland/island/view/Card;)F

    move-result p3

    invoke-static {p2, p3}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 197
    iget-object p3, p0, Ldev/android/dynamicisland/island/view/StackPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-virtual {p3, v3}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result p3

    div-float/2addr v2, p3

    invoke-static {v2}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result p3

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float p3, v2, p3

    const v3, 0x3f19999a    # 0.6f

    mul-float/2addr p3, v3

    sub-float/2addr v2, p2

    mul-float v9, p3, v2

    .line 198
    const p2, 0x3ca3d70a    # 0.02f

    cmpg-float p2, v9, p2

    if-gtz p2, :cond_5d

    .line 199
    return-void

    .line 201
    :cond_5d
    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result p2

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result p3

    invoke-static {p2, p3}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/high16 p3, 0x40000000    # 2.0f

    div-float/2addr p2, p3

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/StackPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-virtual {v2, v3}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v2

    invoke-static {p2, v2}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 202
    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result p2

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-static {p2, v2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    div-float/2addr p2, p3

    iget-object p3, p0, Ldev/android/dynamicisland/island/view/StackPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    invoke-virtual {p3, v3}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result p3

    invoke-static {p2, p3}, Ljava/lang/Math;->min(FF)F

    move-result v8

    .line 203
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/StackPainter;->gooPath:Landroid/graphics/Path;

    invoke-virtual {p2}, Landroid/graphics/Path;->reset()V

    .line 204
    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget p2, v0, Landroid/graphics/RectF;->bottom:F

    sub-float v4, p2, v5

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    iget p2, v1, Landroid/graphics/RectF;->top:F

    add-float v7, p2, v8

    iget-object v10, p0, Ldev/android/dynamicisland/island/view/StackPainter;->gooPath:Landroid/graphics/Path;

    invoke-static/range {v3 .. v10}, Ldev/android/dynamicisland/island/graphics/Metaball;->neck(FFFFFFFLandroid/graphics/Path;)F

    move-result p2

    invoke-virtual {p0, p2}, Ldev/android/dynamicisland/island/view/StackPainter;->neckAlpha(F)F

    move-result p2

    .line 205
    const/4 p3, 0x0

    cmpl-float p3, p2, p3

    if-lez p3, :cond_d3

    .line 206
    iget-object p3, p0, Ldev/android/dynamicisland/island/view/StackPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object p3, p3, Ldev/android/dynamicisland/island/view/Paints;->shape:Landroid/graphics/Paint;

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p3, p2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 207
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/StackPainter;->gooPath:Landroid/graphics/Path;

    iget-object p3, p0, Ldev/android/dynamicisland/island/view/StackPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object p3, p3, Ldev/android/dynamicisland/island/view/Paints;->shape:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 208
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/StackPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Paints;->shape:Landroid/graphics/Paint;

    const/16 p2, 0xff

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 210
    :cond_d3
    return-void
.end method

.method private static foldProgress(Ldev/android/dynamicisland/island/view/Card;)F
    .registers 4

    .line 90
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/view/Card;->launched:Z

    if-nez v0, :cond_6

    .line 91
    const/4 p0, 0x0

    return p0

    .line 93
    :cond_6
    iget v0, p0, Ldev/android/dynamicisland/island/view/Card;->leaveFromH:F

    iget v1, p0, Ldev/android/dynamicisland/island/view/Card;->targetH:F

    sub-float/2addr v0, v1

    .line 94
    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v2, v0, v1

    if-lez v2, :cond_20

    .line 95
    iget v1, p0, Ldev/android/dynamicisland/island/view/Card;->leaveFromH:F

    iget-object p0, p0, Ldev/android/dynamicisland/island/view/Card;->h:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {p0}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result p0

    sub-float/2addr v1, p0

    div-float/2addr v1, v0

    invoke-static {v1}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result p0

    return p0

    .line 97
    :cond_20
    iget v0, p0, Ldev/android/dynamicisland/island/view/Card;->leaveFromW:F

    iget v2, p0, Ldev/android/dynamicisland/island/view/Card;->targetW:F

    sub-float/2addr v0, v2

    .line 98
    cmpl-float v2, v0, v1

    if-lez v2, :cond_37

    iget v1, p0, Ldev/android/dynamicisland/island/view/Card;->leaveFromW:F

    iget-object p0, p0, Ldev/android/dynamicisland/island/view/Card;->w:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {p0}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result p0

    sub-float/2addr v1, p0

    div-float/2addr v1, v0

    invoke-static {v1}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result v1

    :cond_37
    return v1
.end method

.method private rimShader(Landroid/graphics/RectF;FFI)Landroid/graphics/Shader;
    .registers 14

    .line 259
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->rim:Landroid/graphics/Shader;

    if-eqz v0, :cond_42

    iget v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->rimHeight:F

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_42

    iget v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->rimTop:F

    iget v2, p1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_42

    iget v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->rimAlpha:F

    sub-float/2addr v0, p2

    .line 260
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3ca3d70a    # 0.02f

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_42

    iget v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->rimSettle:F

    sub-float/2addr v0, p3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_42

    iget v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->rimBase:I

    if-eq v0, p4, :cond_40

    goto :goto_42

    :cond_40
    const/4 v0, 0x0

    goto :goto_43

    :cond_42
    :goto_42
    const/4 v0, 0x1

    .line 261
    :goto_43
    if-eqz v0, :cond_7a

    .line 262
    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v0

    iput v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->rimHeight:F

    .line 263
    iget v0, p1, Landroid/graphics/RectF;->top:F

    iput v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->rimTop:F

    .line 264
    iput p2, p0, Ldev/android/dynamicisland/island/view/StackPainter;->rimAlpha:F

    .line 265
    iput p3, p0, Ldev/android/dynamicisland/island/view/StackPainter;->rimSettle:F

    .line 266
    iput p4, p0, Ldev/android/dynamicisland/island/view/StackPainter;->rimBase:I

    .line 267
    new-instance v1, Landroid/graphics/LinearGradient;

    iget v3, p1, Landroid/graphics/RectF;->top:F

    iget v5, p1, Landroid/graphics/RectF;->bottom:F

    .line 268
    const p1, 0x38ffffff

    invoke-static {p4, p1, p3}, Ldev/android/dynamicisland/island/view/StackPainter;->whiteMix(IIF)I

    move-result p1

    invoke-static {p1, p2}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v6

    .line 269
    const p1, 0xfffffff

    invoke-static {p4, p1, p3}, Ldev/android/dynamicisland/island/view/StackPainter;->whiteMix(IIF)I

    move-result p1

    invoke-static {p1, p2}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v7

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v1, p0, Ldev/android/dynamicisland/island/view/StackPainter;->rim:Landroid/graphics/Shader;

    .line 271
    :cond_7a
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/StackPainter;->rim:Landroid/graphics/Shader;

    return-object p1
.end method

.method private static whiteMix(IIF)I
    .registers 4

    .line 276
    ushr-int/lit8 p0, p0, 0x18

    int-to-float v0, p0

    ushr-int/lit8 p1, p1, 0x18

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p0, p2

    add-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 277
    shl-int/lit8 p0, p0, 0x18

    const p1, 0xffffff

    or-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method blurFraction(Ldev/android/dynamicisland/island/view/Card;F)F
    .registers 4

    .line 112
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->legacyAnimation()Z

    move-result p2

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p2, :cond_9

    .line 113
    return v0

    .line 115
    :cond_9
    iget-boolean p2, p1, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    if-eqz p2, :cond_1b

    .line 116
    invoke-static {p1}, Ldev/android/dynamicisland/island/view/StackPainter;->foldProgress(Ldev/android/dynamicisland/island/view/Card;)F

    move-result p1

    invoke-static {p1}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result p1

    invoke-static {p1}, Ldev/android/dynamicisland/island/graphics/Easing;->easeInOut(F)F

    move-result p1

    sub-float/2addr v0, p1

    return v0

    .line 118
    :cond_1b
    return v0
.end method

.method drawBackground(Ldev/android/dynamicisland/island/view/card/CardBody;Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V
    .registers 5

    .line 282
    :try_start_0
    invoke-virtual {p1, p2, p3, p4}, Ldev/android/dynamicisland/island/view/card/CardBody;->drawBackground(Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 285
    goto :goto_a

    .line 283
    :catchall_4
    move-exception p1

    .line 284
    const-string p2, "IslandView.drawBackground"

    invoke-static {p2, p1}, Ldev/android/dynamicisland/xposed/XLog;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 286
    :goto_a
    return-void
.end method

.method drawBody(Ldev/android/dynamicisland/island/view/card/CardBody;Landroid/graphics/Canvas;FFFJ)V
    .registers 9

    .line 291
    :try_start_0
    invoke-virtual/range {p1 .. p7}, Ldev/android/dynamicisland/island/view/card/CardBody;->draw(Landroid/graphics/Canvas;FFFJ)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 297
    goto :goto_29

    .line 292
    :catchall_4
    move-exception v0

    move-object p2, v0

    .line 293
    iget-boolean p3, p0, Ldev/android/dynamicisland/island/view/StackPainter;->drawFailureLogged:Z

    if-nez p3, :cond_29

    .line 294
    const/4 p3, 0x1

    iput-boolean p3, p0, Ldev/android/dynamicisland/island/view/StackPainter;->drawFailureLogged:Z

    .line 295
    iget-object p1, p1, Ldev/android/dynamicisland/island/view/card/CardBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "card draw failed for "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 298
    :cond_29
    :goto_29
    return-void
.end method

.method drawCard(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/view/Card;Landroid/graphics/RectF;JF)V
    .registers 23

    .line 214
    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v1, p2

    move-object/from16 v3, p3

    move-wide/from16 v4, p4

    move/from16 v6, p6

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v7

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v7, v8

    iget-object v9, v0, Ldev/android/dynamicisland/island/view/StackPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v9, v9, Ldev/android/dynamicisland/island/view/Metrics;->cardRadius:F

    invoke-static {v7, v9}, Ljava/lang/Math;->min(FF)F

    move-result v7

    .line 215
    const v9, 0x3f51eb85    # 0.82f

    sub-float v9, v6, v9

    const v10, 0x3e3851ec    # 0.18f

    div-float/2addr v9, v10

    invoke-static {v9}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result v9

    .line 219
    invoke-virtual {v0, v1, v6}, Ldev/android/dynamicisland/island/view/StackPainter;->visualOpening(Ldev/android/dynamicisland/island/view/Card;F)F

    move-result v6

    .line 220
    iget-object v10, v0, Ldev/android/dynamicisland/island/view/StackPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v10, v10, Ldev/android/dynamicisland/island/view/Paints;->card:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v6}, Ldev/android/dynamicisland/island/view/StackPainter;->blurFraction(Ldev/android/dynamicisland/island/view/Card;F)F

    move-result v11

    invoke-virtual {v0, v6, v11}, Ldev/android/dynamicisland/island/view/StackPainter;->fillColor(FF)I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 221
    iget-object v10, v0, Ldev/android/dynamicisland/island/view/StackPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v10, v10, Ldev/android/dynamicisland/island/view/Paints;->card:Landroid/graphics/Paint;

    invoke-virtual {v2, v3, v7, v7, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 222
    iget-object v10, v0, Ldev/android/dynamicisland/island/view/StackPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v10, v10, Ldev/android/dynamicisland/island/view/Paints;->cardStroke:Landroid/graphics/Paint;

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->legacyAnimation()Z

    move-result v11

    const v12, 0x70ffffff

    const/high16 v13, 0x3f800000    # 1.0f

    if-eqz v11, :cond_56

    .line 223
    invoke-direct {v0, v3, v9, v13, v12}, Ldev/android/dynamicisland/island/view/StackPainter;->rimShader(Landroid/graphics/RectF;FFI)Landroid/graphics/Shader;

    move-result-object v9

    goto :goto_61

    .line 224
    :cond_56
    iget-boolean v11, v1, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    if-eqz v11, :cond_5d

    const v12, 0x47ffffff

    :cond_5d
    invoke-direct {v0, v3, v13, v9, v12}, Ldev/android/dynamicisland/island/view/StackPainter;->rimShader(Landroid/graphics/RectF;FFI)Landroid/graphics/Shader;

    move-result-object v9

    .line 222
    :goto_61
    invoke-virtual {v10, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 225
    iget-object v9, v0, Ldev/android/dynamicisland/island/view/StackPainter;->inner:Landroid/graphics/RectF;

    invoke-virtual {v9, v3}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 226
    iget-object v9, v0, Ldev/android/dynamicisland/island/view/StackPainter;->inner:Landroid/graphics/RectF;

    iget-object v10, v0, Ldev/android/dynamicisland/island/view/StackPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v10, v10, Ldev/android/dynamicisland/island/view/Metrics;->outlineW:F

    div-float/2addr v10, v8

    iget-object v11, v0, Ldev/android/dynamicisland/island/view/StackPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v11, v11, Ldev/android/dynamicisland/island/view/Metrics;->outlineW:F

    div-float/2addr v11, v8

    invoke-virtual {v9, v10, v11}, Landroid/graphics/RectF;->inset(FF)V

    .line 227
    iget-object v9, v0, Ldev/android/dynamicisland/island/view/StackPainter;->inner:Landroid/graphics/RectF;

    iget-object v10, v0, Ldev/android/dynamicisland/island/view/StackPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v10, v10, Ldev/android/dynamicisland/island/view/Paints;->cardStroke:Landroid/graphics/Paint;

    invoke-virtual {v2, v9, v7, v7, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 228
    invoke-static {v1, v4, v5, v6}, Ldev/android/dynamicisland/island/view/StackPainter;->contentAlpha(Ldev/android/dynamicisland/island/view/Card;JF)F

    move-result v6

    .line 229
    const v9, 0x3b449ba6    # 0.003f

    cmpg-float v9, v6, v9

    if-lez v9, :cond_13c

    iget-object v9, v1, Ldev/android/dynamicisland/island/view/Card;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    instance-of v9, v9, Ldev/android/dynamicisland/island/view/card/RemoteBody;

    if-eqz v9, :cond_94

    goto/16 :goto_13c

    .line 232
    :cond_94
    invoke-virtual {v2}, Landroid/graphics/Canvas;->save()I

    move-result v9

    .line 233
    iget-object v10, v0, Ldev/android/dynamicisland/island/view/StackPainter;->clip:Landroid/graphics/Path;

    invoke-virtual {v10}, Landroid/graphics/Path;->reset()V

    .line 234
    iget-object v10, v0, Ldev/android/dynamicisland/island/view/StackPainter;->clip:Landroid/graphics/Path;

    sget-object v11, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v10, v3, v7, v7, v11}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 235
    iget-object v7, v0, Ldev/android/dynamicisland/island/view/StackPainter;->clip:Landroid/graphics/Path;

    invoke-virtual {v2, v7}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 236
    iget-object v7, v1, Ldev/android/dynamicisland/island/view/Card;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    invoke-virtual {v0, v7, v2, v3, v6}, Ldev/android/dynamicisland/island/view/StackPainter;->drawBackground(Ldev/android/dynamicisland/island/view/card/CardBody;Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V

    .line 237
    iget-boolean v7, v1, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    if-nez v7, :cond_df

    cmpg-float v7, v6, v13

    if-gez v7, :cond_df

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->legacyAnimation()Z

    move-result v7

    if-eqz v7, :cond_df

    .line 239
    invoke-static {v6}, Ldev/android/dynamicisland/island/graphics/Easing;->easeOutBack(F)F

    move-result v7

    .line 240
    const v10, 0x3d4cccd0    # 0.050000012f

    mul-float/2addr v10, v7

    const v11, 0x3f733333    # 0.95f

    add-float/2addr v10, v11

    .line 241
    sub-float/2addr v13, v7

    iget-object v7, v0, Ldev/android/dynamicisland/island/view/StackPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v11, 0x41200000    # 10.0f

    invoke-virtual {v7, v11}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v7

    mul-float/2addr v13, v7

    const/4 v7, 0x0

    invoke-virtual {v2, v7, v13}, Landroid/graphics/Canvas;->translate(FF)V

    .line 242
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    iget v11, v3, Landroid/graphics/RectF;->top:F

    invoke-virtual {v2, v10, v10, v7, v11}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 246
    :cond_df
    iget-boolean v7, v1, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    if-eqz v7, :cond_e9

    const-wide v4, 0x1fffffffffffffffL

    goto :goto_ec

    :cond_e9
    iget-wide v10, v1, Ldev/android/dynamicisland/island/view/Card;->contentStart:J

    sub-long/2addr v4, v10

    .line 247
    :goto_ec
    iget-boolean v7, v1, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    if-eqz v7, :cond_110

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->legacyAnimation()Z

    move-result v7

    if-nez v7, :cond_110

    .line 249
    iget-object v7, v1, Ldev/android/dynamicisland/island/view/Card;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    iget v10, v3, Landroid/graphics/RectF;->left:F

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v11

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Card;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    iget v1, v1, Ldev/android/dynamicisland/island/view/card/CardBody;->w:F

    sub-float/2addr v11, v1

    div-float/2addr v11, v8

    add-float/2addr v10, v11

    move-object v1, v7

    move-wide v14, v4

    move v5, v6

    move-wide v6, v14

    iget v4, v3, Landroid/graphics/RectF;->top:F

    move v3, v10

    invoke-virtual/range {v0 .. v7}, Ldev/android/dynamicisland/island/view/StackPainter;->drawBody(Ldev/android/dynamicisland/island/view/card/CardBody;Landroid/graphics/Canvas;FFFJ)V

    goto :goto_138

    .line 247
    :cond_110
    move-wide v14, v4

    move v5, v6

    move-wide v6, v14

    .line 251
    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v4, v1, Ldev/android/dynamicisland/island/view/Card;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    iget v4, v4, Ldev/android/dynamicisland/island/view/card/CardBody;->w:F

    div-float/2addr v0, v4

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v4

    iget-object v8, v1, Ldev/android/dynamicisland/island/view/Card;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    iget v8, v8, Ldev/android/dynamicisland/island/view/card/CardBody;->h:F

    div-float/2addr v4, v8

    iget v8, v3, Landroid/graphics/RectF;->left:F

    iget v10, v3, Landroid/graphics/RectF;->top:F

    invoke-virtual {v2, v0, v4, v8, v10}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 252
    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Card;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    iget v0, v3, Landroid/graphics/RectF;->left:F

    iget v4, v3, Landroid/graphics/RectF;->top:F

    move v3, v0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v7}, Ldev/android/dynamicisland/island/view/StackPainter;->drawBody(Ldev/android/dynamicisland/island/view/card/CardBody;Landroid/graphics/Canvas;FFFJ)V

    .line 254
    :goto_138
    invoke-virtual {v2, v9}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 255
    return-void

    .line 230
    :cond_13c
    :goto_13c
    return-void
.end method

.method drawGoo(Landroid/graphics/Canvas;)V
    .registers 6

    .line 178
    nop

    .line 179
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/android/dynamicisland/island/view/Card;

    .line 180
    iget-boolean v3, v2, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    if-nez v3, :cond_1b

    .line 181
    goto :goto_a

    .line 183
    :cond_1b
    if-eqz v1, :cond_20

    .line 184
    invoke-direct {p0, p1, v1, v2}, Ldev/android/dynamicisland/island/view/StackPainter;->drawGooBetween(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/view/Card;Ldev/android/dynamicisland/island/view/Card;)V

    .line 186
    :cond_20
    nop

    .line 187
    move-object v1, v2

    goto :goto_a

    .line 188
    :cond_23
    return-void
.end method

.method fillColor(FF)I
    .registers 7

    .line 131
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->blur:Ldev/android/dynamicisland/island/view/BlurSink;

    if-eqz v0, :cond_12

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->blur:Ldev/android/dynamicisland/island/view/BlurSink;

    invoke-interface {v0}, Ldev/android/dynamicisland/island/view/BlurSink;->available()Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    .line 132
    :goto_13
    const v1, 0x3eb33333    # 0.35f

    sub-float v1, p1, v1

    const v2, 0x3f266666    # 0.65f

    div-float/2addr v1, v2

    invoke-static {v1}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result v1

    invoke-static {v1}, Ldev/android/dynamicisland/island/graphics/Easing;->easeInOut(F)F

    move-result v1

    .line 133
    if-eqz v0, :cond_2a

    const v2, -0xf1f1f0

    goto :goto_2d

    :cond_2a
    const v2, -0xebebea

    :goto_2d
    const/high16 v3, -0x1000000

    invoke-static {v3, v2, v1}, Ldev/android/dynamicisland/island/graphics/Colors;->blend(IIF)I

    move-result v1

    .line 136
    const v2, 0x3dcccccd    # 0.1f

    sub-float/2addr p1, v2

    const v2, 0x3f666666    # 0.9f

    div-float/2addr p1, v2

    invoke-static {p1}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result p1

    invoke-static {p1}, Ldev/android/dynamicisland/island/graphics/Easing;->easeInOut(F)F

    move-result p1

    .line 138
    if-eqz v0, :cond_48

    const v2, 0x3eeb851f    # 0.46f

    :cond_48
    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v0, :cond_4d

    goto :goto_4e

    :cond_4d
    move p2, v3

    :goto_4e
    mul-float/2addr p1, p2

    invoke-static {v3, v2, p1}, Ldev/android/dynamicisland/island/graphics/Easing;->lerp(FFF)F

    move-result p1

    invoke-static {v1, p1}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result p1

    return p1
.end method

.method neckAlpha(F)F
    .registers 4

    .line 103
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v1, 0x40800000    # 4.0f

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v0

    sub-float/2addr p1, v0

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v0

    div-float/2addr p1, v0

    invoke-static {p1}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result p1

    return p1
.end method

.method paintInBlurSlot(Ljava/lang/Object;Landroid/graphics/Canvas;FF)V
    .registers 13

    .line 143
    instance-of v0, p1, Ldev/android/dynamicisland/island/view/Card;

    if-nez v0, :cond_5

    .line 144
    return-void

    .line 146
    :cond_5
    move-object v3, p1

    check-cast v3, Ldev/android/dynamicisland/island/view/Card;

    .line 147
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/StackPainter;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->slot:Landroid/graphics/RectF;

    invoke-virtual {p1, v3, v0}, Ldev/android/dynamicisland/island/view/Shapes;->card(Ldev/android/dynamicisland/island/view/Card;Landroid/graphics/RectF;)V

    .line 148
    invoke-virtual {p2}, Landroid/graphics/Canvas;->save()I

    move-result p1

    .line 149
    neg-float p3, p3

    neg-float p4, p4

    invoke-virtual {p2, p3, p4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 150
    iget-object v4, p0, Ldev/android/dynamicisland/island/view/StackPainter;->slot:Landroid/graphics/RectF;

    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v5

    iget-object p3, p0, Ldev/android/dynamicisland/island/view/StackPainter;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    invoke-virtual {p3, v3}, Ldev/android/dynamicisland/island/view/Shapes;->expansion(Ldev/android/dynamicisland/island/view/Card;)F

    move-result v7

    move-object v1, p0

    move-object v2, p2

    invoke-virtual/range {v1 .. v7}, Ldev/android/dynamicisland/island/view/StackPainter;->drawCard(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/view/Card;Landroid/graphics/RectF;JF)V

    .line 151
    invoke-virtual {v2, p1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 152
    return-void
.end method

.method placeBlurs()V
    .registers 9

    .line 156
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/StackPainter;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->blur:Ldev/android/dynamicisland/island/view/BlurSink;

    .line 157
    if-nez v0, :cond_7

    .line 158
    return-void

    .line 160
    :cond_7
    invoke-interface {v0}, Ldev/android/dynamicisland/island/view/BlurSink;->beginFrame()V

    .line 161
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/StackPainter;->scene:Ldev/android/dynamicisland/island/view/Scene;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/view/Scene;->visibleAlpha()F

    move-result v1

    .line 162
    const v2, 0x3b449ba6    # 0.003f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_75

    .line 164
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->legacyAnimation()Z

    move-result v2

    .line 165
    const/4 v3, 0x0

    :goto_1c
    iget-object v4, p0, Ldev/android/dynamicisland/island/view/StackPainter;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_75

    .line 166
    iget-object v4, p0, Ldev/android/dynamicisland/island/view/StackPainter;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    if-eqz v2, :cond_2e

    move v5, v3

    goto :goto_39

    :cond_2e
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/StackPainter;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    sub-int/2addr v5, v3

    :goto_39
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/android/dynamicisland/island/view/Card;

    .line 167
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/StackPainter;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    iget-object v6, p0, Ldev/android/dynamicisland/island/view/StackPainter;->slot:Landroid/graphics/RectF;

    invoke-virtual {v5, v4, v6}, Ldev/android/dynamicisland/island/view/Shapes;->card(Ldev/android/dynamicisland/island/view/Card;Landroid/graphics/RectF;)V

    .line 168
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/StackPainter;->slot:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    cmpl-float v5, v5, v6

    if-ltz v5, :cond_72

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/StackPainter;->slot:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    cmpl-float v5, v5, v6

    if-ltz v5, :cond_72

    .line 169
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/StackPainter;->slot:Landroid/graphics/RectF;

    iget-object v6, p0, Ldev/android/dynamicisland/island/view/StackPainter;->slot:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    iget-object v7, p0, Ldev/android/dynamicisland/island/view/StackPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v7, v7, Ldev/android/dynamicisland/island/view/Metrics;->cardRadius:F

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-interface {v0, v4, v5, v6, v1}, Ldev/android/dynamicisland/island/view/BlurSink;->place(Ljava/lang/Object;Landroid/graphics/RectF;FF)V

    .line 165
    :cond_72
    add-int/lit8 v3, v3, 0x1

    goto :goto_1c

    .line 173
    :cond_75
    invoke-interface {v0}, Ldev/android/dynamicisland/island/view/BlurSink;->endFrame()V

    .line 174
    return-void
.end method

.method visualOpening(Ldev/android/dynamicisland/island/view/Card;F)F
    .registers 4

    .line 123
    iget-boolean v0, p1, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    if-eqz v0, :cond_1a

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->legacyAnimation()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 124
    invoke-static {p1}, Ldev/android/dynamicisland/island/view/StackPainter;->foldProgress(Ldev/android/dynamicisland/island/view/Card;)F

    move-result p1

    invoke-static {p1}, Ldev/android/dynamicisland/island/graphics/Easing;->easeInOut(F)F

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p1

    invoke-static {p2, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    return p1

    .line 126
    :cond_1a
    return p2
.end method
