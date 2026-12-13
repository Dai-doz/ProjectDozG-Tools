.class public final Ldev/android/dynamicisland/island/view/card/MediaBody;
.super Ldev/android/dynamicisland/island/view/card/CardBody;
.source "MediaBody.java"


# static fields
.field private static final ART_CORNER_DP:F = 12.0f

.field private static final ART_TEXT_GAP_DP:F = 14.0f

.field private static final CUSTOM_LEFT_AT:F = 0.08f

.field private static final CUSTOM_RIGHT_AT:F = 0.92f

.field private static final NEXT_AT:F = 0.7f

.field private static final NO_DURATION:Ljava/lang/String; = "--:--"

.field private static final PLAY_AT:F = 0.5f

.field private static final PREV_AT:F = 0.3f

.field private static final ROW_SLIDE_DP:F = 8.0f

.field private static final SIDE_BUTTON_RATIO:F = 0.84f

.field private static final TEXT_LINE_GAP_DP:F = 3.0f

.field private static final TILE_CORNER_DP:F = 9.0f


# instance fields
.field final art:F

.field final artist:Landroid/text/StaticLayout;

.field barLeft:F

.field barRight:F

.field final controlH:F

.field final controlsTop:F

.field private final glowPaint:Landroid/graphics/Paint;

.field private final glowRect:Landroid/graphics/RectF;

.field final output:Landroid/text/StaticLayout;

.field final pad:F

.field final seekTop:F

.field final tile:F

.field final title:Landroid/text/StaticLayout;


