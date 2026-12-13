.class public final Ldev/android/dynamicisland/island/view/card/LiveBody;
.super Ldev/android/dynamicisland/island/view/card/CardBody;
.source "LiveBody.java"


# static fields
.field private static final ICON_CORNER_RATIO:F = 0.26f

.field private static final LOGO_CORNER_RATIO:F = 0.14f

.field private static final MAX_ICON_BUTTONS:I = 0x4

.field private static final ROW_SLIDE_DP:F = 8.0f

.field private static final SWEEP_PERIOD_MS:J = 0x5dcL

.field private static final SWEEP_RATIO:F = 0.38f


# instance fields
.field actionsTop:F

.field final description:Landroid/text/StaticLayout;

.field final detail:Landroid/text/StaticLayout;

.field final header:Ljava/lang/String;

.field final headerY:F

.field final iconSize:F

.field final logoSize:F

.field final pad:F

.field progressBoxH:F

.field progressTop:F

.field score:Ljava/lang/String;

.field final secIndent:F

.field final subChrono:Z

.field final subH:F

.field final subY:F

.field final subtitle:Landroid/text/StaticLayout;

.field final teams:Z

.field final textW:F

.field final title:Landroid/text/StaticLayout;

.field final titleChrono:Z

.field final titleY:F


# direct methods
.method public constructor <init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;F)V
    .registers 21

    .line 76
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct/range {p0 .. p3}, Ldev/android/dynamicisland/island/view/card/CardBody;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;F)V

    .line 77
    const/high16 v3, 0x41900000    # 18.0f

    invoke-virtual {v1, v3}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v4

    iput v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->pad:F

    .line 78
    const/high16 v4, 0x41b00000    # 22.0f

    invoke-virtual {v1, v4}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v5

    iput v5, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->iconSize:F

    .line 79
    const/high16 v5, 0x42500000    # 52.0f

    invoke-virtual {v1, v5}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v5

    iput v5, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->logoSize:F

    .line 80
    const/high16 v5, -0x40800000    # -1.0f

    iput v5, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->progressTop:F

    .line 81
    iput v5, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->actionsTop:F

    .line 82
    invoke-virtual {v2}, Ldev/android/dynamicisland/island/model/IslandItem;->hasTeams()Z

    move-result v5

    iput-boolean v5, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->teams:Z

    .line 83
    iget-boolean v5, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->teams:Z

    if-eqz v5, :cond_43

    iget-object v5, v2, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    sget-object v6, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->TEXT:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    if-ne v5, v6, :cond_43

    iget-object v5, v2, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    if-eqz v5, :cond_43

    .line 84
    iget-object v5, v2, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->score:Ljava/lang/String;

    .line 86
    :cond_43
    iget v5, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->pad:F

    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v5, v6

    sub-float v5, p3, v5

    iget-boolean v7, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->teams:Z

    const/4 v8, 0x0

    if-eqz v7, :cond_51

    move v7, v8

    goto :goto_5a

    :cond_51
    iget v7, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->iconSize:F

    const/high16 v9, 0x41400000    # 12.0f

    invoke-virtual {v1, v9}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v9

    add-float/2addr v7, v9

    :goto_5a
    sub-float/2addr v5, v7

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    const/4 v7, 0x1

    invoke-static {v7, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-float v5, v5

    iput v5, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->textW:F

    .line 87
    iget v5, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->textW:F

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 88
    iget v9, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->pad:F

    .line 89
    iget-boolean v10, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->teams:Z

    if-eqz v10, :cond_7d

    .line 90
    iget v10, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->logoSize:F

    const/high16 v11, 0x41200000    # 10.0f

    invoke-virtual {v1, v11}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v11

    add-float/2addr v10, v11

    add-float/2addr v9, v10

    .line 94
    :cond_7d
    iget-object v10, v2, Ldev/android/dynamicisland/island/model/IslandItem;->appName:Ljava/lang/CharSequence;

    .line 95
    nop

    .line 96
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->cardHeader()Z

    move-result v11

    const/4 v12, 0x0

    if-eqz v11, :cond_ca

    if-eqz v10, :cond_ca

    iget-object v11, v2, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    if-eqz v11, :cond_ca

    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-lez v11, :cond_ca

    .line 97
    invoke-interface {v10}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v10

    .line 98
    iget-wide v13, v2, Ldev/android/dynamicisland/island/model/IslandItem;->whenMillis:J

    const-wide/16 v15, 0x0

    cmp-long v11, v13, v15

    if-lez v11, :cond_cb

    .line 99
    invoke-virtual {v1}, Ldev/android/dynamicisland/island/view/IslandView;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-static {v11}, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v11

    new-instance v13, Ljava/util/Date;

    iget-wide v14, v2, Ldev/android/dynamicisland/island/model/IslandItem;->whenMillis:J

    invoke-direct {v13, v14, v15}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v11, v13}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v11

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v13, " \u00b7 "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_cb

    .line 102
    :cond_ca
    move-object v10, v12

    :cond_cb
    :goto_cb
    iput-object v10, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->header:Ljava/lang/String;

    .line 103
    iput v9, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->headerY:F

    .line 104
    iget-object v10, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->header:Ljava/lang/String;

    if-eqz v10, :cond_e1

    .line 105
    iget-object v10, v1, Ldev/android/dynamicisland/island/view/IslandView;->smallPaint:Landroid/text/TextPaint;

    invoke-direct {v0, v10}, Ldev/android/dynamicisland/island/view/card/LiveBody;->lineHeight(Landroid/text/TextPaint;)F

    move-result v10

    const/high16 v11, 0x40800000    # 4.0f

    invoke-virtual {v1, v11}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v11

    add-float/2addr v10, v11

    add-float/2addr v9, v10

    .line 109
    :cond_e1
    invoke-virtual {v2}, Ldev/android/dynamicisland/island/model/IslandItem;->hasChronometer()Z

    move-result v10

    const/4 v11, 0x0

    if-eqz v10, :cond_ee

    iget v10, v2, Ldev/android/dynamicisland/island/model/IslandItem;->chronoPosition:I

    if-ne v10, v7, :cond_ee

    move v10, v7

    goto :goto_ef

    :cond_ee
    move v10, v11

    :goto_ef
    iput-boolean v10, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->titleChrono:Z

    .line 110
    iget-object v10, v2, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    if-eqz v10, :cond_f8

    iget-object v10, v2, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    goto :goto_fa

    :cond_f8
    iget-object v10, v2, Ldev/android/dynamicisland/island/model/IslandItem;->appName:Ljava/lang/CharSequence;

    .line 111
    :goto_fa
    iget-boolean v13, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->titleChrono:Z

    const/4 v14, 0x2

    if-nez v13, :cond_109

    if-nez v10, :cond_102

    goto :goto_109

    :cond_102
    iget-object v13, v1, Ldev/android/dynamicisland/island/view/IslandView;->titlePaint:Landroid/text/TextPaint;

    invoke-static {v10, v13, v5, v14}, Ldev/android/dynamicisland/island/view/IslandView;->layout(Ljava/lang/CharSequence;Landroid/text/TextPaint;II)Landroid/text/StaticLayout;

    move-result-object v10

    goto :goto_10a

    :cond_109
    :goto_109
    move-object v10, v12

    :goto_10a
    iput-object v10, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->title:Landroid/text/StaticLayout;

    .line 112
    iput v9, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->titleY:F

    .line 113
    iget-boolean v10, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->titleChrono:Z

    if-eqz v10, :cond_11a

    .line 114
    iget-object v10, v1, Ldev/android/dynamicisland/island/view/IslandView;->titlePaint:Landroid/text/TextPaint;

    invoke-direct {v0, v10}, Ldev/android/dynamicisland/island/view/card/LiveBody;->lineHeight(Landroid/text/TextPaint;)F

    move-result v10

    add-float/2addr v9, v10

    goto :goto_126

    .line 115
    :cond_11a
    iget-object v10, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->title:Landroid/text/StaticLayout;

    if-eqz v10, :cond_126

    .line 116
    iget-object v10, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->title:Landroid/text/StaticLayout;

    invoke-virtual {v10}, Landroid/text/StaticLayout;->getHeight()I

    move-result v10

    int-to-float v10, v10

    add-float/2addr v9, v10

    .line 120
    :cond_126
    :goto_126
    iget-object v10, v2, Ldev/android/dynamicisland/island/model/IslandItem;->description:Ljava/lang/CharSequence;

    if-nez v10, :cond_135

    invoke-virtual {v2}, Ldev/android/dynamicisland/island/model/IslandItem;->hasChronometer()Z

    move-result v10

    if-eqz v10, :cond_135

    iget v10, v2, Ldev/android/dynamicisland/island/model/IslandItem;->chronoPosition:I

    if-ne v10, v14, :cond_135

    move v11, v7

    :cond_135
    iput-boolean v11, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->subChrono:Z

    .line 121
    iget-object v10, v2, Ldev/android/dynamicisland/island/model/IslandItem;->secondaryIcon:Landroid/graphics/drawable/Drawable;

    if-eqz v10, :cond_144

    iget-object v10, v2, Ldev/android/dynamicisland/island/model/IslandItem;->description:Ljava/lang/CharSequence;

    if-nez v10, :cond_144

    invoke-virtual {v1, v4}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v4

    goto :goto_145

    :cond_144
    move v4, v8

    :goto_145
    iput v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->secIndent:F

    .line 122
    iget-object v4, v2, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    .line 123
    iget-object v10, v2, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    sget-object v11, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->TEXT:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    if-ne v10, v11, :cond_15b

    iget-object v10, v2, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    if-eqz v10, :cond_15b

    if-nez v4, :cond_15b

    iget-object v10, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->score:Ljava/lang/String;

    if-nez v10, :cond_15b

    .line 124
    iget-object v4, v2, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    .line 126
    :cond_15b
    iget-object v10, v2, Ldev/android/dynamicisland/island/model/IslandItem;->description:Ljava/lang/CharSequence;

    if-nez v10, :cond_161

    move-object v10, v12

    goto :goto_16a

    :cond_161
    iget-object v10, v2, Ldev/android/dynamicisland/island/model/IslandItem;->description:Ljava/lang/CharSequence;

    iget-object v11, v1, Ldev/android/dynamicisland/island/view/IslandView;->bodyPaint:Landroid/text/TextPaint;

    const/4 v13, 0x3

    invoke-static {v10, v11, v5, v13}, Ldev/android/dynamicisland/island/view/IslandView;->layout(Ljava/lang/CharSequence;Landroid/text/TextPaint;II)Landroid/text/StaticLayout;

    move-result-object v10

    :goto_16a
    iput-object v10, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->description:Landroid/text/StaticLayout;

    .line 127
    iget-object v10, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->description:Landroid/text/StaticLayout;

    if-nez v10, :cond_18a

    iget-boolean v10, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->subChrono:Z

    if-nez v10, :cond_18a

    if-nez v4, :cond_177

    goto :goto_18a

    .line 128
    :cond_177
    iget-object v10, v1, Ldev/android/dynamicisland/island/view/IslandView;->bodyPaint:Landroid/text/TextPaint;

    iget v11, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->secIndent:F

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    sub-int v11, v5, v11

    invoke-static {v7, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    invoke-static {v4, v10, v11, v14}, Ldev/android/dynamicisland/island/view/IslandView;->layout(Ljava/lang/CharSequence;Landroid/text/TextPaint;II)Landroid/text/StaticLayout;

    move-result-object v4

    goto :goto_18b

    .line 127
    :cond_18a
    :goto_18a
    move-object v4, v12

    .line 128
    :goto_18b
    iput-object v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->subtitle:Landroid/text/StaticLayout;

    .line 129
    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->title:Landroid/text/StaticLayout;

    if-nez v4, :cond_198

    iget-boolean v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->titleChrono:Z

    if-eqz v4, :cond_196

    goto :goto_198

    :cond_196
    move v4, v8

    goto :goto_19e

    :cond_198
    :goto_198
    const/high16 v4, 0x40400000    # 3.0f

    invoke-virtual {v1, v4}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v4

    :goto_19e
    add-float/2addr v4, v9

    iput v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->subY:F

    .line 130
    nop

    .line 131
    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->description:Landroid/text/StaticLayout;

    if-eqz v4, :cond_1ae

    .line 132
    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->description:Landroid/text/StaticLayout;

    invoke-virtual {v4}, Landroid/text/StaticLayout;->getHeight()I

    move-result v4

    int-to-float v4, v4

    goto :goto_1c6

    .line 133
    :cond_1ae
    iget-boolean v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->subChrono:Z

    if-eqz v4, :cond_1b9

    .line 134
    iget-object v4, v1, Ldev/android/dynamicisland/island/view/IslandView;->bodyPaint:Landroid/text/TextPaint;

    invoke-direct {v0, v4}, Ldev/android/dynamicisland/island/view/card/LiveBody;->lineHeight(Landroid/text/TextPaint;)F

    move-result v4

    goto :goto_1c6

    .line 135
    :cond_1b9
    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->subtitle:Landroid/text/StaticLayout;

    if-eqz v4, :cond_1c5

    .line 136
    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->subtitle:Landroid/text/StaticLayout;

    invoke-virtual {v4}, Landroid/text/StaticLayout;->getHeight()I

    move-result v4

    int-to-float v4, v4

    goto :goto_1c6

    .line 135
    :cond_1c5
    move v4, v8

    .line 138
    :goto_1c6
    iput v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->subH:F

    .line 139
    cmpl-float v10, v4, v8

    if-lez v10, :cond_1d4

    .line 140
    iget v9, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->subY:F

    add-float/2addr v9, v4

    invoke-virtual {v1, v6}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v4

    add-float/2addr v9, v4

    .line 142
    :cond_1d4
    iget-object v4, v2, Ldev/android/dynamicisland/island/model/IslandItem;->detail:Ljava/lang/CharSequence;

    if-eqz v4, :cond_1e0

    iget-object v4, v2, Ldev/android/dynamicisland/island/model/IslandItem;->detail:Ljava/lang/CharSequence;

    iget-object v10, v1, Ldev/android/dynamicisland/island/view/IslandView;->bodyPaint:Landroid/text/TextPaint;

    invoke-static {v4, v10, v5, v7}, Ldev/android/dynamicisland/island/view/IslandView;->layout(Ljava/lang/CharSequence;Landroid/text/TextPaint;II)Landroid/text/StaticLayout;

    move-result-object v12

    :cond_1e0
    iput-object v12, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->detail:Landroid/text/StaticLayout;

    .line 143
    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->detail:Landroid/text/StaticLayout;

    if-eqz v4, :cond_1f3

    .line 144
    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->detail:Landroid/text/StaticLayout;

    invoke-virtual {v4}, Landroid/text/StaticLayout;->getHeight()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v1, v6}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v5

    add-float/2addr v4, v5

    add-float/2addr v9, v4

    .line 146
    :cond_1f3
    iget v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->pad:F

    iget-boolean v5, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->teams:Z

    if-eqz v5, :cond_1fb

    move v5, v8

    goto :goto_1fd

    :cond_1fb
    iget v5, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->iconSize:F

    :goto_1fd
    add-float/2addr v4, v5

    invoke-static {v9, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 148
    iget v5, v2, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    cmpl-float v5, v5, v8

    const/high16 v6, 0x41600000    # 14.0f

    if-gez v5, :cond_20e

    iget-boolean v5, v2, Ldev/android/dynamicisland/island/model/IslandItem;->progressIndeterminate:Z

    if-eqz v5, :cond_22d

    .line 149
    :cond_20e
    iget-object v5, v2, Ldev/android/dynamicisland/island/model/IslandItem;->progressThumb:Landroid/graphics/drawable/Drawable;

    if-eqz v5, :cond_219

    invoke-virtual {v2}, Ldev/android/dynamicisland/island/model/IslandItem;->hasSegments()Z

    move-result v5

    if-eqz v5, :cond_219

    goto :goto_21b

    :cond_219
    const/high16 v3, 0x41000000    # 8.0f

    :goto_21b
    invoke-virtual {v1, v3}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v3

    iput v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->progressBoxH:F

    .line 150
    invoke-virtual {v1, v6}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v3

    add-float/2addr v4, v3

    iput v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->progressTop:F

    .line 151
    iget v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->progressTop:F

    iget v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->progressBoxH:F

    add-float/2addr v4, v3

    .line 153
    :cond_22d
    iget-object v2, v2, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_253

    .line 154
    invoke-virtual {v1, v6}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v1

    add-float/2addr v1, v4

    iput v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->actionsTop:F

    .line 155
    iget v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->actionsTop:F

    invoke-direct {v0}, Ldev/android/dynamicisland/island/view/card/LiveBody;->useIconButtons()Z

    move-result v2

    iget v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->actionsTop:F

    if-eqz v2, :cond_24b

    invoke-direct {v0, v3}, Ldev/android/dynamicisland/island/view/card/LiveBody;->layoutIconButtons(F)F

    move-result v2

    goto :goto_251

    :cond_24b
    iget v2, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->pad:F

    invoke-virtual {v0, v3, v2}, Ldev/android/dynamicisland/island/view/card/LiveBody;->layoutTextButtons(FF)F

    move-result v2

    :goto_251
    add-float v4, v1, v2

    .line 157
    :cond_253
    iget v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->pad:F

    add-float/2addr v1, v4

    iput v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->h:F

    .line 158
    return-void
.end method

.method private drawProgress(Landroid/graphics/Canvas;FFF)V
    .registers 25

    .line 283
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v8, p4

    iget v2, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->pad:F

    add-float v7, v2, p2

    .line 284
    iget v2, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->w:F

    iget v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->pad:F

    const/high16 v9, 0x40000000    # 2.0f

    mul-float/2addr v3, v9

    sub-float v10, v2, v3

    .line 285
    iget-object v2, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-virtual {v2}, Ldev/android/dynamicisland/island/model/IslandItem;->hasSegments()Z

    move-result v11

    .line 286
    iget-object v2, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    if-eqz v11, :cond_20

    const/high16 v3, 0x41000000    # 8.0f

    goto :goto_22

    :cond_20
    const/high16 v3, 0x40e00000    # 7.0f

    :goto_22
    invoke-virtual {v2, v3}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v12

    .line 287
    iget v2, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->progressBoxH:F

    sub-float/2addr v2, v12

    div-float/2addr v2, v9

    add-float v3, p3, v2

    .line 288
    iget-object v2, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    add-float v13, v7, v10

    add-float v5, v3, v12

    invoke-virtual {v2, v7, v3, v13, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 289
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v14

    .line 290
    iget-object v2, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->barClip:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->rewind()V

    .line 291
    iget-object v2, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->barClip:Landroid/graphics/Path;

    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    div-float v6, v12, v9

    sget-object v15, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, v4, v6, v6, v15}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 292
    iget-object v2, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->barClip:Landroid/graphics/Path;

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 293
    const/16 v16, 0x0

    if-eqz v11, :cond_c6

    .line 294
    iget-object v2, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v2, v2, Ldev/android/dynamicisland/island/model/IslandItem;->progressSegmentColors:[I

    array-length v2, v2

    .line 295
    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v4, v9}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v17

    .line 296
    const/4 v4, 0x0

    :goto_68
    if-ge v4, v2, :cond_c0

    .line 297
    iget-object v6, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v6, v6, Ldev/android/dynamicisland/island/model/IslandItem;->progressSegmentStarts:[F

    aget v6, v6, v4

    .line 298
    move/from16 p2, v9

    add-int/lit8 v9, v4, 0x1

    if-ge v9, v2, :cond_7f

    const/high16 v18, -0x1000000

    iget-object v15, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v15, v15, Ldev/android/dynamicisland/island/model/IslandItem;->progressSegmentStarts:[F

    aget v15, v15, v9

    goto :goto_83

    :cond_7f
    const/high16 v18, -0x1000000

    const/high16 v15, 0x3f800000    # 1.0f

    .line 299
    :goto_83
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    move/from16 v19, v3

    iget-object v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v3, v3, Ldev/android/dynamicisland/island/model/IslandItem;->progressSegmentColors:[I

    aget v3, v3, v4

    or-int v3, v3, v18

    invoke-static {v3, v8}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 300
    mul-float/2addr v6, v10

    add-float/2addr v6, v7

    if-nez v4, :cond_9f

    move/from16 v1, v16

    goto :goto_a1

    :cond_9f
    div-float v1, v17, p2

    :goto_a1
    add-float/2addr v6, v1

    mul-float/2addr v15, v10

    add-float/2addr v15, v7

    if-ne v9, v2, :cond_a9

    move/from16 v1, v16

    goto :goto_ab

    :cond_a9
    div-float v1, v17, p2

    :goto_ab
    sub-float v4, v15, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    move v15, v2

    move v2, v6

    move/from16 v3, v19

    move-object v6, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 296
    move v4, v9

    move v2, v15

    move/from16 v9, p2

    goto :goto_68

    .line 302
    :cond_c0
    move/from16 p2, v9

    const/high16 v18, -0x1000000

    move v9, v13

    goto :goto_e4

    .line 303
    :cond_c6
    move/from16 p2, v9

    const/high16 v18, -0x1000000

    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    const v2, 0x2effffff

    invoke-static {v2, v8}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 304
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v6, v1, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v7

    move v4, v13

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v9, v4

    .line 306
    :goto_e4
    nop

    .line 307
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-boolean v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->progressIndeterminate:Z

    if-eqz v1, :cond_130

    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    cmpg-float v1, v1, v16

    if-gez v1, :cond_130

    .line 308
    const v1, 0x3ec28f5c    # 0.38f

    mul-float/2addr v1, v10

    .line 309
    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v12

    const-wide/16 v17, 0x5dc

    rem-long v12, v12, v17

    long-to-float v2, v12

    const v4, 0x44bb8000    # 1500.0f

    div-float/2addr v2, v4

    .line 310
    invoke-static {v2}, Ldev/android/dynamicisland/island/view/IslandView;->easeInOut(F)F

    move-result v2

    .line 311
    sub-float v4, v7, v1

    add-float/2addr v10, v1

    mul-float/2addr v10, v2

    add-float/2addr v4, v10

    .line 312
    iget-object v2, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    iget-object v6, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget v6, v6, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    invoke-static {v6, v8}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 313
    invoke-static {v7, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    add-float/2addr v4, v1

    invoke-static {v9, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v6, v1, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 314
    move v2, v7

    goto :goto_16a

    .line 315
    :cond_130
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    invoke-static {v1}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result v1

    mul-float/2addr v10, v1

    invoke-static {v12, v10}, Ljava/lang/Math;->max(FF)F

    move-result v1

    add-float v4, v7, v1

    .line 316
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    if-eqz v11, :cond_152

    iget v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->progressTrackColor:I

    if-eqz v1, :cond_14e

    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->progressTrackColor:I

    or-int v1, v1, v18

    goto :goto_154

    :cond_14e
    const v1, -0x646061

    goto :goto_154

    :cond_152
    iget v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    .line 317
    :goto_154
    iget-object v2, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    invoke-static {v1, v8}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 318
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v6, v1, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v7

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v7, v4

    .line 320
    :goto_16a
    invoke-virtual {v1, v14}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 321
    if-eqz v11, :cond_1ae

    iget-object v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v3, v3, Ldev/android/dynamicisland/island/model/IslandItem;->progressThumb:Landroid/graphics/drawable/Drawable;

    if-eqz v3, :cond_1ae

    iget-object v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-boolean v3, v3, Ldev/android/dynamicisland/island/model/IslandItem;->progressIndeterminate:Z

    if-eqz v3, :cond_183

    iget-object v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget v3, v3, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    cmpg-float v3, v3, v16

    if-ltz v3, :cond_1ae

    .line 322
    :cond_183
    iget-object v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {v3, v4}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v3

    .line 323
    sub-float v13, v9, v3

    div-float v4, v3, p2

    sub-float/2addr v7, v4

    invoke-static {v13, v7}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 324
    iget-object v2, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v4, v4, Ldev/android/dynamicisland/island/model/IslandItem;->progressThumb:Landroid/graphics/drawable/Drawable;

    iget v0, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->progressBoxH:F

    sub-float/2addr v0, v3

    div-float v0, v0, p2

    add-float v6, p3, v0

    const/4 v9, 0x0

    move v7, v3

    const/4 v3, 0x0

    move-object v0, v2

    move-object v2, v4

    const/4 v4, -0x1

    invoke-virtual/range {v0 .. v9}, Ldev/android/dynamicisland/island/view/IslandView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V

    .line 326
    :cond_1ae
    return-void
.end method

.method private layoutIconButtons(F)F
    .registers 14

    .line 181
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v0, v0, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x4

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 182
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v2, 0x42300000    # 44.0f

    invoke-virtual {v1, v2}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v1

    .line 183
    iget v2, p0, Ldev/android/dynamicisland/island/view/card/LiveBody;->w:F

    iget v3, p0, Ldev/android/dynamicisland/island/view/card/LiveBody;->pad:F

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    int-to-float v3, v0

    div-float/2addr v2, v3

    .line 184
    const/4 v3, 0x0

    move v5, v3

    :goto_21
    if-ge v5, v0, :cond_97

    .line 185
    iget-object v6, p0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v6, v6, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldev/android/dynamicisland/island/model/IslandItem$Action;

    .line 186
    new-instance v7, Ldev/android/dynamicisland/island/view/card/Btn;

    invoke-direct {v7}, Ldev/android/dynamicisland/island/view/card/Btn;-><init>()V

    .line 187
    iget v8, p0, Ldev/android/dynamicisland/island/view/card/LiveBody;->pad:F

    int-to-float v9, v5

    mul-float/2addr v9, v2

    add-float/2addr v8, v9

    div-float v9, v2, v4

    add-float/2addr v8, v9

    .line 188
    iget-object v9, v7, Ldev/android/dynamicisland/island/view/card/Btn;->r:Landroid/graphics/RectF;

    div-float v10, v1, v4

    sub-float v11, v8, v10

    add-float/2addr v8, v10

    add-float v10, p1, v1

    invoke-virtual {v9, v11, p1, v8, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 189
    const/4 v8, 0x1

    iput-boolean v8, v7, Ldev/android/dynamicisland/island/view/card/Btn;->circle:Z

    .line 190
    iget-object v8, v6, Ldev/android/dynamicisland/island/model/IslandItem$Action;->icon:Landroid/graphics/drawable/Drawable;

    iput-object v8, v7, Ldev/android/dynamicisland/island/view/card/Btn;->icon:Landroid/graphics/drawable/Drawable;

    .line 191
    iput-object v6, v7, Ldev/android/dynamicisland/island/view/card/Btn;->action:Ldev/android/dynamicisland/island/model/IslandItem$Action;

    .line 192
    iget-object v8, p0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v8, v8, Ldev/android/dynamicisland/island/model/IslandItem;->actionBgColors:[I

    if-eqz v8, :cond_63

    iget-object v8, p0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v8, v8, Ldev/android/dynamicisland/island/model/IslandItem;->actionBgColors:[I

    array-length v8, v8

    if-ge v5, v8, :cond_63

    iget-object v8, p0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v8, v8, Ldev/android/dynamicisland/island/model/IslandItem;->actionBgColors:[I

    aget v8, v8, v5

    goto :goto_64

    :cond_63
    move v8, v3

    .line 193
    :goto_64
    iget-boolean v6, v6, Ldev/android/dynamicisland/island/model/IslandItem$Action;->destructive:Z

    if-eqz v6, :cond_6e

    .line 194
    const v6, -0xc4d0

    iput v6, v7, Ldev/android/dynamicisland/island/view/card/Btn;->bg:I

    goto :goto_8f

    .line 195
    :cond_6e
    const/high16 v6, -0x1000000

    if-eqz v8, :cond_76

    .line 196
    or-int/2addr v6, v8

    iput v6, v7, Ldev/android/dynamicisland/island/view/card/Btn;->bg:I

    goto :goto_8f

    .line 197
    :cond_76
    iget-object v8, p0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget v8, v8, Ldev/android/dynamicisland/island/model/IslandItem;->primaryActionIndex:I

    if-ne v5, v8, :cond_8a

    .line 198
    iget-object v8, p0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget v8, v8, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    const v9, 0x3e19999a    # 0.15f

    invoke-static {v8, v6, v9}, Ldev/android/dynamicisland/island/graphics/Colors;->blend(IIF)I

    move-result v6

    iput v6, v7, Ldev/android/dynamicisland/island/view/card/Btn;->bg:I

    goto :goto_8f

    .line 200
    :cond_8a
    const v6, 0x32ffffff

    iput v6, v7, Ldev/android/dynamicisland/island/view/card/Btn;->bg:I

    .line 202
    :goto_8f
    iget-object v6, p0, Ldev/android/dynamicisland/island/view/card/LiveBody;->buttons:Ljava/util/List;

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 184
    add-int/lit8 v5, v5, 0x1

    goto :goto_21

    .line 204
    :cond_97
    return v1
.end method

.method private lineHeight(Landroid/text/TextPaint;)F
    .registers 3

    .line 161
    invoke-virtual {p1}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p1

    .line 162
    iget v0, p1, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget p1, p1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v0, p1

    return v0
.end method

.method private useIconButtons()Z
    .registers 5

    .line 167
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget v0, v0, Ldev/android/dynamicisland/island/model/IslandItem;->actionType:I

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 168
    return v1

    .line 170
    :cond_8
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v0, v0, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x4

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 171
    move v2, v1

    :goto_16
    if-ge v2, v0, :cond_2a

    .line 172
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v3, v3, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/android/dynamicisland/island/model/IslandItem$Action;

    iget-object v3, v3, Ldev/android/dynamicisland/island/model/IslandItem$Action;->icon:Landroid/graphics/drawable/Drawable;

    if-nez v3, :cond_27

    .line 173
    return v1

    .line 171
    :cond_27
    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    .line 176
    :cond_2a
    if-lez v0, :cond_2d

    const/4 v1, 0x1

    :cond_2d
    return v1
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;FFFJ)V
    .registers 30

    .line 209
    move-object/from16 v0, p0

    move/from16 v11, p2

    move-wide/from16 v12, p5

    const/4 v1, 0x0

    invoke-virtual {v0, v12, v13, v1}, Ldev/android/dynamicisland/island/view/card/LiveBody;->rowAlpha(JI)F

    move-result v2

    mul-float v9, p4, v2

    .line 210
    invoke-virtual {v0, v12, v13, v1}, Ldev/android/dynamicisland/island/view/card/LiveBody;->rowAlpha(JI)F

    move-result v1

    const/high16 v14, 0x3f800000    # 1.0f

    sub-float v1, v14, v1

    iget-object v2, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v15, 0x41000000    # 8.0f

    invoke-virtual {v2, v15}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v2

    mul-float v16, v1, v2

    .line 211
    add-float v17, p3, v16

    .line 212
    iget-boolean v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->teams:Z

    const/high16 v2, 0x41800000    # 16.0f

    const/4 v3, -0x1

    const/high16 v4, 0x40000000    # 2.0f

    if-eqz v1, :cond_cb

    .line 213
    iget v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->pad:F

    add-float v7, v17, v1

    .line 214
    iget v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->logoSize:F

    div-float/2addr v1, v4

    add-float v18, v7, v1

    .line 215
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v5, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v5, v5, Ldev/android/dynamicisland/island/model/IslandItem;->leftImage:Landroid/graphics/drawable/Drawable;

    iget v6, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->pad:F

    add-float/2addr v6, v11

    iget v8, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->logoSize:F

    iget v10, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->logoSize:F

    const v19, 0x3e0f5c29    # 0.14f

    mul-float v10, v10, v19

    move/from16 v20, v4

    const/4 v4, 0x1

    move/from16 v21, v3

    move-object v3, v5

    const/4 v5, 0x0

    move-object/from16 v2, p1

    move/from16 v22, v14

    move/from16 v14, v20

    move/from16 v15, v21

    invoke-virtual/range {v1 .. v10}, Ldev/android/dynamicisland/island/view/IslandView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V

    .line 216
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v3, v2, Ldev/android/dynamicisland/island/model/IslandItem;->rightImage:Landroid/graphics/drawable/Drawable;

    iget v2, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->w:F

    add-float/2addr v2, v11

    iget v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->pad:F

    sub-float/2addr v2, v4

    iget v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->logoSize:F

    sub-float v6, v2, v4

    iget v8, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->logoSize:F

    iget v2, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->logoSize:F

    mul-float v10, v2, v19

    const/4 v4, 0x1

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v10}, Ldev/android/dynamicisland/island/view/IslandView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V

    .line 217
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->score:Ljava/lang/String;

    if-eqz v1, :cond_d1

    .line 218
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->bigTimePaint:Landroid/text/TextPaint;

    invoke-static {v15, v9}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 219
    iget v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->w:F

    iget v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->pad:F

    mul-float/2addr v3, v14

    sub-float/2addr v1, v3

    iget v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->logoSize:F

    mul-float/2addr v3, v14

    sub-float/2addr v1, v3

    iget-object v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {v3, v4}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v3

    sub-float/2addr v1, v3

    .line 220
    iget-object v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->score:Ljava/lang/String;

    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/IslandView;->bigTimePaint:Landroid/text/TextPaint;

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v3, v4, v1, v5}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 221
    iget-object v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, v3, Ldev/android/dynamicisland/island/view/IslandView;->bigTimePaint:Landroid/text/TextPaint;

    invoke-virtual {v3}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v3

    .line 222
    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/IslandView;->bigTimePaint:Landroid/text/TextPaint;

    invoke-virtual {v4, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v4

    .line 223
    iget v5, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->w:F

    div-float/2addr v5, v14

    add-float/2addr v5, v11

    div-float/2addr v4, v14

    sub-float/2addr v5, v4

    iget v4, v3, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v3, v3, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v4, v3

    div-float/2addr v4, v14

    sub-float v3, v18, v4

    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/IslandView;->bigTimePaint:Landroid/text/TextPaint;

    invoke-virtual {v2, v1, v5, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_d1

    .line 212
    :cond_cb
    move-object/from16 v2, p1

    move v15, v3

    move/from16 v22, v14

    move v14, v4

    .line 226
    :cond_d1
    :goto_d1
    iget v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->pad:F

    add-float v6, v1, v11

    .line 227
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->header:Ljava/lang/String;

    const v10, -0x66000001

    if-eqz v1, :cond_10f

    .line 228
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->smallPaint:Landroid/text/TextPaint;

    invoke-static {v10, v9}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 229
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->header:Ljava/lang/String;

    iget-object v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, v3, Ldev/android/dynamicisland/island/view/IslandView;->smallPaint:Landroid/text/TextPaint;

    iget v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->textW:F

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v1, v3, v4, v5}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 230
    iget v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->headerY:F

    add-float v3, v17, v3

    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/IslandView;->smallPaint:Landroid/text/TextPaint;

    invoke-virtual {v4}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v3, v4

    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/IslandView;->smallPaint:Landroid/text/TextPaint;

    invoke-virtual {v2, v1, v6, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 232
    :cond_10f
    iget-boolean v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->titleChrono:Z

    if-eqz v1, :cond_16a

    .line 233
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->titlePaint:Landroid/text/TextPaint;

    invoke-static {v15, v9}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 234
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-virtual {v1, v3}, Ldev/android/dynamicisland/island/view/IslandView;->chronoText(Ldev/android/dynamicisland/island/model/IslandItem;)Ljava/lang/String;

    move-result-object v1

    iget-object v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, v3, Ldev/android/dynamicisland/island/view/IslandView;->titlePaint:Landroid/text/TextPaint;

    iget v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->textW:F

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v1, v3, v4, v5}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    .line 235
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v3, v3, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "#live1"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v5, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/IslandView;->titlePaint:Landroid/text/TextPaint;

    iget v7, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->titleY:F

    add-float v7, v17, v7

    iget-object v8, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v8, v8, Ldev/android/dynamicisland/island/view/IslandView;->titlePaint:Landroid/text/TextPaint;

    invoke-virtual {v8}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v8

    iget v8, v8, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v7, v8

    iget-object v8, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-boolean v8, v8, Ldev/android/dynamicisland/island/model/IslandItem;->chronoCountDown:Z

    invoke-virtual/range {v1 .. v8}, Ldev/android/dynamicisland/island/view/IslandView;->drawTime(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Paint;FFZ)V

    goto :goto_183

    .line 236
    :cond_16a
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->title:Landroid/text/StaticLayout;

    if-eqz v1, :cond_183

    .line 237
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->titlePaint:Landroid/text/TextPaint;

    invoke-static {v15, v9}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 238
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->title:Landroid/text/StaticLayout;

    iget v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->titleY:F

    add-float v3, v17, v3

    invoke-static {v2, v1, v6, v3}, Ldev/android/dynamicisland/island/view/IslandView;->drawLayout(Landroid/graphics/Canvas;Landroid/text/StaticLayout;FF)V

    goto :goto_184

    .line 236
    :cond_183
    :goto_183
    nop

    .line 240
    :goto_184
    iget v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->secIndent:F

    const/4 v15, 0x0

    cmpl-float v1, v1, v15

    if-lez v1, :cond_1d8

    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->secondaryIcon:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_1d8

    .line 241
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {v1, v4}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v8

    .line 242
    iget-boolean v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->subChrono:Z

    if-eqz v1, :cond_1a6

    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->bodyPaint:Landroid/text/TextPaint;

    invoke-direct {v0, v1}, Ldev/android/dynamicisland/island/view/card/LiveBody;->lineHeight(Landroid/text/TextPaint;)F

    move-result v1

    goto :goto_1b2

    :cond_1a6
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->bodyPaint:Landroid/text/TextPaint;

    invoke-virtual {v1}, Landroid/text/TextPaint;->getTextSize()F

    move-result v1

    const v3, 0x3fa66666    # 1.3f

    mul-float/2addr v1, v3

    .line 243
    :goto_1b2
    move v3, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v4, v4, Ldev/android/dynamicisland/island/model/IslandItem;->secondaryIcon:Landroid/graphics/drawable/Drawable;

    iget v5, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->subY:F

    add-float v5, v17, v5

    sub-float/2addr v3, v8

    div-float/2addr v3, v14

    invoke-static {v15, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    add-float v7, v5, v3

    move v3, v10

    const/4 v10, 0x0

    move v5, v3

    move-object v3, v4

    const/4 v4, 0x0

    move/from16 v18, v5

    const v5, -0x26000001

    move/from16 v19, v15

    move/from16 v15, v18

    invoke-virtual/range {v1 .. v10}, Ldev/android/dynamicisland/island/view/IslandView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V

    move v10, v6

    goto :goto_1dc

    .line 240
    :cond_1d8
    move/from16 v19, v15

    move v15, v10

    move v10, v6

    .line 245
    :goto_1dc
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->bodyPaint:Landroid/text/TextPaint;

    const v3, -0x26000001

    invoke-static {v3, v9}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 246
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->description:Landroid/text/StaticLayout;

    if-eqz v1, :cond_1f8

    .line 247
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->description:Landroid/text/StaticLayout;

    iget v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->subY:F

    add-float v3, v17, v3

    invoke-static {v2, v1, v10, v3}, Ldev/android/dynamicisland/island/view/IslandView;->drawLayout(Landroid/graphics/Canvas;Landroid/text/StaticLayout;FF)V

    goto :goto_261

    .line 248
    :cond_1f8
    iget-boolean v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->subChrono:Z

    if-eqz v1, :cond_24e

    .line 249
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-virtual {v1, v3}, Ldev/android/dynamicisland/island/view/IslandView;->chronoText(Ldev/android/dynamicisland/island/model/IslandItem;)Ljava/lang/String;

    move-result-object v1

    iget-object v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, v3, Ldev/android/dynamicisland/island/view/IslandView;->bodyPaint:Landroid/text/TextPaint;

    iget v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->textW:F

    iget v5, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->secIndent:F

    sub-float/2addr v4, v5

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v1, v3, v4, v5}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    .line 250
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v3, v3, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "#live2"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v5, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/IslandView;->bodyPaint:Landroid/text/TextPaint;

    iget v6, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->secIndent:F

    add-float/2addr v6, v10

    iget v7, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->subY:F

    add-float v7, v17, v7

    iget-object v8, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v8, v8, Ldev/android/dynamicisland/island/view/IslandView;->bodyPaint:Landroid/text/TextPaint;

    invoke-virtual {v8}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v8

    iget v8, v8, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v7, v8

    iget-object v8, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-boolean v8, v8, Ldev/android/dynamicisland/island/model/IslandItem;->chronoCountDown:Z

    invoke-virtual/range {v1 .. v8}, Ldev/android/dynamicisland/island/view/IslandView;->drawTime(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Paint;FFZ)V

    goto :goto_260

    .line 251
    :cond_24e
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->subtitle:Landroid/text/StaticLayout;

    if-eqz v1, :cond_260

    .line 252
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->subtitle:Landroid/text/StaticLayout;

    iget v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->secIndent:F

    add-float v6, v10, v3

    iget v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->subY:F

    add-float v3, v17, v3

    invoke-static {v2, v1, v6, v3}, Ldev/android/dynamicisland/island/view/IslandView;->drawLayout(Landroid/graphics/Canvas;Landroid/text/StaticLayout;FF)V

    goto :goto_261

    .line 251
    :cond_260
    :goto_260
    nop

    .line 254
    :goto_261
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->detail:Landroid/text/StaticLayout;

    if-eqz v1, :cond_285

    .line 255
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->bodyPaint:Landroid/text/TextPaint;

    invoke-static {v15, v9}, Ldev/android/dynamicisland/island/graphics/Colors;->withAlpha(IF)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 256
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->detail:Landroid/text/StaticLayout;

    iget v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->subY:F

    add-float v17, v17, v3

    iget v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->subH:F

    add-float v17, v17, v3

    iget-object v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v3, v14}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v3

    add-float v3, v17, v3

    invoke-static {v2, v1, v10, v3}, Ldev/android/dynamicisland/island/view/IslandView;->drawLayout(Landroid/graphics/Canvas;Landroid/text/StaticLayout;FF)V

    .line 258
    :cond_285
    iget-boolean v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->teams:Z

    if-nez v1, :cond_2fe

    .line 259
    iget v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->w:F

    add-float/2addr v1, v11

    iget v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->pad:F

    sub-float/2addr v1, v3

    iget v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->iconSize:F

    sub-float v6, v1, v3

    .line 260
    iget v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->pad:F

    add-float v1, p3, v1

    add-float v7, v1, v16

    .line 261
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->cardIcon:Landroid/graphics/drawable/Drawable;

    const v3, 0x3e851eb8    # 0.26f

    if-eqz v1, :cond_2b5

    .line 262
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v4, v4, Ldev/android/dynamicisland/island/model/IslandItem;->cardIcon:Landroid/graphics/drawable/Drawable;

    iget v8, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->iconSize:F

    iget v5, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->iconSize:F

    mul-float v10, v5, v3

    move-object v3, v4

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-virtual/range {v1 .. v10}, Ldev/android/dynamicisland/island/view/IslandView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V

    goto :goto_2d2

    .line 263
    :cond_2b5
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_2d2

    .line 264
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v2, v2, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-boolean v4, v4, Ldev/android/dynamicisland/island/model/IslandItem;->iconIsImage:Z

    iget v8, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->iconSize:F

    iget v5, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->iconSize:F

    mul-float v10, v5, v3

    const/4 v5, -0x1

    move-object v3, v2

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v10}, Ldev/android/dynamicisland/island/view/IslandView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V

    .line 266
    :cond_2d2
    :goto_2d2
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->profileBadge:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_2fc

    .line 268
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v1, v2}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v8

    .line 269
    iget-object v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v2, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v3, v2, Ldev/android/dynamicisland/island/model/IslandItem;->profileBadge:Landroid/graphics/drawable/Drawable;

    iget v2, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->iconSize:F

    add-float/2addr v6, v2

    const v2, 0x3f333333    # 0.7f

    mul-float/2addr v2, v8

    sub-float/2addr v6, v2

    iget v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->iconSize:F

    add-float/2addr v7, v4

    sub-float/2addr v7, v2

    div-float v10, v8, v14

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v10}, Ldev/android/dynamicisland/island/view/IslandView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V

    goto :goto_2fe

    .line 266
    :cond_2fc
    move-object/from16 v2, p1

    .line 272
    :cond_2fe
    :goto_2fe
    iget v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->progressTop:F

    cmpl-float v1, v1, v19

    if-ltz v1, :cond_31e

    .line 273
    const/4 v1, 0x1

    invoke-virtual {v0, v12, v13, v1}, Ldev/android/dynamicisland/island/view/card/LiveBody;->rowAlpha(JI)F

    move-result v1

    .line 274
    iget v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->progressTop:F

    add-float v3, p3, v3

    sub-float v14, v22, v1

    iget-object v4, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {v4, v5}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v4

    mul-float/2addr v14, v4

    add-float/2addr v3, v14

    mul-float v1, v1, p4

    invoke-direct {v0, v2, v11, v3, v1}, Ldev/android/dynamicisland/island/view/card/LiveBody;->drawProgress(Landroid/graphics/Canvas;FFF)V

    .line 276
    :cond_31e
    iget v1, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->actionsTop:F

    cmpl-float v1, v1, v19

    if-ltz v1, :cond_33b

    .line 277
    const/4 v1, 0x2

    invoke-virtual {v0, v12, v13, v1}, Ldev/android/dynamicisland/island/view/card/LiveBody;->rowAlpha(JI)F

    move-result v1

    .line 278
    sub-float v14, v22, v1

    iget-object v3, v0, Ldev/android/dynamicisland/island/view/card/LiveBody;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {v3, v5}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v3

    mul-float/2addr v14, v3

    add-float v3, p3, v14

    mul-float v1, v1, p4

    invoke-virtual {v0, v2, v11, v3, v1}, Ldev/android/dynamicisland/island/view/card/LiveBody;->drawButtons(Landroid/graphics/Canvas;FFF)V

    .line 280
    :cond_33b
    return-void
.end method
