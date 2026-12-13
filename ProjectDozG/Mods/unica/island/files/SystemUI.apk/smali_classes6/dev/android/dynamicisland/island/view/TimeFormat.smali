.class public final Ldev/android/dynamicisland/island/view/TimeFormat;
.super Ljava/lang/Object;
.source "TimeFormat.java"


# static fields
.field static final CLOCK_TEXT:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 10
    const-string v0, "-?\\d{1,2}(:\\d{2}){1,2}(\\.\\d{2})?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/view/TimeFormat;->CLOCK_TEXT:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    return-void
.end method

.method public static chronometer(Ldev/android/dynamicisland/island/model/IslandItem;)Ljava/lang/String;
    .registers 5

    .line 17
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 18
    iget-boolean v2, p0, Ldev/android/dynamicisland/island/model/IslandItem;->chronoCountDown:Z

    if-eqz v2, :cond_c

    iget-wide v2, p0, Ldev/android/dynamicisland/island/model/IslandItem;->chronoBase:J

    sub-long/2addr v2, v0

    goto :goto_10

    :cond_c
    iget-wide v2, p0, Ldev/android/dynamicisland/island/model/IslandItem;->chronoBase:J

    sub-long v2, v0, v2

    .line 19
    :goto_10
    iget-boolean p0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->chronoMillis:Z

    if-eqz p0, :cond_19

    invoke-static {v2, v3}, Ldev/android/dynamicisland/island/view/TimeFormat;->withHundredths(J)Ljava/lang/String;

    move-result-object p0

    goto :goto_23

    :cond_19
    const-wide/16 v0, 0x0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-static {v0, v1}, Ldev/android/dynamicisland/island/view/TimeFormat;->clock(J)Ljava/lang/String;

    move-result-object p0

    :goto_23
    return-object p0
.end method

.method public static clock(J)Ljava/lang/String;
    .registers 10

    .line 39
    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gez v2, :cond_9

    .line 40
    const-string p0, "0:00"

    return-object p0

    .line 42
    :cond_9
    const-wide/16 v2, 0x3e8

    div-long/2addr p0, v2

    .line 43
    const-wide/16 v2, 0xe10

    div-long v2, p0, v2

    .line 44
    const-wide/16 v4, 0x3c

    div-long v6, p0, v4

    rem-long/2addr v6, v4

    .line 45
    rem-long/2addr p0, v4

    .line 46
    cmp-long v0, v2, v0

    if-lez v0, :cond_33

    .line 47
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%d:%02d:%02d"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 49
    :cond_33
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%d:%02d"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static padded(J)Ljava/lang/String;
    .registers 8

    .line 30
    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    .line 31
    const-wide/16 v2, 0xe10

    cmp-long v2, v0, v2

    if-ltz v2, :cond_14

    .line 32
    invoke-static {p0, p1}, Ldev/android/dynamicisland/island/view/TimeFormat;->clock(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 34
    :cond_14
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-wide/16 v2, 0x3c

    div-long v4, v0, v2

    rem-long/2addr v4, v2

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    rem-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "%02d:%02d"

    invoke-static {p0, v0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static withHundredths(J)Ljava/lang/String;
    .registers 6

    .line 24
    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    .line 25
    invoke-static {p0, p1}, Ldev/android/dynamicisland/island/view/TimeFormat;->clock(J)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-wide/16 v2, 0x3e8

    rem-long/2addr p0, v2

    const-wide/16 v2, 0xa

    div-long/2addr p0, v2

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, ".%02d"

    invoke-static {v1, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
