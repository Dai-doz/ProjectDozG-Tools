.class final Ldev/android/dynamicisland/island/view/DigitClock;
.super Ljava/lang/Object;
.source "DigitClock.java"


# static fields
.field private static final CACHE_SIZE:I = 0xc

.field private static final STALE_MS:J = 0x1388L

.field private static final TIME_TEXT:Ljava/util/regex/Pattern;


# instance fields
.field private rollingUntil:J

.field private final rolls:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldev/android/dynamicisland/island/view/DigitRoll;",
            ">;"
        }
    .end annotation
.end field

.field private final view:Ldev/android/dynamicisland/island/view/IslandView;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 19
    const-string v0, "-?\\d{1,2}(:\\d{2}){1,2}(\\.\\d{2})?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/view/DigitClock;->TIME_TEXT:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>(Ldev/android/dynamicisland/island/view/IslandView;)V
    .registers 3

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/DigitClock;->rolls:Ljava/util/Map;

    .line 26
    iput-object p1, p0, Ldev/android/dynamicisland/island/view/DigitClock;->view:Ldev/android/dynamicisland/island/view/IslandView;

    .line 27
    return-void
.end method

.method static synthetic lambda$rollFor$0(JLdev/android/dynamicisland/island/view/DigitRoll;)Z
    .registers 5

    .line 81
    iget-wide v0, p2, Ldev/android/dynamicisland/island/view/DigitRoll;->seen:J

    sub-long/2addr p0, v0

    const-wide/16 v0, 0x1388

    cmp-long p0, p0, v0

    if-lez p0, :cond_b

    const/4 p0, 0x1

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    return p0
.end method

