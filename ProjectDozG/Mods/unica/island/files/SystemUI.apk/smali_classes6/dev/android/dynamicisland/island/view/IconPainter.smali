.class final Ldev/android/dynamicisland/island/view/IconPainter;
.super Ljava/lang/Object;
.source "IconPainter.java"


# static fields
.field private static final GRAYSCALE:Landroid/graphics/ColorMatrixColorFilter;


# instance fields
.field private final barClip:Landroid/graphics/Path;

.field private final clock:Ldev/android/dynamicisland/island/view/DigitClock;

.field private final imageClip:Landroid/graphics/Path;

.field private final m:Ldev/android/dynamicisland/island/view/Metrics;

.field private final mediaFx:Ldev/android/dynamicisland/island/view/MediaFxCache;

.field private final paints:Ldev/android/dynamicisland/island/view/Paints;

.field private final scratch:Landroid/graphics/RectF;

.field private final waveform:Ldev/android/dynamicisland/island/view/Waveform;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 22
    invoke-static {}, Ldev/android/dynamicisland/island/view/IconPainter;->grayscale()Landroid/graphics/ColorMatrixColorFilter;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/view/IconPainter;->GRAYSCALE:Landroid/graphics/ColorMatrixColorFilter;

    return-void
.end method

.method constructor <init>(Ldev/android/dynamicisland/island/view/Metrics;Ldev/android/dynamicisland/island/view/Paints;Ldev/android/dynamicisland/island/view/Waveform;Ldev/android/dynamicisland/island/view/DigitClock;Ldev/android/dynamicisland/island/view/MediaFxCache;Landroid/graphics/RectF;Landroid/graphics/Path;)V
    .registers 9

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IconPainter;->imageClip:Landroid/graphics/Path;

    .line 35
    iput-object p1, p0, Ldev/android/dynamicisland/island/view/IconPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    .line 36
    iput-object p2, p0, Ldev/android/dynamicisland/island/view/IconPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    .line 37
    iput-object p3, p0, Ldev/android/dynamicisland/island/view/IconPainter;->waveform:Ldev/android/dynamicisland/island/view/Waveform;

    .line 38
    iput-object p4, p0, Ldev/android/dynamicisland/island/view/IconPainter;->clock:Ldev/android/dynamicisland/island/view/DigitClock;

    .line 39
    iput-object p5, p0, Ldev/android/dynamicisland/island/view/IconPainter;->mediaFx:Ldev/android/dynamicisland/island/view/MediaFxCache;

    .line 40
    iput-object p6, p0, Ldev/android/dynamicisland/island/view/IconPainter;->scratch:Landroid/graphics/RectF;

    .line 41
    iput-object p7, p0, Ldev/android/dynamicisland/island/view/IconPainter;->barClip:Landroid/graphics/Path;

    .line 42
    return-void
.end method

.method private static centerCrop(Landroid/graphics/drawable/Drawable;III)Landroid/graphics/Rect;
    .registers 7

    .line 121
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    .line 122
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p0

    .line 123
    if-lez v0, :cond_34

    if-lez p0, :cond_34

    if-ne v0, p0, :cond_f

    goto :goto_34

    .line 126
    :cond_f
    int-to-float v1, p3

    int-to-float v0, v0

    div-float v2, v1, v0

    int-to-float p0, p0

    div-float/2addr v1, p0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 127
    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 128
    mul-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 129
    sub-int v1, p3, v0

    div-int/lit8 v1, v1, 0x2

    add-int/2addr p1, v1

    .line 130
    sub-int/2addr p3, p0

    div-int/lit8 p3, p3, 0x2

    add-int/2addr p2, p3

    .line 131
    new-instance p3, Landroid/graphics/Rect;

    add-int/2addr v0, p1

    add-int/2addr p0, p2

    invoke-direct {p3, p1, p2, v0, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p3

    .line 124
    :cond_34
    :goto_34
    new-instance p0, Landroid/graphics/Rect;

    add-int v0, p1, p3

    add-int/2addr p3, p2

    invoke-direct {p0, p1, p2, v0, p3}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0
.end method

.method private static grayscale()Landroid/graphics/ColorMatrixColorFilter;
    .registers 2

    .line 45
    new-instance v0, Landroid/graphics/ColorMatrix;

    invoke-direct {v0}, Landroid/graphics/ColorMatrix;-><init>()V

    .line 46
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 47
    new-instance v1, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v1, v0}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    return-object v1
