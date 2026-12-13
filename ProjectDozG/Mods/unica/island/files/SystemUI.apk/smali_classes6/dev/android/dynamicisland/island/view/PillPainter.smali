.class final Ldev/android/dynamicisland/island/view/PillPainter;
.super Ljava/lang/Object;
.source "PillPainter.java"


# static fields
.field private static final BUBBLE_CONTENT_FROM:F = 0.55f

.field private static final BUBBLE_CONTENT_RANGE:F = 0.4f

.field private static final LAYER_SLIDE_DP:F = 18.0f

.field private static final MAX_NECK_SPREAD:F = 0.55f


# instance fields
.field private final bridge:Ldev/android/dynamicisland/island/view/CardBridge;

.field private final bubble:Landroid/graphics/RectF;

.field private final clip:Landroid/graphics/Path;

.field private final m:Ldev/android/dynamicisland/island/view/Metrics;

.field private final neck:Landroid/graphics/Path;

.field private final outlineRect:Landroid/graphics/RectF;

.field private final paints:Ldev/android/dynamicisland/island/view/Paints;

.field private final scene:Ldev/android/dynamicisland/island/view/Scene;

.field private final shapes:Ldev/android/dynamicisland/island/view/Shapes;

.field private final sp:Ldev/android/dynamicisland/island/view/Springs;

.field private final stack:Ldev/android/dynamicisland/island/view/StackPainter;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/view/Metrics;Ldev/android/dynamicisland/island/view/Paints;Ldev/android/dynamicisland/island/view/Scene;Ldev/android/dynamicisland/island/view/Shapes;Ldev/android/dynamicisland/island/view/StackPainter;Ldev/android/dynamicisland/island/view/CardBridge;)V
    .registers 8

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/PillPainter;->clip:Landroid/graphics/Path;

    .line 35
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/PillPainter;->neck:Landroid/graphics/Path;

    .line 36
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/PillPainter;->bubble:Landroid/graphics/RectF;

    .line 37
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/PillPainter;->outlineRect:Landroid/graphics/RectF;

    .line 40
    iput-object p1, p0, Ldev/android/dynamicisland/island/view/PillPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    .line 41
    iput-object p2, p0, Ldev/android/dynamicisland/island/view/PillPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    .line 42
    iput-object p3, p0, Ldev/android/dynamicisland/island/view/PillPainter;->scene:Ldev/android/dynamicisland/island/view/Scene;

    .line 43
    iget-object p1, p3, Ldev/android/dynamicisland/island/view/Scene;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iput-object p1, p0, Ldev/android/dynamicisland/island/view/PillPainter;->sp:Ldev/android/dynamicisland/island/view/Springs;

    .line 44
    iput-object p4, p0, Ldev/android/dynamicisland/island/view/PillPainter;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    .line 45
    iput-object p5, p0, Ldev/android/dynamicisland/island/view/PillPainter;->stack:Ldev/android/dynamicisland/island/view/StackPainter;

    .line 46
    iput-object p6, p0, Ldev/android/dynamicisland/island/view/PillPainter;->bridge:Ldev/android/dynamicisland/island/view/CardBridge;

    .line 47
    return-void
.end method

.method private bodyColor(Ldev/android/dynamicisland/island/view/Layer;)I
    .registers 5

    .line 162
    const/high16 v0, -0x1000000

    if-eqz p1, :cond_1f

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/PillPainter;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v2, Ldev/android/dynamicisland/island/view/Mode;->COMPACT:Ldev/android/dynamicisland/island/view/Mode;

    if-eq v1, v2, :cond_d

    goto :goto_1f

    .line 165
    :cond_d
    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Layer;->content:Ldev/android/dynamicisland/island/view/Content;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Content;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 166
    invoke-virtual {p1}, Ldev/android/dynamicisland/island/model/IslandItem;->hasTeams()Z

    move-result v1

    if-eqz v1, :cond_1e

    iget v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->pillColor:I

    if-nez v1, :cond_1c

    goto :goto_1e

    :cond_1c
    iget v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->pillColor:I

    :cond_1e
    :goto_1e
    return v0

    .line 163
    :cond_1f
    :goto_1f
    return v0
