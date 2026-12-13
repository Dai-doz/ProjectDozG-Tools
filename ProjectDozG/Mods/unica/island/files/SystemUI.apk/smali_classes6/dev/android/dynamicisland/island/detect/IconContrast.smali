.class public final Ldev/android/dynamicisland/island/detect/IconContrast;
.super Ljava/lang/Object;
.source "IconContrast.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/island/detect/IconContrast$Stats;
    }
.end annotation


# static fields
.field private static final DISC:I

.field private static final LIGHT_LUMINANCE:F = 0.9f

.field private static final NEARLY_WHITE_RATIO:F = 0.86f

.field private static final OPAQUE_RATIO:F = 0.72f

.field private static final RENDER:I = 0x60

.field private static final SAMPLE:I = 0x18


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 26
    const/16 v0, 0x30

    const/16 v1, 0x2f

    const/16 v2, 0x26

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Ldev/android/dynamicisland/island/detect/IconContrast;->DISC:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    return-void
.end method

.method static analyze(Landroid/graphics/Bitmap;)Ldev/android/dynamicisland/island/detect/IconContrast$Stats;
    .registers 16

    .line 43
    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p0, :cond_b1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-lez v2, :cond_b1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-gtz v2, :cond_12

    goto/16 :goto_b1

    .line 46
    :cond_12
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    const/16 v3, 0x18

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 47
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 48
    nop

    .line 49
    nop

    .line 50
    move v4, v1

    move v5, v4

    move v6, v5

    :goto_29
    const/4 v7, 0x1

    if-ge v4, v3, :cond_97

    .line 51
    int-to-float v8, v4

    const/high16 v9, 0x3f000000    # 0.5f

    add-float/2addr v8, v9

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    int-to-float v10, v10

    mul-float/2addr v8, v10

    int-to-float v10, v3

    div-float/2addr v8, v10

    float-to-int v8, v8

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    sub-int/2addr v10, v7

    invoke-static {v8, v10}, Ldev/android/dynamicisland/island/detect/IconContrast;->clamp(II)I

    move-result v8

    .line 52
    move v10, v1

    :goto_43
    if-ge v10, v2, :cond_94

    .line 53
    int-to-float v11, v10

    add-float/2addr v11, v9

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    int-to-float v12, v12

    mul-float/2addr v11, v12

    int-to-float v12, v2

    div-float/2addr v11, v12

    float-to-int v11, v11

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    sub-int/2addr v12, v7

    invoke-static {v11, v12}, Ldev/android/dynamicisland/island/detect/IconContrast;->clamp(II)I

    move-result v11

    .line 54
    invoke-virtual {p0, v11, v8}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v11

    .line 55
    invoke-static {v11}, Landroid/graphics/Color;->alpha(I)I

    move-result v12

    const/16 v13, 0x28

    if-ge v12, v13, :cond_66

    .line 56
    goto :goto_91

    .line 58
    :cond_66
    add-int/lit8 v5, v5, 0x1

    .line 59
    invoke-static {v11}, Landroid/graphics/Color;->red(I)I

    move-result v12

    int-to-float v12, v12

    const v13, 0x3e59b3d0    # 0.2126f

    mul-float/2addr v12, v13

    invoke-static {v11}, Landroid/graphics/Color;->green(I)I

    move-result v13

    int-to-float v13, v13

    const v14, 0x3f371759    # 0.7152f

    mul-float/2addr v13, v14

    add-float/2addr v12, v13

    invoke-static {v11}, Landroid/graphics/Color;->blue(I)I

    move-result v11

    int-to-float v11, v11

    const v13, 0x3d93dd98    # 0.0722f

    mul-float/2addr v11, v13

    add-float/2addr v12, v11

    const/high16 v11, 0x437f0000    # 255.0f

    div-float/2addr v12, v11

    .line 60
    const v11, 0x3f666666    # 0.9f

    cmpl-float v11, v12, v11

    if-ltz v11, :cond_91

    .line 61
    add-int/lit8 v6, v6, 0x1

    .line 52
    :cond_91
    :goto_91
    add-int/lit8 v10, v10, 0x1

    goto :goto_43

    .line 50
    :cond_94
    add-int/lit8 v4, v4, 0x1

    goto :goto_29

    .line 65
    :cond_97
    int-to-float p0, v5

    mul-int/2addr v3, v2

    int-to-float v2, v3

    div-float v2, p0, v2

    .line 66
    if-nez v5, :cond_9f

    goto :goto_a1

    :cond_9f
    int-to-float v0, v6

    div-float/2addr v0, p0

    .line 67
    :goto_a1
    new-instance p0, Ldev/android/dynamicisland/island/detect/IconContrast$Stats;

    if-lez v5, :cond_ad

    const v3, 0x3f5c28f6    # 0.86f

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_ad

    move v1, v7

    :cond_ad
    invoke-direct {p0, v1, v2}, Ldev/android/dynamicisland/island/detect/IconContrast$Stats;-><init>(ZF)V

    return-object p0

    .line 44
    :cond_b1
    :goto_b1
    new-instance p0, Ldev/android/dynamicisland/island/detect/IconContrast$Stats;

    invoke-direct {p0, v1, v0}, Ldev/android/dynamicisland/island/detect/IconContrast$Stats;-><init>(ZF)V

    return-object p0
