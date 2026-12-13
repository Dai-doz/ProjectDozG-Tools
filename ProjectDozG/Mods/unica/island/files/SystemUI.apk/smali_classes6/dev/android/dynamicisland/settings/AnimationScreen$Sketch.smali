.class final Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;
.super Landroid/view/View;
.source "AnimationScreen.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/settings/AnimationScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Sketch"
.end annotation


# static fields
.field private static final PERIOD_MS:J = 0x12c0L


# instance fields
.field private final legacy:Z

.field private final paint:Landroid/graphics/Paint;

.field private final pillRect:Landroid/graphics/RectF;

.field private final r:Landroid/graphics/RectF;

.field final synthetic this$0:Ldev/android/dynamicisland/settings/AnimationScreen;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/settings/AnimationScreen;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 155
    iput-object p1, p0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->this$0:Ldev/android/dynamicisland/settings/AnimationScreen;

    .line 156
    invoke-static {p1}, Ldev/android/dynamicisland/settings/AnimationScreen;->-$$Nest$fgetactivity(Ldev/android/dynamicisland/settings/AnimationScreen;)Ldev/android/dynamicisland/settings/SettingsActivity;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 151
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->paint:Landroid/graphics/Paint;

    .line 152
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->r:Landroid/graphics/RectF;

    .line 153
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->pillRect:Landroid/graphics/RectF;

    .line 157
    iput-boolean p2, p0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->legacy:Z

    .line 158
    return-void
.end method

