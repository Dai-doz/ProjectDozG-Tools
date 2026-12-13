.class public final Ldev/android/dynamicisland/xposed/hooks/DarkRemote;
.super Ljava/lang/Object;
.source "DarkRemote.java"


# static fields
.field public static final CARD_BACKGROUND:I = -0xdfdfdc

.field private static final LIGHTNESS_STEP:F = 0.01f

.field private static final MAX_SATURATION:F = 0.7f

.field public static final MIN_CONTRAST:F = 4.5f

.field private static final TARGET_CONTRAST:F = 7.0f


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    return-void
.end method

.method public static contrast(II)F
    .registers 7

    .line 71
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr v0, v1

    .line 72
    nop

    .line 73
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v3, v0

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 74
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v3

    add-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 75
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p0, v0

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v3

    add-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 72
    invoke-static {v1, v2, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    .line 76
    invoke-static {p0}, Ldev/android/dynamicisland/xposed/hooks/DarkRemote;->luminance(I)F

    move-result p0

    .line 77
    invoke-static {p1}, Ldev/android/dynamicisland/xposed/hooks/DarkRemote;->luminance(I)F

    move-result p1

    .line 78
    invoke-static {p0, p1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const v1, 0x3d4ccccd    # 0.05f

    add-float/2addr v0, v1

    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    add-float/2addr p0, v1

    div-float/2addr v0, p0

    return v0
.end method

.method private static fromHsl([FI)I
    .registers 10

    .line 117
    const/4 v0, 0x2

    aget v1, p0, v0

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v1, v2

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    sub-float v1, v3, v1

    const/4 v4, 0x1

    aget v4, p0, v4

    mul-float/2addr v1, v4

    .line 118
    const/4 v4, 0x0

    aget v5, p0, v4

    const/high16 v6, 0x42700000    # 60.0f

    div-float/2addr v5, v6

    rem-float/2addr v5, v2

    sub-float/2addr v5, v3

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    sub-float/2addr v3, v5

    mul-float/2addr v3, v1

    .line 119
    aget v0, p0, v0

    div-float v2, v1, v2

    sub-float/2addr v0, v2

    .line 123
    aget p0, p0, v4

    div-float/2addr p0, v6

    float-to-int p0, p0

    rem-int/lit8 p0, p0, 0x6

    .line 124
    const/4 v2, 0x0

    packed-switch p0, :pswitch_data_64

    .line 141
    goto :goto_4b

    .line 138
    :pswitch_31
    nop

    .line 139
    move v7, v3

    move v3, v1

    move v1, v7

    goto :goto_4b

    .line 135
    :pswitch_36
    nop

    .line 136
    move v7, v3

    move v3, v1

    move v1, v2

    move v2, v7

    goto :goto_4b

    .line 132
    :pswitch_3c
    nop

    .line 133
    move v7, v2

    move v2, v1

    move v1, v7

    goto :goto_4b

    .line 129
    :pswitch_41
    nop

    .line 130
    move v7, v2

    move v2, v1

    move v1, v3

    move v3, v7

    goto :goto_4b

    .line 126
    :pswitch_47
    nop

    .line 127
    move v7, v3

    move v3, v2

    move v2, v7

    .line 144
    :goto_4b
    add-float/2addr v1, v0

    const/high16 p0, 0x437f0000    # 255.0f

    mul-float/2addr v1, p0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    add-float/2addr v2, v0

    mul-float/2addr v2, p0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-float/2addr v3, v0

    mul-float/2addr v3, p0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {p1, v1, v2, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0

    :pswitch_data_64
    .packed-switch 0x0
        :pswitch_47
        :pswitch_41
        :pswitch_3c
        :pswitch_36
        :pswitch_31
    .end packed-switch
.end method

.method public static lift(I)I
    .registers 2

    .line 46
    const v0, -0xdfdfdc

    invoke-static {p0, v0}, Ldev/android/dynamicisland/xposed/hooks/DarkRemote;->lift(II)I

    move-result p0

    return p0
.end method

.method public static lift(II)I
    .registers 8

    .line 51
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    if-eqz v0, :cond_52

    invoke-static {p0, p1}, Ldev/android/dynamicisland/xposed/hooks/DarkRemote;->contrast(II)F

    move-result v0

    const/high16 v1, 0x40900000    # 4.5f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_11

    goto :goto_52

    .line 54
    :cond_11
    const/4 v0, 0x3

    new-array v0, v0, [F

    .line 55
    invoke-static {p0, v0}, Ldev/android/dynamicisland/xposed/hooks/DarkRemote;->toHsl(I[F)V

    .line 56
    const/4 v1, 0x1

    aget v2, v0, v1

    const v3, 0x3f333333    # 0.7f

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    aput v2, v0, v1

    .line 57
    nop

    .line 58
    const/4 v1, 0x2

    aget v2, v0, v1

    :goto_27
    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v4, v2, v3

    if-gtz v4, :cond_47

    .line 59
    aput v2, v0, v1

    .line 60
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v3

    invoke-static {v0, v3}, Ldev/android/dynamicisland/xposed/hooks/DarkRemote;->fromHsl([FI)I

    move-result v3

    .line 61
    invoke-static {v3, p1}, Ldev/android/dynamicisland/xposed/hooks/DarkRemote;->contrast(II)F

    move-result v4

    const/high16 v5, 0x40e00000    # 7.0f

    cmpl-float v4, v4, v5

    if-ltz v4, :cond_42

    .line 62
    return v3

    .line 58
    :cond_42
    const v3, 0x3c23d70a    # 0.01f

    add-float/2addr v2, v3

    goto :goto_27

    .line 65
    :cond_47
    aput v3, v0, v1

    .line 66
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result p0

    invoke-static {v0, p0}, Ldev/android/dynamicisland/xposed/hooks/DarkRemote;->fromHsl([FI)I

    move-result p0

    return p0

    .line 52
    :cond_52
    :goto_52
    return p0
.end method

.method public static lighten(Landroid/view/View;)V
    .registers 4

    .line 29
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_18

    .line 30
    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    .line 31
    invoke-virtual {v0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v1

    invoke-static {v1}, Ldev/android/dynamicisland/xposed/hooks/DarkRemote;->lift(I)I

    move-result v1

    .line 32
    invoke-virtual {v0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v2

    if-eq v1, v2, :cond_18

    .line 33
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 36
    :cond_18
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2f

    .line 37
    check-cast p0, Landroid/view/ViewGroup;

    .line 38
    const/4 v0, 0x0

    :goto_1f
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2f

    .line 39
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Ldev/android/dynamicisland/xposed/hooks/DarkRemote;->lighten(Landroid/view/View;)V

    .line 38
    add-int/lit8 v0, v0, 0x1

    goto :goto_1f

    .line 42
    :cond_2f
    return-void
.end method

.method private static linear(I)F
    .registers 5

    .line 86
    int-to-float p0, p0

    const/high16 v0, 0x437f0000    # 255.0f

    div-float/2addr p0, v0

    .line 87
    const v0, 0x3d20e411    # 0.03928f

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_10

    const v0, 0x414eb852    # 12.92f

    div-float/2addr p0, v0

    goto :goto_23

    :cond_10
    const v0, 0x3d6147ae    # 0.055f

    add-float/2addr p0, v0

    const v0, 0x3f870a3d    # 1.055f

    div-float/2addr p0, v0

    float-to-double v0, p0

    const-wide v2, 0x4003333340000000L    # 2.4000000953674316

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-float p0, v0

    :goto_23
    return p0
.end method

.method private static luminance(I)F
    .registers 4

    .line 82
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {v0}, Ldev/android/dynamicisland/xposed/hooks/DarkRemote;->linear(I)F

    move-result v0

    const v1, 0x3e59b3d0    # 0.2126f

    mul-float/2addr v0, v1

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {v1}, Ldev/android/dynamicisland/xposed/hooks/DarkRemote;->linear(I)F

    move-result v1

    const v2, 0x3f371759    # 0.7152f

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    invoke-static {p0}, Ldev/android/dynamicisland/xposed/hooks/DarkRemote;->linear(I)F

    move-result p0

    const v1, 0x3d93dd98    # 0.0722f

    mul-float/2addr p0, v1

    add-float/2addr v0, p0

    return v0
.end method

.method private static toHsl(I[F)V
    .registers 11

    .line 91
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr v0, v1

    .line 92
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    .line 93
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p0, v1

    .line 94
    invoke-static {v2, p0}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 95
    invoke-static {v2, p0}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 96
    add-float v4, v1, v3

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    .line 97
    nop

    .line 98
    nop

    .line 99
    sub-float v3, v1, v3

    .line 100
    const/4 v6, 0x0

    cmpl-float v7, v3, v6

    if-lez v7, :cond_63

    .line 101
    mul-float v6, v4, v5

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    sub-float/2addr v7, v6

    div-float v6, v3, v7

    .line 102
    cmpl-float v7, v1, v0

    if-nez v7, :cond_48

    .line 103
    sub-float/2addr v2, p0

    div-float/2addr v2, v3

    const/high16 p0, 0x40c00000    # 6.0f

    rem-float/2addr v2, p0

    goto :goto_57

    .line 104
    :cond_48
    cmpl-float v1, v1, v2

    if-nez v1, :cond_51

    .line 105
    sub-float/2addr p0, v0

    div-float/2addr p0, v3

    add-float v2, p0, v5

    goto :goto_57

    .line 107
    :cond_51
    sub-float/2addr v0, v2

    div-float/2addr v0, v3

    const/high16 p0, 0x40800000    # 4.0f

    add-float v2, v0, p0

    .line 109
    :goto_57
    const/high16 p0, 0x42700000    # 60.0f

    mul-float/2addr v2, p0

    const/high16 p0, 0x43b40000    # 360.0f

    add-float/2addr v2, p0

    rem-float p0, v2, p0

    move v8, v6

    move v6, p0

    move p0, v8

    goto :goto_64

    .line 100
    :cond_63
    move p0, v6

    .line 111
    :goto_64
    const/4 v0, 0x0

    aput v6, p1, v0

    .line 112
    const/4 v0, 0x1

    aput p0, p1, v0

    .line 113
    const/4 p0, 0x2

    aput v4, p1, p0

    .line 114
    return-void
.end method
