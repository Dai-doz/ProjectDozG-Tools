.class public final Ldev/android/dynamicisland/island/graphics/LiquidBridge;
.super Ljava/lang/Object;
.source "LiquidBridge.java"


# static fields
.field private static final BASE_STRETCHED:F = 0.55f

.field private static final BOTTOM_STUB_REACH:F = 0.5f

.field public static final BROKE:I = 0x1

.field private static final FLARE:F = 0.62f

.field public static final MERGED:I = 0x2

.field private static final MERGE_MS:F = 110.0f

.field public static final NONE:I = 0x0

.field private static final RECOIL_DECAY_MS:F = 75.0f

.field private static final RECOIL_MS:J = 0x1a4L

.field private static final RECOIL_PERIOD_MS:F = 190.0f

.field private static final TOP_STUB_REACH:F = 0.7f

.field private static final WAIST_HANDLE:F = 0.28f


# instance fields
.field public final bottomStub:Landroid/graphics/Path;

.field public breakDistance:F

.field public final bridge:Landroid/graphics/Path;

.field private brokeAt:J

.field private brokeBottomHalf:F

.field private brokeGap:F

.field private brokeTopHalf:F

.field private connected:Z

.field private connectedAt:J

.field public hasBottomStub:Z

.field public hasBridge:Z

.field public hasTopStub:Z

.field public mergeDistance:F

.field private started:Z

.field public final topStub:Landroid/graphics/Path;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->bridge:Landroid/graphics/Path;

    .line 41
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->topStub:Landroid/graphics/Path;

    .line 42
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->bottomStub:Landroid/graphics/Path;

    return-void
.end method

.method private buildBridge(JFFFFFFF)V
    .registers 28

    .line 123
    move-object/from16 v0, p0

    move/from16 v3, p4

    iget v1, v0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->breakDistance:F

    div-float v1, p9, v1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, v1

    invoke-static {v2}, Ldev/android/dynamicisland/island/graphics/Easing;->clamp01(F)F

    move-result v1

    .line 124
    iget-wide v4, v0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->connectedAt:J

    sub-long v4, p1, v4

    long-to-float v2, v4

    const/high16 v4, 0x42dc0000    # 110.0f

    div-float/2addr v2, v4

    invoke-static {v2}, Ldev/android/dynamicisland/island/graphics/Easing;->easeOutCubic(F)F

    move-result v2

    .line 125
    const v4, 0x3ee66666    # 0.45f

    mul-float/2addr v4, v1

    const v5, 0x3f0ccccd    # 0.55f

    add-float/2addr v4, v5

    .line 126
    mul-float v5, p5, v4

    mul-float v8, v5, v2

    .line 127
    mul-float v4, v4, p8

    mul-float v9, v4, v2

    .line 129
    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v2

    float-to-double v4, v1

    const-wide v6, 0x3ff599999999999aL    # 1.35

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    double-to-float v1, v4

    mul-float v10, v2, v1

    .line 130
    const/high16 v1, 0x3f000000    # 0.5f

    cmpg-float v2, v8, v1

    if-ltz v2, :cond_a9

    cmpg-float v1, v9, v1

    if-gez v1, :cond_47

    goto :goto_a9

    .line 133
    :cond_47
    add-float v1, p3, p6

    const/high16 v2, 0x40000000    # 2.0f

    div-float v11, v1, v2

    .line 134
    add-float v1, v3, p7

    div-float v7, v1, v2

    .line 135
    const v1, 0x3e8f5c29    # 0.28f

    mul-float v12, p9, v1

    .line 136
    iget-object v1, v0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->bridge:Landroid/graphics/Path;

    .line 137
    sub-float v2, p3, v8

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 138
    sub-float v4, v8, v10

    const v13, 0x3f1eb852    # 0.62f

    mul-float v14, v4, v13

    add-float/2addr v2, v14

    sub-float v4, v11, v10

    sub-float v5, v7, v12

    move v6, v4

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 139
    move v2, v4

    move/from16 v16, v5

    move v15, v7

    add-float v3, v15, v12

    sub-float v6, p6, v9

    sub-float v4, v9, v10

    mul-float v12, v4, v13

    add-float v4, v6, v12

    move/from16 v7, p7

    move/from16 v5, p7

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 140
    move/from16 v17, v5

    move v5, v3

    move/from16 v3, v17

    add-float v2, p6, v9

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 141
    sub-float/2addr v2, v12

    add-float v4, v11, v10

    move v6, v4

    move v7, v15

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 142
    move v2, v4

    add-float v6, p3, v8

    sub-float v4, v6, v14

    move/from16 v7, p4

    move/from16 v5, p4

    move/from16 v3, v16

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 143
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 144
    const/4 v1, 0x1

    iput-boolean v1, v0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->hasBridge:Z

    .line 145
    return-void

    .line 131
    :cond_a9
    :goto_a9
    return-void
