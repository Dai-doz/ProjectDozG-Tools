.class public final Ldev/android/dynamicisland/island/rules/Rx;
.super Ljava/lang/Object;
.source "Rx.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/island/rules/Rx$Deadline;
    }
.end annotation


# static fields
.field static final BUDGET_MS:J = 0x28L

.field static final MAX_INPUT:I = 0xbb8

.field static final MAX_PATTERN_LENGTH:I = 0x258

.field static final MAX_TIMEOUTS:I = 0x3


# instance fields
.field private final pattern:Ljava/util/regex/Pattern;

.field private volatile timeouts:I


# direct methods
.method private constructor <init>(Ljava/util/regex/Pattern;)V
    .registers 2

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/Rx;->pattern:Ljava/util/regex/Pattern;

    .line 36
    return-void
.end method

.method private static clip(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .registers 3

    .line 165
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/16 v1, 0xbb8

    if-le v0, v1, :cond_d

    const/4 v0, 0x0

    invoke-interface {p0, v0, v1}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p0

    :cond_d
    return-object p0
.end method

.method public static compile(Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;
    .registers 5

    .line 40
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 41
    return-object v0

    .line 43
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 44
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2e

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x258

    if-gt v1, v2, :cond_2e

    invoke-static {p0}, Ldev/android/dynamicisland/island/rules/Rx;->looksCatastrophic(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1d

    goto :goto_2e

    .line 48
    :cond_1d
    :try_start_1d
    new-instance v1, Ldev/android/dynamicisland/island/rules/Rx;

    if-eqz p1, :cond_23

    const/4 p1, 0x2

    goto :goto_24

    :cond_23
    const/4 p1, 0x0

    :goto_24
    invoke-static {p0, p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object p0

    invoke-direct {v1, p0}, Ldev/android/dynamicisland/island/rules/Rx;-><init>(Ljava/util/regex/Pattern;)V
    :try_end_2b
    .catch Ljava/util/regex/PatternSyntaxException; {:try_start_1d .. :try_end_2b} :catch_2c
    .catch Ljava/lang/StackOverflowError; {:try_start_1d .. :try_end_2b} :catch_2c

    return-object v1

    .line 49
    :catch_2c
    move-exception p0

    .line 50
    return-object v0

    .line 45
    :cond_2e
    :goto_2e
    return-object v0
.end method

.method static looksCatastrophic(Ljava/lang/String;)Z
    .registers 10

    .line 60
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    .line 61
    nop

    .line 62
    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_9
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v2, v4, :cond_a5

    .line 63
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 64
    const/16 v5, 0x5c

    const/4 v6, 0x1

    if-ne v4, v5, :cond_1c

    .line 65
    add-int/lit8 v2, v2, 0x1

    .line 66
    goto/16 :goto_a2

    .line 68
    :cond_1c
    if-eqz v3, :cond_27

    .line 69
    const/16 v3, 0x5d

    if-eq v4, v3, :cond_24

    move v3, v6

    goto :goto_25

    :cond_24
    move v3, v1

    .line 70
    :goto_25
    goto/16 :goto_a2

    .line 72
    :cond_27
    const/16 v5, 0x5b

    if-ne v4, v5, :cond_2e

    .line 73
    move v3, v6

    goto/16 :goto_a2

    .line 74
    :cond_2e
    const/16 v5, 0x28

    if-ne v4, v5, :cond_3a

    .line 75
    const/4 v4, 0x2

    new-array v4, v4, [Z

    invoke-virtual {v0, v4}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    goto/16 :goto_a2

    .line 76
    :cond_3a
    const/16 v5, 0x7c

    if-ne v4, v5, :cond_4d

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_4d

    .line 77
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Z

    aput-boolean v6, v4, v6

    goto :goto_a2

    .line 78
    :cond_4d
    const/16 v5, 0x29

    if-ne v4, v5, :cond_8a

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_8a

    .line 79
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Z

    .line 80
    add-int/lit8 v5, v2, 0x1

    invoke-static {p0, v5}, Ldev/android/dynamicisland/island/rules/Rx;->unboundedQuantifierAt(Ljava/lang/String;I)Z

    move-result v5

    .line 81
    if-eqz v5, :cond_6e

    aget-boolean v7, v4, v1

    if-nez v7, :cond_6d

    aget-boolean v7, v4, v6

    if-eqz v7, :cond_6e

    .line 82
    :cond_6d
    return v6

    .line 84
    :cond_6e
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_a1

    .line 86
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Z

    aget-boolean v8, v7, v1

    aget-boolean v4, v4, v1

    if-nez v4, :cond_85

    if-eqz v5, :cond_83

    goto :goto_85

    :cond_83
    move v4, v1

    goto :goto_86

    :cond_85
    :goto_85
    move v4, v6

    :goto_86
    or-int/2addr v4, v8

    aput-boolean v4, v7, v1

    goto :goto_a1

    .line 88
    :cond_8a
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_a1

    invoke-static {p0, v2}, Ldev/android/dynamicisland/island/rules/Rx;->unboundedQuantifierAt(Ljava/lang/String;I)Z

    move-result v4

    if-eqz v4, :cond_a1

    if-lez v2, :cond_a1

    .line 89
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Z

    aput-boolean v6, v4, v1

    goto :goto_a2

    .line 88
    :cond_a1
    :goto_a1
    nop

    .line 62
    :goto_a2
    add-int/2addr v2, v6

    goto/16 :goto_9

    .line 92
    :cond_a5
    return v1
.end method

.method private static shorten(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 169
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x3c

    if-le v0, v1, :cond_20

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "..."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_20
    return-object p0
.end method

.method private static unboundedQuantifierAt(Ljava/lang/String;I)Z
    .registers 6

    .line 97
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-lt p1, v0, :cond_8

    .line 98
    return v1

    .line 100
    :cond_8
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 101
    const/16 v2, 0x2b

    const/4 v3, 0x1

    if-eq v0, v2, :cond_32

    const/16 v2, 0x2a

    if-ne v0, v2, :cond_16

    goto :goto_32

    .line 104
    :cond_16
    const/16 v2, 0x7b

    if-ne v0, v2, :cond_31

    .line 105
    const/16 v0, 0x7d

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    .line 106
    if-le v0, p1, :cond_30

    add-int/2addr p1, v3

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string p1, "\\d+,"

    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_30

    move v1, v3

    :cond_30
    return v1

    .line 108
    :cond_31
    return v1

    .line 102
    :cond_32
    :goto_32
    return v3
.end method


# virtual methods
.method public disabled()Z
    .registers 3

    .line 161
    iget v0, p0, Ldev/android/dynamicisland/island/rules/Rx;->timeouts:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method public find(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    .registers 10

    .line 117
    iget v0, p0, Ldev/android/dynamicisland/island/rules/Rx;->timeouts:I

    const/4 v1, 0x0

    const/4 v2, 0x3

    if-ge v0, v2, :cond_60

    if-nez p1, :cond_9

    goto :goto_60

    .line 120
    :cond_9
    iget-object v0, p0, Ldev/android/dynamicisland/island/rules/Rx;->pattern:Ljava/util/regex/Pattern;

    new-instance v3, Ldev/android/dynamicisland/island/rules/Rx$Deadline;

    invoke-static {p1}, Ldev/android/dynamicisland/island/rules/Rx;->clip(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    const-wide/32 v6, 0x2625a00

    add-long/2addr v4, v6

    invoke-direct {v3, p1, v4, v5}, Ldev/android/dynamicisland/island/rules/Rx$Deadline;-><init>(Ljava/lang/CharSequence;J)V

    invoke-virtual {v0, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 122
    :try_start_20
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v0
    :try_end_24
    .catch Ldev/android/dynamicisland/island/rules/Rx$Deadline$Expired; {:try_start_20 .. :try_end_24} :catch_2c
    .catch Ljava/lang/RuntimeException; {:try_start_20 .. :try_end_24} :catch_28
    .catch Ljava/lang/StackOverflowError; {:try_start_20 .. :try_end_24} :catch_28

    if-eqz v0, :cond_27

    move-object v1, p1

    :cond_27
    return-object v1

    .line 127
    :catch_28
    move-exception p1

    .line 128
    iput v2, p0, Ldev/android/dynamicisland/island/rules/Rx;->timeouts:I

    .line 129
    return-object v1

    .line 123
    :catch_2c
    move-exception p1

    .line 124
    iget p1, p0, Ldev/android/dynamicisland/island/rules/Rx;->timeouts:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Ldev/android/dynamicisland/island/rules/Rx;->timeouts:I

    .line 125
    iget p1, p0, Ldev/android/dynamicisland/island/rules/Rx;->timeouts:I

    iget-object v0, p0, Ldev/android/dynamicisland/island/rules/Rx;->pattern:Ljava/util/regex/Pattern;

    invoke-virtual {v0}, Ljava/util/regex/Pattern;->pattern()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/android/dynamicisland/island/rules/Rx;->shorten(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "rule pattern timed out ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "): "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldev/android/dynamicisland/xposed/XLog;->i(Ljava/lang/String;)V

    .line 126
    return-object v1

    .line 118
    :cond_60
    :goto_60
    return-object v1
.end method

.method public findAll(Ljava/lang/CharSequence;I)Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "I)",
            "Ljava/util/List<",
            "Ljava/util/regex/MatchResult;",
            ">;"
        }
    .end annotation

    .line 135
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 136
    iget v1, p0, Ldev/android/dynamicisland/island/rules/Rx;->timeouts:I

    const/4 v2, 0x3

    if-ge v1, v2, :cond_77

    if-nez p1, :cond_d

    goto :goto_77

    .line 139
    :cond_d
    iget-object v1, p0, Ldev/android/dynamicisland/island/rules/Rx;->pattern:Ljava/util/regex/Pattern;

    new-instance v3, Ldev/android/dynamicisland/island/rules/Rx$Deadline;

    invoke-static {p1}, Ldev/android/dynamicisland/island/rules/Rx;->clip(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    const-wide/32 v6, 0x2625a00

    add-long/2addr v4, v6

    invoke-direct {v3, p1, v4, v5}, Ldev/android/dynamicisland/island/rules/Rx$Deadline;-><init>(Ljava/lang/CharSequence;J)V

    invoke-virtual {v1, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 141
    :goto_24
    :try_start_24
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v1, p2, :cond_75

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_75

    .line 142
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->toMatchResult()Ljava/util/regex/MatchResult;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_37
    .catch Ldev/android/dynamicisland/island/rules/Rx$Deadline$Expired; {:try_start_24 .. :try_end_37} :catch_3f
    .catch Ljava/lang/RuntimeException; {:try_start_24 .. :try_end_37} :catch_38
    .catch Ljava/lang/StackOverflowError; {:try_start_24 .. :try_end_37} :catch_38

    goto :goto_24

    .line 148
    :catch_38
    move-exception p1

    .line 149
    iput v2, p0, Ldev/android/dynamicisland/island/rules/Rx;->timeouts:I

    .line 150
    invoke-interface {v0}, Ljava/util/List;->clear()V

    goto :goto_76

    .line 144
    :catch_3f
    move-exception p1

    .line 145
    iget p1, p0, Ldev/android/dynamicisland/island/rules/Rx;->timeouts:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Ldev/android/dynamicisland/island/rules/Rx;->timeouts:I

    .line 146
    iget p1, p0, Ldev/android/dynamicisland/island/rules/Rx;->timeouts:I

    iget-object p2, p0, Ldev/android/dynamicisland/island/rules/Rx;->pattern:Ljava/util/regex/Pattern;

    invoke-virtual {p2}, Ljava/util/regex/Pattern;->pattern()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ldev/android/dynamicisland/island/rules/Rx;->shorten(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rule pattern timed out ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "): "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldev/android/dynamicisland/xposed/XLog;->i(Ljava/lang/String;)V

    .line 147
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 151
    :cond_75
    nop

    .line 152
    :goto_76
    return-object v0

    .line 137
    :cond_77
    :goto_77
    return-object v0
.end method

.method public matches(Ljava/lang/CharSequence;)Z
    .registers 2

    .line 156
    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/rules/Rx;->find(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    goto :goto_9

    :cond_8
    const/4 p1, 0x0

    :goto_9
    return p1
.end method

.method public source()Ljava/lang/String;
    .registers 2

    .line 112
    iget-object v0, p0, Ldev/android/dynamicisland/island/rules/Rx;->pattern:Ljava/util/regex/Pattern;

    invoke-virtual {v0}, Ljava/util/regex/Pattern;->pattern()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
