.class final Ldev/android/dynamicisland/island/view/Waveform;
.super Ljava/lang/Object;
.source "Waveform.java"


# static fields
.field private static final BAND_ORDER:[I

.field static final BARS:I = 0x4

.field private static final LEVEL_SMOOTHING_S:F = 0.09f

.field private static final MAX_HEIGHT_DP:F = 18.0f

.field private static final MIN_HEIGHT_DP:F = 4.0f


# instance fields
.field private final bars:[Ldev/android/dynamicisland/island/graphics/Spring;

.field private final level:[F

.field private final m:Ldev/android/dynamicisland/island/view/Metrics;

.field private final random:Ljava/util/Random;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 21
    const/4 v0, 0x1

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x0

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/view/Waveform;->BAND_ORDER:[I

    return-void
.end method

.method constructor <init>(Ldev/android/dynamicisland/island/view/Metrics;)V
    .registers 8

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    const/4 v0, 0x4

    new-array v1, v0, [Ldev/android/dynamicisland/island/graphics/Spring;

    iput-object v1, p0, Ldev/android/dynamicisland/island/view/Waveform;->bars:[Ldev/android/dynamicisland/island/graphics/Spring;

    .line 29
    new-array v1, v0, [F

    iput-object v1, p0, Ldev/android/dynamicisland/island/view/Waveform;->level:[F

    .line 30
    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    iput-object v1, p0, Ldev/android/dynamicisland/island/view/Waveform;->random:Ljava/util/Random;

    .line 33
    iput-object p1, p0, Ldev/android/dynamicisland/island/view/Waveform;->m:Ldev/android/dynamicisland/island/view/Metrics;

    .line 34
    const/4 p1, 0x0

    :goto_16
    if-ge p1, v0, :cond_33

    .line 35
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Waveform;->bars:[Ldev/android/dynamicisland/island/graphics/Spring;

    new-instance v2, Ldev/android/dynamicisland/island/graphics/Spring;

    const v3, 0x3e99999a    # 0.3f

    const/high16 v4, 0x3f800000    # 1.0f

    const v5, 0x3e4ccccd    # 0.2f

    invoke-direct {v2, v5, v3, v4}, Ldev/android/dynamicisland/island/graphics/Spring;-><init>(FFF)V

    const v3, 0x3b449ba6    # 0.003f

    invoke-virtual {v2, v3}, Ldev/android/dynamicisland/island/graphics/Spring;->setValueThreshold(F)Ldev/android/dynamicisland/island/graphics/Spring;

    move-result-object v2

    aput-object v2, v1, p1

    .line 34
    add-int/lit8 p1, p1, 0x1

    goto :goto_16

    .line 37
    :cond_33
    return-void
.end method

.method private followAudio(ILdev/android/dynamicisland/island/graphics/Spring;Ldev/android/dynamicisland/island/feedback/AudioLevels;F)V
    .registers 8

    .line 70
    sget-object v0, Ldev/android/dynamicisland/island/view/Waveform;->BAND_ORDER:[I

    aget v0, v0, p1

    invoke-virtual {p3, v0}, Ldev/android/dynamicisland/island/feedback/AudioLevels;->level(I)F

    move-result v0

    .line 71
    const/4 v1, 0x3

    if-ne p1, v1, :cond_14

    .line 72
    const/4 v1, 0x4

    invoke-virtual {p3, v1}, Ldev/android/dynamicisland/island/feedback/AudioLevels;->level(I)F

    move-result p3

    invoke-static {v0, p3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 74
    :cond_14
    iget-object p3, p0, Ldev/android/dynamicisland/island/view/Waveform;->level:[F

    aget v1, p3, p1

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Waveform;->level:[F

    aget v2, v2, p1

    sub-float/2addr v0, v2

    mul-float/2addr v0, p4

    add-float/2addr v1, v0

    aput v1, p3, p1

    .line 75
    iget-object p3, p0, Ldev/android/dynamicisland/island/view/Waveform;->level:[F

    aget p1, p3, p1

    const p3, 0x3f666666    # 0.9f

    mul-float/2addr p1, p3

    const p3, 0x3dcccccd    # 0.1f

    add-float/2addr p1, p3

    .line 76
    invoke-virtual {p2}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result p3

    cmpl-float p3, p1, p3

    if-lez p3, :cond_3f

    .line 77
    const p3, 0x3e051eb8    # 0.13f

    const p4, 0x3f59999a    # 0.85f

    invoke-virtual {p2, p1, p3, p4}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FFF)V

    goto :goto_47

    .line 79
    :cond_3f
    const p3, 0x3e99999a    # 0.3f

    const/high16 p4, 0x3f800000    # 1.0f

    invoke-virtual {p2, p1, p3, p4}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FFF)V

    .line 81
    :goto_47
    return-void
.end method


# virtual methods
.method draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FFIF)V
    .registers 15

    .line 84
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Waveform;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v1, 0x41900000    # 18.0f

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v0

    .line 85
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Waveform;->m:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v2, 0x40800000    # 4.0f

    invoke-virtual {v1, v2}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v1

    .line 86
    invoke-static {p6, p7}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result p6

    invoke-virtual {p2, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 87
    nop

    .line 88
    iget-object p6, p0, Ldev/android/dynamicisland/island/view/Waveform;->bars:[Ldev/android/dynamicisland/island/graphics/Spring;

    array-length p7, p6

    const/4 v2, 0x0

    :goto_1c
    if-ge v2, p7, :cond_54

    aget-object v3, p6, v2

    .line 89
    sub-float v4, v0, v1

    invoke-virtual {v3}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v3

    invoke-static {v3}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result v3

    mul-float/2addr v4, v3

    add-float/2addr v4, v1

    .line 90
    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v4, v3

    sub-float v5, p5, v4

    iget-object v6, p0, Ldev/android/dynamicisland/island/view/Waveform;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v6, v6, Ldev/android/dynamicisland/island/view/Metrics;->waveBarW:F

    add-float/2addr v6, p4

    add-float/2addr v4, p5

    invoke-virtual {p3, p4, v5, v6, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 91
    iget-object v4, p0, Ldev/android/dynamicisland/island/view/Waveform;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v4, v4, Ldev/android/dynamicisland/island/view/Metrics;->waveBarW:F

    div-float/2addr v4, v3

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/Waveform;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v5, v5, Ldev/android/dynamicisland/island/view/Metrics;->waveBarW:F

    div-float/2addr v5, v3

    invoke-virtual {p1, p3, v4, v5, p2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 92
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Waveform;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v3, v3, Ldev/android/dynamicisland/island/view/Metrics;->waveBarW:F

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/Waveform;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v4, v4, Ldev/android/dynamicisland/island/view/Metrics;->waveGap:F

    add-float/2addr v3, v4

    add-float/2addr p4, v3

    .line 88
    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    .line 94
    :cond_54
    return-void
.end method

.method step(FLdev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/feedback/AudioLevels;)Z
    .registers 13

    .line 49
    iget-boolean v0, p2, Ldev/android/dynamicisland/island/model/IslandItem;->playing:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    if-eqz p3, :cond_f

    invoke-virtual {p3}, Ldev/android/dynamicisland/island/feedback/AudioLevels;->isLive()Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x1

    goto :goto_10

    :cond_f
    move v0, v1

    .line 50
    :goto_10
    neg-float v2, p1

    const v3, 0x3db851ec    # 0.09f

    div-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->exp(D)D

    move-result-wide v2

    double-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v3, v2

    .line 51
    nop

    .line 52
    move v2, v1

    :goto_20
    const/4 v4, 0x4

    if-ge v1, v4, :cond_92

    .line 53
    iget-object v4, p0, Ldev/android/dynamicisland/island/view/Waveform;->bars:[Ldev/android/dynamicisland/island/graphics/Spring;

    aget-object v4, v4, v1

    .line 54
    if-eqz v0, :cond_2d

    .line 55
    invoke-direct {p0, v1, v4, p3, v3}, Ldev/android/dynamicisland/island/view/Waveform;->followAudio(ILdev/android/dynamicisland/island/graphics/Spring;Ldev/android/dynamicisland/island/feedback/AudioLevels;F)V

    goto :goto_77

    .line 56
    :cond_2d
    iget-boolean v5, p2, Ldev/android/dynamicisland/island/model/IslandItem;->playing:Z

    const v6, 0x3f733333    # 0.95f

    if-nez v5, :cond_3e

    .line 57
    const v5, 0x3e19999a    # 0.15f

    const v7, 0x3e99999a    # 0.3f

    invoke-virtual {v4, v5, v7, v6}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FFF)V

    goto :goto_77

    .line 58
    :cond_3e
    invoke-virtual {v4}, Ldev/android/dynamicisland/island/graphics/Spring;->isAtRest()Z

    move-result v5

    if-nez v5, :cond_58

    invoke-virtual {v4}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v5

    invoke-virtual {v4}, Ldev/android/dynamicisland/island/graphics/Spring;->target()F

    move-result v7

    sub-float/2addr v5, v7

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const v7, 0x3d4ccccd    # 0.05f

    cmpg-float v5, v5, v7

    if-gez v5, :cond_77

    .line 59
    :cond_58
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/Waveform;->random:Ljava/util/Random;

    invoke-virtual {v5}, Ljava/util/Random;->nextFloat()F

    move-result v5

    const v7, 0x3ee66666    # 0.45f

    mul-float/2addr v5, v7

    const v7, 0x3e4ccccd    # 0.2f

    add-float/2addr v5, v7

    iget-object v7, p0, Ldev/android/dynamicisland/island/view/Waveform;->random:Ljava/util/Random;

    invoke-virtual {v7}, Ljava/util/Random;->nextFloat()F

    move-result v7

    const v8, 0x3e0f5c29    # 0.14f

    mul-float/2addr v7, v8

    const v8, 0x3ea3d70a    # 0.32f

    add-float/2addr v7, v8

    invoke-virtual {v4, v5, v7, v6}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FFF)V

    .line 61
    :cond_77
    :goto_77
    if-nez v0, :cond_8a

    .line 62
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/Waveform;->level:[F

    aget v6, v5, v1

    invoke-virtual {v4}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v7

    iget-object v8, p0, Ldev/android/dynamicisland/island/view/Waveform;->level:[F

    aget v8, v8, v1

    sub-float/2addr v7, v8

    mul-float/2addr v7, v3

    add-float/2addr v6, v7

    aput v6, v5, v1

    .line 64
    :cond_8a
    invoke-virtual {v4, p1}, Ldev/android/dynamicisland/island/graphics/Spring;->step(F)Z

    move-result v4

    or-int/2addr v2, v4

    .line 52
    add-int/lit8 v1, v1, 0x1

    goto :goto_20

    .line 66
    :cond_92
    iget-boolean p1, p2, Ldev/android/dynamicisland/island/model/IslandItem;->playing:Z

    or-int/2addr p1, v2

    return p1
.end method

.method width()F
    .registers 4

    .line 40
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Waveform;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v0, v0, Ldev/android/dynamicisland/island/view/Metrics;->waveBarW:F

    const/high16 v1, 0x40800000    # 4.0f

    mul-float/2addr v0, v1

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Waveform;->m:Ldev/android/dynamicisland/island/view/Metrics;

    iget v1, v1, Ldev/android/dynamicisland/island/view/Metrics;->waveGap:F

    const/high16 v2, 0x40400000    # 3.0f

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method
