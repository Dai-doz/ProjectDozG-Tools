.class public final Ldev/android/dynamicisland/island/graphics/Easing;
.super Ljava/lang/Object;
.source "Easing.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    return-void
.end method

.method public static blobFalloff(F)F
    .registers 4

    .line 54
    const/high16 v0, 0x3f800000    # 1.0f

    mul-float v1, p0, p0

    sub-float/2addr v0, v1

    .line 55
    const v1, -0x40ef5c29    # -0.565f

    mul-float/2addr v1, p0

    mul-float/2addr v1, p0

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->exp(D)D

    move-result-wide v1

    double-to-float p0, v1

    mul-float/2addr p0, v0

    mul-float/2addr p0, v0

    return p0
.end method

.method public static clamp01(F)F
    .registers 3

    .line 9
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gez v1, :cond_6

    .line 10
    return v0

    .line 12
    :cond_6
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_d

    .line 13
    return v0

    .line 15
    :cond_d
    return p0
.end method

.method public static easeInOut(F)F
    .registers 6

    .line 24
    invoke-static {p0}, Ldev/android/dynamicisland/island/graphics/Easing;->clamp01(F)F

    move-result p0

    .line 25
    const/high16 v0, 0x3f000000    # 0.5f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_10

    const/high16 v0, 0x40800000    # 4.0f

    mul-float/2addr v0, p0

    mul-float/2addr v0, p0

    mul-float/2addr v0, p0

    goto :goto_22

    :cond_10
    const/high16 v0, -0x40000000    # -2.0f

    mul-float/2addr p0, v0

    const/high16 v0, 0x40000000    # 2.0f

    add-float/2addr p0, v0

    float-to-double v1, p0

    const-wide/high16 v3, 0x4008000000000000L    # 3.0

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-float p0, v1

    div-float/2addr p0, v0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p0

    :goto_22
    return v0
.end method

.method public static easeOutBack(F)F
    .registers 3

    .line 36
    nop

    .line 37
    nop

    .line 38
    invoke-static {p0}, Ldev/android/dynamicisland/island/graphics/Easing;->clamp01(F)F

    move-result p0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr p0, v0

    .line 39
    const/high16 v1, 0x40100000    # 2.25f

    mul-float/2addr v1, p0

    mul-float/2addr v1, p0

    mul-float/2addr v1, p0

    add-float/2addr v1, v0

    const/high16 v0, 0x3fa00000    # 1.25f

    mul-float/2addr v0, p0

    mul-float/2addr v0, p0

    add-float/2addr v1, v0

    return v1
.end method

.method public static easeOutCubic(F)F
    .registers 3

    .line 30
    invoke-static {p0}, Ldev/android/dynamicisland/island/graphics/Easing;->clamp01(F)F

    move-result p0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float p0, v0, p0

    .line 31
    mul-float v1, p0, p0

    mul-float/2addr v1, p0

    sub-float/2addr v0, v1

    return v0
.end method

.method public static lerp(FFF)F
    .registers 3

    .line 19
    sub-float/2addr p1, p0

    mul-float/2addr p1, p2

    add-float/2addr p1, p0

    return p1
.end method

.method public static rubber(FF)F
    .registers 4

    .line 44
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 45
    const v1, 0x3f0ccccd    # 0.55f

    mul-float/2addr v0, v1

    div-float/2addr v0, p1

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr v0, v1

    div-float v0, v1, v0

    sub-float/2addr v1, v0

    mul-float/2addr v1, p1

    .line 46
    invoke-static {p0}, Ljava/lang/Math;->signum(F)F

    move-result p0

    mul-float/2addr p0, v1

    return p0
.end method