# direct methods
.method public constructor <init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;F)V
    .registers 15

    .line 66
    invoke-direct {p0, p1, p2, p3}, Ldev/android/dynamicisland/island/view/card/CardBody;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;F)V

    .line 67
    const/high16 v0, 0x41900000    # 18.0f

    invoke-virtual {p1, v0}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v1

    iput v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->pad:F

    .line 68
    const/high16 v1, 0x42600000    # 56.0f

    invoke-virtual {p1, v1}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v1

    iput v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->art:F

    .line 69
    const/high16 v1, 0x42000000    # 32.0f

    invoke-virtual {p1, v1}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v1

    iput v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->tile:F

    .line 70
    const/high16 v1, 0x42500000    # 52.0f

    invoke-virtual {p1, v1}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v1

    iput v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->controlH:F

    .line 71
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->glowPaint:Landroid/graphics/Paint;

    .line 72
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->glowRect:Landroid/graphics/RectF;

    .line 73
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->glowPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/BlurMaskFilter;

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-virtual {p1, v4}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v4

    sget-object v5, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v3, v4, v5}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 74
    iget v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->pad:F

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v1, v3

    sub-float v1, p3, v1

    iget v4, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->art:F

    sub-float/2addr v1, v4

    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {p1, v4}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v5

    sub-float/2addr v1, v5

    iget v5, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->tile:F

    sub-float/2addr v1, v5

    const/high16 v5, 0x41200000    # 10.0f

    invoke-virtual {p1, v5}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v6

    sub-float/2addr v1, v6

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 75
    iget-object v6, p2, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    const/4 v7, 0x0

    if-nez v6, :cond_6e

    move-object v6, v7

    goto :goto_78

    :cond_6e
    iget-object v6, p2, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->mediaTitlePaint()Landroid/text/TextPaint;

    move-result-object v8

    invoke-static {v6, v8, v1, v2}, Ldev/android/dynamicisland/island/view/IslandView;->layout(Ljava/lang/CharSequence;Landroid/text/TextPaint;II)Landroid/text/StaticLayout;

    move-result-object v6

    :goto_78
    iput-object v6, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->title:Landroid/text/StaticLayout;

    .line 76
    iget-object v6, p2, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    if-eqz v6, :cond_89

    iget-object v6, p2, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->mediaArtistPaint()Landroid/text/TextPaint;

    move-result-object v8

    invoke-static {v6, v8, v1, v2}, Ldev/android/dynamicisland/island/view/IslandView;->layout(Ljava/lang/CharSequence;Landroid/text/TextPaint;II)Landroid/text/StaticLayout;

    move-result-object v6

    goto :goto_8a

    :cond_89
    move-object v6, v7

    :goto_8a
    iput-object v6, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->artist:Landroid/text/StaticLayout;

    .line 77
    nop

    .line 78
    iget-object v6, p2, Ldev/android/dynamicisland/island/model/IslandItem;->mediaOutput:Ljava/lang/CharSequence;

    if-eqz v6, :cond_cb

    .line 79
    iget-object v6, p2, Ldev/android/dynamicisland/island/model/IslandItem;->mediaOutput:Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    iget v8, p2, Ldev/android/dynamicisland/island/model/IslandItem;->mediaOutputBattery:I

    if-ltz v8, :cond_b7

    iget v8, p2, Ldev/android/dynamicisland/island/model/IslandItem;->mediaOutputBattery:I

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, " \u00b7 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "%"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_b9

    :cond_b7
    const-string v8, ""

    :goto_b9
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_cc

    .line 78
    :cond_cb
    move-object v6, v7

    .line 81
    :goto_cc
    if-nez v6, :cond_cf

    goto :goto_e2

    .line 82
    :cond_cf
    iget-object v7, p1, Ldev/android/dynamicisland/island/view/IslandView;->smallPaint:Landroid/text/TextPaint;

    invoke-virtual {p1, v0}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    sub-int/2addr v1, v0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v6, v7, v0, v2}, Ldev/android/dynamicisland/island/view/IslandView;->layout(Ljava/lang/CharSequence;Landroid/text/TextPaint;II)Landroid/text/StaticLayout;

    move-result-object v7

    :goto_e2
    iput-object v7, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->output:Landroid/text/StaticLayout;

    .line 83
    iget v0, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->pad:F

    iget v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->art:F

    add-float/2addr v0, v1

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {p1, v1}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v1

    add-float/2addr v0, v1

    iput v0, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->seekTop:F

    .line 84
    iget v0, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->seekTop:F

    invoke-virtual {p1, v4}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v1

    add-float/2addr v0, v1

    invoke-virtual {p1, v5}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v1

    add-float/2addr v0, v1

    iput v0, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->controlsTop:F

    .line 85
    iget-wide v0, p2, Ldev/android/dynamicisland/island/model/IslandItem;->mediaDuration:J

    const-wide/16 v6, 0x0

    cmp-long v0, v0, v6

    if-lez v0, :cond_10f

    iget-wide v0, p2, Ldev/android/dynamicisland/island/model/IslandItem;->mediaDuration:J

    invoke-static {v0, v1}, Ldev/android/dynamicisland/island/view/IslandView;->formatTimePadded(J)Ljava/lang/String;

    move-result-object v0

    goto :goto_111

    :cond_10f
    const-string v0, "--:--"

    .line 86
    :goto_111
    iget v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->pad:F

    iget-object v6, p1, Ldev/android/dynamicisland/island/view/IslandView;->smallPaint:Landroid/text/TextPaint;

    const-string v7, "00:00"

    invoke-virtual {v6, v7}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v6

    add-float/2addr v1, v6

    invoke-virtual {p1, v5}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v6

    add-float/2addr v1, v6

    iput v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->barLeft:F

    .line 87
    iget v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->pad:F

    sub-float v1, p3, v1

    iget-object v6, p1, Ldev/android/dynamicisland/island/view/IslandView;->smallPaint:Landroid/text/TextPaint;

    invoke-virtual {v6, v0}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    sub-float/2addr v1, v0

    invoke-virtual {p1, v5}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v0

    sub-float/2addr v1, v0

    iput v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->barRight:F

    .line 88
    iget v0, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->pad:F

    mul-float/2addr v0, v3

    sub-float/2addr p3, v0

    .line 89
    iget-object v0, p2, Ldev/android/dynamicisland/island/model/IslandItem;->mediaCustom:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_154

    .line 90
    iget-object v0, p2, Ldev/android/dynamicisland/island/model/IslandItem;->mediaCustom:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/android/dynamicisland/island/model/IslandItem$Action;

    iget v3, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->pad:F

    const v5, 0x3da3d70a    # 0.08f

    mul-float/2addr v5, p3

    add-float/2addr v3, v5

    invoke-direct {p0, v0, v3}, Ldev/android/dynamicisland/island/view/card/MediaBody;->addCustom(Ldev/android/dynamicisland/island/model/IslandItem$Action;F)V

    .line 92
    :cond_154
    iget v0, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->pad:F

    const v3, 0x3e99999a    # 0.3f

    mul-float/2addr v3, p3

    add-float/2addr v0, v3

    iget-object v3, p2, Ldev/android/dynamicisland/island/model/IslandItem;->mediaPrev:Ljava/lang/Runnable;

    const/4 v5, 0x3

    invoke-direct {p0, v5, v0, v3, v1}, Ldev/android/dynamicisland/island/view/card/MediaBody;->addControl(IFLjava/lang/Runnable;Z)V

    .line 93
    iget-boolean v0, p2, Ldev/android/dynamicisland/island/model/IslandItem;->playing:Z

    if-eqz v0, :cond_167

    const/4 v0, 0x2

    goto :goto_168

    :cond_167
    move v0, v2

    :goto_168
    iget v3, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->pad:F

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v5, p3

    add-float/2addr v3, v5

    iget-object v5, p2, Ldev/android/dynamicisland/island/model/IslandItem;->mediaPlayPause:Ljava/lang/Runnable;

    invoke-direct {p0, v0, v3, v5, v2}, Ldev/android/dynamicisland/island/view/card/MediaBody;->addControl(IFLjava/lang/Runnable;Z)V

    .line 94
    iget v0, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->pad:F

    const v3, 0x3f333333    # 0.7f

    mul-float/2addr v3, p3

    add-float/2addr v0, v3

    iget-object v3, p2, Ldev/android/dynamicisland/island/model/IslandItem;->mediaNext:Ljava/lang/Runnable;

    const/4 v5, 0x4

    invoke-direct {p0, v5, v0, v3, v1}, Ldev/android/dynamicisland/island/view/card/MediaBody;->addControl(IFLjava/lang/Runnable;Z)V

    .line 95
    iget-object v0, p2, Ldev/android/dynamicisland/island/model/IslandItem;->mediaCustom:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v2, :cond_19a

    .line 96
    iget-object p2, p2, Ldev/android/dynamicisland/island/model/IslandItem;->mediaCustom:Ljava/util/List;

    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldev/android/dynamicisland/island/model/IslandItem$Action;

    iget v0, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->pad:F

    const v1, 0x3f6b851f    # 0.92f

    mul-float/2addr p3, v1

    add-float/2addr v0, p3

    invoke-direct {p0, p2, v0}, Ldev/android/dynamicisland/island/view/card/MediaBody;->addCustom(Ldev/android/dynamicisland/island/model/IslandItem$Action;F)V

    .line 98
    :cond_19a
    iget p2, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->controlsTop:F

    iget p3, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->controlH:F

    add-float/2addr p2, p3

    invoke-virtual {p1, v4}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result p1

    add-float/2addr p2, p1

    iput p2, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->h:F

    .line 99
    return-void
