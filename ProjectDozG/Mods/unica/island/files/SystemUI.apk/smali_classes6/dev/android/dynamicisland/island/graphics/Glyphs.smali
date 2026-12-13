.class public final Ldev/android/dynamicisland/island/graphics/Glyphs;
.super Ljava/lang/Object;
.source "Glyphs.java"


# static fields
.field static final BOLT:I = 0x5

.field private static final BOLT_POINTS:[F

.field public static final CHECK:I = 0xc

.field public static final COPY:I = 0xb

.field public static final HANGUP:I = 0x9

.field static final MIC:I = 0x7

.field static final MIC_OFF:I = 0x8

.field public static final NEXT:I = 0x4

.field private static final PATH:Landroid/graphics/Path;

.field public static final PAUSE:I = 0x2

.field public static final PLAY:I = 0x1

.field public static final POWER:I = 0xd

.field public static final PREV:I = 0x3

.field private static final R:Landroid/graphics/RectF;

.field public static final SPEAKER:I = 0xa

.field private static final SPEAKER_CONE:[F

.field static final STOP:I = 0x6

.field private static final WAVE_REACH:[F


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 31
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Ldev/android/dynamicisland/island/graphics/Glyphs;->PATH:Landroid/graphics/Path;

    .line 32
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/android/dynamicisland/island/graphics/Glyphs;->R:Landroid/graphics/RectF;

    .line 35
    const/16 v0, 0xc

    new-array v1, v0, [F

    fill-array-data v1, :array_28

    sput-object v1, Ldev/android/dynamicisland/island/graphics/Glyphs;->BOLT_POINTS:[F

    .line 38
    new-array v0, v0, [F

    fill-array-data v0, :array_44

    sput-object v0, Ldev/android/dynamicisland/island/graphics/Glyphs;->SPEAKER_CONE:[F

    .line 42
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_60

    sput-object v0, Ldev/android/dynamicisland/island/graphics/Glyphs;->WAVE_REACH:[F

    return-void

    nop

    :array_28
    .array-data 4
        0x3f147ae1    # 0.58f
        0x3d23d70a    # 0.04f
        0x3e4ccccd    # 0.2f
        0x3f0f5c29    # 0.56f
        0x3ef0a3d7    # 0.47f
        0x3f0f5c29    # 0.56f
        0x3ecccccd    # 0.4f
        0x3f75c28f    # 0.96f
        0x3f4ccccd    # 0.8f
        0x3ed70a3d    # 0.42f
        0x3f07ae14    # 0.53f
        0x3ed70a3d    # 0.42f
    .end array-data

    :array_44
    .array-data 4
        0x0
        -0x41fae148    # -0.13f
        0x3e2e147b    # 0.17f
        -0x41fae148    # -0.13f
        0x3ecccccd    # 0.4f
        -0x4147ae14    # -0.36f
        0x3ecccccd    # 0.4f
        0x3eb851ec    # 0.36f
        0x3e2e147b    # 0.17f
        0x3e051eb8    # 0.13f
        0x0
        0x3e051eb8    # 0.13f
    .end array-data

    :array_60
    .array-data 4
        0x3e4ccccd    # 0.2f
        0x3ecccccd    # 0.4f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    return-void
.end method

.method private static bolt(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V
    .registers 7

    .line 155
    sget-object v0, Ldev/android/dynamicisland/island/graphics/Glyphs;->BOLT_POINTS:[F

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v1, p3

    sub-float/2addr p1, v1

    sub-float/2addr p2, v1

    invoke-static {v0, p1, p2, p3}, Ldev/android/dynamicisland/island/graphics/Glyphs;->polygon([FFFF)V

    .line 156
    invoke-static {p0, p4, p3}, Ldev/android/dynamicisland/island/graphics/Glyphs;->fillSoftened(Landroid/graphics/Canvas;Landroid/graphics/Paint;F)V

    .line 157
    return-void
.end method

.method private static check(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V
    .registers 8

    .line 223
    const v0, 0x3e051eb8    # 0.13f

    mul-float/2addr v0, p3

    invoke-static {p4, v0}, Ldev/android/dynamicisland/island/graphics/Glyphs;->strokeRound(Landroid/graphics/Paint;F)V

    .line 224
    sget-object v0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 225
    sget-object v0, Ldev/android/dynamicisland/island/graphics/Glyphs;->PATH:Landroid/graphics/Path;

    const v1, 0x3eae147b    # 0.34f

    mul-float/2addr v1, p3

    sub-float v1, p1, v1

    const v2, 0x3ca3d70a    # 0.02f

    mul-float/2addr v2, p3

    add-float/2addr v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 226
    sget-object v0, Ldev/android/dynamicisland/island/graphics/Glyphs;->PATH:Landroid/graphics/Path;

    const v1, 0x3dcccccd    # 0.1f

    mul-float/2addr v1, p3

    sub-float v1, p1, v1

    const v2, 0x3e851eb8    # 0.26f

    mul-float/2addr v2, p3

    add-float/2addr v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 227
    sget-object v0, Ldev/android/dynamicisland/island/graphics/Glyphs;->PATH:Landroid/graphics/Path;

    const v1, 0x3eb851ec    # 0.36f

    mul-float/2addr v1, p3

    add-float/2addr p1, v1

    const v1, 0x3e75c28f    # 0.24f

    mul-float/2addr p3, v1

    sub-float/2addr p2, p3

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 228
    sget-object p1, Ldev/android/dynamicisland/island/graphics/Glyphs;->PATH:Landroid/graphics/Path;

    invoke-virtual {p0, p1, p4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 229
    sget-object p0, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {p4, p0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 230
    return-void
.end method

.method private static copy(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V
    .registers 12

    .line 210
    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr v0, p3

    .line 211
    const v1, 0x3dcccccd    # 0.1f

    mul-float/2addr v1, p3

    .line 212
    const v2, 0x3eb851ec    # 0.36f

    mul-float/2addr v2, p3

    .line 213
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p4, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 214
    const v3, 0x3dae147b    # 0.085f

    mul-float/2addr p3, v3

    invoke-virtual {p4, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 215
    sget-object p3, Ldev/android/dynamicisland/island/graphics/Glyphs;->R:Landroid/graphics/RectF;

    sub-float v3, p1, v2

    sub-float v4, p2, v2

    add-float v5, v3, v0

    add-float v6, v4, v0

    invoke-virtual {p3, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 216
    sget-object p3, Ldev/android/dynamicisland/island/graphics/Glyphs;->R:Landroid/graphics/RectF;

    invoke-virtual {p0, p3, v1, v1, p4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 217
    sget-object p3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p4, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 218
    sget-object p3, Ldev/android/dynamicisland/island/graphics/Glyphs;->R:Landroid/graphics/RectF;

    add-float/2addr p1, v2

    sub-float v3, p1, v0

    add-float/2addr p2, v2

    sub-float v0, p2, v0

    invoke-virtual {p3, v3, v0, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 219
    sget-object p1, Ldev/android/dynamicisland/island/graphics/Glyphs;->R:Landroid/graphics/RectF;

    invoke-virtual {p0, p1, v1, v1, p4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 220
    return-void
.end method

.method public static draw(Landroid/graphics/Canvas;IFFFLandroid/graphics/Paint;)V
    .registers 12

    .line 49
    sget-object v0, Ldev/android/dynamicisland/island/graphics/Glyphs;->PATH:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 50
    packed-switch p1, :pswitch_data_80

    move-object v5, p5

    goto/16 :goto_75

    .line 88
    :pswitch_b
    invoke-static {p0, p2, p3, p4, p5}, Ldev/android/dynamicisland/island/graphics/Glyphs;->power(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V

    .line 89
    move-object v5, p5

    goto/16 :goto_75

    .line 85
    :pswitch_11
    invoke-static {p0, p2, p3, p4, p5}, Ldev/android/dynamicisland/island/graphics/Glyphs;->check(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V

    .line 86
    move-object v5, p5

    goto/16 :goto_75

    .line 82
    :pswitch_17
    invoke-static {p0, p2, p3, p4, p5}, Ldev/android/dynamicisland/island/graphics/Glyphs;->copy(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V

    .line 83
    move-object v5, p5

    goto/16 :goto_75

    .line 79
    :pswitch_1d
    invoke-static {p0, p2, p3, p4, p5}, Ldev/android/dynamicisland/island/graphics/Glyphs;->speaker(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V

    .line 80
    move-object v5, p5

    goto/16 :goto_75

    .line 76
    :pswitch_23
    invoke-static {p0, p2, p3, p4, p5}, Ldev/android/dynamicisland/island/graphics/Glyphs;->hangup(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V

    .line 77
    move-object v5, p5

    goto/16 :goto_75

    .line 73
    :pswitch_29
    const/4 p1, 0x1

    invoke-static/range {p0 .. p5}, Ldev/android/dynamicisland/island/graphics/Glyphs;->mic(Landroid/graphics/Canvas;ZFFFLandroid/graphics/Paint;)V

    .line 74
    move-object v5, p5

    goto/16 :goto_75

    .line 70
    :pswitch_30
    move-object v0, p0

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    const/4 v1, 0x0

    invoke-static/range {v0 .. v5}, Ldev/android/dynamicisland/island/graphics/Glyphs;->mic(Landroid/graphics/Canvas;ZFFFLandroid/graphics/Paint;)V

    .line 71
    goto/16 :goto_75

    .line 67
    :pswitch_3b
    move-object v0, p0

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-static {v0, v2, v3, v4, v5}, Ldev/android/dynamicisland/island/graphics/Glyphs;->stop(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V

    .line 68
    goto :goto_75

    .line 64
    :pswitch_44
    move-object v0, p0

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-static {v0, v2, v3, v4, v5}, Ldev/android/dynamicisland/island/graphics/Glyphs;->bolt(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V

    .line 65
    goto :goto_75

    .line 61
    :pswitch_4d
    move-object v0, p0

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static/range {v0 .. v5}, Ldev/android/dynamicisland/island/graphics/Glyphs;->skip(Landroid/graphics/Canvas;FFFFLandroid/graphics/Paint;)V

    .line 62
    goto :goto_75

    .line 58
    :pswitch_58
    move-object v0, p0

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    const/high16 v1, -0x40800000    # -1.0f

    invoke-static/range {v0 .. v5}, Ldev/android/dynamicisland/island/graphics/Glyphs;->skip(Landroid/graphics/Canvas;FFFFLandroid/graphics/Paint;)V

    .line 59
    goto :goto_75

    .line 55
    :pswitch_63
    move-object v0, p0

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-static {v0, v2, v3, v4, v5}, Ldev/android/dynamicisland/island/graphics/Glyphs;->pause(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V

    .line 56
    goto :goto_75

    .line 52
    :pswitch_6c
    move-object v0, p0

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-static {v0, v2, v3, v4, v5}, Ldev/android/dynamicisland/island/graphics/Glyphs;->play(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V

    .line 53
    nop

    .line 93
    :goto_75
    sget-object p0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, p0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 94
    const/4 p0, 0x0

    invoke-virtual {v5, p0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 95
    return-void

    nop

    :pswitch_data_80
    .packed-switch 0x1
        :pswitch_6c
        :pswitch_63
        :pswitch_58
        :pswitch_4d
        :pswitch_44
        :pswitch_3b
        :pswitch_30
        :pswitch_29
        :pswitch_23
        :pswitch_1d
        :pswitch_17
        :pswitch_11
        :pswitch_b
    .end packed-switch
.end method

.method private static fillSoftened(Landroid/graphics/Canvas;Landroid/graphics/Paint;F)V
    .registers 4

    .line 234
    sget-object v0, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 235
    sget-object v0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 236
    const v0, 0x3d75c28f    # 0.06f

    mul-float/2addr p2, v0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 237
    sget-object p2, Ldev/android/dynamicisland/island/graphics/Glyphs;->PATH:Landroid/graphics/Path;

    invoke-virtual {p0, p2, p1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 238
    return-void
.end method

.method private static hangup(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V
    .registers 16

    .line 182
    const v0, 0x3e2e147b    # 0.17f

    mul-float/2addr v0, p3

    invoke-static {p4, v0}, Ldev/android/dynamicisland/island/graphics/Glyphs;->strokeRound(Landroid/graphics/Paint;F)V

    .line 183
    sget-object v0, Ldev/android/dynamicisland/island/graphics/Glyphs;->R:Landroid/graphics/RectF;

    const v1, 0x3ed70a3d    # 0.42f

    mul-float/2addr v1, p3

    sub-float v2, p1, v1

    const v3, 0x3e23d70a    # 0.16f

    mul-float/2addr v3, p3

    sub-float v3, p2, v3

    add-float/2addr v1, p1

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v4, p3

    add-float/2addr v4, p2

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 184
    sget-object v6, Ldev/android/dynamicisland/island/graphics/Glyphs;->R:Landroid/graphics/RectF;

    const/high16 v8, 0x430c0000    # 140.0f

    const/4 v9, 0x0

    const/high16 v7, 0x43480000    # 200.0f

    move-object v5, p0

    move-object v10, p4

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 185
    const v0, 0x3e4ccccd    # 0.2f

    mul-float/2addr v0, p3

    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 186
    const v0, 0x3dcccccd    # 0.1f

    mul-float v6, p3, v0

    add-float/2addr p2, v6

    .line 187
    const/high16 v0, -0x40800000    # -1.0f

    move v7, v0

    :goto_39
    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, v7, v0

    if-gtz v0, :cond_5d

    .line 188
    mul-float v0, v7, p3

    const v1, 0x3ecccccd    # 0.4f

    mul-float/2addr v1, v0

    add-float/2addr v1, p1

    const v2, 0x3ca3d70a    # 0.02f

    mul-float/2addr v2, p3

    sub-float v2, p2, v2

    const v3, 0x3eb851ec    # 0.36f

    mul-float/2addr v0, v3

    add-float v3, p1, v0

    add-float v4, p2, v6

    move-object v0, p0

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 187
    const/high16 v0, 0x40000000    # 2.0f

    add-float/2addr v7, v0

    goto :goto_39

    .line 191
    :cond_5d
    sget-object p0, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {p4, p0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 192
    return-void
.end method

.method private static mic(Landroid/graphics/Canvas;ZFFFLandroid/graphics/Paint;)V
    .registers 13

    .line 167
    sget-object v0, Ldev/android/dynamicisland/island/graphics/Glyphs;->R:Landroid/graphics/RectF;

    const v1, 0x3e23d70a    # 0.16f

    mul-float/2addr v1, p4

    sub-float v2, p2, v1

    const v3, 0x3eeb851f    # 0.46f

    mul-float/2addr v3, p4

    sub-float v3, p3, v3

    add-float v4, p2, v1

    const v6, 0x3df5c28f    # 0.12f

    mul-float/2addr v6, p4

    add-float/2addr v6, p3

    invoke-virtual {v0, v2, v3, v4, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 168
    sget-object v0, Ldev/android/dynamicisland/island/graphics/Glyphs;->R:Landroid/graphics/RectF;

    invoke-virtual {p0, v0, v1, v1, p5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 169
    const v0, 0x3dae147b    # 0.085f

    mul-float/2addr v0, p4

    invoke-static {p5, v0}, Ldev/android/dynamicisland/island/graphics/Glyphs;->strokeRound(Landroid/graphics/Paint;F)V

    .line 170
    sget-object v0, Ldev/android/dynamicisland/island/graphics/Glyphs;->R:Landroid/graphics/RectF;

    const v1, 0x3e99999a    # 0.3f

    mul-float/2addr v1, p4

    sub-float v3, p2, v1

    const v4, 0x3e75c28f    # 0.24f

    mul-float/2addr v4, p4

    sub-float v4, p3, v4

    add-float/2addr v1, p2

    const v6, 0x3e8a3d71    # 0.27f

    mul-float/2addr v6, p4

    add-float/2addr v6, p3

    invoke-virtual {v0, v3, v4, v1, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 171
    sget-object v1, Ldev/android/dynamicisland/island/graphics/Glyphs;->R:Landroid/graphics/RectF;

    const/high16 v3, 0x43340000    # 180.0f

    const/4 v4, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 172
    const v0, 0x3ed70a3d    # 0.42f

    mul-float/2addr v0, p4

    add-float v4, p3, v0

    move v3, p2

    move-object v0, p0

    move v1, p2

    move v2, v6

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 173
    const v0, 0x3e19999a    # 0.15f

    mul-float/2addr v0, p4

    sub-float v1, p2, v0

    const v2, 0x3ee147ae    # 0.44f

    mul-float v6, p4, v2

    add-float v2, p3, v6

    add-float v3, p2, v0

    move v4, v2

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 174
    if-eqz p1, :cond_7a

    .line 175
    const v0, 0x3ecccccd    # 0.4f

    mul-float/2addr v0, p4

    sub-float v1, p2, v0

    sub-float v3, p3, v6

    add-float/2addr v0, p2

    move-object v5, p5

    move v4, v2

    move v2, v3

    move v3, v0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 177
    :cond_7a
    sget-object v0, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {p5, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 178
    return-void
.end method

.method private static pause(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V
    .registers 11

    .line 122
    const/high16 v0, 0x40000000    # 2.0f

    div-float v1, p3, v0

    .line 123
    const v2, 0x3e6147ae    # 0.22f

    mul-float/2addr v2, p3

    .line 124
    const v3, 0x3e3851ec    # 0.18f

    mul-float/2addr p3, v3

    div-float/2addr p3, v0

    .line 125
    const v0, 0x3eb33333    # 0.35f

    mul-float/2addr v0, v2

    .line 126
    const v3, 0x3f4ccccd    # 0.8f

    mul-float/2addr v1, v3

    sub-float v3, p2, v1

    .line 127
    add-float/2addr p2, v1

    .line 128
    sget-object v1, Ldev/android/dynamicisland/island/graphics/Glyphs;->R:Landroid/graphics/RectF;

    sub-float v4, p1, p3

    sub-float v5, v4, v2

    invoke-virtual {v1, v5, v3, v4, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 129
    sget-object v1, Ldev/android/dynamicisland/island/graphics/Glyphs;->R:Landroid/graphics/RectF;

    invoke-virtual {p0, v1, v0, v0, p4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 130
    sget-object v1, Ldev/android/dynamicisland/island/graphics/Glyphs;->R:Landroid/graphics/RectF;

    add-float/2addr p1, p3

    add-float/2addr v2, p1

    invoke-virtual {v1, p1, v3, v2, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 131
    sget-object p1, Ldev/android/dynamicisland/island/graphics/Glyphs;->R:Landroid/graphics/RectF;

    invoke-virtual {p0, p1, v0, v0, p4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 132
    return-void
.end method

.method private static play(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V
    .registers 9

    .line 111
    const/high16 v0, 0x40000000    # 2.0f

    div-float v0, p3, v0

    .line 112
    const v1, 0x3f47ae14    # 0.78f

    mul-float/2addr v1, p3

    .line 113
    const v2, 0x3ec28f5c    # 0.38f

    mul-float/2addr v2, v1

    sub-float/2addr p1, v2

    .line 114
    sget-object v2, Ldev/android/dynamicisland/island/graphics/Glyphs;->PATH:Landroid/graphics/Path;

    const v3, 0x3f51eb85    # 0.82f

    mul-float/2addr v0, v3

    sub-float v3, p2, v0

    invoke-virtual {v2, p1, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 115
    sget-object v2, Ldev/android/dynamicisland/island/graphics/Glyphs;->PATH:Landroid/graphics/Path;

    const v3, 0x3f5c28f6    # 0.86f

    mul-float/2addr v1, v3

    add-float/2addr v1, p1

    invoke-virtual {v2, v1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 116
    sget-object v1, Ldev/android/dynamicisland/island/graphics/Glyphs;->PATH:Landroid/graphics/Path;

    add-float/2addr p2, v0

    invoke-virtual {v1, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 117
    sget-object p1, Ldev/android/dynamicisland/island/graphics/Glyphs;->PATH:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    .line 118
    invoke-static {p0, p4, p3}, Ldev/android/dynamicisland/island/graphics/Glyphs;->fillSoftened(Landroid/graphics/Canvas;Landroid/graphics/Paint;F)V

    .line 119
    return-void
.end method

.method private static polygon([FFFF)V
    .registers 8

    .line 248
    const/4 v0, 0x0

    :goto_1
    array-length v1, p0

    if-ge v0, v1, :cond_1e

    .line 249
    aget v1, p0, v0

    mul-float/2addr v1, p3

    add-float/2addr v1, p1

    .line 250
    add-int/lit8 v2, v0, 0x1

    aget v2, p0, v2

    mul-float/2addr v2, p3

    add-float/2addr v2, p2

    .line 251
    if-nez v0, :cond_16

    .line 252
    sget-object v3, Ldev/android/dynamicisland/island/graphics/Glyphs;->PATH:Landroid/graphics/Path;

    invoke-virtual {v3, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_1b

    .line 254
    :cond_16
    sget-object v3, Ldev/android/dynamicisland/island/graphics/Glyphs;->PATH:Landroid/graphics/Path;

    invoke-virtual {v3, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 248
    :goto_1b
    add-int/lit8 v0, v0, 0x2

    goto :goto_1

    .line 257
    :cond_1e
    sget-object p0, Ldev/android/dynamicisland/island/graphics/Glyphs;->PATH:Landroid/graphics/Path;

    invoke-virtual {p0}, Landroid/graphics/Path;->close()V

    .line 258
    return-void
.end method

.method private static power(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V
    .registers 12

    .line 99
    const v0, 0x3df5c28f    # 0.12f

    mul-float/2addr v0, p3

    .line 100
    const v1, 0x3eb851ec    # 0.36f

    mul-float/2addr v1, p3

    .line 101
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p4, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 102
    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 103
    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 104
    sget-object v0, Ldev/android/dynamicisland/island/graphics/Glyphs;->R:Landroid/graphics/RectF;

    sub-float v2, p1, v1

    sub-float v3, p2, v1

    const v4, 0x3d23d70a    # 0.04f

    mul-float/2addr v4, p3

    add-float/2addr v3, v4

    add-float v6, p1, v1

    add-float/2addr v1, p2

    add-float/2addr v1, v4

    invoke-virtual {v0, v2, v3, v6, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 105
    sget-object v1, Ldev/android/dynamicisland/island/graphics/Glyphs;->R:Landroid/graphics/RectF;

    const/high16 v3, 0x43960000    # 300.0f

    const/4 v4, 0x0

    const/high16 v2, -0x3d900000    # -60.0f

    move-object v0, p0

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 106
    const v0, 0x3ee147ae    # 0.44f

    mul-float/2addr v0, p3

    sub-float v2, p2, v0

    const v0, 0x3d75c28f    # 0.06f

    mul-float/2addr v0, p3

    sub-float v4, p2, v0

    move v3, p1

    move-object v0, p0

    move v1, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 107
    sget-object v0, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 108
    return-void
.end method

.method private static skip(Landroid/graphics/Canvas;FFFFLandroid/graphics/Paint;)V
    .registers 12

    .line 136
    const/high16 v0, 0x40000000    # 2.0f

    div-float v1, p4, v0

    .line 137
    const v2, 0x3f051eb8    # 0.52f

    mul-float/2addr v2, p4

    div-float/2addr v2, v0

    .line 138
    const v3, 0x3f3851ec    # 0.72f

    mul-float/2addr v1, v3

    .line 139
    const v3, 0x3de147ae    # 0.11f

    mul-float/2addr v3, p4

    .line 140
    mul-float/2addr v2, p1

    add-float v4, p2, v2

    .line 141
    sub-float/2addr p2, v2

    .line 142
    sget-object v2, Ldev/android/dynamicisland/island/graphics/Glyphs;->PATH:Landroid/graphics/Path;

    sub-float v5, p3, v1

    invoke-virtual {v2, p2, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 143
    sget-object v2, Ldev/android/dynamicisland/island/graphics/Glyphs;->PATH:Landroid/graphics/Path;

    invoke-virtual {v2, v4, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 144
    sget-object v2, Ldev/android/dynamicisland/island/graphics/Glyphs;->PATH:Landroid/graphics/Path;

    add-float/2addr p3, v1

    invoke-virtual {v2, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 145
    sget-object p2, Ldev/android/dynamicisland/island/graphics/Glyphs;->PATH:Landroid/graphics/Path;

    invoke-virtual {p2}, Landroid/graphics/Path;->close()V

    .line 146
    invoke-static {p0, p5, p4}, Ldev/android/dynamicisland/island/graphics/Glyphs;->fillSoftened(Landroid/graphics/Canvas;Landroid/graphics/Paint;F)V

    .line 147
    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p5, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 148
    mul-float/2addr p1, v3

    const p2, 0x3f666666    # 0.9f

    mul-float/2addr p2, p1

    add-float/2addr v4, p2

    .line 149
    add-float/2addr p1, v4

    .line 150
    sget-object p2, Ldev/android/dynamicisland/island/graphics/Glyphs;->R:Landroid/graphics/RectF;

    invoke-static {v4, p1}, Ljava/lang/Math;->min(FF)F

    move-result p4

    invoke-static {v4, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {p2, p4, v5, p1, p3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 151
    sget-object p1, Ldev/android/dynamicisland/island/graphics/Glyphs;->R:Landroid/graphics/RectF;

    div-float/2addr v3, v0

    invoke-virtual {p0, p1, v3, v3, p5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 152
    return-void
.end method

.method private static speaker(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V
    .registers 14

    .line 196
    const v0, 0x3ed70a3d    # 0.42f

    mul-float/2addr v0, p3

    sub-float/2addr p1, v0

    .line 197
    sget-object v0, Ldev/android/dynamicisland/island/graphics/Glyphs;->SPEAKER_CONE:[F

    invoke-static {v0, p1, p2, p3}, Ldev/android/dynamicisland/island/graphics/Glyphs;->polygon([FFFF)V

    .line 198
    invoke-static {p0, p4, p3}, Ldev/android/dynamicisland/island/graphics/Glyphs;->fillSoftened(Landroid/graphics/Canvas;Landroid/graphics/Paint;F)V

    .line 199
    const v0, 0x3dae147b    # 0.085f

    mul-float/2addr v0, p3

    invoke-static {p4, v0}, Ldev/android/dynamicisland/island/graphics/Glyphs;->strokeRound(Landroid/graphics/Paint;F)V

    .line 200
    const v0, 0x3ecccccd    # 0.4f

    mul-float/2addr v0, p3

    add-float/2addr p1, v0

    .line 201
    sget-object v6, Ldev/android/dynamicisland/island/graphics/Glyphs;->WAVE_REACH:[F

    array-length v7, v6

    const/4 v0, 0x0

    move v8, v0

    :goto_1e
    if-ge v8, v7, :cond_3e

    aget v0, v6, v8

    .line 202
    sget-object v1, Ldev/android/dynamicisland/island/graphics/Glyphs;->R:Landroid/graphics/RectF;

    mul-float/2addr v0, p3

    sub-float v2, p1, v0

    sub-float v3, p2, v0

    add-float v4, p1, v0

    add-float/2addr v0, p2

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 203
    sget-object v1, Ldev/android/dynamicisland/island/graphics/Glyphs;->R:Landroid/graphics/RectF;

    const/high16 v3, 0x42c80000    # 100.0f

    const/4 v4, 0x0

    const/high16 v2, -0x3db80000    # -50.0f

    move-object v0, p0

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 201
    add-int/lit8 v8, v8, 0x1

    goto :goto_1e

    .line 205
    :cond_3e
    sget-object p0, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {p4, p0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 206
    return-void
.end method

.method private static stop(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V
    .registers 9

    .line 160
    const v0, 0x3eb851ec    # 0.36f

    mul-float/2addr v0, p3

    .line 161
    sget-object v1, Ldev/android/dynamicisland/island/graphics/Glyphs;->R:Landroid/graphics/RectF;

    sub-float v2, p1, v0

    sub-float v3, p2, v0

    add-float/2addr p1, v0

    add-float/2addr p2, v0

    invoke-virtual {v1, v2, v3, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 162
    sget-object p1, Ldev/android/dynamicisland/island/graphics/Glyphs;->R:Landroid/graphics/RectF;

    const p2, 0x3df5c28f    # 0.12f

    mul-float/2addr p3, p2

    invoke-virtual {p0, p1, p3, p3, p4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 163
    return-void
.end method

.method private static strokeRound(Landroid/graphics/Paint;F)V
    .registers 3

    .line 241
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 242
    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 243
    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 244
    return-void
.end method
