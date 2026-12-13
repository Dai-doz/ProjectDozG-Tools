.class public abstract Ldev/android/dynamicisland/island/view/card/CardBody;
.super Ljava/lang/Object;
.source "CardBody.java"


# static fields
.field private static final HIT_SLOP_DP:F = 6.0f

.field private static final MAX_TEXT_BUTTONS:I = 0x3

.field private static final PRESS_HALO_ALPHA:F = 0.16f

.field private static final PRESS_SHRINK:F = 0.14f

.field private static final ROW_FADE_MS:F = 200.0f


# instance fields
.field final buttons:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/view/card/Btn;",
            ">;"
        }
    .end annotation
.end field

.field public h:F

.field public final item:Ldev/android/dynamicisland/island/model/IslandItem;

.field final owner:Ldev/android/dynamicisland/island/view/IslandView;

.field public final w:F


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;F)V
    .registers 5

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->buttons:Ljava/util/List;

    .line 38
    iput-object p1, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    .line 39
    iput-object p2, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 40
    iput p3, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->w:F

    .line 41
    return-void
.end method

.method private drawButton(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/view/card/Btn;F)V
    .registers 14

    .line 95
    iget-boolean v2, p2, Ldev/android/dynamicisland/island/view/card/Btn;->circle:Z

    const/4 v3, -0x1

    const/high16 v4, 0x40000000    # 2.0f

    if-nez v2, :cond_72

    .line 96
    iget v2, p2, Ldev/android/dynamicisland/island/view/card/Btn;->glyph:I

    .line 101
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    .line 96
    if-eqz v2, :cond_3c

    .line 97
    iget-object v2, v5, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    invoke-static {v3, p3}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 98
    iget v1, p2, Ldev/android/dynamicisland/island/view/card/Btn;->glyph:I

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, v3, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v4, v5

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v5, v0, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Ldev/android/dynamicisland/island/graphics/Glyphs;->draw(Landroid/graphics/Canvas;IFFFLandroid/graphics/Paint;)V

    .line 99
    return-void

    .line 101
    :cond_3c
    iget-object v3, v5, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    iget v5, p2, Ldev/android/dynamicisland/island/view/card/Btn;->bg:I

    invoke-static {v5, p3}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 102
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, v3, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    div-float/2addr v5, v4

    iget-object v6, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v6, v6, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    div-float/2addr v6, v4

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v5, v6, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 103
    iget-object v3, p2, Ldev/android/dynamicisland/island/view/card/Btn;->label:Ljava/lang/String;

    if-eqz v3, :cond_71

    .line 104
    iget-object v1, p2, Ldev/android/dynamicisland/island/view/card/Btn;->label:Ljava/lang/String;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, v3, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    invoke-direct {p0, p1, v1, v3, p3}, Ldev/android/dynamicisland/island/view/card/CardBody;->drawLabel(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/graphics/RectF;F)V

    .line 106
    :cond_71
    return-void

    .line 108
    :cond_72
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    iget v6, p2, Ldev/android/dynamicisland/island/view/card/Btn;->bg:I

    invoke-static {v6, p3}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 109
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    iget-object v6, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v6, v6, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v6}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 110
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    iget v6, p2, Ldev/android/dynamicisland/island/view/card/Btn;->bg:I

    const v7, 0xffffff

    if-ne v6, v7, :cond_9d

    const v6, 0x3f19999a    # 0.6f

    goto :goto_a0

    :cond_9d
    const v6, 0x3ee147ae    # 0.44f

    :goto_a0
    mul-float v7, v5, v6

    .line 111
    iget v5, p2, Ldev/android/dynamicisland/island/view/card/Btn;->glyph:I

    if-eqz v5, :cond_f0

    .line 113
    iget-object v4, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    iget v5, p2, Ldev/android/dynamicisland/island/view/card/Btn;->bg:I

    if-ne v5, v3, :cond_b0

    const/high16 v3, -0x1000000

    :cond_b0
    invoke-static {v3, p3}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v3

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 114
    iget v3, p2, Ldev/android/dynamicisland/island/view/card/Btn;->glyph:I

    const/4 v4, 0x1

    if-eq v3, v4, :cond_c4

    iget v3, p2, Ldev/android/dynamicisland/island/view/card/Btn;->glyph:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_c2

    goto :goto_c4

    :cond_c2
    move v4, v7

    goto :goto_d2

    .line 115
    :cond_c4
    :goto_c4
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, v3, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    const v4, 0x3ecccccd    # 0.4f

    mul-float v7, v3, v4

    move v4, v7

    .line 117
    :goto_d2
    iget v1, p2, Ldev/android/dynamicisland/island/view/card/Btn;->glyph:I

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, v3, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    move v2, v3

    move v3, v5

    move-object v5, v0

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Ldev/android/dynamicisland/island/graphics/Glyphs;->draw(Landroid/graphics/Canvas;IFFFLandroid/graphics/Paint;)V

    .line 118
    return-void

    .line 120
    :cond_f0
    iget-object v2, p2, Ldev/android/dynamicisland/island/view/card/Btn;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_119

    .line 121
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    move-object v3, v2

    iget-object v2, p2, Ldev/android/dynamicisland/island/view/card/Btn;->icon:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    div-float v4, v7, v4

    sub-float v5, v1, v4

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    sub-float v6, v0, v4

    const/4 v9, 0x0

    move-object v0, v3

    const/4 v3, 0x0

    const/4 v4, -0x1

    move-object v1, p1

    move v8, p3

    invoke-virtual/range {v0 .. v9}, Ldev/android/dynamicisland/island/view/IslandView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V

    goto :goto_126

    .line 122
    :cond_119
    iget-object v3, p2, Ldev/android/dynamicisland/island/view/card/Btn;->label:Ljava/lang/String;

    if-eqz v3, :cond_126

    .line 123
    iget-object v1, p2, Ldev/android/dynamicisland/island/view/card/Btn;->label:Ljava/lang/String;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, v3, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    invoke-direct {p0, p1, v1, v3, p3}, Ldev/android/dynamicisland/island/view/card/CardBody;->drawLabel(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/graphics/RectF;F)V

    .line 125
    :cond_126
    :goto_126
    return-void