.method private card(Landroid/graphics/Canvas;FFFFFII)V
    .registers 26

    .line 239
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const v2, 0x3c23d70a    # 0.01f

    cmpg-float v2, p6, v2

    if-gtz v2, :cond_c

    .line 240
    return-void

    .line 242
    :cond_c
    invoke-virtual {v0}, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    .line 243
    iget-object v4, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->pillRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    .line 244
    sub-float v5, p2, v2

    mul-float v5, v5, p6

    add-float/2addr v5, v2

    iget-object v6, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->pillRect:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    div-float/2addr v6, v3

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float v8, v7, p6

    mul-float/2addr v6, v8

    sub-float v9, v5, v6

    .line 245
    sub-float v5, p4, v2

    mul-float v5, v5, p6

    add-float/2addr v2, v5

    iget-object v5, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->pillRect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    div-float/2addr v5, v3

    mul-float/2addr v5, v8

    add-float/2addr v2, v5

    .line 246
    sub-float v3, p3, v4

    mul-float v3, v3, p6

    add-float v10, v4, v3

    .line 247
    iget-object v3, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->pillRect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    iget-object v4, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->pillRect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    sub-float v4, p5, v4

    mul-float v4, v4, p6

    add-float/2addr v3, v4

    add-float/2addr v3, v10

    .line 248
    iget-object v4, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 249
    iget-object v4, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->paint:Landroid/graphics/Paint;

    move/from16 v5, p7

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 250
    iget-object v4, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->r:Landroid/graphics/RectF;

    invoke-virtual {v4, v9, v10, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 251
    sub-float v11, v3, v10

    const v3, 0x3e99999a    # 0.3f

    mul-float v4, v11, v3

    .line 252
    iget-object v5, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->r:Landroid/graphics/RectF;

    iget-object v6, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v4, v4, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 253
    iget-boolean v5, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->legacy:Z

    if-nez v5, :cond_7c

    .line 254
    iget-object v5, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->r:Landroid/graphics/RectF;

    invoke-direct {v0, v1, v5, v4, v7}, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->outline(Landroid/graphics/Canvas;Landroid/graphics/RectF;FF)V

    goto :goto_89

    .line 255
    :cond_7c
    const v5, 0x3f6b851f    # 0.92f

    cmpl-float v5, p6, v5

    if-lez v5, :cond_89

    .line 256
    iget-object v5, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->r:Landroid/graphics/RectF;

    const/4 v6, 0x0

    invoke-direct {v0, v1, v5, v4, v6}, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->outline(Landroid/graphics/Canvas;Landroid/graphics/RectF;FF)V

    .line 258
    :cond_89
    :goto_89
    const v12, 0x3f19999a    # 0.6f

    cmpl-float v4, p6, v12

    if-lez v4, :cond_115

    .line 259
    sub-float v4, p6, v12

    const v5, 0x3ecccccd    # 0.4f

    div-float/2addr v4, v5

    invoke-direct {v0, v4}, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->clamp(F)F

    move-result v4

    .line 260
    sub-float v13, v2, v9

    .line 261
    nop

    .line 262
    iget-object v2, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 263
    iget-object v2, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->paint:Landroid/graphics/Paint;

    const v5, 0xffffff

    and-int v5, p8, v5

    const/high16 v6, 0x437f0000    # 255.0f

    mul-float/2addr v4, v6

    float-to-int v4, v4

    shl-int/lit8 v14, v4, 0x18

    or-int v4, v5, v14

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 264
    const v2, 0x3df5c28f    # 0.12f

    mul-float/2addr v2, v13

    add-float/2addr v2, v9

    const v4, 0x3e6147ae    # 0.22f

    mul-float/2addr v4, v11

    add-float/2addr v4, v10

    mul-float/2addr v3, v13

    add-float/2addr v3, v9

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v5, v11

    add-float/2addr v5, v10

    const/high16 v7, 0x40c00000    # 6.0f

    iget-object v8, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->paint:Landroid/graphics/Paint;

    const/high16 v6, 0x40c00000    # 6.0f

    move/from16 v16, v4

    move v4, v3

    move/from16 v3, v16

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 265
    move v15, v5

    iget-object v1, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->paint:Landroid/graphics/Paint;

    const v2, 0xd0d0d8

    or-int/2addr v2, v14

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 266
    const v1, 0x3ec28f5c    # 0.38f

    mul-float/2addr v1, v13

    add-float/2addr v1, v9

    const v2, 0x3e851eb8    # 0.26f

    mul-float/2addr v2, v11

    add-float v3, v10, v2

    const v2, 0x3f59999a    # 0.85f

    mul-float/2addr v2, v13

    add-float v4, v9, v2

    const v2, 0x3eb851ec    # 0.36f

    mul-float/2addr v2, v11

    add-float v5, v10, v2

    const/high16 v7, 0x40800000    # 4.0f

    iget-object v8, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->paint:Landroid/graphics/Paint;

    const/high16 v6, 0x40800000    # 4.0f

    move v2, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 267
    move v1, v2

    const v2, 0x3f333333    # 0.7f

    mul-float/2addr v13, v2

    add-float v3, v9, v13

    mul-float/2addr v11, v12

    add-float v4, v10, v11

    iget-object v7, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->paint:Landroid/graphics/Paint;

    const/high16 v5, 0x40800000    # 4.0f

    move-object/from16 v0, p1

    move v2, v15

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 269
    :cond_115
    return-void
.end method

.method private clamp(F)F
    .registers 3

    .line 161
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    return p1
.end method

.method private easeOut(F)F
    .registers 4

    .line 165
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->clamp(F)F

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float p1, v0, p1

    .line 166
    mul-float v1, p1, p1

    mul-float/2addr v1, p1

    sub-float/2addr v0, v1

    return v0
.end method

.method private easeOutBack(F)F
    .registers 4

    .line 170
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->clamp(F)F

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr p1, v0

    .line 171
    const v1, 0x4019999a    # 2.4f

    mul-float/2addr v1, p1

    mul-float/2addr v1, p1

    mul-float/2addr v1, p1

    add-float/2addr v1, v0

    const v0, 0x3fb33333    # 1.4f

    mul-float/2addr v0, p1

    mul-float/2addr v0, p1

    add-float/2addr v1, v0

    return v1
.end method

.method private outline(Landroid/graphics/Canvas;Landroid/graphics/RectF;FF)V
    .registers 7

    .line 273
    iget-object p4, p0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 274
    iget-object p4, p0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3c449ba6    # 0.012f

    mul-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 275
    iget-object p4, p0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->paint:Landroid/graphics/Paint;

    iget-boolean v0, p0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->legacy:Z

    if-eqz v0, :cond_25

    const v0, 0x44ffffff    # 2047.9999f

    goto :goto_28

    :cond_25
    const v0, -0x66000001

    :goto_28
    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 276
    iget-object p4, p0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p3, p4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 277
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 25

    .line 176
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0}, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->getWidth()I

    move-result v2

    int-to-float v2, v2

    .line 177
    invoke-virtual {v0}, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->getHeight()I

    move-result v3

    int-to-float v3, v3

    .line 178
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x12c0

    rem-long/2addr v4, v6

    long-to-float v4, v4

    const/high16 v5, 0x45960000    # 4800.0f

    div-float v9, v4, v5

    .line 180
    const v10, 0x3df5c28f    # 0.12f

    sub-float v4, v9, v10

    const v5, 0x3e851eb8    # 0.26f

    div-float/2addr v4, v5

    invoke-direct {v0, v4}, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->clamp(F)F

    move-result v11

    .line 181
    const v4, 0x3f1eb852    # 0.62f

    sub-float v4, v9, v4

    const v5, 0x3e8f5c29    # 0.28f

    div-float/2addr v4, v5

    invoke-direct {v0, v4}, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->clamp(F)F

    move-result v12

    .line 183
    iget-object v4, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 184
    iget-object v4, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->paint:Landroid/graphics/Paint;

    iget-object v5, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->this$0:Ldev/android/dynamicisland/settings/AnimationScreen;

    invoke-static {v5}, Ldev/android/dynamicisland/settings/AnimationScreen;->-$$Nest$fgetui(Ldev/android/dynamicisland/settings/AnimationScreen;)Ldev/android/dynamicisland/settings/OneUi;

    move-result-object v5

    iget-boolean v5, v5, Ldev/android/dynamicisland/settings/OneUi;->dark:Z

    if-eqz v5, :cond_4b

    const v5, -0xd5d5d0

    goto :goto_4e

    :cond_4b
    const v5, -0x1b1b16

    :goto_4e
    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 185
    iget-object v4, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->r:Landroid/graphics/RectF;

    const/4 v13, 0x0

    invoke-virtual {v4, v13, v13, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 186
    iget-object v4, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->r:Landroid/graphics/RectF;

    const v5, 0x3e0f5c29    # 0.14f

    mul-float/2addr v5, v2

    iget-object v6, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 188
    const v4, 0x3dcccccd    # 0.1f

    mul-float/2addr v4, v2

    .line 189
    const v5, 0x3d99999a    # 0.075f

    mul-float v14, v3, v5

    .line 190
    const v5, 0x3d8f5c29    # 0.07f

    mul-float/2addr v5, v3

    .line 191
    add-float v6, v5, v14

    const v7, 0x3d23d70a    # 0.04f

    mul-float/2addr v7, v3

    add-float/2addr v7, v6

    .line 192
    const v8, 0x3e23d70a    # 0.16f

    mul-float/2addr v8, v3

    add-float v15, v7, v8

    .line 193
    const v8, 0x3e4ccccd    # 0.2f

    mul-float/2addr v3, v8

    .line 196
    const v16, 0x3f4ccccd    # 0.8f

    move/from16 v17, v8

    div-float v8, v11, v16

    invoke-direct {v0, v8}, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->easeOut(F)F

    move-result v8

    .line 197
    sub-float v18, v11, v17

    move/from16 v19, v10

    div-float v10, v18, v16

    invoke-direct {v0, v10}, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->easeOut(F)F

    move-result v10

    .line 198
    const v18, 0x3e19999a    # 0.15f

    sub-float v18, v12, v18

    const v20, 0x3f59999a    # 0.85f

    move/from16 v21, v13

    div-float v13, v18, v20

    invoke-direct {v0, v13}, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->easeOut(F)F

    move-result v13

    .line 199
    div-float v1, v12, v20

    invoke-direct {v0, v1}, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->easeOut(F)F

    move-result v1

    .line 200
    move/from16 v18, v7

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float v13, v7, v13

    mul-float/2addr v13, v8

    .line 201
    sub-float v1, v7, v1

    mul-float/2addr v10, v1

    .line 204
    const v1, 0x3ee66666    # 0.45f

    mul-float/2addr v8, v1

    sub-float v8, v7, v8

    .line 206
    cmpg-float v20, v12, v21

    if-gtz v20, :cond_c0

    .line 207
    goto :goto_f1

    .line 208
    :cond_c0
    iget-boolean v8, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->legacy:Z

    const v20, 0x3f0ccccd    # 0.55f

    if-nez v8, :cond_d4

    .line 209
    const v8, 0x3f19999a    # 0.6f

    div-float v8, v12, v8

    invoke-direct {v0, v8}, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->easeOutBack(F)F

    move-result v8

    mul-float/2addr v8, v1

    add-float v8, v8, v20

    goto :goto_f1

    .line 210
    :cond_d4
    const v1, 0x3f266666    # 0.65f

    cmpg-float v8, v12, v1

    const v22, 0x3eb33333    # 0.35f

    if-gez v8, :cond_e5

    .line 211
    div-float v1, v12, v1

    mul-float v1, v1, v22

    sub-float v8, v20, v1

    goto :goto_f1

    .line 213
    :cond_e5
    sub-float v1, v12, v1

    div-float v1, v1, v22

    invoke-direct {v0, v1}, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->easeOutBack(F)F

    move-result v1

    mul-float v1, v1, v16

    add-float v8, v1, v17

    .line 215
    :goto_f1
    const v1, 0x3ecccccd    # 0.4f

    mul-float/2addr v1, v2

    mul-float/2addr v1, v8

    .line 216
    iget-object v8, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->pillRect:Landroid/graphics/RectF;

    const/high16 v16, 0x40000000    # 2.0f

    div-float v17, v2, v16

    div-float v1, v1, v16

    sub-float v7, v17, v1

    add-float v1, v17, v1

    invoke-virtual {v8, v7, v5, v1, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 218
    iget-boolean v1, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->legacy:Z

    if-eqz v1, :cond_12a

    .line 219
    sub-float/2addr v2, v4

    const v7, -0xe3e3e0

    const/16 v8, -0x4fd2

    move v1, v4

    move v4, v2

    move v2, v1

    move-object/from16 v1, p1

    move v5, v3

    move v6, v13

    move/from16 v3, v18

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct/range {v0 .. v8}, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->card(Landroid/graphics/Canvas;FFFFFII)V

    .line 220
    const/high16 v7, -0x1000000

    const v8, -0xa576

    move-object/from16 v0, p0

    move v6, v10

    move v3, v15

    invoke-direct/range {v0 .. v8}, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->card(Landroid/graphics/Canvas;FFFFFII)V

    goto :goto_14b

    .line 222
    :cond_12a
    move v5, v3

    move v6, v10

    move v10, v13

    move v3, v15

    const/high16 v13, 0x3f800000    # 1.0f

    sub-float/2addr v2, v4

    const v7, -0xe3e3e0

    const v8, -0xa576

    move v0, v4

    move v4, v2

    move v2, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->card(Landroid/graphics/Canvas;FFFFFII)V

    .line 223
    const/high16 v7, -0x1000000

    const/16 v8, -0x4fd2

    move v6, v10

    move/from16 v3, v18

    invoke-direct/range {v0 .. v8}, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->card(Landroid/graphics/Canvas;FFFFFII)V

    .line 226
    :goto_14b
    iget-object v2, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 227
    iget-object v2, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->paint:Landroid/graphics/Paint;

    const/high16 v3, -0x1000000

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 228
    iget-object v2, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->pillRect:Landroid/graphics/RectF;

    div-float v14, v14, v16

    iget-object v3, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v14, v14, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 229
    iget-boolean v2, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->legacy:Z

    if-eqz v2, :cond_179

    cmpg-float v2, v11, v21

    if-gtz v2, :cond_16e

    cmpl-float v2, v12, v13

    if-gez v2, :cond_179

    :cond_16e
    cmpg-float v2, v9, v19

    if-ltz v2, :cond_179

    const v2, 0x3f666666    # 0.9f

    cmpl-float v2, v9, v2

    if-lez v2, :cond_17e

    .line 230
    :cond_179
    iget-object v2, v0, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->pillRect:Landroid/graphics/RectF;

    invoke-direct {v0, v1, v2, v14, v13}, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->outline(Landroid/graphics/Canvas;Landroid/graphics/RectF;FF)V

    .line 232
    :cond_17e
    invoke-virtual {v0}, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->isShown()Z

    move-result v1

    if-eqz v1, :cond_187

    .line 233
    invoke-virtual {v0}, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;->postInvalidateOnAnimation()V

    .line 235
    :cond_187
    return-void
.end method
