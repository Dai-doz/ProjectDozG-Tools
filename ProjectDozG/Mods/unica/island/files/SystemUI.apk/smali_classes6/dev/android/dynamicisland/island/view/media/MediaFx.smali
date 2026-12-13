.class public final Ldev/android/dynamicisland/island/view/media/MediaFx;
.super Ljava/lang/Object;
.source "MediaFx.java"


# static fields
.field private static final ACCENT_FADE_MS:F = 500.0f

.field private static final BLUR_PASSES:I = 0x2

.field private static final BLUR_RADIUS:I = 0x3

.field private static final BLUR_SIZE:I = 0x18

.field private static final FLIP_DURATION_MS:F = 340.0f

.field private static final GLOW_RANGE:F = 0.27999997f

.field private static final MAX_FRAME_DT_S:F = 0.05f

.field private static final NEW_TONES_LEAD:F = 1.6f

.field private static final POSITION_JUMP_MS:J = 0x7d0L

.field private static final POSITION_SMOOTHING_S:F = 0.18f

.field private static final SEEK_PULSE_RATE:F = 2.3809524f


# instance fields
.field accentFrom:I

.field accentStart:J

.field accentTo:I

.field artCur:Landroid/graphics/drawable/Drawable;

.field artKey:Ljava/lang/Object;

.field artPrev:Landroid/graphics/drawable/Drawable;

.field final basePaint:Landroid/graphics/Paint;

.field final blobPaint:Landroid/graphics/Paint;

.field blurCur:Landroid/graphics/drawable/Drawable;

.field blurPrev:Landroid/graphics/drawable/Drawable;

.field flipStart:J

.field final glow:Ldev/android/dynamicisland/island/view/Tween;

.field final iconKey:Ljava/lang/Object;

.field lastAdvance:J

.field lastDt:F

.field lastFrameNanos:J

.field lastSeq:J

.field lastShown:J

.field private final owner:Ldev/android/dynamicisland/island/view/IslandView;