.end method

.method private drawBubbleLayer(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/view/Layer;JF)V
    .registers 8

    .line 184
    if-nez p2, :cond_3

    .line 185
    return-void

    .line 187
    :cond_3
    invoke-virtual {p2, p3, p4}, Ldev/android/dynamicisland/island/view/Layer;->alpha(J)F

    move-result v0

    mul-float/2addr v0, p5

    .line 188
    const p5, 0x3b449ba6    # 0.003f

    cmpl-float p5, v0, p5

    if-lez p5, :cond_1e

    .line 189
    iget-object p5, p2, Ldev/android/dynamicisland/island/view/Layer;->content:Ldev/android/dynamicisland/island/view/Content;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/PillPainter;->bubble:Landroid/graphics/RectF;

    invoke-virtual {p2, p3, p4}, Ldev/android/dynamicisland/island/view/Layer;->elapsedIn(J)J

    move-result-wide p2

    move-object p0, p5

    move-wide p4, p2

    move p3, v0

    move-object p2, v1

    invoke-virtual/range {p0 .. p5}, Ldev/android/dynamicisland/island/view/Content;->draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;FJ)V

    .line 191
    :cond_1e
    return-void
.end method

.method private drawLayer(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/view/Layer;Landroid/graphics/RectF;J)V
    .registers 12

    .line 171
    invoke-virtual {p2, p4, p5}, Ldev/android/dynamicisland/island/view/Layer;->alpha(J)F

    move-result v0

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/PillPainter;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Springs;->pillBlob:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v1

    invoke-static {v1}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result v1

    mul-float/2addr v0, v1

    .line 172
    const v1, 0x3b449ba6    # 0.003f

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_19

    .line 173
    return-void

    .line 175
    :cond_19
    invoke-virtual {p2, p4, p5}, Ldev/android/dynamicisland/island/view/Layer;->scale(J)F

    move-result v1

    .line 176
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    .line 177
    invoke-virtual {p2, p4, p5}, Ldev/android/dynamicisland/island/view/Layer;->offset(J)F

    move-result v3

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/PillPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v5, 0x41900000    # 18.0f

    invoke-virtual {v4, v5}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v4

    mul-float/2addr v3, v4

    const/4 v4, 0x0

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 178
    invoke-virtual {p3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    invoke-virtual {p1, v1, v1, v3, v4}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 179
    iget-object v1, p2, Ldev/android/dynamicisland/island/view/Layer;->content:Ldev/android/dynamicisland/island/view/Content;

    invoke-virtual {p2, p4, p5}, Ldev/android/dynamicisland/island/view/Layer;->elapsedIn(J)J

    move-result-wide p4

    move-object p2, p3

    move p3, v0

    move-object p0, v1

    invoke-virtual/range {p0 .. p5}, Ldev/android/dynamicisland/island/view/Content;->draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;FJ)V

    .line 180
    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 181
    return-void
.end method

