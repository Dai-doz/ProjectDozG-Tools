.class final Ldev/android/dynamicisland/island/view/Metrics;
.super Ljava/lang/Object;
.source "Metrics.java"


# static fields
.field private static final WINDOW_MARGIN_DP:F = 40.0f


# instance fields
.field final bubbleGap:F

.field bubbleR:F

.field final cardGap:F

.field cardMargin:F

.field cardMaxW:F

.field final cardRadius:F

.field cx:F

.field cy:F

.field private final density:F

.field holeD:F

.field final holeGap:F

.field final innerGap:F

.field leadSize:F

.field maxPillW:F

.field minPillW:F

.field final outlineW:F

.field final padding:F

.field pillH:F

.field ringSize:F

.field screenW:I

.field tablet:Z

.field private userMaxW:F

.field final waveBarW:F

.field final waveGap:F


# direct methods
.method constructor <init>(F)V
    .registers 4

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput p1, p0, Ldev/android/dynamicisland/island/view/Metrics;->density:F

    .line 42
    const/high16 p1, 0x41f00000    # 30.0f

    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result p1

    iput p1, p0, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    .line 43
    const/high16 p1, 0x41100000    # 9.0f

    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result p1

    iput p1, p0, Ldev/android/dynamicisland/island/view/Metrics;->padding:F

    .line 44
    const/high16 p1, 0x40c00000    # 6.0f

    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v0

    iput v0, p0, Ldev/android/dynamicisland/island/view/Metrics;->holeGap:F

    .line 45
    const/high16 v0, 0x41000000    # 8.0f

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v1

    iput v1, p0, Ldev/android/dynamicisland/island/view/Metrics;->innerGap:F

    .line 46
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {p0, v1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v1

    iput v1, p0, Ldev/android/dynamicisland/island/view/Metrics;->leadSize:F

    .line 47
    const/high16 v1, 0x41700000    # 15.0f

    invoke-virtual {p0, v1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v1

    iput v1, p0, Ldev/android/dynamicisland/island/view/Metrics;->bubbleR:F

    .line 48
    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result p1

    iput p1, p0, Ldev/android/dynamicisland/island/view/Metrics;->bubbleGap:F

    .line 49
    const/high16 p1, 0x42800000    # 64.0f

    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result p1

    iput p1, p0, Ldev/android/dynamicisland/island/view/Metrics;->minPillW:F

    .line 50
    const/high16 p1, 0x41880000    # 17.0f

    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result p1

    iput p1, p0, Ldev/android/dynamicisland/island/view/Metrics;->ringSize:F

    .line 51
    const p1, 0x40733333    # 3.8f

    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result p1

    iput p1, p0, Ldev/android/dynamicisland/island/view/Metrics;->waveBarW:F

    .line 52
    const p1, 0x40266666    # 2.6f

    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result p1

    iput p1, p0, Ldev/android/dynamicisland/island/view/Metrics;->waveGap:F

    .line 53
    const p1, 0x3f333333    # 0.7f

    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result p1

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Ldev/android/dynamicisland/island/view/Metrics;->outlineW:F

    .line 54
    const/high16 p1, 0x41e00000    # 28.0f

    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result p1

    iput p1, p0, Ldev/android/dynamicisland/island/view/Metrics;->cardRadius:F

    .line 55
    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result p1

    iput p1, p0, Ldev/android/dynamicisland/island/view/Metrics;->cardGap:F

    .line 56
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result p1

    iput p1, p0, Ldev/android/dynamicisland/island/view/Metrics;->cardMargin:F

    .line 57
    const/high16 p1, 0x43d20000    # 420.0f

    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result p1

    iput p1, p0, Ldev/android/dynamicisland/island/view/Metrics;->cardMaxW:F

    .line 58
    return-void
.end method

.method private recomputeMaxWidth()V
    .registers 5

    .line 86
    iget v0, p0, Ldev/android/dynamicisland/island/view/Metrics;->screenW:I

    int-to-float v0, v0

    const v1, 0x3f3851ec    # 0.72f

    mul-float/2addr v0, v1

    iget-boolean v1, p0, Ldev/android/dynamicisland/island/view/Metrics;->tablet:Z

    if-eqz v1, :cond_e

    const/high16 v1, 0x43aa0000    # 340.0f

    goto :goto_10

    :cond_e
    const/high16 v1, 0x43960000    # 300.0f

    :goto_10
    invoke-virtual {p0, v1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 87
    iget v1, p0, Ldev/android/dynamicisland/island/view/Metrics;->userMaxW:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    iget v2, p0, Ldev/android/dynamicisland/island/view/Metrics;->minPillW:F

    if-lez v1, :cond_2e

    iget v0, p0, Ldev/android/dynamicisland/island/view/Metrics;->userMaxW:F

    iget v1, p0, Ldev/android/dynamicisland/island/view/Metrics;->screenW:I

    int-to-float v1, v1

    const v3, 0x3f75c28f    # 0.96f

    mul-float/2addr v1, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    :cond_2e
    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Ldev/android/dynamicisland/island/view/Metrics;->maxPillW:F

    .line 88
    return-void
.end method


# virtual methods
.method applySize(III)Z
    .registers 8

    .line 65
    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    add-float/2addr p1, v0

    .line 66
    const/high16 v0, 0x41f00000    # 30.0f

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v0

    mul-float/2addr v0, p1

    .line 67
    const/high16 v1, 0x42800000    # 64.0f

    invoke-virtual {p0, v1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v2

    int-to-float p2, p2

    invoke-virtual {p0, p2}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result p2

    invoke-static {v2, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-virtual {p0, v1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v1

    iget v2, p0, Ldev/android/dynamicisland/island/view/Metrics;->screenW:I

    int-to-float v2, v2

    const v3, 0x3f75c28f    # 0.96f

    mul-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {p2, v1}, Ljava/lang/Math;->min(FF)F

    move-result p2

    .line 68
    const/4 v1, 0x0

    if-lez p3, :cond_39

    int-to-float p3, p3

    invoke-virtual {p0, p3}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result p3

    goto :goto_3a

    :cond_39
    move p3, v1

    .line 69
    :goto_3a
    cmpl-float v1, p3, v1

    if-lez v1, :cond_42

    .line 70
    invoke-static {p2, p3}, Ljava/lang/Math;->min(FF)F

    move-result p2

    .line 72
    :cond_42
    iget v1, p0, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    sub-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x3f000000    # 0.5f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_67

    iget v1, p0, Ldev/android/dynamicisland/island/view/Metrics;->minPillW:F

    sub-float/2addr v1, p2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v1, v1, v2

    if-gez v1, :cond_67

    iget v1, p0, Ldev/android/dynamicisland/island/view/Metrics;->userMaxW:F

    sub-float/2addr v1, p3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v1, v1, v2

    if-gez v1, :cond_67

    .line 73
    const/4 p1, 0x0

    return p1

    .line 75
    :cond_67
    iput v0, p0, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    .line 76
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v0

    mul-float/2addr v0, p1

    iput v0, p0, Ldev/android/dynamicisland/island/view/Metrics;->leadSize:F

    .line 77
    const/high16 v0, 0x41880000    # 17.0f

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v0

    mul-float/2addr v0, p1

    iput v0, p0, Ldev/android/dynamicisland/island/view/Metrics;->ringSize:F

    .line 78
    const/high16 v0, 0x41700000    # 15.0f

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v0

    mul-float/2addr v0, p1

    iput v0, p0, Ldev/android/dynamicisland/island/view/Metrics;->bubbleR:F

    .line 79
    iput p2, p0, Ldev/android/dynamicisland/island/view/Metrics;->minPillW:F

    .line 80
    iput p3, p0, Ldev/android/dynamicisland/island/view/Metrics;->userMaxW:F

    .line 81
    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/Metrics;->recomputeMaxWidth()V

    .line 82
    const/4 p1, 0x1

    return p1
.end method

.method cardWidth()F
    .registers 4

    .line 118
    iget v0, p0, Ldev/android/dynamicisland/island/view/Metrics;->screenW:I

    int-to-float v0, v0

    iget v1, p0, Ldev/android/dynamicisland/island/view/Metrics;->cardMargin:F

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    iget v1, p0, Ldev/android/dynamicisland/island/view/Metrics;->cardMaxW:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    return v0
.end method

.method centredLeft(F)F
    .registers 5

    .line 138
    iget v0, p0, Ldev/android/dynamicisland/island/view/Metrics;->cx:F

    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, p1, v1

    sub-float/2addr v0, v1

    .line 139
    iget v1, p0, Ldev/android/dynamicisland/island/view/Metrics;->screenW:I

    int-to-float v1, v1

    cmpg-float v1, p1, v1

    if-gez v1, :cond_1f

    .line 140
    iget v1, p0, Ldev/android/dynamicisland/island/view/Metrics;->screenW:I

    int-to-float v1, v1

    iget v2, p0, Ldev/android/dynamicisland/island/view/Metrics;->cardMargin:F

    sub-float/2addr v1, v2

    sub-float/2addr v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iget v0, p0, Ldev/android/dynamicisland/island/view/Metrics;->cardMargin:F

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 142
    :cond_1f
    return v0
.end method

.method compactWindowHeight()I
    .registers 4

    .line 128
    iget v0, p0, Ldev/android/dynamicisland/island/view/Metrics;->cy:F

    iget v1, p0, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    const/high16 v1, 0x42200000    # 40.0f

    invoke-virtual {p0, v1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v1

    add-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method dp(F)F
    .registers 3

    .line 91
    iget v0, p0, Ldev/android/dynamicisland/island/view/Metrics;->density:F

    mul-float/2addr v0, p1

    return v0
.end method

.method restWidth()F
    .registers 3

    .line 114
    iget v0, p0, Ldev/android/dynamicisland/island/view/Metrics;->holeD:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_d

    iget v0, p0, Ldev/android/dynamicisland/island/view/Metrics;->holeD:F

    const v1, 0x3f6b851f    # 0.92f

    goto :goto_12

    :cond_d
    iget v0, p0, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    const v1, 0x3ee66666    # 0.45f

    :goto_12
    mul-float/2addr v0, v1

    return v0
.end method

.method stackTop()F
    .registers 4

    .line 123
    iget v0, p0, Ldev/android/dynamicisland/island/view/Metrics;->cy:F

    iget v1, p0, Ldev/android/dynamicisland/island/view/Metrics;->pillH:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    const/high16 v1, 0x41000000    # 8.0f

    invoke-virtual {p0, v1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v1

    add-float/2addr v0, v1

    return v0
.end method

.method update(IFFFZ)Z
    .registers 10

    .line 96
    iget v0, p0, Ldev/android/dynamicisland/island/view/Metrics;->screenW:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, p1, :cond_2f

    iget v0, p0, Ldev/android/dynamicisland/island/view/Metrics;->cx:F

    sub-float/2addr v0, p2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v3, 0x3fc00000    # 1.5f

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_2f

    iget v0, p0, Ldev/android/dynamicisland/island/view/Metrics;->cy:F

    sub-float/2addr v0, p3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_2f

    iget v0, p0, Ldev/android/dynamicisland/island/view/Metrics;->holeD:F

    sub-float/2addr v0, p4

    .line 97
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_2f

    iget-boolean v0, p0, Ldev/android/dynamicisland/island/view/Metrics;->tablet:Z

    if-ne v0, p5, :cond_2f

    move v0, v1

    goto :goto_30

    :cond_2f
    move v0, v2

    .line 98
    :goto_30
    if-eqz v0, :cond_33

    .line 99
    return v2

    .line 101
    :cond_33
    iput p1, p0, Ldev/android/dynamicisland/island/view/Metrics;->screenW:I

    .line 102
    iput p2, p0, Ldev/android/dynamicisland/island/view/Metrics;->cx:F

    .line 103
    iput p3, p0, Ldev/android/dynamicisland/island/view/Metrics;->cy:F

    .line 104
    iput p4, p0, Ldev/android/dynamicisland/island/view/Metrics;->holeD:F

    .line 105
    iput-boolean p5, p0, Ldev/android/dynamicisland/island/view/Metrics;->tablet:Z

    .line 106
    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/Metrics;->recomputeMaxWidth()V

    .line 107
    if-eqz p5, :cond_45

    const/high16 p1, 0x41800000    # 16.0f

    goto :goto_47

    :cond_45
    const/high16 p1, 0x41400000    # 12.0f

    :goto_47
    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result p1

    iput p1, p0, Ldev/android/dynamicisland/island/view/Metrics;->cardMargin:F

    .line 108
    if-eqz p5, :cond_52

    const/high16 p1, 0x43be0000    # 380.0f

    goto :goto_54

    :cond_52
    const/high16 p1, 0x43d20000    # 420.0f

    :goto_54
    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result p1

    iput p1, p0, Ldev/android/dynamicisland/island/view/Metrics;->cardMaxW:F

    .line 109
    return v1
.end method

.method windowHeightFor(F)I
    .registers 3

    .line 133
    const/high16 v0, 0x42200000    # 40.0f

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v0

    add-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method
