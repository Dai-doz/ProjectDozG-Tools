.class public final Ldev/android/dynamicisland/island/graphics/Spring;
.super Ljava/lang/Object;
.source "Spring.java"


# static fields
.field private static final DEFAULT_VALUE_THRESHOLD:F = 0.5f

.field private static final FRAMES_PER_SECOND:F = 60.0f

.field private static final MAX_STEP_SECONDS:D = 0.064

.field private static final MIN_DAMPING_RATIO:D = 0.05

.field private static final MIN_RESPONSE:D = 0.016


# instance fields
.field private atRest:Z

.field private nextOffset:D

.field private nextSpeed:D

.field private omega:D

.field private target:F

.field private value:F

.field private valueThreshold:F

.field private velocity:F

.field private zeta:D


# direct methods
.method public constructor <init>(FFF)V
    .registers 5

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    const/high16 v0, 0x3f000000    # 0.5f

    iput v0, p0, Ldev/android/dynamicisland/island/graphics/Spring;->valueThreshold:F

    .line 35
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/graphics/Spring;->atRest:Z

    .line 42
    iput p1, p0, Ldev/android/dynamicisland/island/graphics/Spring;->value:F

    .line 43
    iput p1, p0, Ldev/android/dynamicisland/island/graphics/Spring;->target:F

    .line 44
    invoke-virtual {p0, p2, p3}, Ldev/android/dynamicisland/island/graphics/Spring;->setParams(FF)Ldev/android/dynamicisland/island/graphics/Spring;

    .line 45
    return-void
.end method

.method private evolveCritical(DDD)V
    .registers 9

    .line 163
    iget-wide v0, p0, Ldev/android/dynamicisland/island/graphics/Spring;->omega:D

    mul-double/2addr v0, p1

    add-double/2addr v0, p3

    .line 164
    iget-wide p3, p0, Ldev/android/dynamicisland/island/graphics/Spring;->omega:D

    neg-double p3, p3

    mul-double/2addr p3, p5

    invoke-static {p3, p4}, Ljava/lang/Math;->exp(D)D

    move-result-wide p3

    .line 165
    mul-double/2addr p5, v0

    add-double/2addr p1, p5

    .line 166
    mul-double/2addr p1, p3

    iput-wide p1, p0, Ldev/android/dynamicisland/island/graphics/Spring;->nextOffset:D

    .line 167
    mul-double/2addr v0, p3

    iget-wide p1, p0, Ldev/android/dynamicisland/island/graphics/Spring;->omega:D

    iget-wide p3, p0, Ldev/android/dynamicisland/island/graphics/Spring;->nextOffset:D

    mul-double/2addr p1, p3

    sub-double/2addr v0, p1

    iput-wide v0, p0, Ldev/android/dynamicisland/island/graphics/Spring;->nextSpeed:D

    .line 168
    return-void
.end method

.method private evolveOverdamped(DDD)V
    .registers 24

    .line 138
    move-object/from16 v0, p0

    iget-wide v1, v0, Ldev/android/dynamicisland/island/graphics/Spring;->omega:D

    iget-wide v3, v0, Ldev/android/dynamicisland/island/graphics/Spring;->zeta:D

    iget-wide v5, v0, Ldev/android/dynamicisland/island/graphics/Spring;->zeta:D

    mul-double/2addr v3, v5

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    mul-double/2addr v1, v3

    .line 139
    iget-wide v3, v0, Ldev/android/dynamicisland/island/graphics/Spring;->zeta:D

    neg-double v3, v3

    iget-wide v5, v0, Ldev/android/dynamicisland/island/graphics/Spring;->omega:D

    mul-double/2addr v3, v5

    add-double/2addr v3, v1

    .line 140
    iget-wide v5, v0, Ldev/android/dynamicisland/island/graphics/Spring;->zeta:D

    neg-double v5, v5

    iget-wide v7, v0, Ldev/android/dynamicisland/island/graphics/Spring;->omega:D

    mul-double/2addr v5, v7

    sub-double/2addr v5, v1

    .line 141
    mul-double v1, v5, p1

    sub-double v1, v1, p3

    sub-double v7, v5, v3

    div-double/2addr v1, v7

    .line 142
    sub-double v7, p1, v1

    .line 143
    mul-double v9, v3, p5

    invoke-static {v9, v10}, Ljava/lang/Math;->exp(D)D

    move-result-wide v9

    .line 144
    mul-double v11, v5, p5

    invoke-static {v11, v12}, Ljava/lang/Math;->exp(D)D

    move-result-wide v11

    .line 145
    mul-double v13, v7, v11

    mul-double v15, v1, v9

    add-double/2addr v13, v15

    iput-wide v13, v0, Ldev/android/dynamicisland/island/graphics/Spring;->nextOffset:D

    .line 146
    mul-double/2addr v7, v5

    mul-double/2addr v7, v11

    mul-double/2addr v1, v3

    mul-double/2addr v1, v9

    add-double/2addr v7, v1

    iput-wide v7, v0, Ldev/android/dynamicisland/island/graphics/Spring;->nextSpeed:D

    .line 147
    return-void
