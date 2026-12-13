.class public final Ldev/android/dynamicisland/island/graphics/GlyphIcon;
.super Landroid/graphics/drawable/Drawable;
.source "GlyphIcon.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;
    }
.end annotation


# static fields
.field private static final INTRINSIC_SIZE_PX:I = 0x60


# instance fields
.field private alpha:I

.field private color:I

.field private final kind:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

.field private final level:F

.field private final paint:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private final rect:Landroid/graphics/RectF;


# direct methods
.method private constructor <init>(Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;F)V
    .registers 5

    .line 35
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 28
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    .line 29
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    .line 30
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    .line 31
    const/4 v0, -0x1

    iput v0, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->color:I

    .line 33
    const/16 v0, 0xff

    iput v0, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->alpha:I

    .line 36
    iput-object p1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->kind:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    .line 37
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 p2, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->level:F

    .line 38
    return-void
.end method

.method public static battery(FZ)Ldev/android/dynamicisland/island/graphics/GlyphIcon;
    .registers 3

    .line 41
    new-instance v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;

    if-eqz p1, :cond_7

    sget-object p1, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->BATTERY_CHARGING:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    goto :goto_9

    :cond_7
    sget-object p1, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->BATTERY:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    :goto_9
    invoke-direct {v0, p1, p0}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;-><init>(Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;F)V

    return-object v0
.end method

