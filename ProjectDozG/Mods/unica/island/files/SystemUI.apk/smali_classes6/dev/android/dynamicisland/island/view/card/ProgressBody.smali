.class public final Ldev/android/dynamicisland/island/view/card/ProgressBody;
.super Ldev/android/dynamicisland/island/view/card/CardBody;
.source "ProgressBody.java"


# static fields
.field private static final SWEEP_PERIOD_MS:J = 0x5dcL

.field private static final SWEEP_RATIO:F = 0.38f


# instance fields
.field final actionsTop:F

.field final barBoxH:F

.field final gap:F

.field final image:F

.field final pad:F

.field final progressTop:F

.field final subtitle:Landroid/text/StaticLayout;

.field final title:Landroid/text/StaticLayout;


# direct methods
.method public constructor <init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;F)V
    .registers 10

    .line 40
    invoke-direct {p0, p1, p2, p3}, Ldev/android/dynamicisland/island/view/card/CardBody;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;F)V

    .line 41
    const/high16 v0, 0x41800000    # 16.0f

    invoke-virtual {p1, v0}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v0

    iput v0, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->pad:F

    .line 42
    const/high16 v0, 0x42200000    # 40.0f

    invoke-virtual {p1, v0}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v0

    iput v0, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->image:F

    .line 43
    const/high16 v0, 0x41600000    # 14.0f

    invoke-virtual {p1, v0}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v1

    iput v1, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->gap:F

    .line 44
    iget v1, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->pad:F

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v1, v2

    sub-float/2addr p3, v1

    iget v1, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->image:F

    sub-float/2addr p3, v1

    iget v1, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->gap:F

    sub-float/2addr p3, v1

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    const/4 v1, 0x1

    invoke-static {v1, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    .line 45
    iget-object v2, p2, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    const/4 v3, 0x0

    if-nez v2, :cond_37

    move-object v2, v3

    goto :goto_3f

    :cond_37
    iget-object v2, p2, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    iget-object v4, p1, Ldev/android/dynamicisland/island/view/IslandView;->titlePaint:Landroid/text/TextPaint;

    invoke-static {v2, v4, p3, v1}, Ldev/android/dynamicisland/island/view/IslandView;->layout(Ljava/lang/CharSequence;Landroid/text/TextPaint;II)Landroid/text/StaticLayout;

    move-result-object v2

    :goto_3f
    iput-object v2, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->title:Landroid/text/StaticLayout;

    .line 46
    iget-object v2, p2, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    if-eqz v2, :cond_4e

    iget-object v2, p2, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    iget-object v3, p1, Ldev/android/dynamicisland/island/view/IslandView;->bodyPaint:Landroid/text/TextPaint;

    const/4 v4, 0x2

    invoke-static {v2, v3, p3, v4}, Ldev/android/dynamicisland/island/view/IslandView;->layout(Ljava/lang/CharSequence;Landroid/text/TextPaint;II)Landroid/text/StaticLayout;

    move-result-object v3

    :cond_4e
    iput-object v3, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->subtitle:Landroid/text/StaticLayout;

    .line 47
    iget-object p3, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->title:Landroid/text/StaticLayout;

    const/4 v2, 0x0

    if-nez p3, :cond_57

    move p3, v2

    goto :goto_5d

    :cond_57
    iget-object p3, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->title:Landroid/text/StaticLayout;

    invoke-virtual {p3}, Landroid/text/StaticLayout;->getHeight()I

    move-result p3

    :goto_5d
    int-to-float p3, p3

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->subtitle:Landroid/text/StaticLayout;

    const/4 v4, 0x0

    if-nez v3, :cond_65

    move v3, v4

    goto :goto_73

    :cond_65
    const/high16 v3, 0x40800000    # 4.0f

    invoke-virtual {p1, v3}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v3

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->subtitle:Landroid/text/StaticLayout;

    invoke-virtual {v5}, Landroid/text/StaticLayout;->getHeight()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v3, v5

    :goto_73
    add-float/2addr p3, v3

    .line 48
    iget v3, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->pad:F

    iget v5, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->image:F

    invoke-static {v5, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    add-float/2addr v3, p3

    invoke-virtual {p1, v0}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result p3

    add-float/2addr v3, p3

    iput v3, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->progressTop:F

    .line 49
    iget-object p3, p2, Ldev/android/dynamicisland/island/model/IslandItem;->progressThumb:Landroid/graphics/drawable/Drawable;

    if-eqz p3, :cond_91

    invoke-virtual {p2}, Ldev/android/dynamicisland/island/model/IslandItem;->hasSegments()Z

    move-result p3

    if-eqz p3, :cond_91

    const/high16 p3, 0x41a00000    # 20.0f

    goto :goto_93

    :cond_91
    const/high16 p3, 0x41000000    # 8.0f

    :goto_93
    invoke-virtual {p1, p3}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result p3

    iput p3, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->barBoxH:F

    .line 50
    iget p3, p2, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    cmpl-float p3, p3, v4

    if-gez p3, :cond_a5

    iget-boolean p3, p2, Ldev/android/dynamicisland/island/model/IslandItem;->progressIndeterminate:Z

    if-eqz p3, :cond_a4

    goto :goto_a5

    :cond_a4
    move v1, v2

    .line 51
    :cond_a5
    :goto_a5
    iget p3, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->progressTop:F

    if-eqz v1, :cond_ad

    iget v0, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->barBoxH:F

    add-float/2addr p3, v0

    goto :goto_b2

    :cond_ad
    invoke-virtual {p1, v0}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v0

    sub-float/2addr p3, v0

    .line 52
    :goto_b2
    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {p1, v0}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result p1

    add-float/2addr p1, p3

    iput p1, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->actionsTop:F

    .line 53
    iget p1, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->pad:F

    iget-object p2, p2, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_c6

    goto :goto_d1

    :cond_c6
    iget p2, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->actionsTop:F

    iget p3, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->actionsTop:F

    iget v0, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->pad:F

    invoke-virtual {p0, p3, v0}, Ldev/android/dynamicisland/island/view/card/ProgressBody;->layoutTextButtons(FF)F

    move-result p3

    add-float/2addr p3, p2

    :goto_d1
    add-float/2addr p1, p3

    iput p1, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->h:F

    .line 54
    return-void
.end method

.method private drawIndeterminateBar(Landroid/graphics/Canvas;FFFF)V
    .registers 15

    .line 98
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v1, 0x40e00000    # 7.0f

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v0

    .line 99
    sub-float v1, p3, p2

    .line 100
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    move v3, p2

    move p2, p4

    add-float p4, p2, v0

    invoke-virtual {v2, v3, p2, p3, p4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 101
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    const v4, 0x2effffff

    invoke-static {v4, p5}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 102
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v0, v4

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v0, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 103
    const v2, 0x3ec28f5c    # 0.38f

    mul-float/2addr v2, v1

    .line 104
    sub-float v4, v3, v2

    add-float/2addr v1, v2

    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v5

    const-wide/16 v7, 0x5dc

    rem-long/2addr v5, v7

    long-to-float v5, v5

    const v6, 0x44bb8000    # 1500.0f

    div-float/2addr v5, v6

    invoke-static {v5}, Ldev/android/dynamicisland/island/view/IslandView;->easeInOut(F)F

    move-result v5

    mul-float/2addr v1, v5

    add-float/2addr v4, v1

    .line 105
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 106
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/IslandView;->barClip:Landroid/graphics/Path;

    invoke-virtual {v5}, Landroid/graphics/Path;->rewind()V

    .line 107
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/IslandView;->barClip:Landroid/graphics/Path;

    iget-object v6, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v6, v6, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    sget-object v7, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v5, v6, v0, v0, v7}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 108
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->barClip:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 109
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget v5, v5, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    invoke-static {v5, p5}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result p5

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 110
    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result p5

    add-float/2addr v4, v2

    invoke-static {p3, v4}, Ljava/lang/Math;->min(FF)F

    move-result p3

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    move-object p0, p1

    move p1, p5

    move-object p5, v0

    invoke-virtual/range {p0 .. p5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 111
    move-object p1, p0

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 112
    return-void
.end method

.method private drawPlainBar(Landroid/graphics/Canvas;FFFF)V
    .registers 9

    .line 115
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v1, 0x40e00000    # 7.0f

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v0

    .line 116
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    add-float v2, p4, v0

    invoke-virtual {v1, p2, p4, p3, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 117
    iget-object p4, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object p4, p4, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    const v1, 0x2effffff

    invoke-static {v1, p5}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v1

    invoke-virtual {p4, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 118
    iget-object p4, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object p4, p4, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v0, v1

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p4, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 119
    sub-float p4, p3, p2

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget v2, v2, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    invoke-static {v2}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result v2

    mul-float/2addr p4, v2

    .line 120
    const/4 v2, 0x0

    cmpl-float v2, p4, v2

    if-lez v2, :cond_67

    .line 121
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    invoke-static {v0, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    add-float/2addr p4, p2

    invoke-static {p3, p4}, Ljava/lang/Math;->min(FF)F

    move-result p2

    iput p2, v2, Landroid/graphics/RectF;->right:F

    .line 122
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object p2, p2, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    iget-object p3, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget p3, p3, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    invoke-static {p3, p5}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 123
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object p2, p2, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    iget-object p3, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object p3, p3, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v1, v1, p3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 125
    :cond_67
    return-void
.end method

.method private drawSegmentedBar(Landroid/graphics/Canvas;FFFF)V
    .registers 14

    .line 57
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget v6, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->barBoxH:F

    move-object v1, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v7, p5

    invoke-virtual/range {v0 .. v7}, Ldev/android/dynamicisland/island/view/IslandView;->drawSegmentedBarOn(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/model/IslandItem;FFFFF)V

    .line 58
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;FFFJ)V
    .registers 18

    .line 62
    const/4 v0, 0x0

    move-wide/from16 v1, p5

    invoke-virtual {p0, v1, v2, v0}, Ldev/android/dynamicisland/island/view/card/ProgressBody;->rowAlpha(JI)F

    move-result v0

    mul-float v6, p4, v0

    .line 63
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v0, v0, Ldev/android/dynamicisland/island/model/IslandItem;->cardImage:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_14

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v0, v0, Ldev/android/dynamicisland/island/model/IslandItem;->cardImage:Landroid/graphics/drawable/Drawable;

    goto :goto_18

    :cond_14
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v0, v0, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    :goto_18
    move-object v3, v0

    .line 64
    if-eqz v3, :cond_3f

    .line 65
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v0, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->pad:F

    add-float/2addr v0, p2

    iget v2, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->pad:F

    add-float v7, p3, v2

    iget v8, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->image:F

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-boolean v2, v2, Ldev/android/dynamicisland/island/model/IslandItem;->cardImageRound:Z

    iget v4, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->image:F

    if-eqz v2, :cond_32

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v4, v2

    goto :goto_35

    :cond_32
    const/high16 v2, 0x3e800000    # 0.25f

    mul-float/2addr v4, v2

    :goto_35
    move v10, v4

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v2, p1

    move v9, v6

    move v6, v0

    invoke-virtual/range {v1 .. v10}, Ldev/android/dynamicisland/island/view/IslandView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V

    move v6, v9

    .line 67
    :cond_3f
    iget v0, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->pad:F

    add-float/2addr v0, p2

    iget v1, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->image:F

    add-float/2addr v0, v1

    iget v1, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->gap:F

    add-float/2addr v0, v1

    .line 68
    iget v1, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->pad:F

    add-float/2addr v1, p3

    .line 69
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->title:Landroid/text/StaticLayout;

    if-eqz v3, :cond_71

    .line 70
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, v3, Ldev/android/dynamicisland/island/view/IslandView;->titlePaint:Landroid/text/TextPaint;

    const/4 v4, -0x1

    invoke-static {v4, v6}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 71
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->title:Landroid/text/StaticLayout;

    invoke-static {p1, v3, v0, v1}, Ldev/android/dynamicisland/island/view/IslandView;->drawLayout(Landroid/graphics/Canvas;Landroid/text/StaticLayout;FF)V

    .line 72
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->title:Landroid/text/StaticLayout;

    invoke-virtual {v3}, Landroid/text/StaticLayout;->getHeight()I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v5, 0x40800000    # 4.0f

    invoke-virtual {v4, v5}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v4

    add-float/2addr v3, v4

    add-float/2addr v1, v3

    .line 74
    :cond_71
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->subtitle:Landroid/text/StaticLayout;

    if-eqz v3, :cond_88

    .line 75
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, v3, Ldev/android/dynamicisland/island/view/IslandView;->bodyPaint:Landroid/text/TextPaint;

    const v4, -0x26000001

    invoke-static {v4, v6}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 76
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->subtitle:Landroid/text/StaticLayout;

    invoke-static {p1, v3, v0, v1}, Ldev/android/dynamicisland/island/view/IslandView;->drawLayout(Landroid/graphics/Canvas;Landroid/text/StaticLayout;FF)V

    .line 79
    :cond_88
    iget v0, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->pad:F

    add-float/2addr v0, p2

    iget v1, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->image:F

    add-float/2addr v0, v1

    iget v1, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->gap:F

    add-float v3, v0, v1

    .line 80
    iget v0, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->w:F

    add-float/2addr v0, p2

    iget v1, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->pad:F

    sub-float v4, v0, v1

    .line 81
    iget v0, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->progressTop:F

    add-float v5, v0, p3

    .line 82
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget v0, v0, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_b2

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-boolean v0, v0, Ldev/android/dynamicisland/island/model/IslandItem;->progressIndeterminate:Z

    if-eqz v0, :cond_b2

    .line 83
    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Ldev/android/dynamicisland/island/view/card/ProgressBody;->drawIndeterminateBar(Landroid/graphics/Canvas;FFFF)V

    goto :goto_cd

    .line 84
    :cond_b2
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget v2, v2, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    cmpl-float v1, v2, v1

    if-ltz v1, :cond_cd

    .line 85
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/model/IslandItem;->hasSegments()Z

    move-result v1

    if-eqz v1, :cond_c8

    .line 86
    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Ldev/android/dynamicisland/island/view/card/ProgressBody;->drawSegmentedBar(Landroid/graphics/Canvas;FFFF)V

    goto :goto_cd

    .line 88
    :cond_c8
    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Ldev/android/dynamicisland/island/view/card/ProgressBody;->drawPlainBar(Landroid/graphics/Canvas;FFFF)V

    .line 91
    :cond_cd
    :goto_cd
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/ProgressBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v0, v0, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_da

    .line 92
    invoke-virtual {p0, p1, p2, p3, v6}, Ldev/android/dynamicisland/island/view/card/ProgressBody;->drawButtons(Landroid/graphics/Canvas;FFF)V

    .line 94
    :cond_da
    return-void
.end method
