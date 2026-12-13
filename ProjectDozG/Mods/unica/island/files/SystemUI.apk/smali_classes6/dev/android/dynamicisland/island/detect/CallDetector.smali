.class public final Ldev/android/dynamicisland/island/detect/CallDetector;
.super Ljava/lang/Object;
.source "CallDetector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/island/detect/CallDetector$Verdict;
    }
.end annotation


# static fields
.field private static final ACTIVE_TEXT:Ljava/util/regex/Pattern;

.field private static final ANSWER_ACTION:Ljava/util/regex/Pattern;

.field private static final CONTEXT:Ljava/util/regex/Pattern;

.field private static final DIALING:Ljava/util/regex/Pattern;

.field public static final DISCORD_PACKAGES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final DISCORD_VOICE:Ljava/util/regex/Pattern;

.field private static final DURATION:Ljava/util/regex/Pattern;

.field private static final ENDED_TEXT:Ljava/util/regex/Pattern;

.field private static final END_ACTION:Ljava/util/regex/Pattern;

.field private static final I:I = 0x2

.field private static final INCOMING:Ljava/util/regex/Pattern;

.field public static final NATIVE_PACKAGES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .line 20
    const-string v0, "(?<![\\d:+-])(?:\\d{1,2}:)?\\d{1,2}:\\d{2}(?!\\d)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/detect/CallDetector;->DURATION:Ljava/util/regex/Pattern;

    .line 21
    const-string v0, "(^|\\s)(incoming|ringing|\uc218\uc2e0|\uac78\ub824\\s*\uc624\ub294|\uc804\ud654\\s*\uc654|\uc804\ud654\uac00\\s*\uc654|\ubca8\\s*\uc18c\ub9ac)(\\s|$)"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/detect/CallDetector;->INCOMING:Ljava/util/regex/Pattern;

    .line 23
    const-string v0, "^\\s*(calling|dialing|\ubc1c\uc2e0\\s*\uc911|\uc804\ud654\\s*\uac70\ub294|\uc5f0\uacb0\\s*\uc911|\ud1b5\ud654\\s*\uc5f0\uacb0\\s*\uc911)\\b.*|(\ubc1c\uc2e0\\s*\uc911|\uc5f0\uacb0\\s*\uc911)"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/detect/CallDetector;->DIALING:Ljava/util/regex/Pattern;

    .line 25
    const-string v0, "(answer|accept|decline|reject|\ubc1b\uae30|\uc218\ub77d|\uc751\ub2f5|\uac70\uc808|\uc218\uc2e0\\s*\uac70\ubd80)"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/detect/CallDetector;->ANSWER_ACTION:Ljava/util/regex/Pattern;

    .line 27
    const-string v0, "(^|\\s)(end|end\\s*call|hang\\s*up|hangup|disconnect|leave|\ud1b5\ud654\\s*\uc885\ub8cc|\uc804\ud654\\s*\ub04a\uae30|\ub04a\uae30|\uc885\ub8cc|\ub098\uac00\uae30|\uc5f0\uacb0\\s*\ud574\uc81c|\ud1f4\uc7a5|\ubcf4\uc774\uc2a4\ud1a1\\s*\uc885\ub8cc)(\\s|$)"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/detect/CallDetector;->END_ACTION:Ljava/util/regex/Pattern;

    .line 29
    const-string v0, "((?:ongoing|active).{0,40}\\bcall\\b|call\\s+in\\s+progress|on\\s+call|in\\s+call|voice.{0,60}(?:connected)|\ud1b5\ud654\\s*\uc911|\uc9c4\ud589\\s*\uc911\uc778\\s*\ud1b5\ud654|\uc74c\uc131\\s*(?:\ucc44\ub110|\uc5f0\uacb0)|\ubcf4\uc774\uc2a4\ud1a1|\ud398\uc774\uc2a4\ud1a1)"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/detect/CallDetector;->ACTIVE_TEXT:Ljava/util/regex/Pattern;

    .line 32
    const-string v0, "(call\\s+(?:ended|finished|disconnected)|(?:missed|declined|rejected|completed)\\s+(?:voice\\s+|video\\s+)?call|\ud1b5\ud654\\s*(?:\uac00\\s*)?(?:\uc885\ub8cc|\ub05d)|\ubd80\uc7ac\uc911|\ub193\uce5c\\s*\uc804\ud654|\uac70\uc808\ub41c\\s*\ud1b5\ud654)"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/detect/CallDetector;->ENDED_TEXT:Ljava/util/regex/Pattern;

    .line 35
    const-string v0, "(\\bcall\\b|\\bvoice\\s+(?:chat|channel|connection|connected)\\b|\ud1b5\ud654|\uc804\ud654|\ubcf4\uc774\uc2a4\ud1a1|\ud398\uc774\uc2a4\ud1a1|\uc74c\uc131)"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/detect/CallDetector;->CONTEXT:Ljava/util/regex/Pattern;

    .line 37
    const-string v0, "(\\bvoice\\s+(?:connected|connection|channel)\\b|\uc74c\uc131\\s*(?:\ucc44\ub110|\uc5f0\uacb0))"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/detect/CallDetector;->DISCORD_VOICE:Ljava/util/regex/Pattern;

    .line 41
    new-instance v0, Ljava/util/HashSet;

    const-string v7, "com.google.android.apps.dialer"

    const-string v8, "com.android.server.telecom"

    const-string v1, "com.samsung.android.incallui"

    const-string v2, "com.samsung.android.dialer"

    const-string v3, "com.samsung.android.app.telephonyui"

    const-string v4, "com.android.incallui"

    const-string v5, "com.android.dialer"

    const-string v6, "com.google.android.dialer"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Ldev/android/dynamicisland/island/detect/CallDetector;->NATIVE_PACKAGES:Ljava/util/Set;

    .line 46
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "com.discord.canary"

    const-string v2, "com.hammerandchisel.discord"

    const-string v3, "com.discord"

    const-string v4, "com.discord.alpha"

    const-string v5, "com.discord.beta"

    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Ldev/android/dynamicisland/island/detect/CallDetector;->DISCORD_PACKAGES:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    return-void
