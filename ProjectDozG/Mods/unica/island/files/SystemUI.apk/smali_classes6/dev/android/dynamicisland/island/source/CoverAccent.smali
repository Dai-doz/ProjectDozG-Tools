.class final Ldev/android/dynamicisland/island/source/CoverAccent;
.super Ljava/lang/Object;
.source "CoverAccent.java"


# static fields
.field private static final BUCKET_WIDTH:F = 30.0f

.field private static final HUE_BUCKETS:I = 0xc

.field private static final LIFTED_VALUE:F = 0.85f

.field private static final MIN_SATURATION:F = 0.22f

.field private static final MIN_VALUE:F = 0.3f

.field private static final MIN_WEIGHT:F = 0.5f

.field private static final SAMPLE_SIZE:I = 0x18

.field private static final SATURATION_BOOST:F = 1.15f


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    return-void
.end method

.method static of(Landroid/graphics/Bitmap;)I
    .registers 20

    .line 30
    move-object/from16 v0, p0

    const/16 v2, 0x18

    const/4 v3, 0x1

    :try_start_5
    invoke-static {v0, v2, v2, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 31
    const/16 v4, 0xc

    new-array v5, v4, [F

    .line 32
    new-array v6, v4, [F

    .line 33
    new-array v7, v4, [F

    .line 34
    new-array v8, v4, [F

    .line 35
    const/4 v9, 0x3

    new-array v9, v9, [F

    .line 36
    const/4 v10, 0x0

    move v11, v10

    :goto_18
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    const/4 v13, 0x2

    if-ge v11, v12, :cond_94

    .line 37
    move v12, v10

    :goto_20
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v14

    if-ge v12, v14, :cond_8c

    .line 38
    invoke-virtual {v2, v12, v11}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v14

    .line 39
    invoke-static {v14, v9}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 40
    aget v15, v9, v3

    const v16, 0x3e6147ae    # 0.22f

    cmpg-float v15, v15, v16

    if-ltz v15, :cond_82

    aget v15, v9, v13

    const v16, 0x3e99999a    # 0.3f

    cmpg-float v15, v15, v16

    if-gez v15, :cond_44

    .line 41
    move/from16 v16, v3

    const/16 v18, -0x1

    goto :goto_86

    .line 43
    :cond_44
    aget v15, v9, v3

    aget v16, v9, v13

    mul-float v15, v15, v16

    .line 44
    aget v16, v9, v10
    :try_end_4c
    .catchall {:try_start_5 .. :try_end_4c} :catchall_ff

    const/high16 v17, 0x41f00000    # 30.0f

    const/16 v18, -0x1

    div-float v1, v16, v17

    float-to-int v1, v1

    move/from16 v16, v3

    const/16 v3, 0xb

    :try_start_57
    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 45
    aget v3, v5, v1

    add-float/2addr v3, v15

    aput v3, v5, v1

    .line 46
    aget v3, v6, v1

    invoke-static {v14}, Landroid/graphics/Color;->red(I)I

    move-result v10

    int-to-float v10, v10

    mul-float/2addr v10, v15

    add-float/2addr v3, v10

    aput v3, v6, v1

    .line 47
    aget v3, v7, v1

    invoke-static {v14}, Landroid/graphics/Color;->green(I)I

    move-result v10

    int-to-float v10, v10

    mul-float/2addr v10, v15

    add-float/2addr v3, v10

    aput v3, v7, v1

    .line 48
    aget v3, v8, v1

    invoke-static {v14}, Landroid/graphics/Color;->blue(I)I

    move-result v10

    int-to-float v10, v10

    mul-float/2addr v10, v15

    add-float/2addr v3, v10

    aput v3, v8, v1

    goto :goto_86

    .line 40
    :cond_82
    move/from16 v16, v3

    const/16 v18, -0x1

    .line 37
    :goto_86
    add-int/lit8 v12, v12, 0x1

    move/from16 v3, v16

    const/4 v10, 0x0

    goto :goto_20

    .line 36
    :cond_8c
    move/from16 v16, v3

    const/16 v18, -0x1

    add-int/lit8 v11, v11, 0x1

    const/4 v10, 0x0

    goto :goto_18

    .line 51
    :cond_94
    move/from16 v16, v3

    const/16 v18, -0x1

    if-eq v2, v0, :cond_a0

    .line 52
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_a0

    .line 69
    :catchall_9e
    move-exception v0

    goto :goto_102

    .line 54
    :cond_a0
    :goto_a0
    nop

    .line 55
    move/from16 v0, v16

    const/4 v10, 0x0

    :goto_a4
    if-ge v0, v4, :cond_b2

    .line 56
    aget v1, v5, v0

    aget v2, v5, v10

    cmpl-float v1, v1, v2

    if-lez v1, :cond_af

    .line 57
    move v10, v0

    .line 55
    :cond_af
    add-int/lit8 v0, v0, 0x1

    goto :goto_a4

    .line 60
    :cond_b2
    aget v0, v5, v10

    const/high16 v1, 0x3f000000    # 0.5f

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_bb

    .line 61
    return v18

    .line 63
    :cond_bb
    aget v0, v6, v10

    aget v1, v5, v10

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    aget v1, v7, v10

    aget v2, v5, v10

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    aget v2, v8, v10

    aget v3, v5, v10

    div-float/2addr v2, v3

    .line 64
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 63
    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    .line 65
    invoke-static {v0, v9}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 66
    aget v0, v9, v16

    const v1, 0x3f933333    # 1.15f

    mul-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    aput v0, v9, v16

    .line 67
    aget v0, v9, v13

    const v1, 0x3f59999a    # 0.85f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    aput v0, v9, v13

    .line 68
    invoke-static {v9}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    invoke-static {v0}, Ldev/android/dynamicisland/island/graphics/Colors;->readableOnBlack(I)I

    move-result v0
    :try_end_fe
    .catchall {:try_start_57 .. :try_end_fe} :catchall_9e

    return v0

    .line 69
    :catchall_ff
    move-exception v0

    const/16 v18, -0x1

    .line 70
    :goto_102
    return v18
.end method