.method private drawBattery(Landroid/graphics/Canvas;FFF)V
    .registers 27

    .line 153
    move-object/from16 v0, p0

    const v1, 0x3f47ae14    # 0.78f

    mul-float v7, p4, v1

    .line 154
    const v8, 0x3ed70a3d    # 0.42f

    mul-float v9, p4, v8

    .line 155
    const v1, 0x3d75c28f    # 0.06f

    mul-float v10, p4, v1

    const/high16 v11, 0x3fc00000    # 1.5f

    invoke-static {v11, v10}, Ljava/lang/Math;->max(FF)F

    move-result v12

    .line 156
    sub-float v2, p2, p4

    sub-float v3, p3, p4

    add-float v4, p2, p4

    add-float v5, p3, p4

    const/4 v6, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result v2

    .line 157
    iget-object v3, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 158
    iget-object v3, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v12}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 159
    iget-object v3, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const/high16 v4, 0x40000000    # 2.0f

    div-float v5, v7, v4

    sub-float v6, p2, v5

    div-float v13, v12, v4

    add-float v14, v6, v13

    div-float v15, v9, v4

    sub-float v16, p3, v15

    move/from16 p4, v4

    add-float v4, v16, v13

    add-float v5, p2, v5

    sub-float v17, v5, v13

    move/from16 v18, v8

    sub-float v8, v17, v10

    add-float v15, p3, v15

    sub-float v11, v15, v13

    invoke-virtual {v3, v14, v4, v8, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 160
    const v3, 0x3e8f5c29    # 0.28f

    mul-float/2addr v3, v9

    .line 161
    iget-object v4, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    iget-object v8, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v3, v3, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 162
    iget-object v4, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 164
    iget-object v4, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    sub-float v8, v5, v10

    const v10, 0x3ecccccd    # 0.4f

    mul-float v11, v12, v10

    add-float/2addr v11, v8

    const v14, 0x3e2e147b    # 0.17f

    mul-float/2addr v14, v9

    move/from16 v19, v10

    sub-float v10, p3, v14

    const v20, 0x3e4ccccd    # 0.2f

    mul-float v21, v12, v20

    add-float v5, v5, v21

    add-float v14, p3, v14

    invoke-virtual {v4, v11, v10, v5, v14}, Landroid/graphics/RectF;->set(FFFF)V

    .line 165
    iget-object v4, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    iget-object v5, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v13, v13, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 167
    const v4, 0x3fd9999a    # 1.7f

    mul-float/2addr v4, v12

    .line 168
    add-float/2addr v6, v4

    .line 169
    sub-float/2addr v8, v4

    .line 170
    iget-object v5, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    add-float v10, v16, v4

    sub-float/2addr v8, v6

    iget v11, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->level:F

    mul-float/2addr v8, v11

    invoke-static {v12, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    add-float/2addr v8, v6

    sub-float/2addr v15, v4

    invoke-virtual {v5, v6, v10, v8, v15}, Landroid/graphics/RectF;->set(FFFF)V

    .line 171
    iget-object v4, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v3, v5

    iget-object v6, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v3, v3, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 172
    iget-object v3, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->kind:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    sget-object v4, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->POWER_SAVE:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    const/4 v6, 0x0

    const v8, 0x3d23d70a    # 0.04f

    if-ne v3, v4, :cond_106

    .line 173
    iget-object v3, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/PorterDuffXfermode;

    sget-object v10, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v10}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 174
    const v3, 0x3e99999a    # 0.3f

    mul-float/2addr v3, v9

    .line 175
    const v4, 0x3f333333    # 0.7f

    mul-float/2addr v4, v12

    const/high16 v10, 0x3fc00000    # 1.5f

    invoke-static {v4, v10}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 176
    mul-float v10, v7, v8

    sub-float v10, p2, v10

    .line 177
    iget-object v11, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    sub-float v13, v10, v3

    div-float v4, v4, p4

    sub-float v14, p3, v4

    add-float v15, v10, v3

    move/from16 v16, v5

    add-float v5, p3, v4

    invoke-virtual {v11, v13, v14, v15, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 178
    iget-object v5, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    iget-object v11, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v11}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 179
    iget-object v5, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    sub-float v11, v10, v4

    sub-float v13, p3, v3

    add-float/2addr v10, v4

    add-float v3, p3, v3

    invoke-virtual {v5, v11, v13, v10, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 180
    iget-object v3, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    iget-object v4, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 181
    iget-object v3, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    goto :goto_108

    .line 172
    :cond_106
    move/from16 v16, v5

    .line 183
    :goto_108
    iget-object v3, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->kind:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    sget-object v4, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->BATTERY_CHARGING:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    if-ne v3, v4, :cond_199

    .line 184
    iget-object v3, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/PorterDuffXfermode;

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v5}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 185
    const v3, 0x3f666666    # 0.9f

    mul-float/2addr v9, v3

    .line 186
    iget-object v3, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 187
    mul-float/2addr v7, v8

    sub-float v3, p2, v7

    div-float v4, v9, p4

    sub-float/2addr v3, v4

    .line 188
    sub-float v4, p3, v4

    .line 189
    iget-object v5, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    const v7, 0x3f147ae1    # 0.58f

    mul-float/2addr v7, v9

    add-float/2addr v7, v3

    mul-float/2addr v8, v9

    add-float/2addr v8, v4

    invoke-virtual {v5, v7, v8}, Landroid/graphics/Path;->moveTo(FF)V

    .line 190
    iget-object v5, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    mul-float v20, v20, v9

    add-float v7, v3, v20

    const v8, 0x3f0f5c29    # 0.56f

    mul-float/2addr v8, v9

    add-float/2addr v8, v4

    invoke-virtual {v5, v7, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 191
    iget-object v5, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    const v7, 0x3ef0a3d7    # 0.47f

    mul-float/2addr v7, v9

    add-float/2addr v7, v3

    invoke-virtual {v5, v7, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 192
    iget-object v5, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    mul-float v10, v9, v19

    add-float/2addr v10, v3

    const v7, 0x3f75c28f    # 0.96f

    mul-float/2addr v7, v9

    add-float/2addr v7, v4

    invoke-virtual {v5, v10, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 193
    iget-object v5, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    const v7, 0x3f4ccccd    # 0.8f

    mul-float/2addr v7, v9

    add-float/2addr v7, v3

    mul-float v8, v9, v18

    add-float/2addr v4, v8

    invoke-virtual {v5, v7, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 194
    iget-object v5, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    const v7, 0x3f07ae14    # 0.53f

    mul-float/2addr v9, v7

    add-float/2addr v3, v9

    invoke-virtual {v5, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 195
    iget-object v3, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    .line 196
    iget-object v3, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 197
    iget-object v3, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 198
    iget-object v3, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    mul-float v12, v12, v16

    invoke-virtual {v3, v12}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 199
    iget-object v3, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    iget-object v4, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 200
    iget-object v3, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 202
    :cond_199
    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 203
    iget-object v0, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 204
    return-void
.end method

.method private drawBell(Landroid/graphics/Canvas;FFFZ)V
    .registers 31

    .line 207
    move-object/from16 v0, p0

    const v1, 0x3d8f5c29    # 0.07f

    mul-float v8, p4, v1

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-static {v1, v8}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 208
    sub-float v2, p2, p4

    sub-float v3, p3, p4

    add-float v4, p2, p4

    add-float v5, p3, p4

    const/4 v6, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result v10

    .line 209
    move-object v11, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 210
    const v1, 0x3eb851ec    # 0.36f

    mul-float v1, v1, p4

    sub-float v14, p3, v1

    .line 211
    const v1, 0x3e75c28f    # 0.24f

    mul-float v1, v1, p4

    add-float v12, p3, v1

    .line 212
    const v22, 0x3e99999a    # 0.3f

    mul-float v23, p4, v22

    .line 213
    iget-object v1, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 214
    iget-object v1, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    sub-float v2, p2, v23

    invoke-virtual {v1, v2, v12}, Landroid/graphics/Path;->moveTo(FF)V

    .line 215
    iget-object v15, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    const v1, 0x3ca3d70a    # 0.02f

    mul-float v24, p4, v1

    add-float v17, p3, v24

    const v1, 0x3f4ccccd    # 0.8f

    mul-float v13, v23, v1

    sub-float v18, p2, v13

    const v1, 0x3d4ccccd    # 0.05f

    mul-float v1, v1, p4

    sub-float v19, p3, v1

    const v3, 0x3df5c28f    # 0.12f

    mul-float v3, v3, p4

    sub-float v21, p3, v3

    move/from16 v20, v18

    move/from16 v16, v2

    invoke-virtual/range {v15 .. v21}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 216
    move/from16 v20, v19

    move/from16 v19, v17

    move v2, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    add-float v16, v14, v24

    const v3, 0x3ecccccd    # 0.4f

    mul-float v15, v23, v3

    sub-float v4, p2, v15

    move v7, v14

    move/from16 v6, p2

    move v5, v14

    move/from16 v3, v16

    move v14, v2

    move/from16 v2, v18

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 217
    move v1, v12

    iget-object v12, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    add-float v2, v6, v15

    add-float v15, v6, v13

    move/from16 v17, v15

    move v13, v2

    move v2, v14

    move/from16 v18, v21

    move v14, v5

    invoke-virtual/range {v12 .. v18}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 218
    move/from16 v16, v15

    iget-object v15, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    add-float v18, v6, v23

    move/from16 v17, v20

    move/from16 v20, v18

    move/from16 v21, v1

    invoke-virtual/range {v15 .. v21}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 219
    iget-object v3, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    .line 220
    iget-object v3, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    iget-object v4, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v11, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 221
    iget-object v3, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const v4, 0x3f933333    # 1.15f

    mul-float v23, v23, v4

    sub-float v4, v6, v23

    mul-float v22, v22, v9

    sub-float v12, v1, v22

    add-float v7, v6, v23

    const v13, 0x3f666666    # 0.9f

    mul-float/2addr v13, v9

    add-float/2addr v13, v1

    invoke-virtual {v3, v4, v12, v7, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 222
    iget-object v3, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    iget-object v4, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v11, v3, v9, v9, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 223
    const v3, 0x3dcccccd    # 0.1f

    mul-float v3, v3, p4

    add-float v12, v1, v3

    iget-object v1, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v11, v6, v12, v8, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 224
    sub-float v14, v5, v24

    iget-object v1, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v11, v6, v14, v2, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 225
    if-eqz p5, :cond_12c

    .line 227
    iget-object v1, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 228
    iget-object v1, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 229
    iget-object v1, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/PorterDuffXfermode;

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 230
    iget-object v1, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    const v2, 0x40266666    # 2.6f

    mul-float/2addr v2, v9

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 231
    const v1, 0x3eae147b    # 0.34f

    mul-float v1, v1, p4

    sub-float v2, v6, v1

    sub-float v3, p3, v1

    add-float v4, v6, v1

    add-float v5, p3, v1

    iget-object v6, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    move-object v1, v11

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 232
    iget-object v1, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 233
    iget-object v1, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 234
    iget-object v6, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_12d

    .line 225
    :cond_12c
    move-object v1, v11

    .line 236
    :goto_12d
    invoke-virtual {v1, v10}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 237
    iget-object v0, v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 238
    return-void
.end method

.method private drawCamera(Landroid/graphics/Canvas;FFF)V
    .registers 11

    .line 269
    sub-float v1, p2, p4

    sub-float v2, p3, p4

    add-float v3, p2, p4

    add-float v4, p3, p4

    const/4 v5, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result p1

    .line 270
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 271
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const v2, 0x3ecccccd    # 0.4f

    mul-float/2addr v2, p4

    sub-float v3, p2, v2

    const v4, 0x3e75c28f    # 0.24f

    mul-float/2addr v4, p4

    sub-float v4, p3, v4

    add-float/2addr v2, p2

    const v5, 0x3e99999a    # 0.3f

    mul-float/2addr v5, p4

    add-float/2addr v5, p3

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 272
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr v2, p4

    iget-object v3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 273
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const v3, 0x3e3851ec    # 0.18f

    mul-float/2addr v3, p4

    sub-float v3, p2, v3

    const v4, 0x3eb851ec    # 0.36f

    mul-float/2addr v4, p4

    sub-float v4, p3, v4

    add-float/2addr v2, p2

    const v5, 0x3e4ccccd    # 0.2f

    mul-float/2addr v5, p4

    sub-float v5, p3, v5

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 274
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const v2, 0x3d4ccccd    # 0.05f

    mul-float/2addr v2, p4

    iget-object v3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 275
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/PorterDuffXfermode;

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 276
    const v1, 0x3cf5c28f    # 0.03f

    mul-float/2addr v1, p4

    add-float/2addr p3, v1

    const v1, 0x3e2e147b    # 0.17f

    mul-float/2addr v1, p4

    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p2, p3, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 277
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 278
    const v1, 0x3db851ec    # 0.09f

    mul-float/2addr p4, v1

    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p2, p3, p4, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 279
    invoke-virtual {v0, p1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 280
    return-void
.end method

.method private drawDownload(Landroid/graphics/Canvas;FFF)V
    .registers 18

    .line 413
    const v0, 0x3da3d70a    # 0.08f

    mul-float v0, v0, p4

    const v1, 0x3fe66666    # 1.8f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 414
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 415
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 416
    iget-object v0, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 417
    iget-object v0, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 418
    const v0, 0x3ea3d70a    # 0.32f

    mul-float v6, p4, v0

    sub-float v2, p3, v6

    const v0, 0x3e0f5c29    # 0.14f

    mul-float v0, v0, p4

    add-float v4, p3, v0

    iget-object v5, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    move v3, p2

    move-object v0, p1

    move v1, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 419
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 420
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    const v3, 0x3e3851ec    # 0.18f

    mul-float v3, v3, p4

    sub-float v4, p2, v3

    const v5, 0x3d23d70a    # 0.04f

    mul-float v5, v5, p4

    sub-float v5, p3, v5

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 421
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    const v4, 0x3e23d70a    # 0.16f

    mul-float v4, v4, p4

    add-float v4, p3, v4

    invoke-virtual {v2, p2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 422
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    add-float/2addr v3, p2

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 423
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    iget-object v3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 424
    const v2, 0x3e99999a    # 0.3f

    mul-float v2, v2, p4

    sub-float v8, p2, v2

    add-float v9, p3, v6

    add-float v10, p2, v2

    iget-object v12, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    move v11, v9

    move-object v7, p1

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 425
    iget-object p1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 426
    return-void
.end method

.method private drawHeadphones(Landroid/graphics/Canvas;FFF)V
    .registers 14

    .line 255
    const v1, 0x3da3d70a    # 0.08f

    mul-float/2addr v1, p4

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 256
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 257
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 258
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 259
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const v2, 0x3e99999a    # 0.3f

    mul-float v7, p4, v2

    sub-float v2, p2, v7

    const v3, 0x3eae147b    # 0.34f

    mul-float/2addr v3, p4

    sub-float v3, p3, v3

    add-float v4, p2, v7

    const v5, 0x3e851eb8    # 0.26f

    mul-float/2addr v5, p4

    add-float/2addr v5, p3

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 260
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const/4 v5, 0x0

    iget-object v6, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x43340000    # 180.0f

    const/high16 v4, 0x43340000    # 180.0f

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 261
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 262
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const v3, 0x3ec28f5c    # 0.38f

    mul-float/2addr v3, p4

    sub-float v4, p2, v3

    const v5, 0x3ca3d70a    # 0.02f

    mul-float/2addr v5, p4

    sub-float v5, p3, v5

    const v6, 0x3e4ccccd    # 0.2f

    mul-float/2addr v6, p4

    sub-float v8, p2, v6

    add-float/2addr v7, p3

    invoke-virtual {v2, v4, v5, v8, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 263
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const v4, 0x3d8f5c29    # 0.07f

    mul-float/2addr v4, p4

    iget-object v8, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4, v4, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 264
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    add-float/2addr v6, p2

    add-float/2addr v3, p2

    invoke-virtual {v2, v6, v5, v3, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 265
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    iget-object v0, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4, v4, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 266
    return-void
.end method

.method private drawHotspot(Landroid/graphics/Canvas;FFF)V
    .registers 19

    .line 374
    move/from16 v0, p2

    move/from16 v1, p3

    const v2, 0x3d8f5c29    # 0.07f

    mul-float v2, v2, p4

    const/high16 v3, 0x3fc00000    # 1.5f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 375
    iget-object v3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 376
    iget-object v3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 377
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 378
    const/4 v2, 0x1

    :goto_23
    const/4 v3, 0x2

    if-gt v2, v3, :cond_5c

    .line 379
    const v3, 0x3e2e147b    # 0.17f

    mul-float v3, v3, p4

    int-to-float v4, v2

    mul-float/2addr v3, v4

    const v4, 0x3ca3d70a    # 0.02f

    mul-float v4, v4, p4

    add-float/2addr v3, v4

    .line 380
    iget-object v4, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    sub-float v5, v0, v3

    sub-float v6, v1, v3

    add-float v7, v0, v3

    add-float/2addr v3, v1

    invoke-virtual {v4, v5, v6, v7, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 381
    iget-object v9, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const/4 v12, 0x0

    iget-object v13, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    const/high16 v10, -0x3dcc0000    # -45.0f

    const/high16 v11, 0x42b40000    # 90.0f

    move-object v8, p1

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 382
    iget-object v4, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const/4 v7, 0x0

    iget-object v8, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    const/high16 v5, 0x43070000    # 135.0f

    const/high16 v6, 0x42b40000    # 90.0f

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 378
    add-int/lit8 v2, v2, 0x1

    goto :goto_23

    .line 384
    :cond_5c
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 385
    const v2, 0x3da3d70a    # 0.08f

    mul-float v2, v2, p4

    iget-object v3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 386
    return-void
.end method

.method private drawLocation(Landroid/graphics/Canvas;FFF)V
    .registers 11

    .line 298
    sub-float v1, p2, p4

    sub-float v2, p3, p4

    add-float v3, p2, p4

    add-float v4, p3, p4

    const/4 v5, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result p1

    .line 299
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 300
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 301
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr v2, p4

    sub-float v2, p3, v2

    const v3, 0x3e75c28f    # 0.24f

    mul-float/2addr v3, p4

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, p2, v2, v3, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 302
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    const v3, 0x3e570a3d    # 0.21f

    mul-float/2addr v3, p4

    sub-float v4, p2, v3

    const v5, 0x3ca3d70a    # 0.02f

    mul-float/2addr v5, p4

    add-float/2addr v5, p3

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 303
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    const v4, 0x3ecccccd    # 0.4f

    mul-float/2addr v4, p4

    add-float/2addr p3, v4

    invoke-virtual {v1, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 304
    iget-object p3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    add-float/2addr v3, p2

    invoke-virtual {p3, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 305
    iget-object p3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    invoke-virtual {p3}, Landroid/graphics/Path;->close()V

    .line 306
    iget-object p3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p3, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 307
    iget-object p3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p3, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 308
    const p3, 0x3db851ec    # 0.09f

    mul-float/2addr p4, p3

    iget-object p3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p2, v2, p4, p3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 309
    iget-object p2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 310
    invoke-virtual {v0, p1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 311
    return-void
.end method

.method private drawMic(Landroid/graphics/Canvas;FFF)V
    .registers 19

    .line 283
    const v1, 0x3d8f5c29    # 0.07f

    mul-float v1, v1, p4

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 284
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 285
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const v3, 0x3df5c28f    # 0.12f

    mul-float v3, v3, p4

    sub-float v5, p2, v3

    const v4, 0x3ec28f5c    # 0.38f

    mul-float v4, v4, p4

    sub-float v4, p3, v4

    add-float v7, p2, v3

    const v6, 0x3d75c28f    # 0.06f

    mul-float v6, v6, p4

    add-float v6, p3, v6

    invoke-virtual {v2, v5, v4, v7, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 286
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    iget-object v4, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 287
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 288
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 289
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 290
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const v2, 0x3e6147ae    # 0.22f

    mul-float v2, v2, p4

    sub-float v3, p2, v2

    const v4, 0x3e4ccccd    # 0.2f

    mul-float v4, v4, p4

    sub-float v4, p3, v4

    add-float v6, p2, v2

    add-float v2, p3, v2

    invoke-virtual {v1, v3, v4, v6, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 291
    iget-object v9, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const/4 v12, 0x0

    iget-object v13, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    const/4 v10, 0x0

    const/high16 v11, 0x43340000    # 180.0f

    move-object v8, p1

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 292
    const v1, 0x3eb851ec    # 0.36f

    mul-float v1, v1, p4

    add-float v12, p3, v1

    iget-object v13, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    move/from16 v11, p2

    move/from16 v9, p2

    move v10, v2

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 293
    iget-object v9, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    move v8, v12

    move-object v4, p1

    move v6, v12

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 294
    iget-object v0, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 295
    return-void
.end method

.method private drawMoon(Landroid/graphics/Canvas;FFF)V
    .registers 11

    .line 314
    sub-float v1, p2, p4

    sub-float v2, p3, p4

    add-float v3, p2, p4

    add-float v4, p3, p4

    const/4 v5, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result p1

    .line 315
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 316
    const v1, 0x3ca3d70a    # 0.02f

    mul-float/2addr v1, p4

    sub-float v1, p2, v1

    const v2, 0x3eae147b    # 0.34f

    mul-float/2addr v2, p4

    iget-object v3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, p3, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 317
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/PorterDuffXfermode;

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 318
    const v1, 0x3e23d70a    # 0.16f

    mul-float/2addr v1, p4

    add-float/2addr p2, v1

    const v1, 0x3df5c28f    # 0.12f

    mul-float/2addr v1, p4

    sub-float/2addr p3, v1

    const v1, 0x3e99999a    # 0.3f

    mul-float/2addr p4, v1

    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p2, p3, p4, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 319
    iget-object p2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 320
    invoke-virtual {v0, p1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 321
    return-void
.end method

.method private drawPlane(Landroid/graphics/Canvas;FFF)V
    .registers 19

    .line 324
    move/from16 v0, p3

    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 325
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 326
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    const v2, 0x3ecccccd    # 0.4f

    mul-float v2, v2, p4

    add-float v2, p2, v2

    invoke-virtual {v1, v2, v0}, Landroid/graphics/Path;->moveTo(FF)V

    .line 327
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    const v2, 0x3d75c28f    # 0.06f

    mul-float v2, v2, p4

    add-float v2, p2, v2

    const v3, 0x3d8f5c29    # 0.07f

    mul-float v3, v3, p4

    sub-float v4, v0, v3

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 328
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    const v4, 0x3df5c28f    # 0.12f

    mul-float v4, v4, p4

    sub-float v5, p2, v4

    const v6, 0x3eb851ec    # 0.36f

    mul-float v6, v6, p4

    sub-float v7, v0, v6

    invoke-virtual {v1, v5, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 329
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    const v8, 0x3e4ccccd    # 0.2f

    mul-float v8, v8, p4

    sub-float v8, p2, v8

    invoke-virtual {v1, v8, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 330
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    const v7, 0x3d23d70a    # 0.04f

    mul-float v7, v7, p4

    sub-float v9, v0, v7

    invoke-virtual {v1, v5, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 331
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    const v9, 0x3e99999a    # 0.3f

    mul-float v9, v9, p4

    sub-float v9, p2, v9

    const v10, 0x3ca3d70a    # 0.02f

    mul-float v10, v10, p4

    sub-float v11, v0, v10

    invoke-virtual {v1, v9, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 332
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    const v11, 0x3ec28f5c    # 0.38f

    mul-float v11, v11, p4

    sub-float v11, p2, v11

    sub-float v12, v0, v4

    invoke-virtual {v1, v11, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 333
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    const v13, 0x3ed70a3d    # 0.42f

    mul-float v13, v13, p4

    sub-float v13, p2, v13

    invoke-virtual {v1, v13, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 334
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v11, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 335
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    add-float/2addr v4, v0

    invoke-virtual {v1, v13, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 336
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v11, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 337
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    add-float v4, v0, v10

    invoke-virtual {v1, v9, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 338
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    add-float v4, v0, v7

    invoke-virtual {v1, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 339
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    add-float v4, v0, v6

    invoke-virtual {v1, v8, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 340
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 341
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    add-float/2addr v0, v3

    invoke-virtual {v1, v2, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 342
    iget-object v0, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 343
    iget-object v0, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 344
    return-void
.end method

.method private drawRotateLock(Landroid/graphics/Canvas;FFF)V
    .registers 15

    .line 389
    const v1, 0x3d8f5c29    # 0.07f

    mul-float v7, p4, v1

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-static {v1, v7}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 390
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 391
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 392
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 393
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const v2, 0x3eae147b    # 0.34f

    mul-float/2addr v2, p4

    sub-float v3, p2, v2

    sub-float v4, p3, v2

    add-float v5, p2, v2

    add-float/2addr v2, p3

    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 394
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const/4 v5, 0x0

    iget-object v6, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    const/high16 v3, -0x3d900000    # -60.0f

    const/high16 v4, 0x43700000    # 240.0f

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 395
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 396
    const v2, 0x3e2e147b    # 0.17f

    mul-float/2addr v2, p4

    add-float/2addr v2, p2

    .line 397
    const v3, 0x3e947ae1    # 0.29f

    mul-float/2addr v3, p4

    sub-float v3, p3, v3

    .line 398
    iget-object v4, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    const v5, 0x3dcccccd    # 0.1f

    mul-float/2addr v5, p4

    sub-float v5, v2, v5

    const v6, 0x3d23d70a    # 0.04f

    mul-float/2addr v6, p4

    sub-float v8, v3, v6

    invoke-virtual {v4, v5, v8}, Landroid/graphics/Path;->moveTo(FF)V

    .line 399
    iget-object v4, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    add-float v5, v2, v6

    const v8, 0x3ca3d70a    # 0.02f

    mul-float/2addr v8, p4

    add-float v9, v3, v8

    invoke-virtual {v4, v5, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 400
    iget-object v4, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    sub-float/2addr v2, v6

    const v5, 0x3e0f5c29    # 0.14f

    mul-float/2addr v5, p4

    add-float/2addr v3, v5

    invoke-virtual {v4, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 401
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 402
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    iget-object v3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 403
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 404
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const v3, 0x3df5c28f    # 0.12f

    mul-float/2addr v3, p4

    sub-float v4, p2, v3

    sub-float v6, p3, v8

    add-float/2addr v3, p2

    const v8, 0x3e23d70a    # 0.16f

    mul-float/2addr v8, p4

    add-float/2addr v8, p3

    invoke-virtual {v2, v4, v6, v3, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 405
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const v3, 0x3cf5c28f    # 0.03f

    mul-float/2addr v3, p4

    iget-object v4, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 406
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 407
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    sub-float v3, p2, v7

    sub-float v4, p3, v5

    add-float v5, p2, v7

    const v6, 0x3d75c28f    # 0.06f

    mul-float/2addr v6, p4

    add-float/2addr v6, p3

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 408
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const/4 v5, 0x0

    iget-object v6, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x43340000    # 180.0f

    const/high16 v4, 0x43340000    # 180.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 409
    iget-object v0, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 410
    return-void
.end method

.method private drawSpeaker(Landroid/graphics/Canvas;FFF)V
    .registers 15

    .line 429
    const v1, 0x3d8f5c29    # 0.07f

    mul-float/2addr v1, p4

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 430
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 431
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 432
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    const v3, 0x3eb851ec    # 0.36f

    mul-float/2addr v3, p4

    sub-float v3, p2, v3

    const v4, 0x3df5c28f    # 0.12f

    mul-float/2addr v4, p4

    sub-float v5, p3, v4

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 433
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    const v6, 0x3e3851ec    # 0.18f

    mul-float/2addr v6, p4

    sub-float v6, p2, v6

    invoke-virtual {v2, v6, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 434
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    const v5, 0x3ca3d70a    # 0.02f

    mul-float/2addr v5, p4

    add-float/2addr v5, p2

    const v7, 0x3e99999a    # 0.3f

    mul-float/2addr v7, p4

    sub-float v8, p3, v7

    invoke-virtual {v2, v5, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 435
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    add-float/2addr v7, p3

    invoke-virtual {v2, v5, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 436
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    add-float/2addr v4, p3

    invoke-virtual {v2, v6, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 437
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 438
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 439
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    iget-object v3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 440
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 441
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 442
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 443
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr v2, p4

    sub-float v2, p2, v2

    const v3, 0x3e4ccccd    # 0.2f

    mul-float/2addr v3, p4

    sub-float v5, p3, v3

    const v6, 0x3e6147ae    # 0.22f

    mul-float/2addr v6, p4

    add-float/2addr v6, p2

    add-float/2addr v3, p3

    invoke-virtual {v1, v2, v5, v6, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 444
    iget-object v5, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const/4 v8, 0x0

    iget-object v9, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    const/high16 v6, -0x3db80000    # -50.0f

    const/high16 v7, 0x42c80000    # 100.0f

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 445
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const v3, 0x3eae147b    # 0.34f

    mul-float/2addr v3, p4

    sub-float v4, p3, v3

    const v5, 0x3ec28f5c    # 0.38f

    mul-float/2addr v5, p4

    add-float/2addr v5, p2

    add-float/2addr v3, p3

    invoke-virtual {v1, v2, v4, v5, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 446
    iget-object v5, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    iget-object v9, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 447
    iget-object v0, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 448
    return-void
.end method

.method private drawTorch(Landroid/graphics/Canvas;FFF)V
    .registers 14

    .line 348
    const v1, 0x3d99999a    # 0.075f

    mul-float/2addr v1, p4

    const v2, 0x3fb33333    # 1.4f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 349
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 350
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 351
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 352
    const v1, 0x3eeb851f    # 0.46f

    mul-float/2addr v1, p4

    sub-float v3, p3, v1

    const v1, 0x3eb851ec    # 0.36f

    mul-float/2addr v1, p4

    sub-float v5, p3, v1

    iget-object v6, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    move v4, p2

    move-object v1, p1

    move v2, p2

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 353
    const v1, 0x3e8a3d71    # 0.27f

    mul-float v7, p4, v1

    sub-float v2, p2, v7

    const v1, 0x3ec7ae14    # 0.39f

    mul-float/2addr v1, p4

    sub-float v3, p3, v1

    const v1, 0x3e570a3d    # 0.21f

    mul-float v8, p4, v1

    sub-float v4, p2, v8

    const v1, 0x3e99999a    # 0.3f

    mul-float/2addr v1, p4

    sub-float v5, p3, v1

    iget-object v6, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 354
    add-float v2, p2, v7

    add-float v4, p2, v8

    iget-object v6, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 355
    sub-float v2, p2, p4

    sub-float v3, p3, p4

    add-float v4, p2, p4

    add-float v5, p3, p4

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result v2

    .line 356
    iget-object v3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 357
    iget-object v3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 358
    iget-object v3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    const v4, 0x3e4ccccd    # 0.2f

    mul-float/2addr v4, p4

    sub-float v5, p2, v4

    const v6, 0x3e75c28f    # 0.24f

    mul-float/2addr v6, p4

    sub-float v6, p3, v6

    invoke-virtual {v3, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 359
    iget-object v3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    add-float/2addr v4, p2

    invoke-virtual {v3, v4, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 360
    iget-object v3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    const v4, 0x3deb851f    # 0.115f

    mul-float/2addr v4, p4

    add-float v5, p2, v4

    const v6, 0x3ca3d70a    # 0.02f

    mul-float/2addr v6, p4

    sub-float v7, p3, v6

    invoke-virtual {v3, v5, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 361
    iget-object v3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    sub-float v4, p2, v4

    invoke-virtual {v3, v4, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 362
    iget-object v3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    .line 363
    iget-object v3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->path:Landroid/graphics/Path;

    iget-object v7, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v7}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 364
    iget-object v3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    add-float/2addr v6, p3

    const v7, 0x3ed70a3d    # 0.42f

    mul-float/2addr v7, p4

    add-float/2addr v7, p3

    invoke-virtual {v3, v4, v6, v5, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 365
    iget-object v3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const v4, 0x3d8f5c29    # 0.07f

    mul-float/2addr v4, p4

    iget-object v5, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 366
    iget-object v3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/PorterDuffXfermode;

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v5}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 367
    iget-object v3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const v4, 0x3d03126f    # 0.032f

    mul-float/2addr v4, p4

    sub-float v5, p2, v4

    const v6, 0x3dcccccd    # 0.1f

    mul-float/2addr v6, p4

    add-float/2addr v6, p3

    add-float v7, p2, v4

    const v8, 0x3e6147ae    # 0.22f

    mul-float/2addr v8, p4

    add-float/2addr v8, p3

    invoke-virtual {v3, v5, v6, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 368
    iget-object v3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    iget-object v5, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 369
    iget-object v0, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 370
    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 371
    return-void
.end method

.method private drawVibrate(Landroid/graphics/Canvas;FFF)V
    .registers 15

    .line 241
    const v1, 0x3d8f5c29    # 0.07f

    mul-float/2addr v1, p4

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 242
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 243
    iget-object v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 244
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 245
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const v2, 0x3e0f5c29    # 0.14f

    mul-float/2addr v2, p4

    sub-float v3, p2, v2

    const v4, 0x3e99999a    # 0.3f

    mul-float/2addr v4, p4

    sub-float v5, p3, v4

    add-float/2addr v2, p2

    add-float/2addr v4, p3

    invoke-virtual {v1, v3, v5, v2, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 246
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->rect:Landroid/graphics/RectF;

    const v2, 0x3d75c28f    # 0.06f

    mul-float/2addr v2, p4

    iget-object v3, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 247
    const/4 v1, -0x1

    .line 251
    :goto_3c
    iget-object v9, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    .line 247
    const/4 v2, 0x1

    if-gt v1, v2, :cond_6d

    .line 248
    int-to-float v2, v1

    mul-float/2addr v2, p4

    const v3, 0x3e851eb8    # 0.26f

    mul-float/2addr v3, v2

    add-float v5, p2, v3

    const v3, 0x3e19999a    # 0.15f

    mul-float/2addr v3, p4

    sub-float v6, p3, v3

    add-float v8, p3, v3

    move v7, v5

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 249
    const v3, 0x3ec28f5c    # 0.38f

    mul-float/2addr v2, v3

    add-float v5, p2, v2

    const v2, 0x3db851ec    # 0.09f

    mul-float/2addr v2, p4

    sub-float v6, p3, v2

    add-float v8, p3, v2

    iget-object v9, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    move v7, v5

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 247
    add-int/lit8 v1, v1, 0x2

    goto :goto_3c

    .line 251
    :cond_6d
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 252
    return-void
.end method

.method public static of(Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;)Ldev/android/dynamicisland/island/graphics/GlyphIcon;
    .registers 3

    .line 45
    new-instance v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v0, p0, v1}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;-><init>(Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;F)V

    return-object v0
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 11

    .line 89
    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {p0}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 90
    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_10

    .line 91
    return-void

    .line 93
    :cond_10
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v7

    .line 94
    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    .line 95
    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    .line 96
    iget v0, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->color:I

    ushr-int/lit8 v0, v0, 0x18

    int-to-float v0, v0

    iget v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->alpha:I

    int-to-float v1, v1

    const/high16 v2, 0x437f0000    # 255.0f

    div-float/2addr v1, v2

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 97
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 98
    iget-object v1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    iget v2, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->color:I

    const v3, 0xffffff

    and-int/2addr v2, v3

    shl-int/lit8 v0, v0, 0x18

    or-int/2addr v0, v2

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 99
    iget-object v0, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->kind:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->ordinal()I

    move-result v0

    packed-switch v0, :pswitch_data_96

    goto :goto_95

    .line 145
    :pswitch_52
    invoke-direct {p0, p1, v5, v6, v7}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->drawSpeaker(Landroid/graphics/Canvas;FFF)V

    .line 146
    goto :goto_95

    .line 142
    :pswitch_56
    invoke-direct {p0, p1, v5, v6, v7}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->drawDownload(Landroid/graphics/Canvas;FFF)V

    .line 143
    goto :goto_95

    .line 139
    :pswitch_5a
    invoke-direct {p0, p1, v5, v6, v7}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->drawRotateLock(Landroid/graphics/Canvas;FFF)V

    .line 140
    goto :goto_95

    .line 136
    :pswitch_5e
    invoke-direct {p0, p1, v5, v6, v7}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->drawHotspot(Landroid/graphics/Canvas;FFF)V

    .line 137
    goto :goto_95

    .line 133
    :pswitch_62
    invoke-direct {p0, p1, v5, v6, v7}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->drawTorch(Landroid/graphics/Canvas;FFF)V

    .line 134
    goto :goto_95

    .line 130
    :pswitch_66
    invoke-direct {p0, p1, v5, v6, v7}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->drawPlane(Landroid/graphics/Canvas;FFF)V

    .line 131
    goto :goto_95

    .line 127
    :pswitch_6a
    invoke-direct {p0, p1, v5, v6, v7}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->drawMoon(Landroid/graphics/Canvas;FFF)V

    .line 128
    goto :goto_95

    .line 124
    :pswitch_6e
    invoke-direct {p0, p1, v5, v6, v7}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->drawLocation(Landroid/graphics/Canvas;FFF)V

    .line 125
    goto :goto_95

    .line 121
    :pswitch_72
    invoke-direct {p0, p1, v5, v6, v7}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->drawMic(Landroid/graphics/Canvas;FFF)V

    .line 122
    goto :goto_95

    .line 118
    :pswitch_76
    invoke-direct {p0, p1, v5, v6, v7}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->drawCamera(Landroid/graphics/Canvas;FFF)V

    .line 119
    goto :goto_95

    .line 115
    :pswitch_7a
    invoke-direct {p0, p1, v5, v6, v7}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->drawHeadphones(Landroid/graphics/Canvas;FFF)V

    .line 116
    goto :goto_95

    .line 112
    :pswitch_7e
    invoke-direct {p0, p1, v5, v6, v7}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->drawVibrate(Landroid/graphics/Canvas;FFF)V

    .line 113
    goto :goto_95

    .line 109
    :pswitch_82
    const/4 v8, 0x1

    move-object v3, p0

    move-object v4, p1

    invoke-direct/range {v3 .. v8}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->drawBell(Landroid/graphics/Canvas;FFFZ)V

    .line 110
    goto :goto_95

    .line 106
    :pswitch_89
    move-object v4, p1

    const/4 v8, 0x0

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->drawBell(Landroid/graphics/Canvas;FFFZ)V

    .line 107
    goto :goto_95

    .line 103
    :pswitch_90
    move-object v4, p1

    invoke-direct {p0, v4, v5, v6, v7}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->drawBattery(Landroid/graphics/Canvas;FFF)V

    .line 104
    nop

    .line 150
    :goto_95
    return-void

    :pswitch_data_96
    .packed-switch 0x0
        :pswitch_90
        :pswitch_90
        :pswitch_89
        :pswitch_82
        :pswitch_7e
        :pswitch_7a
        :pswitch_76
        :pswitch_72
        :pswitch_6e
        :pswitch_6a
        :pswitch_66
        :pswitch_62
        :pswitch_5e
        :pswitch_5a
        :pswitch_90
        :pswitch_56
        :pswitch_52
    .end packed-switch
.end method

.method public getIntrinsicHeight()I
    .registers 2

    .line 84
    const/16 v0, 0x60

    return v0
.end method

.method public getIntrinsicWidth()I
    .registers 2

    .line 79
    const/16 v0, 0x60

    return v0
.end method

.method public getOpacity()I
    .registers 2

    .line 74
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .registers 2

    .line 64
    iput p1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->alpha:I

    .line 65
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    .line 69
    iget-object v0, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 70
    return-void
.end method

.method public setTint(I)V
    .registers 2

    .line 58
    iput p1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->color:I

    .line 59
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->invalidateSelf()V

    .line 60
    return-void
.end method

.method public setTintList(Landroid/content/res/ColorStateList;)V
    .registers 2

    .line 50
    if-eqz p1, :cond_b

    .line 51
    invoke-virtual {p1}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result p1

    iput p1, p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->color:I

    .line 52
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->invalidateSelf()V

    .line 54
    :cond_b
    return-void
.end method