.end method

.method private evolveUnderdamped(DDD)V
    .registers 24

    .line 151
    move-object/from16 v0, p0

    iget-wide v1, v0, Ldev/android/dynamicisland/island/graphics/Spring;->omega:D

    iget-wide v3, v0, Ldev/android/dynamicisland/island/graphics/Spring;->zeta:D

    iget-wide v5, v0, Ldev/android/dynamicisland/island/graphics/Spring;->zeta:D

    mul-double/2addr v3, v5

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v5, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    mul-double/2addr v1, v3

    .line 152
    iget-wide v3, v0, Ldev/android/dynamicisland/island/graphics/Spring;->zeta:D

    iget-wide v5, v0, Ldev/android/dynamicisland/island/graphics/Spring;->omega:D

    mul-double/2addr v3, v5

    .line 153
    mul-double v5, v3, p1

    add-double v5, v5, p3

    div-double/2addr v5, v1

    .line 154
    neg-double v3, v3

    mul-double v7, v3, p5

    invoke-static {v7, v8}, Ljava/lang/Math;->exp(D)D

    move-result-wide v7

    .line 155
    mul-double v9, v1, p5

    invoke-static {v9, v10}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    .line 156
    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    .line 157
    mul-double v13, p1, v11

    mul-double v15, v5, v9

    add-double/2addr v13, v15

    mul-double/2addr v13, v7

    iput-wide v13, v0, Ldev/android/dynamicisland/island/graphics/Spring;->nextOffset:D

    .line 158
    iget-wide v13, v0, Ldev/android/dynamicisland/island/graphics/Spring;->nextOffset:D

    mul-double/2addr v3, v13

    mul-double/2addr v5, v1

    mul-double/2addr v5, v11

    mul-double v1, v1, p1

    mul-double/2addr v1, v9

    sub-double/2addr v5, v1

    mul-double/2addr v7, v5

    add-double/2addr v3, v7

    iput-wide v3, v0, Ldev/android/dynamicisland/island/graphics/Spring;->nextSpeed:D

    .line 159
    return-void
.end method


# virtual methods
.method public animateTo(F)V
    .registers 3

    .line 77
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/graphics/Spring;->atRest:Z

    if-eqz v0, :cond_b

    iget v0, p0, Ldev/android/dynamicisland/island/graphics/Spring;->target:F

    cmpl-float v0, p1, v0

    if-nez v0, :cond_b

    .line 78
    return-void

    .line 80
    :cond_b
    iput p1, p0, Ldev/android/dynamicisland/island/graphics/Spring;->target:F

    .line 81
    const/4 p1, 0x0

    iput-boolean p1, p0, Ldev/android/dynamicisland/island/graphics/Spring;->atRest:Z

    .line 82
    return-void
.end method

.method public animateTo(FFF)V
    .registers 4

    .line 85
    invoke-virtual {p0, p2, p3}, Ldev/android/dynamicisland/island/graphics/Spring;->setParams(FF)Ldev/android/dynamicisland/island/graphics/Spring;

    .line 86
    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(F)V

    .line 87
    return-void
.end method

.method public animateTo(FLdev/android/dynamicisland/island/graphics/Motion;)V
    .registers 4

    .line 90
    iget v0, p2, Ldev/android/dynamicisland/island/graphics/Motion;->response:F

    iget p2, p2, Ldev/android/dynamicisland/island/graphics/Motion;->damping:F

    invoke-virtual {p0, p1, v0, p2}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FFF)V

    .line 91
    return-void
.end method

.method public impulse(F)V
    .registers 3

    .line 95
    iget v0, p0, Ldev/android/dynamicisland/island/graphics/Spring;->velocity:F

    add-float/2addr v0, p1

    iput v0, p0, Ldev/android/dynamicisland/island/graphics/Spring;->velocity:F

    .line 96
    const/4 p1, 0x0

    iput-boolean p1, p0, Ldev/android/dynamicisland/island/graphics/Spring;->atRest:Z

    .line 97
    return-void
.end method

.method public isAtRest()Z
    .registers 2

    .line 72
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/graphics/Spring;->atRest:Z

    return v0
.end method

.method public setParams(FF)Ldev/android/dynamicisland/island/graphics/Spring;
    .registers 7

    .line 49
    const-wide v0, 0x3f90624dd2f1a9fcL    # 0.016

    float-to-double v2, p1

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    const-wide v2, 0x401921fb54442d18L    # 6.283185307179586

    div-double/2addr v2, v0

    iput-wide v2, p0, Ldev/android/dynamicisland/island/graphics/Spring;->omega:D

    .line 50
    const-wide v0, 0x3fa999999999999aL    # 0.05

    float-to-double p1, p2

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(DD)D

    move-result-wide p1

    iput-wide p1, p0, Ldev/android/dynamicisland/island/graphics/Spring;->zeta:D

    .line 51
    return-object p0
.end method

.method public setValueThreshold(F)Ldev/android/dynamicisland/island/graphics/Spring;
    .registers 2

    .line 55
    iput p1, p0, Ldev/android/dynamicisland/island/graphics/Spring;->valueThreshold:F

    .line 56
    return-object p0
