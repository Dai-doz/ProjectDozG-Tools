.class public final Ldev/android/dynamicisland/island/graphics/Metaball;
.super Ljava/lang/Object;
.source "Metaball.java"


# static fields
.field private static final HALF_TURN:F = 3.1415927f

.field private static final HANDLE_SIZE:F = 2.4f

.field private static final QUARTER_TURN:F = 1.5707964f


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    return-void
.end method

.method private static clampUnit(F)F
    .registers 2

    .line 106
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/high16 v0, -0x40800000    # -1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method private static cos(F)F
    .registers 3

    .line 110
    float-to-double v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    double-to-float p0, v0

    return p0
.end method

.method private static cubicMiddle(FFFF)F
    .registers 5

    .line 98
    const/high16 v0, 0x40400000    # 3.0f

    mul-float/2addr p1, v0

    add-float/2addr p0, p1

    mul-float/2addr p2, v0

    add-float/2addr p0, p2

    add-float/2addr p0, p3

    const/high16 p1, 0x41000000    # 8.0f

    div-float/2addr p0, p1

    return p0
.end method

.method public static neck(FFFFFFFLandroid/graphics/Path;)F
    .registers 31

    .line 29
    move/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move-object/from16 v6, p7

    sub-float v7, v3, v0

    .line 30
    sub-float v8, v4, v1

    .line 31
    float-to-double v9, v7

    float-to-double v7, v8

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v11

    double-to-float v11, v11

    .line 32
    const/4 v12, 0x0

    cmpg-float v13, v2, v12

    if-lez v13, :cond_15f

    cmpg-float v13, v5, v12

    if-lez v13, :cond_15f

    const v13, 0x3c23d70a    # 0.01f

    cmpg-float v13, p6, v13

    if-lez v13, :cond_15f

    sub-float v13, v2, v5

    invoke-static {v13}, Ljava/lang/Math;->abs(F)F

    move-result v14

    const/high16 v15, 0x3f000000    # 0.5f

    add-float/2addr v14, v15

    cmpg-float v14, v11, v14

    if-gtz v14, :cond_38

    goto/16 :goto_15f

    .line 36
    :cond_38
    nop

    .line 37
    nop

    .line 38
    add-float v14, v2, v5

    cmpg-float v15, v11, v14

    if-gez v15, :cond_49

    .line 39
    invoke-static {v2, v5, v11}, Ldev/android/dynamicisland/island/graphics/Metaball;->overlapAngle(FFF)F

    move-result v12

    .line 40
    invoke-static {v5, v2, v11}, Ldev/android/dynamicisland/island/graphics/Metaball;->overlapAngle(FFF)F

    move-result v15

    goto :goto_4a

    .line 38
    :cond_49
    move v15, v12

    .line 42
    :goto_4a
    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v7

    double-to-float v7, v7

    .line 44
    div-float/2addr v13, v11

    invoke-static {v13}, Ldev/android/dynamicisland/island/graphics/Metaball;->clampUnit(F)F

    move-result v8

    float-to-double v8, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->acos(D)D

    move-result-wide v8

    double-to-float v8, v8

    .line 45
    sub-float v9, v8, v12

    mul-float v9, v9, p6

    .line 46
    const v10, 0x40490fdb    # (float)Math.PI

    sub-float v13, v10, v15

    sub-float/2addr v13, v8

    mul-float v13, v13, p6

    .line 48
    add-float v8, v7, v12

    add-float/2addr v8, v9

    .line 49
    sub-float v12, v7, v12

    sub-float/2addr v12, v9

    .line 50
    add-float v9, v7, v10

    sub-float/2addr v9, v15

    sub-float/2addr v9, v13

    .line 51
    sub-float/2addr v7, v10

    add-float/2addr v7, v15

    add-float/2addr v7, v13

    .line 53
    const/4 v10, 0x1

    invoke-static {v0, v2, v8, v10}, Ldev/android/dynamicisland/island/graphics/Metaball;->onCircle(FFFZ)F

    move-result v13

    .line 54
    const/4 v15, 0x0

    move/from16 v16, v11

    invoke-static {v1, v2, v8, v15}, Ldev/android/dynamicisland/island/graphics/Metaball;->onCircle(FFFZ)F

    move-result v11

    .line 55
    invoke-static {v0, v2, v12, v10}, Ldev/android/dynamicisland/island/graphics/Metaball;->onCircle(FFFZ)F

    move-result v0

    .line 56
    invoke-static {v1, v2, v12, v15}, Ldev/android/dynamicisland/island/graphics/Metaball;->onCircle(FFFZ)F

    move-result v1

    .line 57
    invoke-static {v3, v5, v9, v10}, Ldev/android/dynamicisland/island/graphics/Metaball;->onCircle(FFFZ)F

    move-result v17

    .line 58
    invoke-static {v4, v5, v9, v15}, Ldev/android/dynamicisland/island/graphics/Metaball;->onCircle(FFFZ)F

    move-result v18

    .line 59
    invoke-static {v3, v5, v7, v10}, Ldev/android/dynamicisland/island/graphics/Metaball;->onCircle(FFFZ)F

    move-result v3

    .line 60
    invoke-static {v4, v5, v7, v15}, Ldev/android/dynamicisland/island/graphics/Metaball;->onCircle(FFFZ)F

    move-result v4

    .line 62
    nop

    .line 63
    const v10, 0x4019999a    # 2.4f

    mul-float v10, v10, p6

    sub-float v15, v17, v13

    move/from16 v19, v0

    move/from16 v20, v1

    float-to-double v0, v15

    sub-float v15, v18, v11

    move/from16 v22, v7

    move/from16 v21, v8

    float-to-double v7, v15

    invoke-static {v0, v1, v7, v8}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    double-to-float v0, v0

    div-float/2addr v0, v14

    invoke-static {v10, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 64
    const/high16 v1, 0x40000000    # 2.0f

    mul-float v1, v1, v16

    div-float/2addr v1, v14

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v7, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float/2addr v0, v1

    .line 65
    mul-float v1, v2, v0

    .line 66
    mul-float/2addr v0, v5

    .line 68
    const v2, 0x3fc90fdb

    sub-float v8, v21, v2

    invoke-static {v8}, Ldev/android/dynamicisland/island/graphics/Metaball;->cos(F)F

    move-result v5

    mul-float/2addr v5, v1

    add-float/2addr v5, v13

    .line 69
    invoke-static {v8}, Ldev/android/dynamicisland/island/graphics/Metaball;->sin(F)F

    move-result v7

    mul-float/2addr v7, v1

    add-float/2addr v7, v11

    .line 70
    add-float/2addr v12, v2

    invoke-static {v12}, Ldev/android/dynamicisland/island/graphics/Metaball;->cos(F)F

    move-result v8

    mul-float/2addr v8, v1

    add-float v8, v19, v8

    .line 71
    invoke-static {v12}, Ldev/android/dynamicisland/island/graphics/Metaball;->sin(F)F

    move-result v10

    mul-float/2addr v10, v1

    add-float v1, v20, v10

    .line 72
    add-float/2addr v9, v2

    invoke-static {v9}, Ldev/android/dynamicisland/island/graphics/Metaball;->cos(F)F

    move-result v10

    mul-float/2addr v10, v0

    add-float v10, v17, v10

    .line 73
    invoke-static {v9}, Ldev/android/dynamicisland/island/graphics/Metaball;->sin(F)F

    move-result v9

    mul-float/2addr v9, v0

    add-float v9, v18, v9

    .line 74
    sub-float v2, v22, v2

    invoke-static {v2}, Ldev/android/dynamicisland/island/graphics/Metaball;->cos(F)F

    move-result v12

    mul-float/2addr v12, v0

    add-float/2addr v12, v3

    .line 75
    invoke-static {v2}, Ldev/android/dynamicisland/island/graphics/Metaball;->sin(F)F

    move-result v2

    mul-float/2addr v2, v0

    add-float/2addr v2, v4

    .line 77
    invoke-virtual {v6, v13, v11}, Landroid/graphics/Path;->moveTo(FF)V

    .line 78
    move/from16 p1, v5

    move-object/from16 p0, v6

    move/from16 p2, v7

    move/from16 p4, v9

    move/from16 p3, v10

    move/from16 p5, v17

    move/from16 p6, v18

    invoke-virtual/range {p0 .. p6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 79
    move/from16 v7, p1

    move/from16 v9, p2

    move/from16 v14, p4

    move/from16 v0, p5

    move/from16 v5, p6

    invoke-virtual {v6, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 80
    move/from16 p4, v1

    move/from16 p2, v2

    move/from16 p3, v8

    move/from16 p1, v12

    move/from16 p5, v19

    move/from16 p6, v20

    invoke-virtual/range {p0 .. p6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 81
    move/from16 v15, p2

    move/from16 v6, p3

    move/from16 v8, p4

    move/from16 v1, p5

    move/from16 v2, p6

    invoke-virtual/range {p7 .. p7}, Landroid/graphics/Path;->close()V

    .line 84
    invoke-static {v13, v7, v10, v0}, Ldev/android/dynamicisland/island/graphics/Metaball;->cubicMiddle(FFFF)F

    move-result v0

    .line 85
    invoke-static {v11, v9, v14, v5}, Ldev/android/dynamicisland/island/graphics/Metaball;->cubicMiddle(FFFF)F

    move-result v5

    .line 86
    invoke-static {v3, v12, v6, v1}, Ldev/android/dynamicisland/island/graphics/Metaball;->cubicMiddle(FFFF)F

    move-result v1

    .line 87
    invoke-static {v4, v15, v8, v2}, Ldev/android/dynamicisland/island/graphics/Metaball;->cubicMiddle(FFFF)F

    move-result v2

    .line 88
    sub-float/2addr v0, v1

    float-to-double v0, v0

    sub-float/2addr v5, v2

    float-to-double v2, v5

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    double-to-float v0, v0

    const v1, 0x3a83126f    # 0.001f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    .line 33
    :cond_15f
    :goto_15f
    return v12
.end method

.method private static onCircle(FFFZ)F
    .registers 4

    .line 102
    if-eqz p3, :cond_7

    invoke-static {p2}, Ldev/android/dynamicisland/island/graphics/Metaball;->cos(F)F

    move-result p2

    goto :goto_b

    :cond_7
    invoke-static {p2}, Ldev/android/dynamicisland/island/graphics/Metaball;->sin(F)F

    move-result p2

    :goto_b
    mul-float/2addr p2, p1

    add-float/2addr p0, p2

    return p0
.end method

.method private static overlapAngle(FFF)F
    .registers 5

    .line 93
    mul-float v0, p0, p0

    mul-float v1, p2, p2

    add-float/2addr v0, v1

    mul-float/2addr p1, p1

    sub-float/2addr v0, p1

    const/high16 p1, 0x40000000    # 2.0f

    mul-float/2addr p0, p1

    mul-float/2addr p0, p2

    div-float/2addr v0, p0

    invoke-static {v0}, Ldev/android/dynamicisland/island/graphics/Metaball;->clampUnit(F)F

    move-result p0

    float-to-double p0, p0

    invoke-static {p0, p1}, Ljava/lang/Math;->acos(D)D

    move-result-wide p0

    double-to-float p0, p0

    return p0
.end method

.method private static sin(F)F
    .registers 3

    .line 114
    float-to-double v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float p0, v0

    return p0
.end method