.end method

.method private drawLabel(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/graphics/RectF;F)V
    .registers 8

    .line 128
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->buttonPaint:Landroid/text/TextPaint;

    const/4 v1, -0x1

    invoke-static {v1, p4}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result p4

    invoke-virtual {v0, p4}, Landroid/text/TextPaint;->setColor(I)V

    .line 129
    iget-object p4, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object p4, p4, Ldev/android/dynamicisland/island/view/IslandView;->buttonPaint:Landroid/text/TextPaint;

    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v1, v2}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v1

    sub-float/2addr v0, v1

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {p2, p4, v0, v1}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    .line 130
    iget-object p4, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object p4, p4, Ldev/android/dynamicisland/island/view/IslandView;->buttonPaint:Landroid/text/TextPaint;

    invoke-virtual {p4}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p4

    .line 131
    invoke-virtual {p3}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerY()F

    move-result p3

    iget v1, p4, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget p4, p4, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v1, p4

    const/high16 p4, 0x40000000    # 2.0f

    div-float/2addr v1, p4

    sub-float/2addr p3, v1

    iget-object p4, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object p4, p4, Ldev/android/dynamicisland/island/view/IslandView;->buttonPaint:Landroid/text/TextPaint;

    invoke-virtual {p1, p2, v0, p3, p4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 132
    return-void
.end method


# virtual methods
.method public abstract draw(Landroid/graphics/Canvas;FFFJ)V
.end method

.method public drawBackground(Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V
    .registers 4

    .line 52
    return-void
.end method

.method drawButtons(Landroid/graphics/Canvas;FFF)V
    .registers 15

    .line 71
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->buttons:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/view/card/Btn;

    .line 72
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    iget-object v3, v1, Ldev/android/dynamicisland/island/view/card/Btn;->r:Landroid/graphics/RectF;

    invoke-virtual {v2, v3}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 73
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    invoke-virtual {v2, p2, p3}, Landroid/graphics/RectF;->offset(FF)V

    .line 74
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-virtual {v2, v1, v3}, Ldev/android/dynamicisland/island/view/IslandView;->pressOf(Ldev/android/dynamicisland/island/view/card/Btn;Ldev/android/dynamicisland/island/model/IslandItem;)F

    move-result v2

    .line 75
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v3

    .line 76
    const/4 v4, 0x0

    cmpl-float v5, v2, v4

    if-eqz v5, :cond_c8

    .line 77
    const v6, 0x3e0f5c29    # 0.14f

    mul-float/2addr v6, v2

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float v6, v7, v6

    .line 78
    iget-object v8, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v8, v8, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    invoke-virtual {v8}, Landroid/graphics/RectF;->centerX()F

    move-result v8

    iget-object v9, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v9, v9, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    invoke-virtual {v9}, Landroid/graphics/RectF;->centerY()F

    move-result v9

    invoke-virtual {p1, v6, v6, v8, v9}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 79
    if-lez v5, :cond_c8

    .line 80
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    iget-object v6, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v6, v6, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    iget-boolean v8, v1, Ldev/android/dynamicisland/island/view/card/Btn;->circle:Z

    if-eqz v8, :cond_6c

    goto :goto_74

    :cond_6c
    iget-object v4, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v8, 0x41200000    # 10.0f

    invoke-virtual {v4, v8}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v4

    :goto_74
    add-float/2addr v5, v4

    .line 81
    iget-object v4, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    const v8, 0x3e23d70a    # 0.16f

    mul-float/2addr v8, p4

    invoke-static {v7, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    mul-float/2addr v8, v2

    const/4 v2, -0x1

    invoke-static {v2, v8}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 82
    iget-boolean v2, v1, Ldev/android/dynamicisland/island/view/card/Btn;->circle:Z

    if-nez v2, :cond_b1

    iget v2, v1, Ldev/android/dynamicisland/island/view/card/Btn;->glyph:I

    if-eqz v2, :cond_93

    goto :goto_b1

    .line 85
    :cond_93
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    div-float/2addr v4, v6

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    div-float/2addr v5, v6

    iget-object v6, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v6, v6, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_c8

    .line 83
    :cond_b1
    :goto_b1
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    iget-object v6, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v6, v6, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 89
    :cond_c8
    :goto_c8
    invoke-direct {p0, p1, v1, p4}, Ldev/android/dynamicisland/island/view/card/CardBody;->drawButton(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/view/card/Btn;F)V

    .line 90
    invoke-virtual {p1, v3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 91
    goto/16 :goto_6

    .line 92
    :cond_d0
    return-void
.end method

.method public hit(FF)Ldev/android/dynamicisland/island/view/card/Btn;
    .registers 7

    .line 56
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v0

    .line 57
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->buttons:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_40

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/android/dynamicisland/island/view/card/Btn;

    .line 58
    iget-object v3, v2, Ldev/android/dynamicisland/island/view/card/Btn;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    sub-float/2addr v3, v0

    cmpl-float v3, p1, v3

    if-ltz v3, :cond_3f

    iget-object v3, v2, Ldev/android/dynamicisland/island/view/card/Btn;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    add-float/2addr v3, v0

    cmpg-float v3, p1, v3

    if-gtz v3, :cond_3f

    iget-object v3, v2, Ldev/android/dynamicisland/island/view/card/Btn;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    sub-float/2addr v3, v0

    cmpl-float v3, p2, v3

    if-ltz v3, :cond_3f

    iget-object v3, v2, Ldev/android/dynamicisland/island/view/card/Btn;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v3, v0

    cmpg-float v3, p2, v3

    if-gtz v3, :cond_3f

    .line 59
    return-object v2

    .line 61
    :cond_3f
    goto :goto_e

    .line 62
    :cond_40
    const/4 p1, 0x0

    return-object p1
.end method

.method layoutTextButtons(FF)F
    .registers 14

    .line 139
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v0, v0, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x3

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 140
    if-nez v0, :cond_11

    .line 141
    const/4 p1, 0x0

    return p1

    .line 143
    :cond_11
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {v1, v2}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v1

    .line 144
    iget v2, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->w:F

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v3, p2

    sub-float/2addr v2, v3

    add-int/lit8 v3, v0, -0x1

    int-to-float v3, v3

    mul-float/2addr v3, v1

    sub-float/2addr v2, v3

    int-to-float v3, v0

    div-float/2addr v2, v3

    .line 145
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v4, 0x42200000    # 40.0f

    invoke-virtual {v3, v4}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v3

    .line 146
    const/4 v4, 0x0

    :goto_2f
    if-ge v4, v0, :cond_73

    .line 147
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v5, v5, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldev/android/dynamicisland/island/model/IslandItem$Action;

    .line 148
    new-instance v6, Ldev/android/dynamicisland/island/view/card/Btn;

    invoke-direct {v6}, Ldev/android/dynamicisland/island/view/card/Btn;-><init>()V

    .line 149
    iget-object v7, v6, Ldev/android/dynamicisland/island/view/card/Btn;->r:Landroid/graphics/RectF;

    int-to-float v8, v4

    add-float v9, v2, v1

    mul-float/2addr v8, v9

    add-float/2addr v8, p2

    add-float v9, v8, v2

    add-float v10, p1, v3

    invoke-virtual {v7, v8, p1, v9, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 150
    iget-object v7, v5, Ldev/android/dynamicisland/island/model/IslandItem$Action;->title:Ljava/lang/CharSequence;

    if-eqz v7, :cond_59

    iget-object v7, v5, Ldev/android/dynamicisland/island/model/IslandItem$Action;->title:Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_5a

    :cond_59
    const/4 v7, 0x0

    :goto_5a
    iput-object v7, v6, Ldev/android/dynamicisland/island/view/card/Btn;->label:Ljava/lang/String;

    .line 151
    iget-boolean v7, v5, Ldev/android/dynamicisland/island/model/IslandItem$Action;->destructive:Z

    if-eqz v7, :cond_64

    const v7, -0xc4d0

    goto :goto_67

    :cond_64
    const v7, 0x2effffff

    :goto_67
    iput v7, v6, Ldev/android/dynamicisland/island/view/card/Btn;->bg:I

    .line 152
    iput-object v5, v6, Ldev/android/dynamicisland/island/view/card/Btn;->action:Ldev/android/dynamicisland/island/model/IslandItem$Action;

    .line 153
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/card/CardBody;->buttons:Ljava/util/List;

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 146
    add-int/lit8 v4, v4, 0x1

    goto :goto_2f

    .line 155
    :cond_73
    return v3
.end method

.method rowAlpha(JI)F
    .registers 8

    .line 67
    int-to-long v0, p3

    const-wide/16 v2, 0x1e

    mul-long/2addr v0, v2

    sub-long/2addr p1, v0

    long-to-float p1, p1

    const/high16 p2, 0x43480000    # 200.0f

    div-float/2addr p1, p2

    invoke-static {p1}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result p1

    return p1
.end method