.end method

.method public snapTo(F)V
    .registers 2

    .line 101
    iput p1, p0, Ldev/android/dynamicisland/island/graphics/Spring;->value:F

    .line 102
    iput p1, p0, Ldev/android/dynamicisland/island/graphics/Spring;->target:F

    .line 103
    const/4 p1, 0x0

    iput p1, p0, Ldev/android/dynamicisland/island/graphics/Spring;->velocity:F

    .line 104
    const/4 p1, 0x1

    iput-boolean p1, p0, Ldev/android/dynamicisland/island/graphics/Spring;->atRest:Z

    .line 105
    return-void
.end method

.method public step(F)Z
    .registers 15

    .line 114
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/graphics/Spring;->atRest:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    .line 115
    return v1

    .line 117
    :cond_6
    float-to-double v2, p1

    const-wide/16 v4, 0x0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    const-wide v4, 0x3fb0624dd2f1a9fcL    # 0.064

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v11

    .line 118
    iget p1, p0, Ldev/android/dynamicisland/island/graphics/Spring;->value:F

    iget v0, p0, Ldev/android/dynamicisland/island/graphics/Spring;->target:F

    sub-float/2addr p1, v0

    float-to-double v7, p1

    .line 119
    iget-wide v2, p0, Ldev/android/dynamicisland/island/graphics/Spring;->zeta:D

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    cmpl-double p1, v2, v4

    if-lez p1, :cond_2c

    .line 120
    iget p1, p0, Ldev/android/dynamicisland/island/graphics/Spring;->velocity:F

    float-to-double v9, p1

    move-object v6, p0

    invoke-direct/range {v6 .. v12}, Ldev/android/dynamicisland/island/graphics/Spring;->evolveOverdamped(DDD)V

    goto :goto_3f

    .line 121
    :cond_2c
    iget-wide v2, p0, Ldev/android/dynamicisland/island/graphics/Spring;->zeta:D

    cmpg-double p1, v2, v4

    .line 124
    iget v0, p0, Ldev/android/dynamicisland/island/graphics/Spring;->velocity:F

    .line 121
    if-gez p1, :cond_3a

    .line 122
    float-to-double v9, v0

    move-object v6, p0

    invoke-direct/range {v6 .. v12}, Ldev/android/dynamicisland/island/graphics/Spring;->evolveUnderdamped(DDD)V

    goto :goto_3f

    .line 124
    :cond_3a
    float-to-double v9, v0

    move-object v6, p0

    invoke-direct/range {v6 .. v12}, Ldev/android/dynamicisland/island/graphics/Spring;->evolveCritical(DDD)V

    .line 126
    :goto_3f
    iget p1, p0, Ldev/android/dynamicisland/island/graphics/Spring;->target:F

    float-to-double v2, p1

    iget-wide v4, p0, Ldev/android/dynamicisland/island/graphics/Spring;->nextOffset:D

    add-double/2addr v2, v4

    double-to-float p1, v2

    iput p1, p0, Ldev/android/dynamicisland/island/graphics/Spring;->value:F

    .line 127
    iget-wide v2, p0, Ldev/android/dynamicisland/island/graphics/Spring;->nextSpeed:D

    double-to-float p1, v2

    iput p1, p0, Ldev/android/dynamicisland/island/graphics/Spring;->velocity:F

    .line 128
    iget-wide v2, p0, Ldev/android/dynamicisland/island/graphics/Spring;->nextOffset:D

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    iget p1, p0, Ldev/android/dynamicisland/island/graphics/Spring;->valueThreshold:F

    float-to-double v4, p1

    cmpl-double p1, v2, v4

    if-gez p1, :cond_6a

    iget-wide v2, p0, Ldev/android/dynamicisland/island/graphics/Spring;->nextSpeed:D

    .line 129
    invoke-static {v2, v3}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    iget p1, p0, Ldev/android/dynamicisland/island/graphics/Spring;->valueThreshold:F

    const/high16 v0, 0x42700000    # 60.0f

    mul-float/2addr p1, v0

    float-to-double v4, p1

    cmpl-double p1, v2, v4

    if-ltz p1, :cond_6b

    :cond_6a
    const/4 v1, 0x1

    .line 130
    :cond_6b
    if-nez v1, :cond_72

    .line 131
    iget p1, p0, Ldev/android/dynamicisland/island/graphics/Spring;->target:F

    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/graphics/Spring;->snapTo(F)V

    .line 133
    :cond_72
    return v1
.end method

.method public target()F
    .registers 2

    .line 68
    iget v0, p0, Ldev/android/dynamicisland/island/graphics/Spring;->target:F

    return v0
.end method

.method public value()F
    .registers 2

    .line 60
    iget v0, p0, Ldev/android/dynamicisland/island/graphics/Spring;->value:F

    return v0
.end method

.method public velocity()F
    .registers 2

    .line 64
    iget v0, p0, Ldev/android/dynamicisland/island/graphics/Spring;->velocity:F

    return v0
.end method
