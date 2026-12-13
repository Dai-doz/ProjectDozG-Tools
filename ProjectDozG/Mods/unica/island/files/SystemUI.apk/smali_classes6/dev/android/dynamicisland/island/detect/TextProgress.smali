.class public final Ldev/android/dynamicisland/island/detect/TextProgress;
.super Ljava/lang/Object;
.source "TextProgress.java"


# static fields
.field private static final EXCLUDE:Ljava/util/regex/Pattern;

.field private static final INCLUDE:Ljava/util/regex/Pattern;

.field private static final PERCENT:Ljava/util/regex/Pattern;

.field private static final SIZES:Ljava/util/regex/Pattern;

.field private static final WINDOW:I = 0x50


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 53
    const-string v0, "(?<![\\d.,])(\\d{1,3}(?:[.,]\\d+)?)\\s*%"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/detect/TextProgress;->PERCENT:Ljava/util/regex/Pattern;

    .line 54
    const-string v0, "(\ub0a8\uc74c|\uc644\ub8cc|\ub2e4\uc6b4\ub85c\ub4dc|\ub2e4\uc6b4\uc911|\uc5c5\ub85c\ub4dc|\uc5c5\ub370\uc774\ud2b8|\uc124\uce58|\ucc98\ub9ac|\ubcf5\uc0ac|\uc804\uc1a1|\ubc31\uc5c5|\ubcf5\uc6d0|\ub3d9\uae30\ud654|\ubcc0\ud658|\uc555\ucd95|remaining|progress|completed|completing|downloading|uploading|updating|installing|sync(?:ing)?|processing|processed|render(?:ing)?|encoding|decoding|copying|transferring|restoring)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/detect/TextProgress;->INCLUDE:Ljava/util/regex/Pattern;

    .line 58
    const-string v0, "(\ud560\uc778|\ucfe0\ud3f0|\uce90\uc2dc\ubc31|\ubcf4\ub108\uc2a4|\uc801\ub9bd|\ud3ec\uc778\ud2b8|\ub0a0\uc528|\uc2b5\ub3c4|\uac15\uc218|\uae30\uc628|\ubc30\ud130\ub9ac|\ucda9\uc804|\uae08\ub9ac|\uc774\uc790|discount|promo|coupon|sale|cashback|off\\b|bonus|save|deal|special\\s+offer|limited\\s+time|humidity|weather|temperature|pressure|precip|commission|fee\\b|tax\\b|apr\\b|battery|charging)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/detect/TextProgress;->EXCLUDE:Ljava/util/regex/Pattern;

    .line 64
    const-string v0, "(?<![\\d.,])(\\d{1,6}(?:[.,]\\d+)?)\\s*([kmgt]?)i?b?\\s*/\\s*(\\d{1,6}(?:[.,]\\d+)?)\\s*([kmgt])i?b?(?![a-z])"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/detect/TextProgress;->SIZES:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    return-void
.end method