.method private rollFor(Ljava/lang/String;Ljava/lang/String;J)Ldev/android/dynamicisland/island/view/DigitRoll;
    .registers 8

    .line 78
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/DigitClock;->rolls:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/android/dynamicisland/island/view/DigitRoll;

    .line 79
    if-nez v0, :cond_45

    .line 80
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/DigitClock;->rolls:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    const/16 v1, 0xc

    if-le v0, v1, :cond_22

    .line 81
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/DigitClock;->rolls:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    new-instance v1, Ldev/android/dynamicisland/island/view/DigitClock$0;

    invoke-direct {v1, p3, p4}, Ldev/android/dynamicisland/island/view/DigitClock$0;-><init>(J)V

    invoke-interface {v0, v1}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    .line 83
    :cond_22
    new-instance v0, Ldev/android/dynamicisland/island/view/DigitRoll;

    invoke-direct {v0}, Ldev/android/dynamicisland/island/view/DigitRoll;-><init>()V

    .line 84
    iput-object p2, v0, Ldev/android/dynamicisland/island/view/DigitRoll;->text:Ljava/lang/String;

    .line 85
    invoke-virtual {p2}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    iput-object v1, v0, Ldev/android/dynamicisland/island/view/DigitRoll;->from:[C

    .line 86
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    new-array p2, p2, [J

    iput-object p2, v0, Ldev/android/dynamicisland/island/view/DigitRoll;->start:[J

    .line 87
    iget-object p2, v0, Ldev/android/dynamicisland/island/view/DigitRoll;->start:[J

    const-wide/16 v1, 0x208

    sub-long v1, p3, v1

    invoke-static {p2, v1, v2}, Ljava/util/Arrays;->fill([JJ)V

    .line 88
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/DigitClock;->rolls:Ljava/util/Map;

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    :cond_45
    iput-wide p3, v0, Ldev/android/dynamicisland/island/view/DigitRoll;->seen:J

    .line 91
    return-object v0
.end method


# virtual methods
.method draw(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Paint;FFZ)V
    .registers 26

    .line 36
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    if-nez v2, :cond_f

    .line 37
    return-void

    .line 39
    :cond_f
    sget-object v3, Ldev/android/dynamicisland/island/view/DigitClock;->TIME_TEXT:Ljava/util/regex/Pattern;

    invoke-virtual {v3, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->matches()Z

    move-result v3

    if-nez v3, :cond_1f

    .line 40
    invoke-virtual {v1, v2, v7, v8, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 41
    return-void

    .line 43
    :cond_1f
    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v9

    .line 44
    move-object/from16 v3, p2

    invoke-direct {v0, v3, v2, v9, v10}, Ldev/android/dynamicisland/island/view/DigitClock;->rollFor(Ljava/lang/String;Ljava/lang/String;J)Ldev/android/dynamicisland/island/view/DigitRoll;

    move-result-object v11

    .line 45
    invoke-virtual {v11, v2, v9, v10}, Ldev/android/dynamicisland/island/view/DigitRoll;->update(Ljava/lang/String;J)J

    move-result-wide v3

    .line 46
    iget-wide v12, v0, Ldev/android/dynamicisland/island/view/DigitClock;->rollingUntil:J

    cmp-long v5, v3, v12

    if-lez v5, :cond_3a

    .line 47
    iput-wide v3, v0, Ldev/android/dynamicisland/island/view/DigitClock;->rollingUntil:J

    .line 48
    iget-object v0, v0, Ldev/android/dynamicisland/island/view/DigitClock;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 50
    :cond_3a
    invoke-virtual {v6}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v12

    .line 51
    iget v0, v12, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v3, v12, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v0, v3

    const v3, 0x3f4ccccd    # 0.8f

    mul-float v13, v0, v3

    .line 52
    if-eqz p7, :cond_4e

    const/high16 v0, -0x40800000    # -1.0f

    move v15, v0

    goto :goto_50

    :cond_4e
    const/high16 v15, 0x3f800000    # 1.0f

    .line 53
    :goto_50
    invoke-virtual {v6}, Landroid/graphics/Paint;->getAlpha()I

    move-result v0

    .line 54
    const/4 v3, 0x0

    move v4, v3

    :goto_56
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_12b

    .line 55
    invoke-virtual {v6, v2, v3, v4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;II)F

    move-result v5

    add-float/2addr v5, v7

    .line 56
    iget-object v3, v11, Ldev/android/dynamicisland/island/view/DigitRoll;->start:[J

    aget-wide v16, v3, v4

    move/from16 p7, v15

    const/high16 p2, 0x3f800000    # 1.0f

    sub-long v14, v9, v16

    long-to-float v3, v14

    const/high16 v14, 0x44020000    # 520.0f

    div-float/2addr v3, v14

    .line 57
    cmpl-float v14, v3, p2

    if-gez v14, :cond_107

    iget-object v14, v11, Ldev/android/dynamicisland/island/view/DigitRoll;->from:[C

    aget-char v14, v14, v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v15

    if-ne v14, v15, :cond_87

    move/from16 v14, p2

    move v15, v0

    move-object v0, v1

    move v2, v4

    move v4, v5

    const/16 v16, 0x0

    goto/16 :goto_10f

    .line 61
    :cond_87
    move v14, v3

    add-int/lit8 v3, v4, 0x1

    invoke-virtual {v6, v2, v4, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;II)F

    move-result v15

    .line 62
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v7

    .line 63
    const v16, 0x3e4ccccd    # 0.2f

    mul-float v16, v16, v15

    sub-float v2, v5, v16

    move/from16 v16, v3

    iget v3, v12, Landroid/graphics/Paint$FontMetrics;->ascent:F

    add-float/2addr v3, v8

    const v17, 0x3f99999a    # 1.2f

    mul-float v15, v15, v17

    add-float/2addr v15, v5

    move/from16 v17, v4

    iget v4, v12, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v4, v8

    invoke-virtual {v1, v2, v3, v15, v4}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 65
    const/high16 v2, 0x3fa00000    # 1.25f

    mul-float v3, v14, v2

    move/from16 v2, p2

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v3}, Ldev/android/dynamicisland/island/graphics/Easing;->easeInOut(F)F

    move-result v3

    .line 66
    int-to-float v4, v0

    sub-float v15, v2, v3

    mul-float/2addr v15, v4

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 67
    iget-object v2, v11, Ldev/android/dynamicisland/island/view/DigitRoll;->from:[C

    aget-char v2, v2, v17

    invoke-static {v2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v2

    mul-float v15, p7, v3

    mul-float/2addr v15, v13

    sub-float v3, v8, v15

    invoke-virtual {v1, v2, v5, v3, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 68
    invoke-static {v14}, Ldev/android/dynamicisland/island/graphics/Easing;->easeOutBack(F)F

    move-result v2

    .line 69
    const v3, 0x3fe66666    # 1.8f

    mul-float/2addr v3, v14

    invoke-static {v3}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result v3

    mul-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 70
    const/high16 v14, 0x3f800000    # 1.0f

    sub-float v2, v14, v2

    mul-float v2, v2, p7

    mul-float/2addr v2, v13

    add-float/2addr v2, v8

    move v15, v0

    move-object v0, v1

    move v4, v5

    move/from16 v3, v16

    const/16 v16, 0x0

    move-object/from16 v1, p3

    move v5, v2

    move/from16 v2, v17

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;IIFFLandroid/graphics/Paint;)V

    .line 71
    invoke-virtual {v6, v15}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 72
    invoke-virtual {v0, v7}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto :goto_118

    .line 57
    :cond_107
    move/from16 v14, p2

    move v15, v0

    move-object v0, v1

    move v2, v4

    move v4, v5

    const/16 v16, 0x0

    .line 58
    :goto_10f
    add-int/lit8 v3, v2, 0x1

    move-object/from16 v1, p3

    move v5, v8

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;IIFFLandroid/graphics/Paint;)V

    .line 59
    nop

    .line 54
    :goto_118
    add-int/lit8 v4, v2, 0x1

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move v0, v15

    move/from16 v3, v16

    move/from16 v15, p7

    goto/16 :goto_56

    .line 74
    :cond_12b
    return-void
.end method

.method rolling()Z
    .registers 5

    .line 31
    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v0

    iget-wide v2, p0, Ldev/android/dynamicisland/island/view/DigitClock;->rollingUntil:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method
