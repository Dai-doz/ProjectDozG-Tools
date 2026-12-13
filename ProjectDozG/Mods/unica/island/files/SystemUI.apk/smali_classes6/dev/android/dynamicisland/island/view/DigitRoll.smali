.class public final Ldev/android/dynamicisland/island/view/DigitRoll;
.super Ljava/lang/Object;
.source "DigitRoll.java"


# instance fields
.field from:[C

.field seen:J

.field start:[J

.field text:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    const/4 v0, 0x0

    new-array v1, v0, [C

    iput-object v1, p0, Ldev/android/dynamicisland/island/view/DigitRoll;->from:[C

    .line 13
    new-array v0, v0, [J

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/DigitRoll;->start:[J

    .line 14
    const-string v0, ""

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/DigitRoll;->text:Ljava/lang/String;

    return-void
.end method

.method private static rolls(Ljava/lang/String;I)Z
    .registers 3

    .line 18
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isDigit(C)Z

    move-result v0

    if-eqz v0, :cond_14

    const/16 v0, 0x3a

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p0

    if-ge p1, p0, :cond_14

    const/4 p0, 0x1

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    :goto_15
    return p0
.end method


# virtual methods
.method update(Ljava/lang/String;J)J
    .registers 20

    .line 23
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 24
    iget-object v2, v0, Ldev/android/dynamicisland/island/view/DigitRoll;->text:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    const-wide/16 v4, 0x208

    const-wide/16 v6, 0x0

    if-eqz v2, :cond_21

    .line 25
    iget-object v0, v0, Ldev/android/dynamicisland/island/view/DigitRoll;->start:[J

    array-length v1, v0

    :goto_14
    if-ge v3, v1, :cond_20

    aget-wide v8, v0, v3

    .line 26
    add-long/2addr v8, v4

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    .line 25
    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    .line 28
    :cond_20
    return-wide v6

    .line 30
    :cond_21
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    .line 31
    iget-object v8, v0, Ldev/android/dynamicisland/island/view/DigitRoll;->text:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    sub-int v8, v2, v8

    .line 32
    new-array v9, v2, [C

    .line 33
    new-array v10, v2, [J

    .line 34
    move v11, v3

    :goto_32
    if-ge v11, v2, :cond_98

    .line 36
    sub-int v12, v11, v8

    .line 37
    if-ltz v12, :cond_42

    iget-object v13, v0, Ldev/android/dynamicisland/island/view/DigitRoll;->text:Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v13

    if-ge v12, v13, :cond_42

    const/4 v13, 0x1

    goto :goto_43

    :cond_42
    move v13, v3

    .line 38
    :goto_43
    if-eqz v13, :cond_4c

    iget-object v14, v0, Ldev/android/dynamicisland/island/view/DigitRoll;->text:Ljava/lang/String;

    invoke-virtual {v14, v12}, Ljava/lang/String;->charAt(I)C

    move-result v14

    goto :goto_4e

    :cond_4c
    const/16 v14, 0x20

    .line 39
    :goto_4e
    invoke-virtual {v1, v11}, Ljava/lang/String;->charAt(I)C

    move-result v15

    if-eq v14, v15, :cond_5f

    invoke-static {v1, v11}, Ldev/android/dynamicisland/island/view/DigitRoll;->rolls(Ljava/lang/String;I)Z

    move-result v15

    if-eqz v15, :cond_5f

    .line 40
    aput-char v14, v9, v11

    .line 41
    aput-wide p2, v10, v11

    goto :goto_8e

    .line 42
    :cond_5f
    if-eqz v13, :cond_84

    iget-object v13, v0, Ldev/android/dynamicisland/island/view/DigitRoll;->start:[J

    aget-wide v13, v13, v12

    sub-long v13, p2, v13

    cmp-long v13, v13, v4

    if-gez v13, :cond_84

    iget-object v13, v0, Ldev/android/dynamicisland/island/view/DigitRoll;->text:Ljava/lang/String;

    invoke-virtual {v13, v12}, Ljava/lang/String;->charAt(I)C

    move-result v13

    invoke-virtual {v1, v11}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-ne v13, v14, :cond_84

    .line 43
    iget-object v13, v0, Ldev/android/dynamicisland/island/view/DigitRoll;->from:[C

    aget-char v13, v13, v12

    aput-char v13, v9, v11

    .line 44
    iget-object v13, v0, Ldev/android/dynamicisland/island/view/DigitRoll;->start:[J

    aget-wide v12, v13, v12

    aput-wide v12, v10, v11

    goto :goto_8e

    .line 46
    :cond_84
    invoke-virtual {v1, v11}, Ljava/lang/String;->charAt(I)C

    move-result v12

    aput-char v12, v9, v11

    .line 47
    sub-long v12, p2, v4

    aput-wide v12, v10, v11

    .line 49
    :goto_8e
    aget-wide v12, v10, v11

    add-long/2addr v12, v4

    invoke-static {v6, v7, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    .line 34
    add-int/lit8 v11, v11, 0x1

    goto :goto_32

    .line 51
    :cond_98
    iput-object v1, v0, Ldev/android/dynamicisland/island/view/DigitRoll;->text:Ljava/lang/String;

    .line 52
    iput-object v9, v0, Ldev/android/dynamicisland/island/view/DigitRoll;->from:[C

    .line 53
    iput-object v10, v0, Ldev/android/dynamicisland/island/view/DigitRoll;->start:[J

    .line 54
    return-wide v6
.end method
