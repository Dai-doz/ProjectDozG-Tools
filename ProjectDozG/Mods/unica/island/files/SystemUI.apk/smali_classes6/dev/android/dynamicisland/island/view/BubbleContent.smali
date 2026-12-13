.class public final Ldev/android/dynamicisland/island/view/BubbleContent;
.super Ldev/android/dynamicisland/island/view/Content;
.source "BubbleContent.java"


# static fields
.field private static final ICON_RATIO:F = 0.56f

.field private static final ICON_RATIO_WITH_RING:F = 0.44f


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;)V
    .registers 3

    .line 16
    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/island/view/Content;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;)V

    .line 17
    return-void
.end method


# virtual methods
.method desiredWidth()F
    .registers 3

    .line 21
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/BubbleContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->bubbleR:F

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    return v0
.end method

.method draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;FJ)V
    .registers 23

    .line 27
    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/android/dynamicisland/island/view/BubbleContent;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    if-ltz v1, :cond_42

    iget-object v1, v0, Ldev/android/dynamicisland/island/view/BubbleContent;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-boolean v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->isMedia:Z

    if-nez v1, :cond_42

    .line 28
    iget-object v3, v0, Ldev/android/dynamicisland/island/view/BubbleContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr v1, v2

    iget-object v4, v0, Ldev/android/dynamicisland/island/view/BubbleContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v7, 0x40200000    # 2.5f

    invoke-virtual {v4, v7}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v4

    sub-float v7, v1, v4

    iget-object v1, v0, Ldev/android/dynamicisland/island/view/BubbleContent;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget v8, v1, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    const/4 v9, -0x1

    move-object/from16 v4, p1

    move/from16 v10, p3

    invoke-virtual/range {v3 .. v10}, Ldev/android/dynamicisland/island/view/IslandView;->drawRing(Landroid/graphics/Canvas;FFFFIF)V

    .line 29
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v1

    const v3, 0x3ee147ae    # 0.44f

    mul-float/2addr v1, v3

    move v15, v1

    goto :goto_4b

    .line 31
    :cond_42
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v1

    const v3, 0x3f0f5c29    # 0.56f

    mul-float/2addr v1, v3

    move v15, v1

    .line 33
    :goto_4b
    iget-object v10, v0, Ldev/android/dynamicisland/island/view/BubbleContent;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v12, v0, Ldev/android/dynamicisland/island/view/BubbleContent;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    div-float v1, v15, v2

    sub-float v13, v0, v1

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerY()F

    move-result v14

    move-object/from16 v11, p1

    move/from16 v16, p3

    invoke-virtual/range {v10 .. v16}, Ldev/android/dynamicisland/island/view/IslandView;->drawLeadingMono(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/model/IslandItem;FFFF)V

    .line 34
    return-void
.end method