.end method

.method private addControl(IFLjava/lang/Runnable;Z)V
    .registers 10

    .line 113
    new-instance v0, Ldev/android/dynamicisland/island/view/card/Btn;

    invoke-direct {v0}, Ldev/android/dynamicisland/island/view/card/Btn;-><init>()V

    .line 114
    iput p1, v0, Ldev/android/dynamicisland/island/view/card/Btn;->glyph:I

    .line 115
    iput-boolean p4, v0, Ldev/android/dynamicisland/island/view/card/Btn;->circle:Z

    .line 116
    const p1, 0x24ffffff

    iput p1, v0, Ldev/android/dynamicisland/island/view/card/Btn;->bg:I

    .line 117
    iput-object p3, v0, Ldev/android/dynamicisland/island/view/card/Btn;->run:Ljava/lang/Runnable;

    .line 118
    iget p1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->controlH:F

    .line 119
    if-nez p4, :cond_18

    .line 120
    const p3, 0x3f570a3d    # 0.84f

    mul-float/2addr p1, p3

    .line 122
    :cond_18
    iget-object p3, v0, Ldev/android/dynamicisland/island/view/card/Btn;->r:Landroid/graphics/RectF;

    const/high16 p4, 0x40000000    # 2.0f

    div-float v1, p1, p4

    sub-float v2, p2, v1

    iget v3, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->controlsTop:F

    iget v4, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->controlH:F

    sub-float/2addr v4, p1

    div-float/2addr v4, p4

    add-float/2addr v3, v4

    add-float/2addr v1, p2

    iget p2, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->controlsTop:F

    iget v4, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->controlH:F

    add-float/2addr v4, p1

    div-float/2addr v4, p4

    add-float/2addr p2, v4

    invoke-virtual {p3, v2, v3, v1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 123
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->buttons:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 124
    return-void
.end method

.method private addCustom(Ldev/android/dynamicisland/island/model/IslandItem$Action;F)V
    .registers 10

    .line 128
    new-instance v0, Ldev/android/dynamicisland/island/view/card/Btn;

    invoke-direct {v0}, Ldev/android/dynamicisland/island/view/card/Btn;-><init>()V

    .line 129
    iget-object v1, p1, Ldev/android/dynamicisland/island/model/IslandItem$Action;->icon:Landroid/graphics/drawable/Drawable;

    iput-object v1, v0, Ldev/android/dynamicisland/island/view/card/Btn;->icon:Landroid/graphics/drawable/Drawable;

    .line 130
    nop

    .line 131
    iget-object v1, p1, Ldev/android/dynamicisland/island/model/IslandItem$Action;->icon:Landroid/graphics/drawable/Drawable;

    if-nez v1, :cond_19

    iget-object v1, p1, Ldev/android/dynamicisland/island/model/IslandItem$Action;->title:Ljava/lang/CharSequence;

    if-eqz v1, :cond_19

    .line 132
    iget-object v1, p1, Ldev/android/dynamicisland/island/model/IslandItem$Action;->title:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1a

    .line 134
    :cond_19
    const/4 v1, 0x0

    :goto_1a
    iput-object v1, v0, Ldev/android/dynamicisland/island/view/card/Btn;->label:Ljava/lang/String;

    .line 135
    const/4 v1, 0x1

    iput-boolean v1, v0, Ldev/android/dynamicisland/island/view/card/Btn;->circle:Z

    .line 136
    const v1, 0xffffff

    iput v1, v0, Ldev/android/dynamicisland/island/view/card/Btn;->bg:I

    .line 137
    iget-object p1, p1, Ldev/android/dynamicisland/island/model/IslandItem$Action;->runnable:Ljava/lang/Runnable;

    iput-object p1, v0, Ldev/android/dynamicisland/island/view/card/Btn;->run:Ljava/lang/Runnable;

    .line 138
    iget p1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->controlH:F

    const v1, 0x3f570a3d    # 0.84f

    mul-float/2addr p1, v1

    .line 139
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/Btn;->r:Landroid/graphics/RectF;

    const/high16 v2, 0x40000000    # 2.0f

    div-float v3, p1, v2

    sub-float v4, p2, v3

    iget v5, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->controlsTop:F

    iget v6, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->controlH:F

    sub-float/2addr v6, p1

    div-float/2addr v6, v2

    add-float/2addr v5, v6

    add-float/2addr v3, p2

    iget p2, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->controlsTop:F

    iget v6, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->controlH:F

    add-float/2addr v6, p1

    div-float/2addr v6, v2

    add-float/2addr p2, v6

    invoke-virtual {v1, v4, v5, v3, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 140
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->buttons:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 141
    return-void
.end method

.method private drawAppTile(Landroid/graphics/Canvas;FFFF)V
    .registers 26

    .line 203
    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->appGlyph:Landroid/graphics/drawable/Drawable;

    if-nez v1, :cond_f

    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->appIcon:Landroid/graphics/drawable/Drawable;

    if-nez v1, :cond_f

    .line 204
    return-void

    .line 206
    :cond_f
    iget v1, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->w:F

    add-float v1, p2, v1

    iget v2, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->pad:F

    sub-float/2addr v1, v2

    iget v2, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->tile:F

    sub-float v8, v1, v2

    .line 207
    iget v1, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->pad:F

    add-float v1, p3, v1

    add-float v9, v1, p4

    .line 208
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->appGlyph:Landroid/graphics/drawable/Drawable;

    const/high16 v2, 0x41100000    # 9.0f

    if-eqz v1, :cond_85

    .line 209
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    iget v3, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->tile:F

    add-float/2addr v3, v8

    iget v4, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->tile:F

    add-float/2addr v4, v9

    invoke-virtual {v1, v8, v9, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 210
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    const v3, 0x2effffff

    move/from16 v11, p5

    invoke-static {v3, v11}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 211
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    iget-object v3, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v3, v2}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v3

    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v4, v2}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v2

    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    move-object/from16 v5, p1

    invoke-virtual {v5, v1, v3, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 212
    iget v1, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->tile:F

    const/high16 v2, 0x3fa00000    # 1.25f

    mul-float v17, v1, v2

    .line 213
    iget-object v10, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v12, v1, Ldev/android/dynamicisland/island/model/IslandItem;->appGlyph:Landroid/graphics/drawable/Drawable;

    iget v1, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->tile:F

    sub-float v1, v1, v17

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float v15, v1, v8

    iget v0, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->tile:F

    sub-float v0, v0, v17

    div-float/2addr v0, v2

    add-float v16, v0, v9

    const/16 v19, 0x0

    const/4 v13, 0x0

    const/4 v14, -0x1

    move/from16 v18, v11

    move-object v11, v5

    invoke-virtual/range {v10 .. v19}, Ldev/android/dynamicisland/island/view/IslandView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V

    .line 214
    goto :goto_9c

    .line 215
    :cond_85
    iget-object v3, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v5, v1, Ldev/android/dynamicisland/island/model/IslandItem;->appIcon:Landroid/graphics/drawable/Drawable;

    iget v10, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->tile:F

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v0, v2}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v12

    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object/from16 v4, p1

    move/from16 v11, p5

    invoke-virtual/range {v3 .. v12}, Ldev/android/dynamicisland/island/view/IslandView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V

    .line 217
    :goto_9c
    return-void
.end method

.method private drawSeekRow(Landroid/graphics/Canvas;FFFLdev/android/dynamicisland/island/view/media/MediaFx;J)V
    .registers 26

    .line 224
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move/from16 v3, p4

    move-object/from16 v4, p5

    iget-object v5, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    invoke-virtual {v4, v5, v6, v7}, Ldev/android/dynamicisland/island/view/media/MediaFx;->shownPosition(Ldev/android/dynamicisland/island/model/IslandItem;J)J

    move-result-wide v5

    .line 225
    const-wide/16 v7, 0x0

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    invoke-static {v9, v10}, Ldev/android/dynamicisland/island/view/IslandView;->formatTimePadded(J)Ljava/lang/String;

    move-result-object v9

    .line 226
    iget-object v10, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-wide v10, v10, Ldev/android/dynamicisland/island/model/IslandItem;->mediaDuration:J

    cmp-long v10, v10, v7

    if-lez v10, :cond_2f

    iget-object v10, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-wide v10, v10, Ldev/android/dynamicisland/island/model/IslandItem;->mediaDuration:J

    invoke-static {v10, v11}, Ldev/android/dynamicisland/island/view/IslandView;->formatTimePadded(J)Ljava/lang/String;

    move-result-object v10

    goto :goto_31

    :cond_2f
    const-string v10, "--:--"

    .line 227
    :goto_31
    iget-object v11, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v11, v11, Ldev/android/dynamicisland/island/view/IslandView;->smallPaint:Landroid/text/TextPaint;

    const v12, -0x66000001

    invoke-static {v12, v3}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v12

    invoke-virtual {v11, v12}, Landroid/text/TextPaint;->setColor(I)V

    .line 228
    iget-object v11, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v11, v11, Ldev/android/dynamicisland/island/view/IslandView;->smallPaint:Landroid/text/TextPaint;

    invoke-virtual {v11}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v11

    .line 229
    iget v12, v11, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v11, v11, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v12, v11

    const/high16 v11, 0x40000000    # 2.0f

    div-float/2addr v12, v11

    sub-float v12, v2, v12

    .line 230
    iget-object v13, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v13, v13, Ldev/android/dynamicisland/island/view/IslandView;->seekBody:Ldev/android/dynamicisland/island/view/card/MediaBody;

    if-ne v13, v0, :cond_59

    const/4 v13, 0x1

    goto :goto_5a

    :cond_59
    const/4 v13, 0x0

    .line 231
    :goto_5a
    if-nez v13, :cond_67

    .line 232
    iget v14, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->pad:F

    add-float v14, p2, v14

    iget-object v15, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v15, v15, Ldev/android/dynamicisland/island/view/IslandView;->smallPaint:Landroid/text/TextPaint;

    invoke-virtual {v1, v9, v14, v12, v15}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 234
    :cond_67
    iget-object v9, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v9, v9, Ldev/android/dynamicisland/island/view/IslandView;->smallPaint:Landroid/text/TextPaint;

    invoke-virtual {v9, v10}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v9

    .line 235
    iget v14, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->w:F

    add-float v14, p2, v14

    iget v15, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->pad:F

    sub-float/2addr v14, v15

    sub-float/2addr v14, v9

    iget-object v9, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v9, v9, Ldev/android/dynamicisland/island/view/IslandView;->smallPaint:Landroid/text/TextPaint;

    invoke-virtual {v1, v10, v14, v12, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 236
    iget v9, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->barLeft:F

    add-float v9, p2, v9

    .line 237
    iget v10, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->barRight:F

    add-float v10, p2, v10

    .line 238
    if-eqz v13, :cond_a9

    .line 239
    iget-object v14, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-wide v14, v14, Ldev/android/dynamicisland/island/model/IslandItem;->mediaDuration:J

    invoke-static {v7, v8, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v14

    long-to-float v14, v14

    iget-object v15, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v15, v15, Ldev/android/dynamicisland/island/view/IslandView;->seekFraction:F

    mul-float/2addr v14, v15

    float-to-long v14, v14

    invoke-static {v14, v15}, Ldev/android/dynamicisland/island/view/IslandView;->formatTimePadded(J)Ljava/lang/String;

    move-result-object v14

    .line 240
    iget v15, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->pad:F

    add-float v15, p2, v15

    move-wide/from16 v16, v7

    iget-object v7, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v7, v7, Ldev/android/dynamicisland/island/view/IslandView;->smallPaint:Landroid/text/TextPaint;

    invoke-virtual {v1, v14, v15, v12, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_ab

    .line 238
    :cond_a9
    move-wide/from16 v16, v7

    .line 242
    :goto_ab
    iget-object v7, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    if-eqz v13, :cond_b2

    const/high16 v8, 0x40e00000    # 7.0f

    goto :goto_b4

    :cond_b2
    const/high16 v8, 0x40600000    # 3.5f

    :goto_b4
    invoke-virtual {v7, v8}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v7

    .line 243
    iget-object v8, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v8, v8, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    div-float v11, v7, v11

    sub-float v12, v2, v11

    add-float v14, v11, v2

    invoke-virtual {v8, v9, v12, v10, v14}, Landroid/graphics/RectF;->set(FFFF)V

    .line 244
    iget-object v8, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v8, v8, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    const v15, 0x33ffffff

    invoke-static {v15, v3}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v15

    invoke-virtual {v8, v15}, Landroid/graphics/Paint;->setColor(I)V

    .line 245
    iget-object v8, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v8, v8, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    iget-object v15, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v15, v15, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v11, v11, v15}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 246
    nop

    .line 247
    if-eqz v13, :cond_e8

    .line 248
    iget-object v5, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget v5, v5, Ldev/android/dynamicisland/island/view/IslandView;->seekFraction:F

    move/from16 p2, v7

    goto :goto_ff

    .line 249
    :cond_e8
    iget-object v8, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    move/from16 p2, v7

    iget-wide v7, v8, Ldev/android/dynamicisland/island/model/IslandItem;->mediaDuration:J

    cmp-long v7, v7, v16

    if-lez v7, :cond_fe

    .line 250
    long-to-float v5, v5

    iget-object v6, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-wide v6, v6, Ldev/android/dynamicisland/island/model/IslandItem;->mediaDuration:J

    long-to-float v6, v6

    div-float/2addr v5, v6

    invoke-static {v5}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result v5

    goto :goto_ff

    .line 249
    :cond_fe
    const/4 v5, 0x0

    .line 252
    :goto_ff
    iget-object v6, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v6, v6, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    const v7, 0x4019999a    # 2.4f

    mul-float v7, v7, p2

    sub-float/2addr v10, v9

    mul-float/2addr v10, v5

    invoke-static {v7, v10}, Ljava/lang/Math;->max(FF)F

    move-result v5

    add-float/2addr v5, v9

    iput v5, v6, Landroid/graphics/RectF;->right:F

    .line 253
    iget-object v5, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->right:F

    .line 255
    invoke-virtual/range {p5 .. p7}, Ldev/android/dynamicisland/island/view/media/MediaFx;->liveness(J)F

    move-result v6

    iget v4, v4, Ldev/android/dynamicisland/island/view/media/MediaFx;->seekPhase:F

    float-to-double v7, v4

    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    double-to-float v4, v7

    const v7, 0x3e19999a    # 0.15f

    mul-float/2addr v4, v7

    const v7, 0x3d4ccccd    # 0.05f

    add-float/2addr v4, v7

    mul-float/2addr v6, v4

    const v4, 0x3f4ccccd    # 0.8f

    add-float/2addr v6, v4

    mul-float/2addr v6, v3

    .line 256
    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->glowPaint:Landroid/graphics/Paint;

    const v7, 0x3ee66666    # 0.45f

    mul-float/2addr v7, v6

    const/4 v8, -0x1

    invoke-static {v8, v7}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 257
    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->glowRect:Landroid/graphics/RectF;

    iget-object v7, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v10, 0x428c0000    # 70.0f

    invoke-virtual {v7, v10}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v7

    sub-float v7, v5, v7

    invoke-static {v9, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    invoke-virtual {v4, v7, v12, v5, v14}, Landroid/graphics/RectF;->set(FFFF)V

    .line 258
    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->glowRect:Landroid/graphics/RectF;

    iget-object v7, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->glowPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v11, v11, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 259
    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->glowPaint:Landroid/graphics/Paint;

    const v7, 0x3f666666    # 0.9f

    mul-float/2addr v6, v7

    invoke-static {v8, v6}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 260
    const v4, 0x3f19999a    # 0.6f

    mul-float v7, p2, v4

    sub-float/2addr v5, v7

    const v4, 0x3f733333    # 0.95f

    mul-float v7, p2, v4

    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->glowPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v2, v7, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 261
    iget-object v2, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    const v4, -0xd000001

    invoke-static {v4, v3}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 262
    iget-object v2, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v11, v11, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 263
    return-void
.end method

.method private drawTexts(Landroid/graphics/Canvas;FFFF)V
    .registers 16

    .line 175
    iget v0, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->pad:F

    add-float/2addr p2, v0

    iget v0, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->art:F

    add-float/2addr p2, v0

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v0

    add-float v5, p2, v0

    .line 176
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v0, 0x40400000    # 3.0f

    invoke-virtual {p2, v0}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result p2

    .line 177
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->title:Landroid/text/StaticLayout;

    if-eqz v0, :cond_23

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->title:Landroid/text/StaticLayout;

    invoke-virtual {v0}, Landroid/text/StaticLayout;->getHeight()I

    move-result v0

    goto :goto_24

    :cond_23
    const/4 v0, 0x0

    :goto_24
    int-to-float v0, v0

    .line 178
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->artist:Landroid/text/StaticLayout;

    const/4 v2, 0x0

    if-eqz v1, :cond_33

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->artist:Landroid/text/StaticLayout;

    invoke-virtual {v1}, Landroid/text/StaticLayout;->getHeight()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v1, p2

    goto :goto_34

    :cond_33
    move v1, v2

    :goto_34
    add-float/2addr v0, v1

    .line 179
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->output:Landroid/text/StaticLayout;

    if-eqz v1, :cond_42

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->output:Landroid/text/StaticLayout;

    invoke-virtual {v1}, Landroid/text/StaticLayout;->getHeight()I

    move-result v1

    int-to-float v1, v1

    add-float v2, p2, v1

    :cond_42
    add-float/2addr v0, v2

    .line 180
    iget v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->pad:F

    add-float/2addr p3, v1

    add-float/2addr p3, p4

    iget v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->art:F

    sub-float/2addr v1, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v1, v0

    add-float/2addr p3, v1

    .line 181
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->title:Landroid/text/StaticLayout;

    const/4 v2, -0x1

    if-eqz v1, :cond_6e

    .line 182
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/view/IslandView;->mediaTitlePaint()Landroid/text/TextPaint;

    move-result-object v1

    invoke-static {v2, p5}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 183
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->title:Landroid/text/StaticLayout;

    invoke-static {p1, v1, v5, p3}, Ldev/android/dynamicisland/island/view/IslandView;->drawLayout(Landroid/graphics/Canvas;Landroid/text/StaticLayout;FF)V

    .line 184
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->title:Landroid/text/StaticLayout;

    invoke-virtual {v1}, Landroid/text/StaticLayout;->getHeight()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v1, p2

    add-float/2addr p3, v1

    .line 186
    :cond_6e
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->artist:Landroid/text/StaticLayout;

    if-eqz v1, :cond_90

    .line 187
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/view/IslandView;->mediaArtistPaint()Landroid/text/TextPaint;

    move-result-object v1

    const v3, -0x73000001

    invoke-static {v3, p5}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 188
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->artist:Landroid/text/StaticLayout;

    invoke-static {p1, v1, v5, p3}, Ldev/android/dynamicisland/island/view/IslandView;->drawLayout(Landroid/graphics/Canvas;Landroid/text/StaticLayout;FF)V

    .line 189
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->artist:Landroid/text/StaticLayout;

    invoke-virtual {v1}, Landroid/text/StaticLayout;->getHeight()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v1, p2

    add-float/2addr p3, v1

    .line 191
    :cond_90
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->output:Landroid/text/StaticLayout;

    if-eqz p2, :cond_dc

    .line 192
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object p2, p2, Ldev/android/dynamicisland/island/view/IslandView;->smallPaint:Landroid/text/TextPaint;

    const v1, -0x66000001

    invoke-static {v1, p5}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 193
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {p2, v1}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v7

    .line 194
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object p2, p2, Ldev/android/dynamicisland/island/model/IslandItem;->mediaOutputIcon:Landroid/graphics/drawable/Drawable;

    if-eqz p2, :cond_ce

    .line 195
    move p2, v0

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->mediaOutputIcon:Landroid/graphics/drawable/Drawable;

    invoke-static {v2, p5}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v4

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->output:Landroid/text/StaticLayout;

    invoke-virtual {v2}, Landroid/text/StaticLayout;->getHeight()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v7

    div-float/2addr v2, p2

    add-float v6, p3, v2

    const/4 v9, 0x0

    const/4 v3, 0x0

    move v8, p5

    move-object v2, v1

    move-object v1, p1

    invoke-virtual/range {v0 .. v9}, Ldev/android/dynamicisland/island/view/IslandView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V

    .line 197
    :cond_ce
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->output:Landroid/text/StaticLayout;

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {v0, v2}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v0

    add-float/2addr v5, v0

    invoke-static {p1, p2, v5, p3}, Ldev/android/dynamicisland/island/view/IslandView;->drawLayout(Landroid/graphics/Canvas;Landroid/text/StaticLayout;FF)V

    .line 199
    :cond_dc
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;FFFJ)V
    .registers 27

    .line 145
    move-object/from16 v0, p0

    move-wide/from16 v8, p5

    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v6

    .line 146
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-virtual {v1, v2}, Ldev/android/dynamicisland/island/view/IslandView;->mediaFx(Ldev/android/dynamicisland/island/model/IslandItem;)Ldev/android/dynamicisland/island/view/media/MediaFx;

    move-result-object v10

    .line 147
    invoke-virtual {v10, v6, v7}, Ldev/android/dynamicisland/island/view/media/MediaFx;->advance(J)V

    .line 148
    const/4 v1, 0x0

    invoke-virtual {v0, v8, v9, v1}, Ldev/android/dynamicisland/island/view/card/MediaBody;->rowAlpha(JI)F

    move-result v1

    .line 149
    mul-float v5, p4, v1

    .line 150
    const/high16 v19, 0x3f800000    # 1.0f

    sub-float v1, v19, v1

    iget-object v2, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-virtual {v2, v3}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v2

    mul-float v4, v1, v2

    .line 151
    iget v1, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->pad:F

    add-float v12, p2, v1

    iget v1, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->pad:F

    add-float v1, p3, v1

    add-float v13, v1, v4

    iget v14, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->art:F

    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v1, v2}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v16

    move-object/from16 v11, p1

    move v15, v5

    move-wide/from16 v17, v6

    invoke-virtual/range {v10 .. v18}, Ldev/android/dynamicisland/island/view/media/MediaFx;->drawArt(Landroid/graphics/Canvas;FFFFFJ)V

    .line 152
    move-object/from16 v1, p1

    move/from16 v2, p2

    move v11, v3

    move/from16 v3, p3

    invoke-direct/range {v0 .. v5}, Ldev/android/dynamicisland/island/view/card/MediaBody;->drawTexts(Landroid/graphics/Canvas;FFFF)V

    .line 153
    invoke-direct/range {v0 .. v5}, Ldev/android/dynamicisland/island/view/card/MediaBody;->drawAppTile(Landroid/graphics/Canvas;FFFF)V

    .line 154
    const/4 v1, 0x1

    invoke-virtual {v0, v8, v9, v1}, Ldev/android/dynamicisland/island/view/card/MediaBody;->rowAlpha(JI)F

    move-result v1

    .line 155
    iget v2, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->seekTop:F

    add-float v2, p3, v2

    sub-float v3, v19, v1

    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v4, v11}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    iget-object v3, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v4, 0x40e00000    # 7.0f

    invoke-virtual {v3, v4}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v3

    add-float/2addr v3, v2

    mul-float v4, p4, v1

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object v5, v10

    invoke-direct/range {v0 .. v7}, Ldev/android/dynamicisland/island/view/card/MediaBody;->drawSeekRow(Landroid/graphics/Canvas;FFFLdev/android/dynamicisland/island/view/media/MediaFx;J)V

    .line 156
    const/4 v1, 0x2

    invoke-virtual {v0, v8, v9, v1}, Ldev/android/dynamicisland/island/view/card/MediaBody;->rowAlpha(JI)F

    move-result v1

    .line 157
    sub-float v19, v19, v1

    iget-object v3, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v3, v11}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v3

    mul-float v19, v19, v3

    add-float v3, p3, v19

    mul-float v1, v1, p4

    move-object/from16 v11, p1

    invoke-virtual {v0, v11, v2, v3, v1}, Ldev/android/dynamicisland/island/view/card/MediaBody;->drawButtons(Landroid/graphics/Canvas;FFF)V

    .line 158
    return-void