.field final phase:[F

.field posItem:Ldev/android/dynamicisland/island/model/IslandItem;

.field posOffset:F

.field primed:Z

.field public seekPhase:F

.field final setFrom:Ldev/android/dynamicisland/island/view/media/ToneSet;

.field final setTo:Ldev/android/dynamicisland/island/view/media/ToneSet;

.field final speed:Ldev/android/dynamicisland/island/view/Tween;


# direct methods
.method public constructor <init>(Ldev/android/dynamicisland/island/view/IslandView;)V
    .registers 5

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    iput-object p1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    .line 80
    const/4 p1, 0x3

    new-array p1, p1, [F

    iput-object p1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->phase:[F

    .line 81
    new-instance p1, Ldev/android/dynamicisland/island/view/Tween;

    const/high16 v0, 0x3f800000    # 1.0f

    const-wide/16 v1, 0x258

    invoke-direct {p1, v0, v1, v2}, Ldev/android/dynamicisland/island/view/Tween;-><init>(FJ)V

    iput-object p1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->speed:Ldev/android/dynamicisland/island/view/Tween;

    .line 82
    new-instance p1, Ldev/android/dynamicisland/island/view/Tween;

    invoke-direct {p1, v0, v1, v2}, Ldev/android/dynamicisland/island/view/Tween;-><init>(FJ)V

    iput-object p1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->glow:Ldev/android/dynamicisland/island/view/Tween;

    .line 83
    new-instance p1, Ldev/android/dynamicisland/island/view/media/ToneSet;

    invoke-direct {p1}, Ldev/android/dynamicisland/island/view/media/ToneSet;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->setFrom:Ldev/android/dynamicisland/island/view/media/ToneSet;

    .line 84
    new-instance p1, Ldev/android/dynamicisland/island/view/media/ToneSet;

    invoke-direct {p1}, Ldev/android/dynamicisland/island/view/media/ToneSet;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->setTo:Ldev/android/dynamicisland/island/view/media/ToneSet;

    .line 85
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->basePaint:Landroid/graphics/Paint;

    .line 86
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->blobPaint:Landroid/graphics/Paint;

    .line 88
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->basePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setDither(Z)V

    .line 89
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->blobPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setDither(Z)V

    .line 90
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->iconKey:Ljava/lang/Object;

    .line 91
    const-wide/16 v0, -0x154

    iput-wide v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->flipStart:J

    .line 92
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->lastShown:J

    .line 93
    return-void
.end method

.method private artKeyOf(Ldev/android/dynamicisland/island/model/IslandItem;)Ljava/lang/Object;
    .registers 3

    .line 137
    iget-object v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->art:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_7

    .line 138
    iget-object p1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->art:Landroid/graphics/Bitmap;

    return-object p1

    .line 140
    :cond_7
    iget-object p1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->cardImage:Landroid/graphics/drawable/Drawable;

    if-nez p1, :cond_d

    .line 141
    const/4 p1, 0x0

    return-object p1

    .line 143
    :cond_d
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->iconKey:Ljava/lang/Object;

    return-object p1
.end method

.method private boxBlur([I[IIIZ)V
    .registers 19

    .line 184
    move/from16 v0, p3

    move/from16 v1, p4

    const/4 v2, 0x0

    move v3, v2

    :goto_6
    if-ge v3, v0, :cond_65

    .line 185
    move v4, v2

    :goto_9
    if-ge v4, v0, :cond_62

    .line 186
    nop

    .line 187
    nop

    .line 188
    nop

    .line 189
    nop

    .line 190
    nop

    .line 191
    neg-int v5, v1

    move v6, v2

    move v7, v6

    move v8, v7

    move v9, v8

    move v10, v9

    :goto_16
    if-gt v5, v1, :cond_45

    .line 192
    add-int/lit8 v11, v0, -0x1

    add-int v12, v4, v5

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v11

    invoke-static {v2, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 193
    if-eqz p5, :cond_2c

    mul-int v12, v3, v0

    add-int/2addr v12, v11

    aget v11, p1, v12

    goto :goto_30

    :cond_2c
    mul-int/2addr v11, v0

    add-int/2addr v11, v3

    aget v11, p1, v11

    .line 194
    :goto_30
    ushr-int/lit8 v12, v11, 0x18

    add-int/2addr v6, v12

    .line 195
    shr-int/lit8 v12, v11, 0x10

    and-int/lit16 v12, v12, 0xff

    add-int/2addr v8, v12

    .line 196
    shr-int/lit8 v12, v11, 0x8

    and-int/lit16 v12, v12, 0xff

    add-int/2addr v9, v12

    .line 197
    and-int/lit16 v11, v11, 0xff

    add-int/2addr v10, v11

    .line 198
    add-int/lit8 v7, v7, 0x1

    .line 191
    add-int/lit8 v5, v5, 0x1

    goto :goto_16

    .line 200
    :cond_45
    div-int/2addr v6, v7

    shl-int/lit8 v5, v6, 0x18

    div-int/2addr v8, v7

    shl-int/lit8 v6, v8, 0x10

    or-int/2addr v5, v6

    div-int/2addr v9, v7

    shl-int/lit8 v6, v9, 0x8

    or-int/2addr v5, v6

    div-int/2addr v10, v7

    or-int/2addr v5, v10

    .line 201
    if-eqz p5, :cond_5a

    .line 202
    mul-int v6, v3, v0

    add-int/2addr v6, v4

    aput v5, p2, v6

    goto :goto_5f

    .line 204
    :cond_5a
    mul-int v6, v4, v0

    add-int/2addr v6, v3

    aput v5, p2, v6

    .line 185
    :goto_5f
    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    .line 184
    :cond_62
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 208
    :cond_65
    return-void
.end method

.method private drawLayer(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/view/media/ToneSet;FFF)V
    .registers 14

    .line 268
    const v0, 0x3b03126f    # 0.002f

    cmpg-float v0, p5, v0

    if-gtz v0, :cond_8

    .line 269
    return-void

    .line 271
    :cond_8
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->basePaint:Landroid/graphics/Paint;

    iget-object v1, p2, Ldev/android/dynamicisland/island/view/media/ToneSet;->base:Landroid/graphics/Shader;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 272
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->basePaint:Landroid/graphics/Paint;

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr p5, v1

    invoke-static {p5}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 273
    const v0, 0x3ecccccd    # 0.4f

    mul-float v3, p4, v0

    iget-object v6, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->basePaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object v1, p1

    move v4, p3

    move v5, p4

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 274
    const/4 p1, 0x0

    :goto_2a
    const/4 p3, 0x3

    if-ge p1, p3, :cond_ae

    .line 275
    iget-object p3, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->phase:[F

    aget p3, p3, p1

    .line 276
    sget-object p4, Ldev/android/dynamicisland/island/view/IslandView;->GLOW_LANE:[F

    aget p4, p4, p1

    float-to-double v2, p3

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v0, v2

    const v2, 0x3df5c28f    # 0.12f

    mul-float/2addr v0, v2

    add-float/2addr p4, v0

    mul-float/2addr p4, v4

    .line 277
    const/high16 v0, 0x40000000    # 2.0f

    mul-float v2, p3, v0

    int-to-float v3, p1

    add-float/2addr v2, v3

    float-to-double v6, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v2, v6

    const v6, 0x3d8f5c29    # 0.07f

    mul-float/2addr v2, v6

    const v6, 0x3f733333    # 0.95f

    sub-float/2addr v6, v2

    mul-float v2, v5, v6

    .line 278
    const/high16 v6, 0x40400000    # 3.0f

    mul-float/2addr p3, v6

    mul-float/2addr v3, v0

    add-float/2addr p3, v3

    float-to-double v6, p3

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float p3, v6

    const v0, 0x3e3851ec    # 0.18f

    mul-float/2addr p3, v0

    const v0, 0x3f51eb85    # 0.82f

    add-float/2addr p3, v0

    .line 279
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 280
    invoke-virtual {v1, p4, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 281
    sget-object p4, Ldev/android/dynamicisland/island/view/IslandView;->GLOW_RX:[F

    aget p4, p4, p1

    mul-float/2addr p4, v4

    mul-float/2addr p4, p3

    sget-object v0, Ldev/android/dynamicisland/island/view/IslandView;->GLOW_RY:[F

    aget v0, v0, p1

    mul-float/2addr v0, v5

    mul-float/2addr v0, p3

    invoke-virtual {v1, p4, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 282
    iget-object p4, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->blobPaint:Landroid/graphics/Paint;

    iget-object v0, p2, Ldev/android/dynamicisland/island/view/media/ToneSet;->blobs:[Landroid/graphics/Shader;

    aget-object v0, v0, p1

    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 283
    iget-object p4, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->blobPaint:Landroid/graphics/Paint;

    sget-object v0, Ldev/android/dynamicisland/island/view/IslandView;->GLOW_PEAK:[F

    aget v0, v0, p1

    mul-float/2addr v0, p5

    const v2, 0x3e4ccccd    # 0.2f

    mul-float/2addr p3, v2

    const v2, 0x3f4ccccd    # 0.8f

    add-float/2addr p3, v2

    mul-float/2addr v0, p3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p3

    invoke-virtual {p4, p3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 284
    const/high16 p3, 0x3f800000    # 1.0f

    iget-object p4, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->blobPaint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {v1, v0, v0, p3, p4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 285
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 274
    add-int/lit8 p1, p1, 0x1

    goto/16 :goto_2a

    .line 287
    :cond_ae
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->blobPaint:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 288
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->basePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 289
    return-void
.end method

.method private makeBlur(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Drawable;
    .registers 15

    .line 151
    const/4 v1, 0x0

    if-nez p1, :cond_4

    .line 152
    return-object v1

    .line 155
    :cond_4
    nop

    .line 156
    :try_start_5
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    sget-object v2, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    const/4 v3, 0x0

    if-ne v0, v2, :cond_14

    .line 158
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {p1, v0, v3}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 160
    :cond_14
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 161
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    sub-int/2addr v2, v0

    const/4 v4, 0x2

    div-int/2addr v2, v4

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    sub-int/2addr v5, v0

    div-int/2addr v5, v4

    invoke-static {p1, v2, v5, v0, v0}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 162
    const/4 v0, 0x1

    const/16 v2, 0x18

    invoke-static {p1, v2, v2, v0}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 163
    const/16 p1, 0x240

    new-array v6, p1, [I

    .line 164
    const/16 v11, 0x18

    const/16 v12, 0x18

    const/4 v7, 0x0

    const/16 v8, 0x18

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 165
    new-array v7, p1, [I

    .line 166
    nop

    :goto_4b
    if-ge v3, v4, :cond_66

    .line 167
    const/4 v10, 0x3

    const/4 v11, 0x1

    const/16 v9, 0x18

    move-object v8, v7

    move-object v7, v6

    move-object v6, p0

    invoke-direct/range {v6 .. v11}, Ldev/android/dynamicisland/island/view/media/MediaFx;->boxBlur([I[IIIZ)V

    move-object v6, v7

    move-object v7, v8

    .line 168
    const/4 v10, 0x3

    const/4 v11, 0x0

    const/16 v9, 0x18

    move-object v8, v6

    move-object v6, p0

    invoke-direct/range {v6 .. v11}, Ldev/android/dynamicisland/island/view/media/MediaFx;->boxBlur([I[IIIZ)V

    move-object v6, v8

    .line 166
    add-int/lit8 v3, v3, 0x1

    goto :goto_4b

    .line 170
    :cond_66
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v2, v2, p1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 171
    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v3}, Ldev/android/dynamicisland/island/view/IslandView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-direct {v2, v3, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 172
    invoke-virtual {v2, v0}, Landroid/graphics/drawable/BitmapDrawable;->setFilterBitmap(Z)V
    :try_end_7a
    .catchall {:try_start_5 .. :try_end_7a} :catchall_7b

    .line 173
    return-object v2

    .line 174
    :catchall_7b
    move-exception v0

    .line 175
    return-object v1
.end method


# virtual methods
.method public accent(J)I
    .registers 7

    .line 212
    iget v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->accentFrom:I

    iget v1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->accentTo:I

    iget-wide v2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->accentStart:J

    sub-long/2addr p1, v2

    long-to-float p1, p1

    const/high16 p2, 0x43fa0000    # 500.0f

    div-float/2addr p1, p2

    invoke-static {p1}, Ldev/android/dynamicisland/island/view/IslandView;->easeInOut(F)F

    move-result p1

    invoke-static {v0, v1, p1}, Ldev/android/dynamicisland/island/graphics/Colors;->blend(IIF)I

    move-result p1

    return p1
.end method

.method public advance(J)V
    .registers 9

    .line 224
    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->frameNanos()J

    move-result-wide v0

    .line 225
    iget-wide v2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->lastFrameNanos:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    const/4 v3, 0x0

    if-nez v2, :cond_e

    goto :goto_22

    :cond_e
    iget-wide v4, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->lastFrameNanos:J

    sub-long v4, v0, v4

    long-to-float v2, v4

    const v4, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v2, v4

    const v4, 0x3d4ccccd    # 0.05f

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 226
    :goto_22
    iput-wide v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->lastFrameNanos:J

    .line 227
    iput-wide p1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->lastAdvance:J

    .line 228
    iput v3, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->lastDt:F

    .line 229
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->speed:Ldev/android/dynamicisland/island/view/Tween;

    invoke-virtual {v0, p1, p2}, Ldev/android/dynamicisland/island/view/Tween;->value(J)F

    move-result p1

    .line 230
    const/4 p2, 0x0

    :goto_2f
    const/4 v0, 0x3

    const v1, 0x40c90fdb

    if-ge p2, v0, :cond_58

    .line 231
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->phase:[F

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->phase:[F

    aget v2, v2, p2

    sget-object v4, Ldev/android/dynamicisland/island/view/IslandView;->GLOW_RATE:[F

    aget v4, v4, p2

    mul-float/2addr v4, v3

    mul-float/2addr v4, p1

    add-float/2addr v2, v4

    aput v2, v0, p2

    .line 232
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->phase:[F

    aget v0, v0, p2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_55

    .line 233
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->phase:[F

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->phase:[F

    aget v2, v2, p2

    sub-float/2addr v2, v1

    aput v2, v0, p2

    .line 230
    :cond_55
    add-int/lit8 p2, p2, 0x1

    goto :goto_2f

    .line 236
    :cond_58
    iget p2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->seekPhase:F

    const v0, 0x40186186

    mul-float/2addr v3, v0

    mul-float/2addr v3, p1

    add-float/2addr p2, v3

    iput p2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->seekPhase:F

    .line 237
    iget p1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->seekPhase:F

    cmpl-float p1, p1, v1

    if-lez p1, :cond_6d

    .line 238
    iget p1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->seekPhase:F

    sub-float/2addr p1, v1

    iput p1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->seekPhase:F

    .line 240
    :cond_6d
    return-void
.end method

.method public animating(J)Z
    .registers 7

    .line 217
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->speed:Ldev/android/dynamicisland/island/view/Tween;

    invoke-virtual {v0, p1, p2}, Ldev/android/dynamicisland/island/view/Tween;->running(J)Z

    move-result v0

    if-nez v0, :cond_26

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->glow:Ldev/android/dynamicisland/island/view/Tween;

    invoke-virtual {v0, p1, p2}, Ldev/android/dynamicisland/island/view/Tween;->running(J)Z

    move-result v0

    if-nez v0, :cond_26

    iget-wide v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->accentStart:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x1f4

    cmp-long v0, v0, v2

    if-ltz v0, :cond_26

    iget-wide v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->flipStart:J

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x154

    cmp-long p1, p1, v0

    if-gez p1, :cond_24

    goto :goto_26

    :cond_24
    const/4 p1, 0x0

    goto :goto_27

    :cond_26
    :goto_26
    const/4 p1, 0x1

    :goto_27
    return p1
.end method

.method public drawArt(Landroid/graphics/Canvas;FFFFFJ)V
    .registers 23

    .line 322
    iget-wide v2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->flipStart:J

    sub-long v2, p7, v2

    long-to-float v2, v2

    const/high16 v3, 0x43aa0000    # 340.0f

    div-float/2addr v2, v3

    .line 323
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->artPrev:Landroid/graphics/drawable/Drawable;

    if-eqz v3, :cond_c6

    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v4, v2, v3

    if-gez v4, :cond_c6

    .line 324
    invoke-static {v2}, Ldev/android/dynamicisland/island/view/IslandView;->easeInOut(F)F

    move-result v4

    .line 325
    const/high16 v5, 0x43340000    # 180.0f

    mul-float/2addr v4, v5

    .line 326
    const/high16 v6, 0x42b40000    # 90.0f

    cmpg-float v6, v4, v6

    if-gez v6, :cond_21

    const/4 v6, 0x1

    goto :goto_22

    :cond_21
    const/4 v6, 0x0

    .line 327
    :goto_22
    if-eqz v6, :cond_27

    iget-object v7, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->artPrev:Landroid/graphics/drawable/Drawable;

    goto :goto_29

    :cond_27
    iget-object v7, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->artCur:Landroid/graphics/drawable/Drawable;

    .line 328
    :goto_29
    if-eqz v6, :cond_2e

    iget-object v8, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->blurPrev:Landroid/graphics/drawable/Drawable;

    goto :goto_30

    :cond_2e
    iget-object v8, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->blurCur:Landroid/graphics/drawable/Drawable;

    :goto_30
    move-object v11, v8

    .line 330
    if-eqz v6, :cond_34

    goto :goto_35

    :cond_34
    sub-float/2addr v4, v5

    .line 331
    :goto_35
    invoke-static {v2}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result v2

    float-to-double v5, v2

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v5, v8

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v2, v5

    const v5, 0x3fa66666    # 1.3f

    mul-float/2addr v2, v5

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v12

    .line 332
    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, p4, v2

    add-float v3, p2, v2

    .line 333
    add-float v2, p3, v2

    .line 334
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/IslandView;->flipCamera:Landroid/graphics/Camera;

    invoke-virtual {v5}, Landroid/graphics/Camera;->save()V

    .line 335
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/IslandView;->flipCamera:Landroid/graphics/Camera;

    neg-float v4, v4

    invoke-virtual {v5, v4}, Landroid/graphics/Camera;->rotateY(F)V

    .line 336
    iget-object v4, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/IslandView;->flipCamera:Landroid/graphics/Camera;

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/IslandView;->flipMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v4, v5}, Landroid/graphics/Camera;->getMatrix(Landroid/graphics/Matrix;)V

    .line 337
    iget-object v4, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/IslandView;->flipCamera:Landroid/graphics/Camera;

    invoke-virtual {v4}, Landroid/graphics/Camera;->restore()V

    .line 338
    iget-object v4, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/IslandView;->flipMatrix:Landroid/graphics/Matrix;

    neg-float v5, v3

    neg-float v6, v2

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    .line 339
    iget-object v4, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/IslandView;->flipMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v4, v3, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 340
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v13

    .line 341
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->flipMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    .line 342
    if-eqz v7, :cond_a6

    .line 343
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v2, p1

    move/from16 v6, p2

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v10, p6

    move-object v3, v7

    move/from16 v7, p3

    invoke-virtual/range {v1 .. v10}, Ldev/android/dynamicisland/island/view/IslandView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V

    .line 345
    :cond_a6
    if-eqz v11, :cond_c2

    const v1, 0x3c23d70a    # 0.01f

    cmpl-float v1, v12, v1

    if-lez v1, :cond_c2

    .line 346
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/4 v4, 0x0

    mul-float v8, p5, v12

    const/4 v3, 0x1

    move-object v1, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v9, p6

    move-object v2, v11

    invoke-virtual/range {v0 .. v9}, Ldev/android/dynamicisland/island/view/IslandView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V

    .line 348
    :cond_c2
    invoke-virtual {p1, v13}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 349
    return-void

    .line 351
    :cond_c6
    const/4 v2, 0x0

    iput-object v2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->artPrev:Landroid/graphics/drawable/Drawable;

    .line 352
    iput-object v2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->blurPrev:Landroid/graphics/drawable/Drawable;

    .line 353
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->artCur:Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_e6

    .line 354
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->artCur:Landroid/graphics/drawable/Drawable;

    const/4 v3, 0x1

    const/4 v4, 0x0

    move-object v1, v2

    move-object v2, v0

    move-object v0, v1

    move-object v1, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    move/from16 v9, p6

    invoke-virtual/range {v0 .. v9}, Ldev/android/dynamicisland/island/view/IslandView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V

    .line 356
    :cond_e6
    return-void
.end method

.method public drawGlow(Landroid/graphics/Canvas;FFFFFJ)V
    .registers 18

    .line 244
    move-wide/from16 v1, p7

    iget-wide v5, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->accentStart:J

    sub-long v5, v1, v5

    long-to-float v3, v5

    const/high16 v5, 0x43fa0000    # 500.0f

    div-float/2addr v3, v5

    invoke-static {v3}, Ldev/android/dynamicisland/island/view/IslandView;->easeInOut(F)F

    move-result v6

    .line 245
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->setTo:Ldev/android/dynamicisland/island/view/media/ToneSet;

    iget v3, v3, Ldev/android/dynamicisland/island/view/media/ToneSet;->h:F

    cmpl-float v3, v3, p5

    if-nez v3, :cond_1e

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->setTo:Ldev/android/dynamicisland/island/view/media/ToneSet;

    iget v3, v3, Ldev/android/dynamicisland/island/view/media/ToneSet;->accent:I

    iget v5, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->accentTo:I

    if-eq v3, v5, :cond_25

    .line 246
    :cond_1e
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->setTo:Ldev/android/dynamicisland/island/view/media/ToneSet;

    iget v5, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->accentTo:I

    invoke-virtual {v3, v5, p5}, Ldev/android/dynamicisland/island/view/media/ToneSet;->build(IF)V

    .line 248
    :cond_25
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->glow:Ldev/android/dynamicisland/island/view/Tween;

    invoke-virtual {v3, v1, v2}, Ldev/android/dynamicisland/island/view/Tween;->value(J)F

    move-result v1

    mul-float v7, p6, v1

    .line 249
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 250
    invoke-virtual/range {p1 .. p3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 251
    const/high16 v8, 0x3f800000    # 1.0f

    cmpg-float v1, v6, v8

    if-gez v1, :cond_6e

    .line 253
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->setFrom:Ldev/android/dynamicisland/island/view/media/ToneSet;

    iget v1, v1, Ldev/android/dynamicisland/island/view/media/ToneSet;->h:F

    cmpl-float v1, v1, p5

    if-nez v1, :cond_49

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->setFrom:Ldev/android/dynamicisland/island/view/media/ToneSet;

    iget v1, v1, Ldev/android/dynamicisland/island/view/media/ToneSet;->accent:I

    iget v2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->accentFrom:I

    if-eq v1, v2, :cond_50

    .line 254
    :cond_49
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->setFrom:Ldev/android/dynamicisland/island/view/media/ToneSet;

    iget v2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->accentFrom:I

    invoke-virtual {v1, v2, p5}, Ldev/android/dynamicisland/island/view/media/ToneSet;->build(IF)V

    .line 258
    :cond_50
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->setFrom:Ldev/android/dynamicisland/island/view/media/ToneSet;

    sub-float v1, v8, v6

    mul-float v5, v7, v1

    move-object v0, p0

    move-object v1, p1

    move v3, p4

    move v4, p5

    invoke-direct/range {v0 .. v5}, Ldev/android/dynamicisland/island/view/media/MediaFx;->drawLayer(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/view/media/ToneSet;FFF)V

    .line 259
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->setTo:Ldev/android/dynamicisland/island/view/media/ToneSet;

    const v1, 0x3fcccccd    # 1.6f

    mul-float/2addr v6, v1

    invoke-static {v8, v6}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float v5, v7, v1

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Ldev/android/dynamicisland/island/view/media/MediaFx;->drawLayer(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/view/media/ToneSet;FFF)V

    goto :goto_78

    .line 261
    :cond_6e
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->setTo:Ldev/android/dynamicisland/island/view/media/ToneSet;

    move-object v0, p0

    move-object v1, p1

    move v3, p4

    move v4, p5

    move v5, v7

    invoke-direct/range {v0 .. v5}, Ldev/android/dynamicisland/island/view/media/MediaFx;->drawLayer(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/view/media/ToneSet;FFF)V

    .line 263
    :goto_78
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 264
    return-void
.end method

.method public liveness(J)F
    .registers 4

    .line 293
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->glow:Ldev/android/dynamicisland/island/view/Tween;

    invoke-virtual {v0, p1, p2}, Ldev/android/dynamicisland/island/view/Tween;->value(J)F

    move-result p1

    const p2, 0x3f3851ec    # 0.72f

    sub-float/2addr p1, p2

    const p2, 0x3e8f5c28    # 0.27999997f

    div-float/2addr p1, p2

    invoke-static {p1}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result p1

    return p1
.end method

.method public shownPosition(Ldev/android/dynamicisland/island/model/IslandItem;J)J
    .registers 14

    .line 301
    invoke-virtual {p1, p2, p3}, Ldev/android/dynamicisland/island/model/IslandItem;->currentMediaPosition(J)J

    move-result-wide p2

    .line 302
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->posItem:Ldev/android/dynamicisland/island/model/IslandItem;

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    if-eq p1, v0, :cond_51

    .line 303
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->posItem:Ldev/android/dynamicisland/island/model/IslandItem;

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v0, :cond_29

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->posItem:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v0, v0, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    iget-object v6, p1, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    invoke-static {v0, v6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_29

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->posItem:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-wide v6, v0, Ldev/android/dynamicisland/island/model/IslandItem;->mediaDuration:J

    iget-wide v8, p1, Ldev/android/dynamicisland/island/model/IslandItem;->mediaDuration:J

    cmp-long v0, v6, v8

    if-nez v0, :cond_29

    move v0, v4

    goto :goto_2a

    :cond_29
    move v0, v5

    .line 304
    :goto_2a
    if-eqz v0, :cond_44

    iget-wide v6, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->lastShown:J

    cmp-long v0, v6, v2

    if-ltz v0, :cond_44

    cmp-long v0, p2, v2

    if-ltz v0, :cond_44

    iget-wide v6, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->lastShown:J

    sub-long/2addr v6, p2

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(J)J

    move-result-wide v6

    const-wide/16 v8, 0x7d0

    cmp-long v0, v6, v8

    if-gez v0, :cond_44

    goto :goto_45

    :cond_44
    move v4, v5

    .line 305
    :goto_45
    if-eqz v4, :cond_4c

    iget-wide v4, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->lastShown:J

    sub-long/2addr v4, p2

    long-to-float v0, v4

    goto :goto_4d

    :cond_4c
    move v0, v1

    :goto_4d
    iput v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->posOffset:F

    .line 306
    iput-object p1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->posItem:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 308
    :cond_51
    iget p1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->posOffset:F

    iget v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->lastDt:F

    neg-float v0, v0

    const v4, 0x3e3851ec    # 0.18f

    div-float/2addr v0, v4

    float-to-double v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    double-to-float v0, v4

    mul-float/2addr p1, v0

    iput p1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->posOffset:F

    .line 309
    iget p1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->posOffset:F

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float p1, p1, v0

    if-gez p1, :cond_71

    .line 310
    iput v1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->posOffset:F

    .line 312
    :cond_71
    cmp-long p1, p2, v2

    if-gez p1, :cond_76

    goto :goto_82

    :cond_76
    iget p1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->posOffset:F

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-long v0, p1

    add-long/2addr v0, p2

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    .line 313
    :goto_82
    iput-wide p2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->lastShown:J

    .line 314
    return-wide p2
.end method

.method public sync(Ldev/android/dynamicisland/island/model/IslandItem;J)V
    .registers 9

    .line 97
    iget-wide v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->seq:J

    iget-wide v2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->lastSeq:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_9

    .line 98
    return-void

    .line 100
    :cond_9
    iget-wide v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->seq:J

    iput-wide v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->lastSeq:J

    .line 101
    iget-boolean v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->playing:Z

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_15

    move v0, v1

    goto :goto_18

    :cond_15
    const v0, 0x3e19999a    # 0.15f

    .line 102
    :goto_18
    iget-boolean v2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->playing:Z

    if-eqz v2, :cond_1d

    goto :goto_20

    :cond_1d
    const v1, 0x3f3851ec    # 0.72f

    .line 103
    :goto_20
    iget-boolean v2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->primed:Z

    if-nez v2, :cond_55

    .line 105
    const/4 v2, 0x1

    iput-boolean v2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->primed:Z

    .line 106
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->speed:Ldev/android/dynamicisland/island/view/Tween;

    const-wide/16 v3, 0x258

    sub-long v3, p2, v3

    invoke-virtual {v2, v0, v3, v4}, Ldev/android/dynamicisland/island/view/Tween;->set(FJ)V

    .line 107
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->glow:Ldev/android/dynamicisland/island/view/Tween;

    invoke-virtual {v0, v1, v3, v4}, Ldev/android/dynamicisland/island/view/Tween;->set(FJ)V

    .line 108
    iget v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    iput v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->accentTo:I

    .line 109
    iget v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    iput v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->accentFrom:I

    .line 110
    const-wide/16 v0, 0x1f4

    sub-long/2addr p2, v0

    iput-wide p2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->accentStart:J

    .line 111
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/media/MediaFx;->artKeyOf(Ldev/android/dynamicisland/island/model/IslandItem;)Ljava/lang/Object;

    move-result-object p2

    iput-object p2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->artKey:Ljava/lang/Object;

    .line 112
    iget-object p2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->cardImage:Landroid/graphics/drawable/Drawable;

    iput-object p2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->artCur:Landroid/graphics/drawable/Drawable;

    .line 113
    iget-object p1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->art:Landroid/graphics/Bitmap;

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/media/MediaFx;->makeBlur(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->blurCur:Landroid/graphics/drawable/Drawable;

    .line 114
    return-void

    .line 116
    :cond_55
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->speed:Ldev/android/dynamicisland/island/view/Tween;

    invoke-virtual {v2, v0, p2, p3}, Ldev/android/dynamicisland/island/view/Tween;->set(FJ)V

    .line 117
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->glow:Ldev/android/dynamicisland/island/view/Tween;

    invoke-virtual {v0, v1, p2, p3}, Ldev/android/dynamicisland/island/view/Tween;->set(FJ)V

    .line 118
    iget v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    iget v1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->accentTo:I

    if-eq v0, v1, :cond_71

    .line 119
    invoke-virtual {p0, p2, p3}, Ldev/android/dynamicisland/island/view/media/MediaFx;->accent(J)I

    move-result v0

    iput v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->accentFrom:I

    .line 120
    iget v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    iput v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->accentTo:I

    .line 121
    iput-wide p2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->accentStart:J

    .line 123
    :cond_71
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/media/MediaFx;->artKeyOf(Ldev/android/dynamicisland/island/model/IslandItem;)Ljava/lang/Object;

    move-result-object v0

    .line 124
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->artKey:Ljava/lang/Object;

    if-eq v0, v1, :cond_93

    .line 125
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->artCur:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_89

    if-eqz v0, :cond_89

    .line 126
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->artCur:Landroid/graphics/drawable/Drawable;

    iput-object v1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->artPrev:Landroid/graphics/drawable/Drawable;

    .line 127
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->blurCur:Landroid/graphics/drawable/Drawable;

    iput-object v1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->blurPrev:Landroid/graphics/drawable/Drawable;

    .line 128
    iput-wide p2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->flipStart:J

    .line 130
    :cond_89
    iput-object v0, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->artKey:Ljava/lang/Object;

    .line 131
    iget-object p2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->art:Landroid/graphics/Bitmap;

    invoke-direct {p0, p2}, Ldev/android/dynamicisland/island/view/media/MediaFx;->makeBlur(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->blurCur:Landroid/graphics/drawable/Drawable;

    .line 133
    :cond_93
    iget-object p1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->cardImage:Landroid/graphics/drawable/Drawable;

    iput-object p1, p0, Ldev/android/dynamicisland/island/view/media/MediaFx;->artCur:Landroid/graphics/drawable/Drawable;

    .line 134
    return-void
.end method