.end method

.method public static classify(ZZZZLjava/util/List;Ljava/util/List;J)Ldev/android/dynamicisland/island/detect/CallDetector$Verdict;
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZZZ",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;J)",
            "Ldev/android/dynamicisland/island/detect/CallDetector$Verdict;"
        }
    .end annotation

    .line 67
    move-wide/from16 v0, p6

    const/4 v2, 0x0

    if-nez p0, :cond_6

    .line 68
    return-object v2

    .line 70
    :cond_6
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_24

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 71
    sget-object v4, Ldev/android/dynamicisland/island/detect/CallDetector;->ENDED_TEXT:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_23

    .line 72
    return-object v2

    .line 74
    :cond_23
    goto :goto_a

    .line 75
    :cond_24
    invoke-interface/range {p5 .. p5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_28
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_42

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 76
    sget-object v4, Ldev/android/dynamicisland/island/detect/CallDetector;->ANSWER_ACTION:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_41

    .line 77
    return-object v2

    .line 79
    :cond_41
    goto :goto_28

    .line 80
    :cond_42
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_46
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 81
    sget-object v4, Ldev/android/dynamicisland/island/detect/CallDetector;->INCOMING:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-nez v4, :cond_6c

    sget-object v4, Ldev/android/dynamicisland/island/detect/CallDetector;->DIALING:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_6b

    goto :goto_6c

    .line 84
    :cond_6b
    goto :goto_46

    .line 82
    :cond_6c
    :goto_6c
    return-object v2

    .line 85
    :cond_6d
    nop

    .line 86
    const-wide/16 v3, 0x0

    cmp-long p0, v0, v3

    const-wide/16 v5, -0x1

    if-gtz p0, :cond_a1

    .line 87
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_7a
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_a1

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 88
    sget-object v9, Ldev/android/dynamicisland/island/detect/CallDetector;->DURATION:Ljava/util/regex/Pattern;

    invoke-virtual {v9, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v8

    .line 89
    :goto_8c
    invoke-virtual {v8}, Ljava/util/regex/Matcher;->find()Z

    move-result v9

    if-eqz v9, :cond_a0

    .line 90
    invoke-virtual {v8}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ldev/android/dynamicisland/island/detect/CallDetector;->parseClock(Ljava/lang/String;)J

    move-result-wide v9

    .line 91
    cmp-long v11, v9, v5

    if-lez v11, :cond_9f

    .line 92
    move-wide v5, v9

    .line 94
    :cond_9f
    goto :goto_8c

    .line 95
    :cond_a0
    goto :goto_7a

    .line 97
    :cond_a1
    const/4 v7, 0x1

    const/4 v8, 0x0

    if-gtz p0, :cond_ac

    cmp-long p0, v5, v3

    if-ltz p0, :cond_aa

    goto :goto_ac

    :cond_aa
    move p0, v8

    goto :goto_ad

    :cond_ac
    :goto_ac
    move p0, v7

    .line 98
    :goto_ad
    nop

    .line 99
    if-eqz p3, :cond_f9

    .line 100
    nop

    .line 101
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v4, v8

    :goto_b6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_ce

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 102
    sget-object v10, Ldev/android/dynamicisland/island/detect/CallDetector;->DISCORD_VOICE:Ljava/util/regex/Pattern;

    invoke-virtual {v10, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/regex/Matcher;->find()Z

    move-result v9

    or-int/2addr v4, v9

    .line 103
    goto :goto_b6

    .line 104
    :cond_ce
    nop

    .line 105
    invoke-interface/range {p5 .. p5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v9, v8

    :goto_d4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_ec

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 106
    sget-object v11, Ldev/android/dynamicisland/island/detect/CallDetector;->END_ACTION:Ljava/util/regex/Pattern;

    invoke-virtual {v11, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/regex/Matcher;->find()Z

    move-result v10

    or-int/2addr v9, v10

    .line 107
    goto :goto_d4

    .line 108
    :cond_ec
    if-nez p2, :cond_f0

    if-eqz v4, :cond_f5

    :cond_f0
    if-nez v4, :cond_f7

    if-eqz v9, :cond_f5

    goto :goto_f7

    :cond_f5
    move p2, v8

    goto :goto_fa

    :cond_f7
    :goto_f7
    move p2, v7

    goto :goto_fa

    .line 99
    :cond_f9
    move p2, v8

    .line 110
    :goto_fa
    nop

    .line 111
    invoke-interface/range {p5 .. p5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v4, v8

    :goto_100
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_118

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 112
    sget-object v10, Ldev/android/dynamicisland/island/detect/CallDetector;->END_ACTION:Ljava/util/regex/Pattern;

    invoke-virtual {v10, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/regex/Matcher;->find()Z

    move-result v9

    or-int/2addr v4, v9

    .line 113
    goto :goto_100

    .line 114
    :cond_118
    nop

    .line 115
    if-nez p1, :cond_11f

    if-eqz p2, :cond_11e

    goto :goto_11f

    :cond_11e
    move v7, v8

    .line 116
    :cond_11f
    :goto_11f
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_123
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_146

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 117
    sget-object v10, Ldev/android/dynamicisland/island/detect/CallDetector;->ACTIVE_TEXT:Ljava/util/regex/Pattern;

    invoke-virtual {v10, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/regex/Matcher;->find()Z

    move-result v10

    or-int/2addr v8, v10

    .line 118
    sget-object v10, Ldev/android/dynamicisland/island/detect/CallDetector;->CONTEXT:Ljava/util/regex/Pattern;

    invoke-virtual {v10, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/regex/Matcher;->find()Z

    move-result v9

    or-int/2addr v7, v9

    .line 119
    goto :goto_123

    .line 120
    :cond_146
    if-nez v7, :cond_149

    .line 121
    return-object v2

    .line 123
    :cond_149
    if-nez p1, :cond_150

    if-nez v4, :cond_150

    if-nez p2, :cond_150

    .line 124
    return-object v2

    .line 126
    :cond_150
    if-nez p0, :cond_159

    if-nez v4, :cond_159

    if-nez v8, :cond_159

    if-nez p2, :cond_159

    .line 127
    return-object v2

    .line 129
    :cond_159
    new-instance p0, Ldev/android/dynamicisland/island/detect/CallDetector$Verdict;

    invoke-direct {p0, v0, v1, v5, v6}, Ldev/android/dynamicisland/island/detect/CallDetector$Verdict;-><init>(JJ)V

    return-object p0
.end method

.method public static isAnswerAction(Ljava/lang/CharSequence;)Z
    .registers 2

    .line 139
    if-eqz p0, :cond_10

    sget-object v0, Ldev/android/dynamicisland/island/detect/CallDetector;->ANSWER_ACTION:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method public static isEndAction(Ljava/lang/CharSequence;)Z
    .registers 2

    .line 134
    if-eqz p0, :cond_10

    sget-object v0, Ldev/android/dynamicisland/island/detect/CallDetector;->END_ACTION:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method static parseClock(Ljava/lang/String;)J
    .registers 16

    .line 144
    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 145
    array-length v0, p0

    const-wide/16 v1, -0x1

    const/4 v3, 0x2

    if-lt v0, v3, :cond_73

    array-length v0, p0

    const/4 v4, 0x3

    if-le v0, v4, :cond_11

    goto :goto_73

    .line 148
    :cond_11
    array-length v0, p0

    new-array v5, v0, [J

    .line 149
    const/4 v6, 0x0

    move v7, v6

    :goto_16
    array-length v8, p0

    if-ge v7, v8, :cond_27

    .line 151
    :try_start_19
    aget-object v8, p0, v7

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    aput-wide v8, v5, v7
    :try_end_21
    .catch Ljava/lang/NumberFormatException; {:try_start_19 .. :try_end_21} :catch_25

    .line 154
    nop

    .line 149
    add-int/lit8 v7, v7, 0x1

    goto :goto_16

    .line 152
    :catch_25
    move-exception p0

    .line 153
    return-wide v1

    .line 157
    :cond_27
    const-wide/16 v7, 0x3c

    const-wide/16 v9, 0x3b

    const-wide/16 v11, 0x0

    const/4 p0, 0x1

    if-ne v0, v4, :cond_57

    .line 158
    aget-wide v13, v5, p0

    cmp-long v0, v13, v11

    if-ltz v0, :cond_56

    aget-wide v13, v5, p0

    cmp-long v0, v13, v9

    if-gtz v0, :cond_56

    aget-wide v13, v5, v3

    cmp-long v0, v13, v11

    if-ltz v0, :cond_56

    aget-wide v13, v5, v3

    cmp-long v0, v13, v9

    if-lez v0, :cond_49

    goto :goto_56

    .line 161
    :cond_49
    aget-wide v0, v5, v6

    const-wide/16 v9, 0xe10

    mul-long/2addr v0, v9

    aget-wide v9, v5, p0

    mul-long/2addr v9, v7

    add-long/2addr v0, v9

    aget-wide v2, v5, v3

    add-long/2addr v0, v2

    goto :goto_6a

    .line 159
    :cond_56
    :goto_56
    return-wide v1

    .line 163
    :cond_57
    aget-wide v3, v5, p0

    cmp-long v0, v3, v11

    if-ltz v0, :cond_72

    aget-wide v3, v5, p0

    cmp-long v0, v3, v9

    if-lez v0, :cond_64

    goto :goto_72

    .line 166
    :cond_64
    aget-wide v0, v5, v6

    mul-long/2addr v0, v7

    aget-wide v2, v5, p0

    add-long/2addr v0, v2

    .line 168
    :goto_6a
    invoke-static {v11, v12, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    return-wide v0

    .line 164
    :cond_72
    :goto_72
    return-wide v1

    .line 146
    :cond_73
    :goto_73
    return-wide v1
.end method