.method public static detect(Ljava/lang/String;)I
    .registers 10

    .line 70
    const/4 v0, -0x1

    if-eqz p0, :cond_a3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    goto/16 :goto_a3

    .line 73
    :cond_b
    invoke-static {p0}, Ldev/android/dynamicisland/island/detect/TextProgress;->detectSizes(Ljava/lang/String;)I

    move-result v1

    .line 74
    if-ltz v1, :cond_12

    .line 75
    return v1

    .line 77
    :cond_12
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 78
    invoke-static {}, Ldev/android/dynamicisland/island/rules/RuleStore;->current()Ldev/android/dynamicisland/island/rules/RuleDictionary;

    move-result-object v2

    .line 79
    sget-object v3, Ldev/android/dynamicisland/island/detect/TextProgress;->PERCENT:Ljava/util/regex/Pattern;

    invoke-virtual {v3, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 80
    :cond_22
    :goto_22
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_a2

    .line 83
    const/4 v3, 0x1

    :try_start_29
    invoke-virtual {p0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x2c

    const/16 v6, 0x2e

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4
    :try_end_3d
    .catch Ljava/lang/NumberFormatException; {:try_start_29 .. :try_end_3d} :catch_a0

    .line 86
    nop

    .line 87
    if-ltz v4, :cond_22

    const/16 v5, 0x64

    if-le v4, v5, :cond_45

    .line 88
    goto :goto_22

    .line 90
    :cond_45
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->start()I

    move-result v5

    add-int/lit8 v5, v5, -0x50

    const/4 v6, 0x0

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->end()I

    move-result v8

    add-int/lit8 v8, v8, 0x50

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-virtual {v1, v5, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 92
    sget-object v7, Ldev/android/dynamicisland/island/detect/TextProgress;->INCLUDE:Ljava/util/regex/Pattern;

    invoke-virtual {v7, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/regex/Matcher;->find()Z

    move-result v7

    if-nez v7, :cond_7d

    iget-object v7, v2, Ldev/android/dynamicisland/island/rules/RuleDictionary;->textProgressIncludeContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

    if-eqz v7, :cond_7b

    iget-object v7, v2, Ldev/android/dynamicisland/island/rules/RuleDictionary;->textProgressIncludeContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 93
    invoke-virtual {v7, v5}, Ldev/android/dynamicisland/island/rules/Rx;->matches(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_7b

    goto :goto_7d

    :cond_7b
    move v7, v6

    goto :goto_7e

    :cond_7d
    :goto_7d
    move v7, v3

    .line 94
    :goto_7e
    sget-object v8, Ldev/android/dynamicisland/island/detect/TextProgress;->EXCLUDE:Ljava/util/regex/Pattern;

    invoke-virtual {v8, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/regex/Matcher;->find()Z

    move-result v8

    if-nez v8, :cond_99

    iget-object v8, v2, Ldev/android/dynamicisland/island/rules/RuleDictionary;->textProgressExcludeContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

    if-eqz v8, :cond_97

    iget-object v8, v2, Ldev/android/dynamicisland/island/rules/RuleDictionary;->textProgressExcludeContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 95
    invoke-virtual {v8, v5}, Ldev/android/dynamicisland/island/rules/Rx;->matches(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_97

    goto :goto_99

    :cond_97
    move v3, v6

    goto :goto_9a

    :cond_99
    :goto_99
    nop

    .line 96
    :goto_9a
    if-eqz v7, :cond_22

    if-eqz v3, :cond_9f

    .line 97
    goto :goto_22

    .line 99
    :cond_9f
    return v4

    .line 84
    :catch_a0
    move-exception v3

    .line 85
    goto :goto_22

    .line 101
    :cond_a2
    return v0

    .line 71
    :cond_a3
    :goto_a3
    return v0
.end method

.method private static detectSizes(Ljava/lang/String;)I
    .registers 9

    .line 20
    sget-object v0, Ldev/android/dynamicisland/island/detect/TextProgress;->SIZES:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 21
    :cond_6
    :goto_6
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_8f

    .line 22
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x2c

    const/16 v3, 0x2e

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldev/android/dynamicisland/island/detect/TextProgress;->unit(Ljava/lang/String;)D

    move-result-wide v6

    mul-double/2addr v4, v6

    .line 23
    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v1

    const/4 v3, 0x4

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ldev/android/dynamicisland/island/detect/TextProgress;->unit(Ljava/lang/String;)D

    move-result-wide v6

    mul-double/2addr v1, v6

    .line 24
    const-wide/16 v6, 0x0

    cmpg-double v3, v1, v6

    if-lez v3, :cond_6

    cmpl-double v3, v4, v1

    if-lez v3, :cond_49

    .line 25
    goto :goto_6

    .line 27
    :cond_49
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->start()I

    move-result v3

    add-int/lit8 v3, v3, -0x50

    const/4 v6, 0x0

    invoke-static {v6, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->end()I

    move-result v7

    add-int/lit8 v7, v7, 0x50

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-virtual {p0, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 28
    sget-object v6, Ldev/android/dynamicisland/island/detect/TextProgress;->INCLUDE:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-eqz v6, :cond_6

    sget-object v6, Ldev/android/dynamicisland/island/detect/TextProgress;->EXCLUDE:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_85

    .line 29
    goto :goto_6

    .line 31
    :cond_85
    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    mul-double/2addr v4, v6

    div-double/2addr v4, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int p0, v0

    return p0

    .line 33
    :cond_8f
    const/4 p0, -0x1

    return p0
.end method

.method private static unit(Ljava/lang/String;)D
    .registers 3

    .line 37
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_4a

    :cond_d
    goto :goto_36

    :sswitch_e
    const-string v0, "t"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_d

    const/4 p0, 0x3

    goto :goto_37

    :sswitch_18
    const-string v0, "m"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_d

    const/4 p0, 0x1

    goto :goto_37

    :sswitch_22
    const-string v0, "k"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_d

    const/4 p0, 0x0

    goto :goto_37

    :sswitch_2c
    const-string v0, "g"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_d

    const/4 p0, 0x2

    goto :goto_37

    :goto_36
    const/4 p0, -0x1

    :goto_37
    packed-switch p0, :pswitch_data_5c

    .line 47
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    return-wide v0

    .line 45
    :pswitch_3d
    const-wide/high16 v0, 0x4270000000000000L    # 1.099511627776E12

    return-wide v0

    .line 43
    :pswitch_40
    const-wide/high16 v0, 0x41d0000000000000L    # 1.073741824E9

    return-wide v0

    .line 41
    :pswitch_43
    const-wide/high16 v0, 0x4130000000000000L    # 1048576.0

    return-wide v0

    .line 39
    :pswitch_46
    const-wide/high16 v0, 0x4090000000000000L    # 1024.0

    return-wide v0

    nop

    :sswitch_data_4a
    .sparse-switch
        0x67 -> :sswitch_2c
        0x6b -> :sswitch_22
        0x6d -> :sswitch_18
        0x74 -> :sswitch_e
    .end sparse-switch

    :pswitch_data_5c
    .packed-switch 0x0
        :pswitch_46
        :pswitch_43
        :pswitch_40
        :pswitch_3d
    .end packed-switch
.end method
