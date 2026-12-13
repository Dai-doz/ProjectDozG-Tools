.class final Ldev/android/dynamicisland/island/source/ActionWords;
.super Ljava/lang/Object;
.source "ActionWords.java"


# static fields
.field private static final ENDING:[Ljava/lang/String;

.field private static final MUTE:[Ljava/lang/String;

.field private static final PAUSING:[Ljava/lang/String;

.field private static final SPEAKER:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 32

    .line 11
    const-string v30, "\u62d2\u5426"

    const-string v31, "\u524a\u9664"

    const-string v1, "stop"

    const-string v2, "cancel"

    const-string v3, "end"

    const-string v4, "decline"

    const-string v5, "hang"

    const-string v6, "delete"

    const-string v7, "dismiss"

    const-string v8, "reject"

    const-string v9, "\u0441\u0442\u043e\u043f"

    const-string v10, "\u043e\u0441\u0442\u0430\u043d\u043e\u0432"

    const-string v11, "\u043e\u0442\u043c\u0435\u043d"

    const-string v12, "\u0437\u0430\u0432\u0435\u0440\u0448"

    const-string v13, "\u043e\u0442\u043a\u043b\u043e\u043d"

    const-string v14, "\u0441\u0431\u0440\u043e\u0441"

    const-string v15, "\u0443\u0434\u0430\u043b"

    const-string v16, "\uc911\uc9c0"

    const-string v17, "\uc815\uc9c0"

    const-string v18, "\uc885\ub8cc"

    const-string v19, "\ucde8\uc18c"

    const-string v20, "\ub04a\uae30"

    const-string v21, "\uac70\uc808"

    const-string v22, "\uac70\ubd80"

    const-string v23, "\uc0ad\uc81c"

    const-string v24, "\ub2eb\uae30"

    const-string v25, "\ud574\uc81c"

    const-string v26, "\uadf8\ub9cc"

    const-string v27, "\u505c\u6b62"

    const-string v28, "\u7d42\u4e86"

    const-string v29, "\u30ad\u30e3\u30f3\u30bb\u30eb"

    filled-new-array/range {v1 .. v31}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/source/ActionWords;->ENDING:[Ljava/lang/String;

    .line 17
    const-string v0, "\u043f\u0430\u0443\u0437"

    const-string v1, "\u4e00\u6642"

    const-string v2, "pause"

    const-string v3, "\uc77c\uc2dc"

    const-string v4, "\u043f\u0440\u0438\u043e\u0441\u0442\u0430\u043d"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/source/ActionWords;->PAUSING:[Ljava/lang/String;

    .line 18
    const-string v5, "\ud655\uc131\uae30"

    const-string v6, "\u30b9\u30d4\u30fc\u30ab\u30fc"

    const-string v1, "speaker"

    const-string v2, "\u0434\u0438\u043d\u0430\u043c\u0438\u043a"

    const-string v3, "\u0433\u0440\u043e\u043c\u043a"

    const-string v4, "\uc2a4\ud53c\ucee4"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/source/ActionWords;->SPEAKER:[Ljava/lang/String;

    .line 19
    const-string v6, "\ub9c8\uc774\ud06c"

    const-string v7, "\u30df\u30e5\u30fc\u30c8"

    const-string v1, "mute"

    const-string v2, "\u043c\u0438\u043a\u0440\u043e\u0444\u043e\u043d"

    const-string v3, "\u0437\u0432\u0443\u043a"

    const-string v4, "\uc74c\uc18c\uac70"

    const-string v5, "\uc18c\ub9ac \ub044\uae30"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/source/ActionWords;->MUTE:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    return-void
.end method

.method static isDestructive(Ljava/lang/CharSequence;)Z
    .registers 9

    .line 26
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 27
    return v0

    .line 29
    :cond_4
    invoke-static {p0}, Ldev/android/dynamicisland/island/source/ActionWords;->lower(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 30
    sget-object v1, Ldev/android/dynamicisland/island/source/ActionWords;->PAUSING:[Ljava/lang/String;

    invoke-static {p0, v1}, Ldev/android/dynamicisland/island/source/ActionWords;->mentionsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 31
    return v0

    .line 33
    :cond_11
    sget-object v1, Ldev/android/dynamicisland/island/source/ActionWords;->ENDING:[Ljava/lang/String;

    array-length v2, v1

    move v3, v0

    :goto_15
    if-ge v3, v2, :cond_38

    aget-object v4, v1, v3

    .line 34
    invoke-virtual {v4, v0}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x80

    const/4 v7, 0x1

    if-ge v5, v6, :cond_24

    move v5, v7

    goto :goto_25

    :cond_24
    move v5, v0

    .line 36
    :goto_25
    if-eqz v5, :cond_2e

    invoke-static {p0, v4}, Ldev/android/dynamicisland/island/source/ActionWords;->opensAWord(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_35

    goto :goto_34

    :cond_2e
    invoke-virtual {p0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_35

    .line 37
    :goto_34
    return v7

    .line 33
    :cond_35
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    .line 40
    :cond_38
    return v0
.end method

.method static isMute(Ljava/lang/CharSequence;)Z
    .registers 2

    .line 48
    invoke-static {p0}, Ldev/android/dynamicisland/island/source/ActionWords;->lower(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ldev/android/dynamicisland/island/source/ActionWords;->MUTE:[Ljava/lang/String;

    invoke-static {p0, v0}, Ldev/android/dynamicisland/island/source/ActionWords;->mentionsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static isSpeaker(Ljava/lang/CharSequence;)Z
    .registers 2

    .line 44
    invoke-static {p0}, Ldev/android/dynamicisland/island/source/ActionWords;->lower(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ldev/android/dynamicisland/island/source/ActionWords;->SPEAKER:[Ljava/lang/String;

    invoke-static {p0, v0}, Ldev/android/dynamicisland/island/source/ActionWords;->mentionsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static lower(Ljava/lang/CharSequence;)Ljava/lang/String;
    .registers 2

    .line 52
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static mentionsAny(Ljava/lang/String;[Ljava/lang/String;)Z
    .registers 6

    .line 56
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_12

    aget-object v3, p1, v2

    .line 57
    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_f

    .line 58
    const/4 p0, 0x1

    return p0

    .line 56
    :cond_f
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 61
    :cond_12
    return v1
.end method

.method private static opensAWord(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 65
    const/4 v0, 0x0

    move v1, v0

    .line 67
    :goto_2
    invoke-virtual {p0, p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    if-ltz v1, :cond_1c

    .line 68
    if-eqz v1, :cond_1a

    add-int/lit8 v2, v1, -0x1

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v2

    if-nez v2, :cond_17

    goto :goto_1a

    .line 71
    :cond_17
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 69
    :cond_1a
    :goto_1a
    const/4 p0, 0x1

    return p0

    .line 73
    :cond_1c
    return v0
.end method
