.class public final Ldev/android/dynamicisland/island/view/CompactContent;
.super Ldev/android/dynamicisland/island/view/Content;
.source "CompactContent.java"


# static fields
.field private static final MIN_TRAILING_DP:F = 20.0f


# instance fields
.field scoreA:Ljava/lang/String;

.field scoreB:Ljava/lang/String;

.field scoreW:F

.field final teams:Z

.field trailText:Ljava/lang/String;

.field trailW:F


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;)V
    .registers 3

    .line 30
    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/island/view/Content;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;)V

    .line 31
    invoke-virtual {p2}, Ldev/android/dynamicisland/island/model/IslandItem;->hasTeams()Z

    move-result p1

    iput-boolean p1, p0, Ldev/android/dynamicisland/island/view/CompactContent;->teams:Z

    .line 32
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/CompactContent;->remeasure()Z

    .line 33
    return-void
.end method

.method private drawTeams(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFF)V
    .registers 19

    .line 124
    const v1, 0x3e0f5c29    # 0.14f

    mul-float v9, p4, v1

    .line 125
    const/high16 v10, 0x40000000    # 2.0f

    div-float v1, p4, v10

    sub-float v6, p3, v1

    .line 126
    iget v1, p2, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->padding:F

    add-float v5, v1, v2

    .line 127
    iget v0, p2, Landroid/graphics/RectF;->right:F

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->padding:F

    sub-float/2addr v0, v1

    sub-float v11, v0, p4

    .line 128
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/CompactContent;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v2, v1, Ldev/android/dynamicisland/island/model/IslandItem;->leftImage:Landroid/graphics/drawable/Drawable;

    const/4 v3, 0x1

    const/4 v4, 0x0

    move-object v1, p1

    move/from16 v7, p4

    move/from16 v8, p5

    invoke-virtual/range {v0 .. v9}, Ldev/android/dynamicisland/island/view/IslandView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V

    .line 129
    move v12, v5

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/CompactContent;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v2, v1, Ldev/android/dynamicisland/island/model/IslandItem;->rightImage:Landroid/graphics/drawable/Drawable;

    move-object v1, p1

    move v5, v11

    invoke-virtual/range {v0 .. v9}, Ldev/android/dynamicisland/island/view/IslandView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V

    .line 130
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/CompactContent;->scoreA:Ljava/lang/String;

    const/4 v2, -0x1

    if-eqz v0, :cond_83

    .line 132
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->trailPaint:Landroid/text/TextPaint;

    invoke-static {v2, v8}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 133
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->trailPaint:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    .line 134
    iget v2, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v2, v0

    div-float/2addr v2, v10

    sub-float v0, p3, v2

    .line 135
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->scoreA:Ljava/lang/String;

    add-float v3, v12, p4

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v4, v4, Ldev/android/dynamicisland/island/view/IslandView;->innerGap:F

    add-float/2addr v3, v4

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/IslandView;->trailPaint:Landroid/text/TextPaint;

    invoke-virtual {p1, v2, v3, v0, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 136
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->scoreB:Ljava/lang/String;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v3, v3, Ldev/android/dynamicisland/island/view/IslandView;->innerGap:F

    sub-float v11, v5, v3

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, v3, Ldev/android/dynamicisland/island/view/IslandView;->trailPaint:Landroid/text/TextPaint;

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/CompactContent;->scoreB:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v3

    sub-float/2addr v11, v3

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, v3, Ldev/android/dynamicisland/island/view/IslandView;->trailPaint:Landroid/text/TextPaint;

    invoke-virtual {p1, v2, v11, v0, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 137
    return-void

    .line 139
    :cond_83
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/CompactContent;->trailText:Ljava/lang/String;

    if-eqz v0, :cond_b4

    .line 140
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->trailPaint:Landroid/text/TextPaint;

    invoke-static {v2, v8}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 141
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->trailPaint:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    .line 142
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->trailText:Ljava/lang/String;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v3, v3, Ldev/android/dynamicisland/island/view/IslandView;->innerGap:F

    sub-float v11, v5, v3

    iget v3, p0, Ldev/android/dynamicisland/island/view/CompactContent;->scoreW:F

    sub-float/2addr v11, v3

    iget v3, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v3, v0

    div-float/2addr v3, v10

    sub-float v0, p3, v3

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, v3, Ldev/android/dynamicisland/island/view/IslandView;->trailPaint:Landroid/text/TextPaint;

    invoke-virtual {p1, v2, v11, v0, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 144
    :cond_b4
    return-void
.end method

.method private maxTrailingWidth()F
    .registers 5

    .line 86
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v0

    .line 87
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->holeD:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    if-lez v1, :cond_2c

    .line 88
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->maxPillW:F

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v3, v3, Ldev/android/dynamicisland/island/view/IslandView;->holeD:F

    sub-float/2addr v1, v3

    div-float/2addr v1, v2

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->holeGap:F

    sub-float/2addr v1, v2

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->padding:F

    sub-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    .line 90
    :cond_2c
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->maxPillW:F

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v3, v3, Ldev/android/dynamicisland/island/view/IslandView;->padding:F

    mul-float/2addr v3, v2

    sub-float/2addr v1, v3

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->leadSize:F

    sub-float/2addr v1, v2

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->innerGap:F

    sub-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method private splitScore(Ljava/lang/String;)Z
    .registers 5

    .line 71
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/CompactContent;->scoreA:Ljava/lang/String;

    .line 72
    iput-object v0, p0, Ldev/android/dynamicisland/island/view/CompactContent;->scoreB:Ljava/lang/String;

    .line 73
    const/4 v0, 0x0

    if-eqz p1, :cond_31

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/CompactContent;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    sget-object v2, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->TEXT:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    if-eq v1, v2, :cond_11

    goto :goto_31

    .line 76
    :cond_11
    sget-object v1, Ldev/android/dynamicisland/island/view/IslandView;->SCORE:Ljava/util/regex/Pattern;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 77
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-nez v1, :cond_22

    .line 78
    return v0

    .line 80
    :cond_22
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ldev/android/dynamicisland/island/view/CompactContent;->scoreA:Ljava/lang/String;

    .line 81
    const/4 v1, 0x2

    invoke-virtual {p1, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldev/android/dynamicisland/island/view/CompactContent;->scoreB:Ljava/lang/String;

    .line 82
    return v0

    .line 74
    :cond_31
    :goto_31
    return v0
.end method


# virtual methods
.method desiredWidth()F
    .registers 5

    .line 96
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->holeD:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    const/high16 v2, 0x40000000    # 2.0f

    if-lez v0, :cond_26

    .line 98
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->leadSize:F

    iget v1, p0, Ldev/android/dynamicisland/island/view/CompactContent;->trailW:F

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 99
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->holeD:F

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v3, v3, Ldev/android/dynamicisland/island/view/IslandView;->holeGap:F

    add-float/2addr v3, v0

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->padding:F

    add-float/2addr v3, v0

    mul-float/2addr v3, v2

    add-float/2addr v1, v3

    .line 100
    goto :goto_3e

    .line 101
    :cond_26
    iget v0, p0, Ldev/android/dynamicisland/island/view/CompactContent;->trailW:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_33

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->innerGap:F

    iget v1, p0, Ldev/android/dynamicisland/island/view/CompactContent;->trailW:F

    add-float/2addr v1, v0

    :cond_33
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->padding:F

    mul-float/2addr v0, v2

    add-float/2addr v1, v0

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->leadSize:F

    add-float/2addr v1, v0

    .line 103
    :goto_3e
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->minPillW:F

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->maxPillW:F

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;FJ)V
    .registers 14

    .line 108
    iget-object p4, p0, Ldev/android/dynamicisland/island/view/CompactContent;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object p4, p4, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    sget-object p5, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->CHRONOMETER:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    if-ne p4, p5, :cond_12

    .line 109
    iget-object p4, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object p5, p0, Ldev/android/dynamicisland/island/view/CompactContent;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-virtual {p4, p5}, Ldev/android/dynamicisland/island/view/IslandView;->trailingString(Ldev/android/dynamicisland/island/model/IslandItem;)Ljava/lang/String;

    move-result-object p4

    iput-object p4, p0, Ldev/android/dynamicisland/island/view/CompactContent;->trailText:Ljava/lang/String;

    .line 111
    :cond_12
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    .line 112
    iget-object p4, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget p4, p4, Ldev/android/dynamicisland/island/view/IslandView;->leadSize:F

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result p5

    const v0, 0x3f4ccccd    # 0.8f

    mul-float/2addr p5, v0

    invoke-static {p4, p5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 113
    iget-boolean p4, p0, Ldev/android/dynamicisland/island/view/CompactContent;->teams:Z

    if-eqz p4, :cond_32

    .line 114
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Ldev/android/dynamicisland/island/view/CompactContent;->drawTeams(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFF)V

    .line 115
    return-void

    .line 117
    :cond_32
    move-object v1, p1

    move-object p1, p2

    move v5, p3

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget p2, p1, Landroid/graphics/RectF;->left:F

    iget-object p3, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget p3, p3, Ldev/android/dynamicisland/island/view/IslandView;->padding:F

    add-float/2addr p2, p3

    move v6, v5

    move v5, v4

    move v4, v3

    move v3, p2

    invoke-virtual/range {v0 .. v6}, Ldev/android/dynamicisland/island/view/IslandView;->drawLeadingMono(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/model/IslandItem;FFFF)V

    .line 118
    move v3, v4

    move v5, v6

    iget p2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->trailW:F

    const/4 p3, 0x0

    cmpl-float p2, p2, p3

    if-lez p2, :cond_66

    .line 119
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    move v4, v3

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/CompactContent;->trailText:Ljava/lang/String;

    iget p1, p1, Landroid/graphics/RectF;->right:F

    iget-object p2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget p2, p2, Ldev/android/dynamicisland/island/view/IslandView;->padding:F

    sub-float/2addr p1, p2

    iget v6, p0, Ldev/android/dynamicisland/island/view/CompactContent;->trailW:F

    move v7, v5

    move v5, v4

    move v4, p1

    invoke-virtual/range {v0 .. v7}, Ldev/android/dynamicisland/island/view/IslandView;->drawTrailing(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/String;FFFF)V

    .line 121
    :cond_66
    return-void
.end method

.method remeasure()Z
    .registers 7

    .line 38
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/CompactContent;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/IslandView;->trailingString(Ldev/android/dynamicisland/island/model/IslandItem;)Ljava/lang/String;

    move-result-object v0

    .line 39
    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/CompactContent;->maxTrailingWidth()F

    move-result v1

    .line 40
    iget-boolean v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->teams:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_79

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->holeD:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_79

    invoke-direct {p0, v0}, Ldev/android/dynamicisland/island/view/CompactContent;->splitScore(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_79

    .line 41
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->leadSize:F

    sub-float/2addr v1, v2

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->innerGap:F

    sub-float/2addr v1, v2

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 42
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->scoreA:Ljava/lang/String;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, v3, Ldev/android/dynamicisland/island/view/IslandView;->trailPaint:Landroid/text/TextPaint;

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v2, v3, v1, v4}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->scoreA:Ljava/lang/String;

    .line 43
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->scoreB:Ljava/lang/String;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, v3, Ldev/android/dynamicisland/island/view/IslandView;->trailPaint:Landroid/text/TextPaint;

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v2, v3, v1, v4}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ldev/android/dynamicisland/island/view/CompactContent;->scoreB:Ljava/lang/String;

    .line 44
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->trailPaint:Landroid/text/TextPaint;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->scoreA:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->trailPaint:Landroid/text/TextPaint;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/CompactContent;->scoreB:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p0, Ldev/android/dynamicisland/island/view/CompactContent;->scoreW:F

    .line 45
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->leadSize:F

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->innerGap:F

    add-float/2addr v1, v2

    iget v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->scoreW:F

    add-float/2addr v1, v2

    .line 46
    goto/16 :goto_eb

    :cond_79
    iget-boolean v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->teams:Z

    if-eqz v2, :cond_c7

    .line 47
    const/4 v2, 0x0

    iput-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->scoreA:Ljava/lang/String;

    .line 48
    iput-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->scoreB:Ljava/lang/String;

    .line 49
    iget-object v4, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v4, v4, Ldev/android/dynamicisland/island/view/IslandView;->leadSize:F

    sub-float/2addr v1, v4

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v4, v4, Ldev/android/dynamicisland/island/view/IslandView;->innerGap:F

    sub-float/2addr v1, v4

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 50
    if-eqz v0, :cond_a9

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/CompactContent;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v4, v4, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    sget-object v5, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->TEXT:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    if-ne v4, v5, :cond_a9

    .line 51
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->trailPaint:Landroid/text/TextPaint;

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v0, v2, v1, v4}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_aa

    .line 53
    :cond_a9
    move-object v0, v2

    .line 55
    :goto_aa
    if-nez v0, :cond_ae

    move v1, v3

    goto :goto_b6

    :cond_ae
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->trailPaint:Landroid/text/TextPaint;

    invoke-virtual {v1, v0}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    :goto_b6
    iput v1, p0, Ldev/android/dynamicisland/island/view/CompactContent;->scoreW:F

    .line 56
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->leadSize:F

    iget v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->scoreW:F

    add-float/2addr v1, v2

    if-eqz v0, :cond_c5

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v3, v2, Ldev/android/dynamicisland/island/view/IslandView;->innerGap:F

    :cond_c5
    add-float/2addr v1, v3

    .line 57
    goto :goto_eb

    .line 58
    :cond_c7
    if-eqz v0, :cond_df

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v2, v2, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    sget-object v3, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->TEXT:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    if-ne v2, v3, :cond_df

    .line 59
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->trailPaint:Landroid/text/TextPaint;

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v0, v2, v1, v3}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 61
    :cond_df
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/CompactContent;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-virtual {v2, v3, v0}, Ldev/android/dynamicisland/island/view/IslandView;->trailingWidth(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/String;)F

    move-result v2

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 63
    :goto_eb
    iget v2, p0, Ldev/android/dynamicisland/island/view/CompactContent;->trailW:F

    sub-float v2, v1, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x3f000000    # 0.5f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_fb

    const/4 v2, 0x1

    goto :goto_fc

    :cond_fb
    const/4 v2, 0x0

    .line 64
    :goto_fc
    iput-object v0, p0, Ldev/android/dynamicisland/island/view/CompactContent;->trailText:Ljava/lang/String;

    .line 65
    iput v1, p0, Ldev/android/dynamicisland/island/view/CompactContent;->trailW:F

    .line 66
    return v2
.end method