.end method

.method private buildStubs(JFFFF)V
    .registers 11

    .line 148
    neg-long v0, p1

    long-to-float v0, v0

    const/high16 v1, 0x42960000    # 75.0f

    div-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    long-to-float p1, p1

    const/high16 p2, 0x433e0000    # 190.0f

    div-float/2addr p1, p2

    float-to-double p1, p1

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    mul-double/2addr p1, v2

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr p1, v2

    invoke-static {p1, p2}, Ljava/lang/Math;->cos(D)D

    move-result-wide p1

    mul-double/2addr v0, p1

    double-to-float p1, v0

    .line 149
    const/4 p2, 0x0

    cmpg-float p2, p1, p2

    if-gtz p2, :cond_24

    .line 150
    return-void

    .line 152
    :cond_24
    iget p2, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->brokeGap:F

    const v0, 0x3f333333    # 0.7f

    mul-float/2addr p2, v0

    mul-float/2addr p2, p1

    .line 153
    iget v0, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->brokeGap:F

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    mul-float/2addr v0, p1

    .line 154
    iget p1, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->brokeTopHalf:F

    const v1, 0x3f0ccccd    # 0.55f

    mul-float/2addr p1, v1

    .line 155
    iget v2, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->brokeBottomHalf:F

    iget v3, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->brokeTopHalf:F

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    mul-float/2addr v2, v1

    .line 156
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->topStub:Landroid/graphics/Path;

    invoke-static {v1, p3, p4, p1, p2}, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->drop(Landroid/graphics/Path;FFFF)Z

    move-result p1

    iput-boolean p1, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->hasTopStub:Z

    .line 157
    iget-object p1, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->bottomStub:Landroid/graphics/Path;

    neg-float p2, v0

    invoke-static {p1, p5, p6, v2, p2}, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->drop(Landroid/graphics/Path;FFFF)Z

    move-result p1

    iput-boolean p1, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->hasBottomStub:Z

    .line 158
    return-void
.end method