.end method

.method private static clamp(II)I
    .registers 3

    .line 127
    const/4 v0, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static onDisc(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 7

    .line 102
    const/16 v0, 0x60

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 103
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 104
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    .line 105
    sget v3, Ldev/android/dynamicisland/island/detect/IconContrast;->DISC:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 106
    new-instance v3, Landroid/graphics/RectF;

    const/4 v4, 0x0

    const/high16 v5, 0x42c00000    # 96.0f

    invoke-direct {v3, v4, v4, v5, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 107
    nop

    .line 108
    new-instance v2, Landroid/graphics/RectF;

    const v3, 0x42a8f5c3    # 84.48f

    const v4, 0x413851eb    # 11.5199995f

    invoke-direct {v2, v4, v4, v3, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance v3, Landroid/graphics/Paint;

    const/4 v4, 0x3

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v4, 0x0

    invoke-virtual {v1, p0, v4, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 110
    return-object v0
.end method

.method public static readable(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .registers 6

    .line 77
    if-nez p1, :cond_3

    .line 78
    return-object p2

    .line 80
    :cond_3
    invoke-static {p1}, Ldev/android/dynamicisland/island/detect/IconContrast;->render(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 81
    if-nez v0, :cond_a

    .line 82
    return-object p1

    .line 84
    :cond_a
    invoke-static {v0}, Ldev/android/dynamicisland/island/detect/IconContrast;->analyze(Landroid/graphics/Bitmap;)Ldev/android/dynamicisland/island/detect/IconContrast$Stats;

    move-result-object v1

    .line 85
    iget-boolean v2, v1, Ldev/android/dynamicisland/island/detect/IconContrast$Stats;->nearlyWhite:Z

    if-nez v2, :cond_13

    .line 86
    return-object p1

    .line 88
    :cond_13
    if-eqz p2, :cond_24

    .line 89
    invoke-static {p2}, Ldev/android/dynamicisland/island/detect/IconContrast;->render(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 90
    if-eqz v2, :cond_24

    invoke-static {v2}, Ldev/android/dynamicisland/island/detect/IconContrast;->analyze(Landroid/graphics/Bitmap;)Ldev/android/dynamicisland/island/detect/IconContrast$Stats;

    move-result-object v2

    iget-boolean v2, v2, Ldev/android/dynamicisland/island/detect/IconContrast$Stats;->nearlyWhite:Z

    if-nez v2, :cond_24

    .line 91
    return-object p2

    .line 94
    :cond_24
    iget p2, v1, Ldev/android/dynamicisland/island/detect/IconContrast$Stats;->visibleRatio:F

    const v1, 0x3f3851ec    # 0.72f

    cmpg-float p2, p2, v1

    if-gez p2, :cond_3b

    .line 95
    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {v0}, Ldev/android/dynamicisland/island/detect/IconContrast;->onDisc(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p2

    invoke-direct {p1, p0, p2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object p1

    .line 97
    :cond_3b
    return-object p1
.end method

.method private static render(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    .registers 5

    .line 115
    :try_start_0
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v0

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 116
    :cond_12
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v1, 0x60

    invoke-static {v1, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 117
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 118
    const/4 v3, 0x0

    invoke-virtual {p0, v3, v3, v1, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 119
    invoke-virtual {p0, v2}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_26
    .catchall {:try_start_0 .. :try_end_26} :catchall_27

    .line 120
    return-object v0

    .line 121
    :catchall_27
    move-exception p0

    .line 122
    const/4 p0, 0x0

    return-object p0
.end method
