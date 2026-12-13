.class public final Ldev/android/dynamicisland/island/view/card/TimerBody;
.super Ldev/android/dynamicisland/island/view/card/CardBody;
.source "TimerBody.java"


# static fields
.field private static final GLYPH_STOP:I = 0x6

.field private static final MAX_BUTTONS:I = 0x3


# instance fields
.field final call:Z

.field final iconSize:F

.field final label:Ljava/lang/String;

.field final pad:F


# direct methods
.method public constructor <init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;F)V
    .registers 21

    .line 35
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct/range {p0 .. p3}, Ldev/android/dynamicisland/island/view/card/CardBody;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;F)V

    .line 36
    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {v1, v3}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v3

    iput v3, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->pad:F

    .line 37
    iget-object v3, v2, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    sget-object v4, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->CALL:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ne v3, v4, :cond_1b

    move v3, v6

    goto :goto_1c

    :cond_1b
    move v3, v5

    :goto_1c
    iput-boolean v3, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->call:Z

    .line 38
    iget-boolean v3, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->call:Z

    if-eqz v3, :cond_25

    const/high16 v3, 0x42200000    # 40.0f

    goto :goto_27

    :cond_25
    const/high16 v3, 0x41f00000    # 30.0f

    :goto_27
    invoke-virtual {v1, v3}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v3

    iput v3, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->iconSize:F

    .line 39
    const/high16 v3, 0x42a80000    # 84.0f

    invoke-virtual {v1, v3}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v3

    iput v3, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->h:F

    .line 40
    iget-object v3, v2, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    if-eqz v3, :cond_3c

    iget-object v3, v2, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    goto :goto_3e

    :cond_3c
    iget-object v3, v2, Ldev/android/dynamicisland/island/model/IslandItem;->appName:Ljava/lang/CharSequence;

    .line 41
    :goto_3e
    const/4 v4, 0x0

    if-nez v3, :cond_43

    move-object v3, v4

    goto :goto_47

    :cond_43
    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_47
    iput-object v3, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->label:Ljava/lang/String;

    .line 42
    const/high16 v3, 0x42380000    # 46.0f

    invoke-virtual {v1, v3}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v3

    .line 43
    const/high16 v7, 0x41200000    # 10.0f

    invoke-virtual {v1, v7}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v7

    .line 44
    iget v8, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->pad:F

    sub-float v8, p3, v8

    .line 45
    iget-object v9, v2, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    const/4 v10, 0x3

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 46
    nop

    .line 48
    sub-int/2addr v9, v6

    move v10, v5

    :goto_67
    if-ltz v9, :cond_130

    .line 49
    iget-object v11, v2, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    invoke-interface {v11, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ldev/android/dynamicisland/island/model/IslandItem$Action;

    .line 50
    new-instance v12, Ldev/android/dynamicisland/island/view/card/Btn;

    invoke-direct {v12}, Ldev/android/dynamicisland/island/view/card/Btn;-><init>()V

    .line 51
    iput-object v11, v12, Ldev/android/dynamicisland/island/view/card/Btn;->action:Ldev/android/dynamicisland/island/model/IslandItem$Action;

    .line 52
    iget-object v13, v11, Ldev/android/dynamicisland/island/model/IslandItem$Action;->icon:Landroid/graphics/drawable/Drawable;

    iput-object v13, v12, Ldev/android/dynamicisland/island/view/card/Btn;->icon:Landroid/graphics/drawable/Drawable;

    .line 53
    iget-object v13, v11, Ldev/android/dynamicisland/island/model/IslandItem$Action;->title:Ljava/lang/CharSequence;

    if-nez v13, :cond_82

    move-object v13, v4

    goto :goto_88

    :cond_82
    iget-object v13, v11, Ldev/android/dynamicisland/island/model/IslandItem$Action;->title:Ljava/lang/CharSequence;

    invoke-interface {v13}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v13

    :goto_88
    iput-object v13, v12, Ldev/android/dynamicisland/island/view/card/Btn;->label:Ljava/lang/String;

    .line 54
    iget-object v13, v11, Ldev/android/dynamicisland/island/model/IslandItem$Action;->icon:Landroid/graphics/drawable/Drawable;

    if-nez v13, :cond_99

    iget-object v13, v11, Ldev/android/dynamicisland/island/model/IslandItem$Action;->runnable:Ljava/lang/Runnable;

    if-nez v13, :cond_99

    iget v13, v11, Ldev/android/dynamicisland/island/model/IslandItem$Action;->glyph:I

    if-eqz v13, :cond_97

    goto :goto_99

    :cond_97
    move v13, v5

    goto :goto_9a

    :cond_99
    :goto_99
    move v13, v6

    :goto_9a
    iput-boolean v13, v12, Ldev/android/dynamicisland/island/view/card/Btn;->circle:Z

    .line 55
    iget v13, v11, Ldev/android/dynamicisland/island/model/IslandItem$Action;->glyph:I

    iput v13, v12, Ldev/android/dynamicisland/island/view/card/Btn;->glyph:I

    .line 56
    iget v13, v11, Ldev/android/dynamicisland/island/model/IslandItem$Action;->glyph:I

    if-eqz v13, :cond_a6

    .line 57
    iput-object v4, v12, Ldev/android/dynamicisland/island/view/card/Btn;->icon:Landroid/graphics/drawable/Drawable;

    .line 59
    :cond_a6
    iget-boolean v13, v11, Ldev/android/dynamicisland/island/model/IslandItem$Action;->destructive:Z

    if-eqz v13, :cond_b0

    .line 60
    const v13, -0xc4d0

    iput v13, v12, Ldev/android/dynamicisland/island/view/card/Btn;->bg:I

    goto :goto_dc

    .line 61
    :cond_b0
    iget v13, v11, Ldev/android/dynamicisland/island/model/IslandItem$Action;->glyph:I

    const v14, -0xc5c5c4

    if-eqz v13, :cond_bf

    .line 62
    iget-boolean v13, v11, Ldev/android/dynamicisland/island/model/IslandItem$Action;->active:Z

    if-eqz v13, :cond_bc

    const/4 v14, -0x1

    :cond_bc
    iput v14, v12, Ldev/android/dynamicisland/island/view/card/Btn;->bg:I

    goto :goto_dc

    .line 63
    :cond_bf
    if-nez v10, :cond_da

    if-nez v9, :cond_da

    .line 65
    iget-boolean v10, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->call:Z

    if-eqz v10, :cond_cb

    const v10, -0xcb38a7

    goto :goto_d6

    :cond_cb
    iget v10, v2, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    const/high16 v13, -0x1000000

    const v14, 0x3e19999a    # 0.15f

    invoke-static {v10, v13, v14}, Ldev/android/dynamicisland/island/graphics/Colors;->blend(IIF)I

    move-result v10

    :goto_d6
    iput v10, v12, Ldev/android/dynamicisland/island/view/card/Btn;->bg:I

    .line 66
    move v10, v6

    goto :goto_dc

    .line 68
    :cond_da
    iput v14, v12, Ldev/android/dynamicisland/island/view/card/Btn;->bg:I

    .line 70
    :goto_dc
    iget-object v13, v11, Ldev/android/dynamicisland/island/model/IslandItem$Action;->runnable:Ljava/lang/Runnable;

    if-eqz v13, :cond_eb

    iget-object v11, v11, Ldev/android/dynamicisland/island/model/IslandItem$Action;->icon:Landroid/graphics/drawable/Drawable;

    if-nez v11, :cond_eb

    iget v11, v12, Ldev/android/dynamicisland/island/view/card/Btn;->glyph:I

    if-nez v11, :cond_eb

    .line 71
    const/4 v11, 0x6

    iput v11, v12, Ldev/android/dynamicisland/island/view/card/Btn;->glyph:I

    .line 74
    :cond_eb
    iget-boolean v11, v12, Ldev/android/dynamicisland/island/view/card/Btn;->circle:Z

    if-eqz v11, :cond_f1

    .line 75
    move v11, v3

    goto :goto_111

    .line 77
    :cond_f1
    const/high16 v11, 0x42dc0000    # 110.0f

    invoke-virtual {v1, v11}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v11

    iget-object v13, v1, Ldev/android/dynamicisland/island/view/IslandView;->buttonPaint:Landroid/text/TextPaint;

    iget-object v14, v12, Ldev/android/dynamicisland/island/view/card/Btn;->label:Ljava/lang/String;

    if-nez v14, :cond_100

    const-string v14, ""

    goto :goto_102

    :cond_100
    iget-object v14, v12, Ldev/android/dynamicisland/island/view/card/Btn;->label:Ljava/lang/String;

    :goto_102
    invoke-virtual {v13, v14}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v13

    const/high16 v14, 0x41e00000    # 28.0f

    invoke-virtual {v1, v14}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v14

    add-float/2addr v13, v14

    invoke-static {v11, v13}, Ljava/lang/Math;->min(FF)F

    move-result v11

    .line 79
    :goto_111
    iget-object v13, v12, Ldev/android/dynamicisland/island/view/card/Btn;->r:Landroid/graphics/RectF;

    sub-float v14, v8, v11

    iget v15, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->h:F

    sub-float/2addr v15, v3

    const/high16 v16, 0x40000000    # 2.0f

    div-float v15, v15, v16

    iget v4, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->h:F

    add-float/2addr v4, v3

    div-float v4, v4, v16

    invoke-virtual {v13, v14, v15, v8, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 80
    add-float/2addr v11, v7

    sub-float/2addr v8, v11

    .line 81
    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->buttons:Ljava/util/List;

    invoke-interface {v4, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 48
    add-int/lit8 v9, v9, -0x1

    const/4 v4, 0x0

    goto/16 :goto_67

    .line 83
    :cond_130
    return-void
.end method

.method private drawCallLines(Landroid/graphics/Canvas;FFFFLjava/lang/String;)V
    .registers 15

    .line 147
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->titlePaint:Landroid/text/TextPaint;

    const/4 v1, -0x1

    invoke-static {v1, p2}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 148
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->label:Ljava/lang/String;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->titlePaint:Landroid/text/TextPaint;

    sub-float/2addr p5, p4

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v0, v1, p5, v2}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object p5

    invoke-interface {p5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p5

    .line 149
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->titlePaint:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    .line 150
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {v1, v2}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v1

    sub-float v1, p3, v1

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->descent:F

    sub-float/2addr v1, v0

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->titlePaint:Landroid/text/TextPaint;

    invoke-virtual {p1, p5, p4, v1, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 151
    if-eqz p6, :cond_82

    .line 152
    iget-object p5, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object p5, p5, Ldev/android/dynamicisland/island/view/IslandView;->trailPaint:Landroid/text/TextPaint;

    const v0, -0xcb38a7

    invoke-static {v0, p2}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result p2

    invoke-virtual {p5, p2}, Landroid/text/TextPaint;->setColor(I)V

    .line 153
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object p2, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object p2, p2, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p5, "#call"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object p2, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v4, p2, Ldev/android/dynamicisland/island/view/IslandView;->trailPaint:Landroid/text/TextPaint;

    iget-object p2, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 p5, 0x40800000    # 4.0f

    invoke-virtual {p2, p5}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result p2

    add-float/2addr p3, p2

    iget-object p2, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object p2, p2, Ldev/android/dynamicisland/island/view/IslandView;->trailPaint:Landroid/text/TextPaint;

    invoke-virtual {p2}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p2

    iget p2, p2, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float v6, p3, p2

    const/4 v7, 0x0

    move-object v1, p1

    move v5, p4

    move-object v3, p6

    invoke-virtual/range {v0 .. v7}, Ldev/android/dynamicisland/island/view/IslandView;->drawTime(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Paint;FFZ)V

    .line 155
    :cond_82
    return-void
.end method

.method private drawTimeAndLabel(Landroid/graphics/Canvas;FFFFLjava/lang/String;)V
    .registers 20

    .line 123
    move-object/from16 v9, p6

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->bigTimePaint:Landroid/text/TextPaint;

    invoke-virtual {v1}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v1

    .line 124
    iget v2, v1, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v3, v1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float v10, v2, v3

    .line 125
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->label:Ljava/lang/String;

    if-eqz v2, :cond_26

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->smallPaint:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->getTextSize()F

    move-result v2

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-virtual {v3, v4}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v3

    add-float/2addr v2, v3

    goto :goto_27

    :cond_26
    const/4 v2, 0x0

    .line 126
    :goto_27
    add-float/2addr v2, v10

    const/high16 v11, 0x40000000    # 2.0f

    div-float/2addr v2, v11

    sub-float v12, p3, v2

    .line 127
    if-eqz v9, :cond_78

    .line 128
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->bigTimePaint:Landroid/text/TextPaint;

    const/4 v3, -0x1

    invoke-static {v3, p2}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 129
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->bigTimePaint:Landroid/text/TextPaint;

    sub-float v3, p5, p4

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v9, v2, v3, v4}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    .line 130
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v3, v3, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "#card"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/IslandView;->bigTimePaint:Landroid/text/TextPaint;

    iget v1, v1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float v7, v12, v1

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-boolean v8, v1, Ldev/android/dynamicisland/island/model/IslandItem;->chronoCountDown:Z

    move/from16 v6, p4

    move-object v1, v2

    move-object v2, p1

    invoke-virtual/range {v1 .. v8}, Ldev/android/dynamicisland/island/view/IslandView;->drawTime(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Paint;FFZ)V

    goto :goto_7a

    .line 127
    :cond_78
    move/from16 v6, p4

    .line 132
    :goto_7a
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->label:Ljava/lang/String;

    if-eqz v1, :cond_d3

    .line 133
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->smallPaint:Landroid/text/TextPaint;

    const v3, -0x66000001

    invoke-static {v3, p2}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 134
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->label:Ljava/lang/String;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->smallPaint:Landroid/text/TextPaint;

    sub-float v3, p5, v6

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v0, v1, v3, v4}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 136
    if-eqz v9, :cond_b4

    .line 137
    add-float/2addr v12, v10

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v1, v11}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v1

    add-float/2addr v12, v1

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->smallPaint:Landroid/text/TextPaint;

    invoke-virtual {v1}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v12, v1

    goto :goto_cc

    .line 139
    :cond_b4
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->smallPaint:Landroid/text/TextPaint;

    invoke-virtual {v1}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, v3, Ldev/android/dynamicisland/island/view/IslandView;->smallPaint:Landroid/text/TextPaint;

    invoke-virtual {v3}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v1, v3

    div-float/2addr v1, v11

    sub-float v12, p3, v1

    .line 141
    :goto_cc
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->smallPaint:Landroid/text/TextPaint;

    invoke-virtual {p1, v0, v6, v12, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 143
    :cond_d3
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;FFFJ)V
    .registers 26

    .line 87
    move-object/from16 v0, p0

    move/from16 v7, p2

    const/4 v1, 0x0

    move-wide/from16 v2, p5

    invoke-virtual {v0, v2, v3, v1}, Ldev/android/dynamicisland/island/view/card/TimerBody;->rowAlpha(JI)F

    move-result v1

    .line 88
    mul-float v2, p4, v1

    .line 89
    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v3, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-virtual {v1, v4}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v1

    mul-float v18, v3, v1

    .line 90
    iget v1, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->h:F

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    add-float v1, p3, v1

    add-float v1, v1, v18

    .line 91
    iget v4, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->pad:F

    add-float v11, v7, v4

    .line 92
    iget-boolean v4, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->call:Z

    if-eqz v4, :cond_4e

    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v4, v4, Ldev/android/dynamicisland/island/model/IslandItem;->cardImage:Landroid/graphics/drawable/Drawable;

    if-eqz v4, :cond_4e

    .line 93
    iget-object v8, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v10, v4, Ldev/android/dynamicisland/island/model/IslandItem;->cardImage:Landroid/graphics/drawable/Drawable;

    iget v4, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->iconSize:F

    div-float/2addr v4, v3

    sub-float v14, v1, v4

    iget v15, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->iconSize:F

    iget v4, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->iconSize:F

    div-float v17, v4, v3

    move v13, v11

    const/4 v11, 0x1

    const/4 v12, 0x0

    move-object/from16 v9, p1

    move/from16 v16, v2

    invoke-virtual/range {v8 .. v17}, Ldev/android/dynamicisland/island/view/IslandView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V

    move v3, v1

    goto :goto_5f

    .line 92
    :cond_4e
    move v13, v11

    .line 95
    iget-object v8, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v10, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    move v11, v13

    iget v13, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->iconSize:F

    move-object/from16 v9, p1

    move v12, v1

    move v14, v2

    invoke-virtual/range {v8 .. v14}, Ldev/android/dynamicisland/island/view/IslandView;->drawLeading(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/model/IslandItem;FFFF)V

    move v13, v11

    move v3, v12

    .line 97
    :goto_5f
    iget v1, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->iconSize:F

    add-float v11, v13, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v1, v4}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v1

    add-float v4, v11, v1

    .line 101
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->buttons:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7b

    .line 102
    iget v1, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->w:F

    add-float/2addr v1, v7

    .line 103
    iget v5, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->pad:F

    goto :goto_98

    .line 105
    :cond_7b
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->buttons:Ljava/util/List;

    iget-object v5, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->buttons:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/view/card/Btn;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/card/Btn;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    add-float/2addr v1, v7

    .line 106
    iget-object v5, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v6, 0x41000000    # 8.0f

    invoke-virtual {v5, v6}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v5

    .line 108
    :goto_98
    sub-float v5, v1, v5

    .line 109
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v6, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-virtual {v1, v6}, Ldev/android/dynamicisland/island/view/IslandView;->trailingString(Ldev/android/dynamicisland/island/model/IslandItem;)Ljava/lang/String;

    move-result-object v1

    .line 110
    if-nez v1, :cond_b4

    iget-object v6, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v6, v6, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    if-eqz v6, :cond_b4

    .line 111
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v6, v1

    goto :goto_b5

    .line 113
    :cond_b4
    move-object v6, v1

    :goto_b5
    iget-boolean v1, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->call:Z

    if-eqz v1, :cond_c6

    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/TimerBody;->label:Ljava/lang/String;

    if-nez v1, :cond_be

    goto :goto_c6

    .line 116
    :cond_be
    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Ldev/android/dynamicisland/island/view/card/TimerBody;->drawCallLines(Landroid/graphics/Canvas;FFFFLjava/lang/String;)V

    move-object/from16 v0, p0

    goto :goto_cd

    .line 114
    :cond_c6
    :goto_c6
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Ldev/android/dynamicisland/island/view/card/TimerBody;->drawTimeAndLabel(Landroid/graphics/Canvas;FFFFLjava/lang/String;)V

    .line 118
    :goto_cd
    add-float v1, p3, v18

    move-object/from16 v9, p1

    invoke-virtual {v0, v9, v7, v1, v2}, Ldev/android/dynamicisland/island/view/card/TimerBody;->drawButtons(Landroid/graphics/Canvas;FFF)V

    .line 119
    return-void
.end method