.end method

.method public drawBackground(Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V
    .registers 14

    .line 163
    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v7

    .line 164
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/IslandView;->mediaFx(Ldev/android/dynamicisland/island/model/IslandItem;)Ldev/android/dynamicisland/island/view/media/MediaFx;

    move-result-object v0

    .line 165
    invoke-virtual {v0, v7, v8}, Ldev/android/dynamicisland/island/view/media/MediaFx;->advance(J)V

    .line 166
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v9

    .line 167
    iget v1, p2, Landroid/graphics/RectF;->left:F

    iget v2, p2, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 168
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget v2, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->w:F

    div-float/2addr v1, v2

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result p2

    iget v2, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->h:F

    div-float/2addr p2, v2

    invoke-virtual {p1, v1, p2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 169
    iget v4, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->w:F

    iget v5, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->h:F

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    move v6, p3

    invoke-virtual/range {v0 .. v8}, Ldev/android/dynamicisland/island/view/media/MediaFx;->drawGlow(Landroid/graphics/Canvas;FFFFFJ)V

    .line 170
    invoke-virtual {v1, v9}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 171
    return-void
.end method

.method public fractionAt(F)F
    .registers 4

    .line 109
    iget v0, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->barLeft:F

    sub-float/2addr p1, v0

    iget v0, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->barRight:F

    iget v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->barLeft:F

    sub-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float/2addr p1, v0

    invoke-static {p1}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result p1

    return p1
.end method

.method public onSeekBar(FF)Z
    .registers 8

    .line 103
    iget v0, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->seekTop:F

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v2, 0x40e00000    # 7.0f

    invoke-virtual {v1, v2}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v1

    add-float/2addr v0, v1

    .line 104
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->mediaSeek:Ljava/util/function/LongConsumer;

    if-eqz v1, :cond_52

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-wide v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->mediaDuration:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_52

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {v1, v2}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v1

    sub-float v1, v0, v1

    cmpl-float v1, p2, v1

    if-lez v1, :cond_52

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v1, v2}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v1

    add-float/2addr v1, v0

    cmpg-float p2, p2, v1

    if-gez p2, :cond_52

    iget p2, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->barLeft:F

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v0

    sub-float/2addr p2, v0

    cmpl-float p2, p1, p2

    if-lez p2, :cond_52

    iget p2, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->barRight:F

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/MediaBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v0

    add-float/2addr p2, v0

    cmpg-float p1, p1, p2

    if-gez p1, :cond_52

    const/4 p1, 0x1

    goto :goto_53

    :cond_52
    const/4 p1, 0x0

    :goto_53
    return p1
.end method