.method private drawOutline(Landroid/graphics/Canvas;Landroid/graphics/RectF;FZZZFFFF)V
    .registers 15

    .line 123
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/PillPainter;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->outlineFade:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v0

    .line 124
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/PillPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Paints;->outline:Landroid/graphics/Paint;

    .line 125
    const v2, 0x47ffffff

    invoke-static {v2, v0}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 126
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 127
    if-eqz p4, :cond_40

    .line 128
    iget-object p4, p0, Ldev/android/dynamicisland/island/view/PillPainter;->outlineRect:Landroid/graphics/RectF;

    invoke-virtual {p4, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 129
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/PillPainter;->outlineRect:Landroid/graphics/RectF;

    iget-object p4, p0, Ldev/android/dynamicisland/island/view/PillPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget p4, p4, Ldev/android/dynamicisland/island/view/Metrics;->outlineW:F

    neg-float p4, p4

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/PillPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v3, v3, Ldev/android/dynamicisland/island/view/Metrics;->outlineW:F

    neg-float v3, v3

    invoke-virtual {p2, p4, v3}, Landroid/graphics/RectF;->inset(FF)V

    .line 130
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/PillPainter;->outlineRect:Landroid/graphics/RectF;

    iget-object p4, p0, Ldev/android/dynamicisland/island/view/PillPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget p4, p4, Ldev/android/dynamicisland/island/view/Metrics;->outlineW:F

    add-float/2addr p4, p3

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/PillPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v3, v3, Ldev/android/dynamicisland/island/view/Metrics;->outlineW:F

    add-float/2addr p3, v3

    invoke-virtual {p1, p2, p4, p3, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 132
    :cond_40
    if-nez p5, :cond_43

    .line 133
    return-void

    .line 135
    :cond_43
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/PillPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget p2, p2, Ldev/android/dynamicisland/island/view/Metrics;->outlineW:F

    add-float/2addr p10, p2

    invoke-virtual {p1, p8, p9, p10, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 136
    if-eqz p6, :cond_76

    .line 138
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->legacyAnimation()Z

    move-result p2

    if-eqz p2, :cond_54

    goto :goto_55

    :cond_54
    mul-float/2addr p7, p7

    :goto_55
    mul-float/2addr v0, p7

    invoke-static {v2, v0}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result p2

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 139
    sget-object p2, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 140
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/PillPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget p2, p2, Ldev/android/dynamicisland/island/view/Metrics;->outlineW:F

    const/high16 p3, 0x40000000    # 2.0f

    mul-float/2addr p2, p3

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 141
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/PillPainter;->neck:Landroid/graphics/Path;

    invoke-virtual {p1, p2, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 142
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 144
    :cond_76
    return-void
.end method

.method private drawPillContent(Landroid/graphics/Canvas;Landroid/graphics/RectF;FJ)V
    .registers 16

    .line 147
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 148
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/PillPainter;->clip:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 149
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/PillPainter;->clip:Landroid/graphics/Path;

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, p2, p3, p3, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 150
    iget-object p3, p0, Ldev/android/dynamicisland/island/view/PillPainter;->clip:Landroid/graphics/Path;

    invoke-virtual {p1, p3}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 151
    iget-object p3, p0, Ldev/android/dynamicisland/island/view/PillPainter;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p3, p3, Ldev/android/dynamicisland/island/view/Scene;->mainOut:Ldev/android/dynamicisland/island/view/Layer;

    if-eqz p3, :cond_27

    .line 152
    iget-object p3, p0, Ldev/android/dynamicisland/island/view/PillPainter;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v3, p3, Ldev/android/dynamicisland/island/view/Scene;->mainOut:Ldev/android/dynamicisland/island/view/Layer;

    move-object v1, p0

    move-object v2, p1

    move-object v4, p2

    move-wide v5, p4

    invoke-direct/range {v1 .. v6}, Ldev/android/dynamicisland/island/view/PillPainter;->drawLayer(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/view/Layer;Landroid/graphics/RectF;J)V

    goto :goto_2a

    .line 151
    :cond_27
    move-object v2, p1

    move-object v4, p2

    move-wide v5, p4

    .line 154
    :goto_2a
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/PillPainter;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    if-eqz p1, :cond_44

    iget-object p1, p0, Ldev/android/dynamicisland/island/view/PillPainter;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object p2, Ldev/android/dynamicisland/island/view/Mode;->EXPANDED:Ldev/android/dynamicisland/island/view/Mode;

    if-eq p1, p2, :cond_44

    .line 155
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/PillPainter;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    move-object v7, v4

    move-wide v8, v5

    move-object v4, p0

    move-object v6, p1

    move-object v5, v2

    invoke-direct/range {v4 .. v9}, Ldev/android/dynamicisland/island/view/PillPainter;->drawLayer(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/view/Layer;Landroid/graphics/RectF;J)V

    .line 157
    :cond_44
    invoke-virtual {v2, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 158
    return-void
.end method

.method private static legacyMerge()Z
    .registers 1

    .line 50
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->legacyAnimation()Z

    move-result v0

    return v0
.end method


# virtual methods
.method draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;J)V
    .registers 26

    .line 55
    move-object/from16 v0, p0

    move-object/from16 v2, p2

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v1

    const/high16 v3, 0x40000000    # 2.0f

    div-float v6, v1, v3

    .line 56
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/PillPainter;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Springs;->split:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v12

    .line 58
    const v1, 0x3b449ba6    # 0.003f

    cmpl-float v4, v12, v1

    if-lez v4, :cond_2b

    iget-object v4, v0, Ldev/android/dynamicisland/island/view/PillPainter;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v5, Ldev/android/dynamicisland/island/view/Mode;->EXPANDED:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v4, v5, :cond_29

    invoke-static {}, Ldev/android/dynamicisland/island/view/PillPainter;->legacyMerge()Z

    move-result v4

    if-nez v4, :cond_2b

    :cond_29
    const/4 v15, 0x1

    goto :goto_2c

    :cond_2b
    const/4 v15, 0x0

    .line 59
    :goto_2c
    nop

    .line 60
    nop

    .line 61
    nop

    .line 62
    nop

    .line 63
    nop

    .line 64
    const/high16 v4, 0x3f000000    # 0.5f

    const v16, 0x3f0ccccd    # 0.55f

    const/16 v17, 0x0

    if-eqz v15, :cond_b8

    .line 65
    iget-object v5, v0, Ldev/android/dynamicisland/island/view/PillPainter;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    iget-object v7, v0, Ldev/android/dynamicisland/island/view/PillPainter;->bubble:Landroid/graphics/RectF;

    invoke-virtual {v5, v2, v7}, Ldev/android/dynamicisland/island/view/Shapes;->bubble(Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    .line 66
    iget-object v5, v0, Ldev/android/dynamicisland/island/view/PillPainter;->bubble:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    div-float v9, v5, v3

    .line 67
    iget-object v3, v0, Ldev/android/dynamicisland/island/view/PillPainter;->bubble:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    .line 68
    iget-object v3, v0, Ldev/android/dynamicisland/island/view/PillPainter;->bubble:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    .line 69
    iget v3, v2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v3, v6

    .line 70
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    .line 71
    sub-float v10, v7, v3

    .line 72
    add-float v11, v6, v9

    .line 73
    move/from16 v18, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/view/PillPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v1, v1, Ldev/android/dynamicisland/island/view/Metrics;->bubbleGap:F

    add-float/2addr v1, v6

    iget-object v13, v0, Ldev/android/dynamicisland/island/view/PillPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v13, v13, Ldev/android/dynamicisland/island/view/Metrics;->bubbleR:F

    add-float/2addr v1, v13

    .line 74
    cmpg-float v13, v10, v11

    if-gtz v13, :cond_73

    .line 75
    move/from16 v10, v16

    goto :goto_8b

    .line 76
    :cond_73
    sub-float/2addr v10, v11

    sub-float/2addr v1, v11

    iget-object v11, v0, Ldev/android/dynamicisland/island/view/PillPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    invoke-virtual {v11, v4}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v11

    sub-float/2addr v1, v11

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v11, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr v10, v1

    invoke-static {v10}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result v1

    sub-float/2addr v11, v1

    mul-float v11, v11, v16

    move v10, v11

    .line 77
    :goto_8b
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/PillPainter;->neck:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 78
    const v1, 0x3c23d70a    # 0.01f

    cmpl-float v1, v10, v1

    if-lez v1, :cond_a9

    iget-object v1, v0, Ldev/android/dynamicisland/island/view/PillPainter;->stack:Ldev/android/dynamicisland/island/view/StackPainter;

    iget-object v11, v0, Ldev/android/dynamicisland/island/view/PillPainter;->neck:Landroid/graphics/Path;

    move/from16 v20, v4

    move v4, v3

    move/from16 v3, v20

    invoke-static/range {v4 .. v11}, Ldev/android/dynamicisland/island/graphics/Metaball;->neck(FFFFFFFLandroid/graphics/Path;)F

    move-result v4

    invoke-virtual {v1, v4}, Ldev/android/dynamicisland/island/view/StackPainter;->neckAlpha(F)F

    move-result v1

    goto :goto_ac

    :cond_a9
    move v3, v4

    move/from16 v1, v17

    .line 79
    :goto_ac
    cmpl-float v4, v1, v17

    if-lez v4, :cond_b2

    const/4 v4, 0x1

    goto :goto_b3

    :cond_b2
    const/4 v4, 0x0

    :goto_b3
    move v10, v9

    move v9, v8

    move v8, v7

    move v7, v1

    goto :goto_c1

    .line 64
    :cond_b8
    move/from16 v18, v1

    move v3, v4

    move/from16 v7, v17

    move v8, v7

    move v9, v8

    move v10, v9

    const/4 v4, 0x0

    .line 81
    :goto_c1
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/PillPainter;->bridge:Ldev/android/dynamicisland/island/view/CardBridge;

    move v11, v15

    move-wide/from16 v14, p3

    invoke-virtual {v1, v14, v15, v2, v6}, Ldev/android/dynamicisland/island/view/CardBridge;->update(JLandroid/graphics/RectF;F)Ldev/android/dynamicisland/island/graphics/LiquidBridge;

    move-result-object v13

    .line 82
    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v1

    cmpl-float v1, v1, v3

    if-lez v1, :cond_dd

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v1

    cmpl-float v1, v1, v3

    if-lez v1, :cond_dd

    const/16 v19, 0x1

    goto :goto_df

    :cond_dd
    const/16 v19, 0x0

    .line 84
    :goto_df
    if-eqz v19, :cond_f8

    iget-object v1, v0, Ldev/android/dynamicisland/island/view/PillPainter;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v3, Ldev/android/dynamicisland/island/view/Mode;->COMPACT:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v1, v3, :cond_f8

    iget-object v1, v0, Ldev/android/dynamicisland/island/view/PillPainter;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Springs;->pillBlob:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v1

    const v3, 0x3d4ccccd    # 0.05f

    cmpl-float v1, v1, v3

    if-gtz v1, :cond_fa

    :cond_f8
    if-eqz v11, :cond_111

    :cond_fa
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/PillPainter;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Springs;->outlineFade:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v1

    cmpl-float v1, v1, v18

    if-lez v1, :cond_111

    .line 85
    move-object/from16 v1, p1

    move v3, v6

    move v5, v11

    move v6, v4

    move/from16 v4, v19

    invoke-direct/range {v0 .. v10}, Ldev/android/dynamicisland/island/view/PillPainter;->drawOutline(Landroid/graphics/Canvas;Landroid/graphics/RectF;FZZZFFFF)V

    goto :goto_117

    .line 84
    :cond_111
    move-object/from16 v1, p1

    move v3, v6

    move v6, v4

    move/from16 v4, v19

    .line 88
    :goto_117
    iget-object v5, v0, Ldev/android/dynamicisland/island/view/PillPainter;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    invoke-direct {v0, v5}, Ldev/android/dynamicisland/island/view/PillPainter;->bodyColor(Ldev/android/dynamicisland/island/view/Layer;)I

    move-result v5

    .line 89
    move/from16 v17, v4

    iget-object v4, v0, Ldev/android/dynamicisland/island/view/PillPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/Paints;->shape:Landroid/graphics/Paint;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 90
    iget-object v4, v0, Ldev/android/dynamicisland/island/view/PillPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/Paints;->shape:Landroid/graphics/Paint;

    move/from16 v18, v6

    iget-object v6, v0, Ldev/android/dynamicisland/island/view/PillPainter;->sp:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v6, v6, Ldev/android/dynamicisland/island/view/Springs;->pillBlob:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v6}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v6

    const/high16 v19, 0x437f0000    # 255.0f

    mul-float v6, v6, v19

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 91
    if-eqz v17, :cond_14a

    .line 92
    iget-object v4, v0, Ldev/android/dynamicisland/island/view/PillPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/Paints;->shape:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 94
    :cond_14a
    iget-object v4, v0, Ldev/android/dynamicisland/island/view/PillPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/Paints;->shape:Landroid/graphics/Paint;

    const/high16 v6, -0x1000000

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 95
    if-eqz v13, :cond_15a

    .line 96
    iget-object v4, v0, Ldev/android/dynamicisland/island/view/PillPainter;->bridge:Ldev/android/dynamicisland/island/view/CardBridge;

    invoke-virtual {v4, v1, v13}, Ldev/android/dynamicisland/island/view/CardBridge;->draw(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/graphics/LiquidBridge;)V

    .line 98
    :cond_15a
    iget-object v4, v0, Ldev/android/dynamicisland/island/view/PillPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/Paints;->shape:Landroid/graphics/Paint;

    const/16 v13, 0xff

    invoke-virtual {v4, v13}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 99
    if-eqz v11, :cond_1a1

    .line 100
    iget-object v4, v0, Ldev/android/dynamicisland/island/view/PillPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/Paints;->shape:Landroid/graphics/Paint;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 101
    if-eqz v18, :cond_184

    .line 102
    iget-object v4, v0, Ldev/android/dynamicisland/island/view/PillPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/Paints;->shape:Landroid/graphics/Paint;

    mul-float v7, v7, v19

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 103
    iget-object v4, v0, Ldev/android/dynamicisland/island/view/PillPainter;->neck:Landroid/graphics/Path;

    iget-object v5, v0, Ldev/android/dynamicisland/island/view/PillPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/Paints;->shape:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 105
    :cond_184
    iget-object v4, v0, Ldev/android/dynamicisland/island/view/PillPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/Paints;->shape:Landroid/graphics/Paint;

    iget-object v5, v0, Ldev/android/dynamicisland/island/view/PillPainter;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/Scene;->bubbleIn:Ldev/android/dynamicisland/island/view/Layer;

    invoke-direct {v0, v5}, Ldev/android/dynamicisland/island/view/PillPainter;->bodyColor(Ldev/android/dynamicisland/island/view/Layer;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 106
    iget-object v4, v0, Ldev/android/dynamicisland/island/view/PillPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/Paints;->shape:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v9, v10, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 107
    iget-object v4, v0, Ldev/android/dynamicisland/island/view/PillPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/Paints;->shape:Landroid/graphics/Paint;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 110
    :cond_1a1
    if-eqz v17, :cond_1a7

    .line 111
    move-wide v4, v14

    invoke-direct/range {v0 .. v5}, Ldev/android/dynamicisland/island/view/PillPainter;->drawPillContent(Landroid/graphics/Canvas;Landroid/graphics/RectF;FJ)V

    .line 113
    :cond_1a7
    if-eqz v11, :cond_1cb

    cmpl-float v1, v12, v16

    if-lez v1, :cond_1cb

    .line 114
    sub-float v12, v12, v16

    const v1, 0x3ecccccd    # 0.4f

    div-float/2addr v12, v1

    invoke-static {v12}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result v5

    .line 115
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/PillPainter;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v2, v1, Ldev/android/dynamicisland/island/view/Scene;->bubbleOut:Ldev/android/dynamicisland/island/view/Layer;

    move-object/from16 v1, p1

    move-wide/from16 v3, p3

    invoke-direct/range {v0 .. v5}, Ldev/android/dynamicisland/island/view/PillPainter;->drawBubbleLayer(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/view/Layer;JF)V

    .line 116
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/PillPainter;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v2, v1, Ldev/android/dynamicisland/island/view/Scene;->bubbleIn:Ldev/android/dynamicisland/island/view/Layer;

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Ldev/android/dynamicisland/island/view/PillPainter;->drawBubbleLayer(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/view/Layer;JF)V

    .line 118
    :cond_1cb
    return-void
.end method