.method private static drop(Landroid/graphics/Path;FFFF)Z
    .registers 14

    .line 162
    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_3b

    cmpg-float v0, p3, v1

    if-gez v0, :cond_f

    goto :goto_3b

    .line 165
    :cond_f
    add-float v3, p2, p4

    .line 166
    sub-float p4, p1, p3

    invoke-virtual {p0, p4, p2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 167
    const p4, 0x3ee66666    # 0.45f

    mul-float/2addr p4, p3

    sub-float v2, p1, p4

    const v0, 0x3ec28f5c    # 0.38f

    mul-float/2addr v0, p3

    sub-float v4, p1, v0

    move v7, v3

    move-object v1, p0

    move v6, p1

    move v5, v3

    move v3, p2

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 168
    add-float v2, v6, v0

    add-float v4, v6, p4

    add-float/2addr v6, p3

    move v7, v3

    move v8, v5

    move v5, v3

    move v3, v8

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 169
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 170
    const/4 p0, 0x1

    return p0

    .line 163
    :cond_3b
    :goto_3b
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public animating(J)Z
    .registers 7

    .line 109
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->connected:Z

    if-eqz v0, :cond_f

    iget-wide v0, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->connectedAt:J

    sub-long v0, p1, v0

    long-to-float v0, v0

    const/high16 v1, 0x42dc0000    # 110.0f

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_24

    :cond_f
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->connected:Z

    if-nez v0, :cond_26

    iget-wide v0, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->brokeAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_26

    iget-wide v0, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->brokeAt:J

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x1a4

    cmp-long p1, p1, v0

    if-gez p1, :cond_26

    :cond_24
    const/4 p1, 0x1

    goto :goto_27

    :cond_26
    const/4 p1, 0x0

    :goto_27
    return p1
.end method

.method public reset()V
    .registers 4

    .line 114
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->started:Z

    .line 115
    iput-boolean v0, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->connected:Z

    .line 116
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->brokeAt:J

    .line 117
    iput-boolean v0, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->hasBridge:Z

    .line 118
    iput-boolean v0, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->hasTopStub:Z

    .line 119
    iput-boolean v0, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->hasBottomStub:Z

    .line 120
    return-void
.end method

.method public update(JFFFFFF)I
    .registers 20

    .line 71
    move/from16 v5, p5

    move/from16 v8, p8

    sub-float v9, p7, p4

    .line 72
    nop

    .line 73
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->started:Z

    const-wide/16 v1, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v0, :cond_22

    .line 75
    iput-boolean v3, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->started:Z

    .line 76
    iget v0, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->breakDistance:F

    cmpg-float v0, v9, v0

    if-gez v0, :cond_18

    goto :goto_19

    :cond_18
    move v3, v4

    :goto_19
    iput-boolean v3, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->connected:Z

    .line 77
    const-wide/16 v6, 0x6e

    sub-long v6, p1, v6

    iput-wide v6, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->connectedAt:J

    goto :goto_4b

    .line 78
    :cond_22
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->connected:Z

    if-eqz v0, :cond_38

    iget v0, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->breakDistance:F

    cmpl-float v0, v9, v0

    if-lez v0, :cond_38

    .line 79
    iput-boolean v4, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->connected:Z

    .line 80
    iput-wide p1, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->brokeAt:J

    .line 81
    iput v9, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->brokeGap:F

    .line 82
    iput v5, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->brokeTopHalf:F

    .line 83
    iput v8, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->brokeBottomHalf:F

    .line 84
    move v10, v3

    goto :goto_4c

    .line 85
    :cond_38
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->connected:Z

    if-nez v0, :cond_4b

    iget v0, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->mergeDistance:F

    cmpg-float v0, v9, v0

    if-gez v0, :cond_4b

    .line 86
    iput-boolean v3, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->connected:Z

    .line 87
    iput-wide p1, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->connectedAt:J

    .line 88
    iput-wide v1, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->brokeAt:J

    .line 89
    const/4 v3, 0x2

    move v10, v3

    goto :goto_4c

    .line 91
    :cond_4b
    :goto_4b
    move v10, v4

    :goto_4c
    iget-object v0, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->bridge:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 92
    iget-object v0, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->topStub:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 93
    iget-object v0, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->bottomStub:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 94
    iput-boolean v4, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->hasBridge:Z

    .line 95
    iput-boolean v4, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->hasTopStub:Z

    .line 96
    iput-boolean v4, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->hasBottomStub:Z

    .line 97
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->connected:Z

    if-eqz v0, :cond_7f

    .line 98
    const/high16 v0, 0x3f000000    # 0.5f

    cmpl-float v1, v9, v0

    if-lez v1, :cond_9d

    cmpl-float v1, v5, v0

    if-lez v1, :cond_9d

    cmpl-float v0, v8, v0

    if-lez v0, :cond_9d

    .line 99
    move-object v0, p0

    move-wide v1, p1

    move v3, p3

    move v4, p4

    move/from16 v6, p6

    move/from16 v7, p7

    invoke-direct/range {v0 .. v9}, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->buildBridge(JFFFFFFF)V

    goto :goto_9d

    .line 101
    :cond_7f
    iget-wide v3, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->brokeAt:J

    cmp-long v1, v3, v1

    if-eqz v1, :cond_9d

    iget-wide v1, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->brokeAt:J

    sub-long v1, p1, v1

    const-wide/16 v3, 0x1a4

    cmp-long v1, v1, v3

    if-gez v1, :cond_9d

    .line 102
    iget-wide v1, p0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->brokeAt:J

    sub-long v2, p1, v1

    move-object v1, p0

    move v4, p3

    move v5, p4

    move/from16 v6, p6

    move/from16 v7, p7

    invoke-direct/range {v1 .. v7}, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->buildStubs(JFFFF)V

    .line 104
    :cond_9d
    :goto_9d
    return v10
.end method