.end method


# virtual methods
.method drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V
    .registers 13

    .line 95
    invoke-static {p5}, Ljava/lang/Math;->round(F)I

    move-result p5

    .line 96
    invoke-static {p6}, Ljava/lang/Math;->round(F)I

    move-result p6

    .line 97
    invoke-static {p7}, Ljava/lang/Math;->round(F)I

    move-result p7

    .line 98
    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr p8, v0

    invoke-static {p8}, Ljava/lang/Math;->round(F)I

    move-result p8

    invoke-virtual {p2, p8}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 99
    if-nez p3, :cond_25

    .line 100
    add-int p3, p5, p7

    add-int/2addr p7, p6

    invoke-virtual {p2, p5, p6, p3, p7}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 101
    invoke-virtual {p2, p4}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 102
    invoke-virtual {p2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 103
    return-void

    .line 105
    :cond_25
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result p3

    .line 106
    iget-object p4, p0, Ldev/android/dynamicisland/island/view/IconPainter;->scratch:Landroid/graphics/RectF;

    int-to-float p8, p5

    int-to-float v0, p6

    add-int v1, p5, p7

    int-to-float v1, v1

    add-int v2, p6, p7

    int-to-float v2, v2

    invoke-virtual {p4, p8, v0, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 107
    iget-object p4, p0, Ldev/android/dynamicisland/island/view/IconPainter;->imageClip:Landroid/graphics/Path;

    invoke-virtual {p4}, Landroid/graphics/Path;->rewind()V

    .line 108
    iget-object p4, p0, Ldev/android/dynamicisland/island/view/IconPainter;->imageClip:Landroid/graphics/Path;

    iget-object p8, p0, Ldev/android/dynamicisland/island/view/IconPainter;->scratch:Landroid/graphics/RectF;

    sget-object v0, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {p4, p8, p9, p9, v0}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 109
    iget-object p4, p0, Ldev/android/dynamicisland/island/view/IconPainter;->imageClip:Landroid/graphics/Path;

    invoke-virtual {p1, p4}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 110
    invoke-static {p2, p5, p6, p7}, Ldev/android/dynamicisland/island/view/IconPainter;->centerCrop(Landroid/graphics/drawable/Drawable;III)Landroid/graphics/Rect;

    move-result-object p4

    invoke-virtual {p2, p4}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 111
    const/4 p4, 0x0

    invoke-virtual {p2, p4}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    .line 112
    invoke-virtual {p2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 113
    invoke-virtual {p1, p3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 114
    return-void
.end method

.method drawLeading(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/model/IslandItem;FFFF)V
    .registers 17

    .line 79
    move/from16 v8, p6

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/IconPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Paints;->fill:Landroid/graphics/Paint;

    .line 80
    iget-boolean v2, p2, Ldev/android/dynamicisland/island/model/IslandItem;->pulsingDot:Z

    const/high16 v3, 0x40000000    # 2.0f

    if-eqz v2, :cond_49

    .line 81
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x44c

    rem-long/2addr v4, v6

    long-to-float p2, v4

    const v2, 0x44898000    # 1100.0f

    div-float/2addr p2, v2

    .line 82
    float-to-double v4, p2

    const-wide v6, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v4, v6

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    mul-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float p2, v4

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr p2, v2

    add-float/2addr p2, v2

    const v2, 0x3ee66666    # 0.45f

    mul-float/2addr p2, v2

    const v2, 0x3f0ccccd    # 0.55f

    add-float/2addr p2, v2

    .line 83
    const v2, -0xc4d0

    mul-float/2addr p2, v8

    invoke-static {v2, p2}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result p2

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 84
    div-float p2, p5, v3

    add-float/2addr p2, p3

    const v2, 0x3ea3d70a    # 0.32f

    mul-float/2addr v2, p5

    invoke-virtual {p1, p2, p4, v2, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 85
    goto :goto_78

    :cond_49
    iget-object v2, p2, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    if-nez v2, :cond_61

    .line 86
    iget p2, p2, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    invoke-static {p2, v8}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result p2

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 87
    div-float p2, p5, v3

    add-float/2addr p2, p3

    const v2, 0x3e99999a    # 0.3f

    mul-float/2addr v2, p5

    invoke-virtual {p1, p2, p4, v2, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_78

    .line 89
    :cond_61
    iget-object v2, p2, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    move v1, v3

    iget-boolean v3, p2, Ldev/android/dynamicisland/island/model/IslandItem;->iconIsImage:Z

    iget v4, p2, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    div-float p2, p5, v1

    sub-float v6, p4, p2

    const p2, 0x3e851eb8    # 0.26f

    mul-float v9, p5, p2

    move-object v0, p0

    move-object v1, p1

    move v5, p3

    move v7, p5

    invoke-virtual/range {v0 .. v9}, Ldev/android/dynamicisland/island/view/IconPainter;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V

    .line 91
    :goto_78
    return-void
.end method

.method drawLeadingMono(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/model/IslandItem;FFFF)V
    .registers 18

    .line 52
    iget-boolean v0, p2, Ldev/android/dynamicisland/island/model/IslandItem;->pulsingDot:Z

    if-nez v0, :cond_ae

    iget-object v0, p2, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_a

    goto/16 :goto_ae

    .line 56
    :cond_a
    const/high16 v0, 0x40000000    # 2.0f

    div-float v0, p5, v0

    sub-float v7, p4, v0

    .line 57
    iget-boolean v0, p2, Ldev/android/dynamicisland/island/model/IslandItem;->iconIsImage:Z

    const v1, 0x3e851eb8    # 0.26f

    if-nez v0, :cond_35

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->colorIcons()Z

    move-result v0

    if-eqz v0, :cond_35

    iget-object v0, p2, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    instance-of v0, v0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_35

    .line 59
    iget-object v3, p2, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    const/4 v5, 0x0

    mul-float v10, p5, v1

    const/4 v4, 0x1

    move-object v1, p0

    move-object v2, p1

    move v6, p3

    move/from16 v8, p5

    move/from16 v9, p6

    invoke-virtual/range {v1 .. v10}, Ldev/android/dynamicisland/island/view/IconPainter;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V

    goto/16 :goto_ad

    .line 60
    :cond_35
    iget-boolean v0, p2, Ldev/android/dynamicisland/island/model/IslandItem;->iconIsImage:Z

    if-nez v0, :cond_54

    .line 61
    iget-object v3, p2, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    iget-object v0, p2, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    sget-object v1, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->CALL:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    if-ne v0, v1, :cond_44

    iget p2, p2, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    goto :goto_45

    :cond_44
    const/4 p2, -0x1

    :goto_45
    move v5, p2

    const/4 v10, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    move-object v2, p1

    move v6, p3

    move/from16 v8, p5

    move/from16 v9, p6

    invoke-virtual/range {v1 .. v10}, Ldev/android/dynamicisland/island/view/IconPainter;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V

    goto/16 :goto_ad

    .line 62
    :cond_54
    iget-boolean v0, p2, Ldev/android/dynamicisland/island/model/IslandItem;->isMedia:Z

    if-nez v0, :cond_8d

    .line 63
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->colorIcons()Z

    move-result v0

    if-eqz v0, :cond_6f

    .line 64
    iget-object v3, p2, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    const/4 v5, 0x0

    mul-float v10, p5, v1

    const/4 v4, 0x1

    move-object v1, p0

    move-object v2, p1

    move v6, p3

    move/from16 v8, p5

    move/from16 v9, p6

    invoke-virtual/range {v1 .. v10}, Ldev/android/dynamicisland/island/view/IconPainter;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V

    goto :goto_ad

    .line 66
    :cond_6f
    iget-object v0, p2, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    sget-object v2, Ldev/android/dynamicisland/island/view/IconPainter;->GRAYSCALE:Landroid/graphics/ColorMatrixColorFilter;

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 67
    iget-object v3, p2, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    const/4 v5, 0x0

    mul-float v10, p5, v1

    const/4 v4, 0x1

    move-object v1, p0

    move-object v2, p1

    move v6, p3

    move/from16 v8, p5

    move/from16 v9, p6

    invoke-virtual/range {v1 .. v10}, Ldev/android/dynamicisland/island/view/IconPainter;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V

    .line 68
    iget-object p1, p2, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    goto :goto_ad

    .line 70
    :cond_8d
    iget-object v2, p2, Ldev/android/dynamicisland/island/model/IslandItem;->cardImage:Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_aa

    .line 72
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IconPainter;->mediaFx:Ldev/android/dynamicisland/island/view/MediaFxCache;

    invoke-virtual {v0, p2}, Ldev/android/dynamicisland/island/view/MediaFxCache;->obtain(Ldev/android/dynamicisland/island/model/IslandItem;)Ldev/android/dynamicisland/island/view/media/MediaFx;

    move-result-object p2

    mul-float v0, p5, v1

    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v8

    move-object v2, p1

    move-object v1, p2

    move v3, p3

    move/from16 v5, p5

    move/from16 v6, p6

    move v4, v7

    move v7, v0

    invoke-virtual/range {v1 .. v9}, Ldev/android/dynamicisland/island/view/media/MediaFx;->drawArt(Landroid/graphics/Canvas;FFFFFJ)V

    goto :goto_ad

    .line 74
    :cond_aa
    invoke-virtual/range {p0 .. p6}, Ldev/android/dynamicisland/island/view/IconPainter;->drawLeading(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/model/IslandItem;FFFF)V

    .line 76
    :goto_ad
    return-void

    .line 53
    :cond_ae
    :goto_ae
    invoke-virtual/range {p0 .. p6}, Ldev/android/dynamicisland/island/view/IconPainter;->drawLeading(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/model/IslandItem;FFFF)V

    .line 54
    return-void
.end method

.method drawRing(Landroid/graphics/Canvas;FFFFIF)V
    .registers 16

    .line 173
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IconPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const v1, 0x40266666    # 2.6f

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v0

    .line 174
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/IconPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v7, v1, Ldev/android/dynamicisland/island/view/Paints;->stroke:Landroid/graphics/Paint;

    .line 175
    invoke-virtual {v7, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 176
    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    sub-float/2addr p4, v0

    .line 177
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IconPainter;->scratch:Landroid/graphics/RectF;

    sub-float v1, p2, p4

    sub-float v2, p3, p4

    add-float/2addr p2, p4

    add-float/2addr p3, p4

    invoke-virtual {v0, v1, v2, p2, p3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 178
    const p2, 0x40ffffff    # 7.9999995f

    invoke-static {p2, p7}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result p2

    invoke-virtual {v7, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 179
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/IconPainter;->scratch:Landroid/graphics/RectF;

    const/high16 v5, 0x43b40000    # 360.0f

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 180
    invoke-static {p6, p7}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result p1

    invoke-virtual {v7, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 181
    const/4 p1, 0x0

    cmpg-float p1, p5, p1

    if-gez p1, :cond_41

    const/4 p1, 0x1

    goto :goto_42

    :cond_41
    const/4 p1, 0x0

    .line 182
    :goto_42
    const/high16 p2, 0x43b40000    # 360.0f

    if-eqz p1, :cond_49

    const/high16 p3, 0x42b40000    # 90.0f

    goto :goto_4e

    :cond_49
    invoke-static {p5}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result p3

    mul-float/2addr p3, p2

    .line 183
    :goto_4e
    if-eqz p1, :cond_5d

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p4

    const-wide/16 p6, 0x4b0

    rem-long/2addr p4, p6

    long-to-float p1, p4

    const/high16 p4, 0x44960000    # 1200.0f

    div-float/2addr p1, p4

    mul-float/2addr p1, p2

    goto :goto_5f

    :cond_5d
    const/high16 p1, -0x3d4c0000    # -90.0f

    :goto_5f
    move p2, p1

    .line 184
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/IconPainter;->scratch:Landroid/graphics/RectF;

    const/high16 p4, 0x40800000    # 4.0f

    invoke-static {p3, p4}, Ljava/lang/Math;->max(FF)F

    move-result p3

    const/4 p4, 0x0

    move-object p0, v2

    move-object p5, v7

    invoke-virtual/range {p0 .. p5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 185
    return-void
.end method

.method drawSegmentedBar(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/model/IslandItem;FFFFF)V
    .registers 32

    .line 192
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v7, p2

    move/from16 v8, p3

    move/from16 v9, p4

    move/from16 v10, p7

    iget-object v2, v0, Ldev/android/dynamicisland/island/view/IconPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v6, v2, Ldev/android/dynamicisland/island/view/Paints;->fill:Landroid/graphics/Paint;

    .line 193
    sub-float v11, v9, v8

    .line 194
    iget-object v2, v0, Ldev/android/dynamicisland/island/view/IconPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-virtual {v2, v3}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v12

    .line 195
    sub-float v2, p6, v12

    const/high16 v13, 0x40000000    # 2.0f

    div-float/2addr v2, v13

    add-float v3, p5, v2

    .line 196
    div-float v2, v12, v13

    add-float v14, v3, v2

    .line 197
    iget v4, v7, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    invoke-static {v4}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result v15

    .line 198
    mul-float v4, v11, v15

    add-float/2addr v4, v8

    .line 199
    iget-object v5, v7, Ldev/android/dynamicisland/island/model/IslandItem;->progressSegmentColors:[I

    array-length v5, v5

    .line 200
    move/from16 v16, v11

    iget-object v11, v0, Ldev/android/dynamicisland/island/view/IconPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    invoke-virtual {v11, v13}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v11

    .line 201
    move/from16 v17, v13

    iget-object v13, v0, Ldev/android/dynamicisland/island/view/IconPainter;->scratch:Landroid/graphics/RectF;

    move/from16 v18, v11

    add-float v11, v3, v12

    invoke-virtual {v13, v8, v3, v9, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 202
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v13

    .line 203
    move/from16 v19, v3

    iget-object v3, v0, Ldev/android/dynamicisland/island/view/IconPainter;->barClip:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->rewind()V

    .line 204
    iget-object v3, v0, Ldev/android/dynamicisland/island/view/IconPainter;->barClip:Landroid/graphics/Path;

    iget-object v9, v0, Ldev/android/dynamicisland/island/view/IconPainter;->scratch:Landroid/graphics/RectF;

    move/from16 v20, v11

    sget-object v11, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v3, v9, v2, v2, v11}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 205
    iget-object v2, v0, Ldev/android/dynamicisland/island/view/IconPainter;->barClip:Landroid/graphics/Path;

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 206
    const/4 v2, 0x0

    :goto_60
    const/16 v21, 0x0

    if-ge v2, v5, :cond_f4

    .line 207
    iget-object v9, v7, Ldev/android/dynamicisland/island/model/IslandItem;->progressSegmentStarts:[F

    aget v9, v9, v2

    mul-float v9, v9, v16

    add-float/2addr v9, v8

    if-nez v2, :cond_6e

    goto :goto_70

    :cond_6e
    div-float v21, v18, v17

    :goto_70
    add-float v9, v9, v21

    .line 208
    const/high16 v22, 0x3f800000    # 1.0f

    add-int/lit8 v11, v2, 0x1

    if-ge v11, v5, :cond_86

    const/high16 v23, -0x1000000

    iget-object v3, v7, Ldev/android/dynamicisland/island/model/IslandItem;->progressSegmentStarts:[F

    aget v3, v3, v11

    mul-float v3, v3, v16

    add-float/2addr v3, v8

    div-float v21, v18, v17

    sub-float v3, v3, v21

    goto :goto_8a

    :cond_86
    const/high16 v23, -0x1000000

    move/from16 v3, p4

    .line 209
    :goto_8a
    iget-object v1, v7, Ldev/android/dynamicisland/island/model/IslandItem;->progressSegmentColors:[I

    aget v1, v1, v2

    or-int v1, v1, v23

    .line 211
    invoke-static {v9, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 212
    cmpl-float v21, v2, v9

    if-lez v21, :cond_bc

    .line 213
    move/from16 v21, v2

    invoke-static {v1, v10}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v2

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 214
    move/from16 v2, v20

    move/from16 v20, v3

    move/from16 v3, v19

    move/from16 v19, v5

    move v5, v2

    move v2, v9

    move v9, v4

    move/from16 v4, v21

    move/from16 v21, v11

    move v11, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v2, v4

    goto :goto_c9

    .line 212
    :cond_bc
    move/from16 v9, v20

    move/from16 v20, v3

    move/from16 v3, v19

    move/from16 v19, v5

    move v5, v9

    move v9, v4

    move/from16 v21, v11

    move v11, v1

    .line 216
    :goto_c9
    cmpl-float v1, v20, v2

    if-lez v1, :cond_e7

    .line 217
    iget-boolean v1, v7, Ldev/android/dynamicisland/island/model/IslandItem;->progressStyledByProgress:Z

    if-eqz v1, :cond_d5

    const v1, 0x3ea3d70a    # 0.32f

    goto :goto_d7

    :cond_d5
    move/from16 v1, v22

    :goto_d7
    mul-float/2addr v1, v10

    invoke-static {v11, v1}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v1

    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 218
    move-object/from16 v1, p1

    move/from16 v4, v20

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_e9

    .line 216
    :cond_e7
    move-object/from16 v1, p1

    .line 206
    :goto_e9
    move/from16 v20, v5

    move v4, v9

    move/from16 v5, v19

    move/from16 v2, v21

    move/from16 v19, v3

    goto/16 :goto_60

    .line 221
    :cond_f4
    move v9, v4

    const/high16 v22, 0x3f800000    # 1.0f

    const/high16 v23, -0x1000000

    invoke-virtual {v1, v13}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 222
    iget-object v2, v7, Ldev/android/dynamicisland/island/model/IslandItem;->progressPointPositions:[F

    if-eqz v2, :cond_149

    .line 223
    const v2, 0x3eae147b    # 0.34f

    mul-float/2addr v2, v12

    .line 224
    const/4 v4, 0x0

    :goto_105
    iget-object v5, v7, Ldev/android/dynamicisland/island/model/IslandItem;->progressPointPositions:[F

    array-length v5, v5

    if-ge v4, v5, :cond_149

    .line 225
    iget-object v5, v7, Ldev/android/dynamicisland/island/model/IslandItem;->progressPointPositions:[F

    aget v5, v5, v4

    mul-float v11, v16, v5

    add-float v5, v8, v11

    .line 226
    iget-object v11, v7, Ldev/android/dynamicisland/island/model/IslandItem;->progressPointColors:[I

    aget v11, v11, v4

    if-eqz v11, :cond_11f

    iget-object v11, v7, Ldev/android/dynamicisland/island/model/IslandItem;->progressPointColors:[I

    aget v11, v11, v4

    or-int v11, v11, v23

    goto :goto_120

    :cond_11f
    const/4 v11, -0x1

    .line 227
    :goto_120
    const v13, 0x3f0ccccd    # 0.55f

    mul-float/2addr v13, v10

    move/from16 v3, v23

    invoke-static {v3, v13}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v13

    invoke-virtual {v6, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 228
    iget-object v13, v0, Ldev/android/dynamicisland/island/view/IconPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const v3, 0x3f99999a    # 1.2f

    invoke-virtual {v13, v3}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v3

    add-float/2addr v3, v2

    invoke-virtual {v1, v5, v14, v3, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 229
    invoke-static {v11, v10}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v3

    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 230
    invoke-virtual {v1, v5, v14, v2, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 224
    add-int/lit8 v4, v4, 0x1

    const/high16 v23, -0x1000000

    goto :goto_105

    .line 233
    :cond_149
    iget-object v2, v7, Ldev/android/dynamicisland/island/model/IslandItem;->progressThumb:Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_174

    .line 234
    iget-object v2, v0, Ldev/android/dynamicisland/island/view/IconPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-virtual {v2, v3}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v2

    .line 235
    sub-float v3, p4, v2

    move v4, v9

    div-float v9, v2, v17

    sub-float/2addr v4, v9

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v8, v3}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 236
    iget-object v3, v7, Ldev/android/dynamicisland/island/model/IslandItem;->progressThumb:Landroid/graphics/drawable/Drawable;

    sub-float v4, p6, v2

    div-float v4, v4, v17

    add-float v6, p5, v4

    move v7, v2

    move-object v2, v3

    const/4 v3, 0x1

    const/4 v4, 0x0

    move v8, v10

    invoke-virtual/range {v0 .. v9}, Ldev/android/dynamicisland/island/view/IconPainter;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V

    goto :goto_18e

    .line 237
    :cond_174
    move v4, v9

    move v8, v10

    cmpl-float v0, v15, v21

    if-lez v0, :cond_18e

    cmpg-float v0, v15, v22

    if-gez v0, :cond_18e

    .line 239
    const/4 v0, -0x1

    invoke-static {v0, v8}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v0

    invoke-virtual {v6, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 240
    const v0, 0x3f1eb852    # 0.62f

    mul-float/2addr v12, v0

    invoke-virtual {v1, v4, v14, v12, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_18f

    .line 237
    :cond_18e
    :goto_18e
    nop

    .line 242
    :goto_18f
    return-void
.end method

.method drawTrailing(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/String;FFFF)V
    .registers 25

    .line 149
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    sget-object v2, Ldev/android/dynamicisland/island/view/IconPainter$1;->$SwitchMap$dev$android$dynamicisland$island$model$IslandItem$Trailing:[I

    iget-object v3, v1, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    invoke-virtual {v3}, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->ordinal()I

    move-result v3

    aget v2, v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    packed-switch v2, :pswitch_data_ac

    goto/16 :goto_aa

    .line 163
    :pswitch_15
    iget-boolean v2, v1, Ldev/android/dynamicisland/island/model/IslandItem;->isMedia:Z

    if-eqz v2, :cond_28

    iget-object v2, v0, Ldev/android/dynamicisland/island/view/IconPainter;->mediaFx:Ldev/android/dynamicisland/island/view/MediaFxCache;

    invoke-virtual {v2, v1}, Ldev/android/dynamicisland/island/view/MediaFxCache;->obtain(Ldev/android/dynamicisland/island/model/IslandItem;)Ldev/android/dynamicisland/island/view/media/MediaFx;

    move-result-object v1

    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ldev/android/dynamicisland/island/view/media/MediaFx;->accent(J)I

    move-result v1

    goto :goto_2a

    :cond_28
    iget v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    :goto_2a
    move v8, v1

    .line 164
    iget-object v2, v0, Ldev/android/dynamicisland/island/view/IconPainter;->waveform:Ldev/android/dynamicisland/island/view/Waveform;

    iget-object v1, v0, Ldev/android/dynamicisland/island/view/IconPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v4, v1, Ldev/android/dynamicisland/island/view/Paints;->fill:Landroid/graphics/Paint;

    iget-object v5, v0, Ldev/android/dynamicisland/island/view/IconPainter;->scratch:Landroid/graphics/RectF;

    sub-float v6, p4, p6

    move-object/from16 v3, p1

    move/from16 v7, p5

    move/from16 v9, p7

    invoke-virtual/range {v2 .. v9}, Ldev/android/dynamicisland/island/view/Waveform;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FFIF)V

    .line 165
    goto :goto_aa

    .line 160
    :pswitch_3f
    iget-object v2, v0, Ldev/android/dynamicisland/island/view/IconPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v2, v2, Ldev/android/dynamicisland/island/view/Metrics;->ringSize:F

    div-float/2addr v2, v3

    sub-float v2, p4, v2

    iget-object v4, v0, Ldev/android/dynamicisland/island/view/IconPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v4, v4, Ldev/android/dynamicisland/island/view/Metrics;->ringSize:F

    div-float/2addr v4, v3

    iget v5, v1, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    const/4 v6, -0x1

    move-object/from16 v1, p1

    move/from16 v3, p5

    move/from16 v7, p7

    invoke-virtual/range {v0 .. v7}, Ldev/android/dynamicisland/island/view/IconPainter;->drawRing(Landroid/graphics/Canvas;FFFFIF)V

    .line 161
    goto :goto_aa

    .line 152
    :pswitch_58
    if-eqz p3, :cond_aa

    .line 153
    iget-object v2, v0, Ldev/android/dynamicisland/island/view/IconPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Paints;->trail:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v2

    .line 154
    iget-object v4, v0, Ldev/android/dynamicisland/island/view/IconPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/Paints;->trail:Landroid/text/TextPaint;

    iget-object v5, v1, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    sget-object v6, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->CALL:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    if-ne v5, v6, :cond_6f

    iget v5, v1, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    goto :goto_70

    :cond_6f
    const/4 v5, -0x1

    :goto_70
    move/from16 v9, p7

    invoke-static {v5, v9}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 155
    iget v4, v2, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v2, v2, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v4, v2

    div-float/2addr v4, v3

    sub-float v15, p5, v4

    .line 156
    iget-object v9, v0, Ldev/android/dynamicisland/island/view/IconPainter;->clock:Ldev/android/dynamicisland/island/view/DigitClock;

    iget-object v2, v1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "#compact"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/IconPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v13, v0, Ldev/android/dynamicisland/island/view/Paints;->trail:Landroid/text/TextPaint;

    sub-float v14, p4, p6

    iget-boolean v0, v1, Ldev/android/dynamicisland/island/model/IslandItem;->chronoCountDown:Z

    move-object/from16 v10, p1

    move-object/from16 v12, p3

    move/from16 v16, v0

    invoke-virtual/range {v9 .. v16}, Ldev/android/dynamicisland/island/view/DigitClock;->draw(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Paint;FFZ)V

    .line 157
    nop

    .line 169
    :cond_aa
    :goto_aa
    return-void

    nop

    :pswitch_data_ac
    .packed-switch 0x1
        :pswitch_58
        :pswitch_58
        :pswitch_3f
        :pswitch_15
    .end packed-switch
.end method

.method trailingWidth(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/String;)F
    .registers 4

    .line 135
    sget-object v0, Ldev/android/dynamicisland/island/view/IconPainter$1;->$SwitchMap$dev$android$dynamicisland$island$model$IslandItem$Trailing:[I

    iget-object p1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_28

    .line 144
    return v0

    .line 142
    :pswitch_f
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/IconPainter;->waveform:Ldev/android/dynamicisland/island/view/Waveform;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/Waveform;->width()F

    move-result p1

    return p1

    .line 140
    :pswitch_16
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/IconPainter;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget p1, p1, Ldev/android/dynamicisland/island/view/Metrics;->ringSize:F

    return p1

    .line 138
    :pswitch_1b
    if-nez p2, :cond_1e

    goto :goto_26

    :cond_1e
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/IconPainter;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Paints;->trail:Landroid/text/TextPaint;

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    :goto_26
    return v0

    nop

    :pswitch_data_28
    .packed-switch 0x1
        :pswitch_1b
        :pswitch_1b
        :pswitch_16
        :pswitch_f
    .end packed-switch
.end method
