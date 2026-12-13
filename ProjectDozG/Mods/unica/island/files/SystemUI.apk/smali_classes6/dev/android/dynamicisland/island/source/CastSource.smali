.class public final Ldev/android/dynamicisland/island/source/CastSource;
.super Ljava/lang/Object;
.source "CastSource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/island/source/CastSource$Clock;
    }
.end annotation


# static fields
.field private static final BLUE:I = -0xf57b01

.field private static final RED:I = -0xc4d0


# instance fields
.field private bundle:Ljava/lang/Object;

.field public castController:Ljava/lang/Object;

.field public volatile onRecordersChanged:Ljava/lang/Runnable;

.field private volatile recordingPackages:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Ldev/android/dynamicisland/island/source/CastSource;->recordingPackages:Ljava/util/Set;

    .line 35
    return-void
.end method

.method private static aospClock(Ljava/lang/Object;)Ldev/android/dynamicisland/island/source/CastSource$Clock;
    .registers 5

    .line 152
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "$Timer"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_18

    const-string v0, "startTimeMs"

    invoke-static {p0, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_19

    :cond_18
    move-object p0, v1

    .line 153
    :goto_19
    instance-of v0, p0, Ljava/lang/Long;

    if-nez v0, :cond_1e

    .line 154
    return-object v1

    .line 156
    :cond_1e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 157
    new-instance p0, Ldev/android/dynamicisland/island/source/CastSource$Clock;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    const/4 v0, 0x0

    invoke-direct {p0, v2, v3, v0}, Ldev/android/dynamicisland/island/source/CastSource$Clock;-><init>(JZ)V

    return-object p0
.end method

.method static clickStopChip(Landroid/view/View;)V
    .registers 3

    .line 123
    const-string v0, "customClickListener"

    invoke-static {p0, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 124
    instance-of v1, v0, Landroid/view/View$OnClickListener;

    if-eqz v1, :cond_10

    .line 125
    check-cast v0, Landroid/view/View$OnClickListener;

    invoke-interface {v0, p0}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    goto :goto_13

    .line 127
    :cond_10
    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    .line 129
    :goto_13
    return-void
.end method

.method private collectInto(Ljava/util/List;Ljava/util/Set;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 68
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/CastSource;->bundle:Ljava/lang/Object;

    if-nez v1, :cond_5

    .line 69
    return-void

    .line 71
    :cond_5
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/CastSource;->bundle:Ljava/lang/Object;

    const-string v2, "screenRecord"

    invoke-static {v1, v2}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 72
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/CastSource;->bundle:Ljava/lang/Object;

    const-string v3, "shareToApp"

    invoke-static {v1, v3}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 73
    iget-object v3, p0, Ldev/android/dynamicisland/island/source/CastSource;->bundle:Ljava/lang/Object;

    const-string v4, "castToOtherDevice"

    invoke-static {v3, v4}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 74
    invoke-static {v2}, Ldev/android/dynamicisland/island/source/CastSource;->isActive(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "\u0417\u0430\u043f\u0438\u0441\u044c \u044d\u043a\u0440\u0430\u043d\u0430"

    const-string v5, "Screen recording"

    if-eqz v3, :cond_45

    .line 75
    sget-object v3, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->RECORDING:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    const v1, -0xc4d0

    invoke-static {v5, v4}, Ldev/android/dynamicisland/island/source/CastSource;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move v4, v1

    const-string v1, "cast:record"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Ldev/android/dynamicisland/island/source/CastSource;->item(Ljava/lang/String;Ljava/lang/Object;Ldev/android/dynamicisland/island/model/IslandItem$Kind;ILjava/lang/String;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v1

    .line 76
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 77
    iget-object v0, v1, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    if-eqz v0, :cond_8d

    .line 78
    iget-object v0, v1, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    invoke-interface {p2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_8d

    .line 80
    :cond_45
    invoke-static {v1}, Ldev/android/dynamicisland/island/source/CastSource;->isActive(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8d

    .line 81
    const-string v0, "managingPackageName"

    invoke-static {v1, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 83
    if-eqz v0, :cond_5f

    const-string v2, "com.samsung.android.app.smartcapture"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5f

    const/4 v0, 0x1

    goto :goto_60

    :cond_5f
    const/4 v0, 0x0

    :goto_60
    move v7, v0

    .line 84
    if-eqz v7, :cond_68

    invoke-static {v5, v4}, Ldev/android/dynamicisland/island/source/CastSource;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_70

    :cond_68
    const-string v0, "Sharing screen"

    const-string v2, "\u0414\u0435\u043c\u043e\u043d\u0441\u0442\u0440\u0430\u0446\u0438\u044f \u044d\u043a\u0440\u0430\u043d\u0430"

    invoke-static {v0, v2}, Ldev/android/dynamicisland/island/source/CastSource;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_70
    move-object v5, v0

    .line 85
    sget-object v3, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->RECORDING:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    const v4, -0xc4d0

    move-object v2, v1

    const-string v1, "cast:share"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Ldev/android/dynamicisland/island/source/CastSource;->item(Ljava/lang/String;Ljava/lang/Object;Ldev/android/dynamicisland/island/model/IslandItem$Kind;ILjava/lang/String;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v1

    .line 86
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 87
    if-eqz v7, :cond_8e

    iget-object v0, v1, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    if-eqz v0, :cond_8e

    .line 88
    iget-object v0, v1, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    invoke-interface {p2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_8e

    .line 80
    :cond_8d
    :goto_8d
    nop

    .line 91
    :cond_8e
    :goto_8e
    invoke-static {v6}, Ldev/android/dynamicisland/island/source/CastSource;->isActive(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ac

    .line 92
    sget-object v3, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->LIVE:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    const-string v0, "Casting screen"

    const-string v1, "\u0422\u0440\u0430\u043d\u0441\u043b\u044f\u0446\u0438\u044f \u044d\u043a\u0440\u0430\u043d\u0430"

    invoke-static {v0, v1}, Ldev/android/dynamicisland/island/source/CastSource;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v1, "cast:device"

    const v4, -0xf57b01

    move-object v0, p0

    move-object v2, v6

    invoke-direct/range {v0 .. v5}, Ldev/android/dynamicisland/island/source/CastSource;->item(Ljava/lang/String;Ljava/lang/Object;Ldev/android/dynamicisland/island/model/IslandItem$Kind;ILjava/lang/String;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 94
    :cond_ac
    return-void
.end method

.method private static isActive(Ljava/lang/Object;)Z
    .registers 2

    .line 136
    if-eqz p0, :cond_14

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "$Active"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x1

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    :goto_15
    return p0
.end method

.method private item(Ljava/lang/String;Ljava/lang/Object;Ldev/android/dynamicisland/island/model/IslandItem$Kind;ILjava/lang/String;)Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 13

    .line 97
    new-instance v0, Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-direct {v0, p1}, Ldev/android/dynamicisland/island/model/IslandItem;-><init>(Ljava/lang/String;)V

    .line 98
    iput-object p3, v0, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    .line 99
    iput p4, v0, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    .line 100
    sget-object p1, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->RECORDING:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    if-ne p3, p1, :cond_f

    const/4 p1, 0x1

    goto :goto_10

    :cond_f
    const/4 p1, 0x0

    :goto_10
    iput-boolean p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->pulsingDot:Z

    .line 101
    iput-object p5, v0, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    .line 102
    iput-object p5, v0, Ldev/android/dynamicisland/island/model/IslandItem;->appName:Ljava/lang/CharSequence;

    .line 103
    const-string p1, "managingPackageName"

    invoke-static {p2, p1}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    .line 104
    const-string p1, "content"

    invoke-static {p2, p1}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ldev/android/dynamicisland/island/source/CastSource;->readClock(Ljava/lang/Object;)Ldev/android/dynamicisland/island/source/CastSource$Clock;

    move-result-object p1

    .line 105
    if-nez p1, :cond_30

    .line 106
    invoke-static {p2}, Ldev/android/dynamicisland/island/source/CastSource;->aospClock(Ljava/lang/Object;)Ldev/android/dynamicisland/island/source/CastSource$Clock;

    move-result-object p1

    .line 108
    :cond_30
    if-eqz p1, :cond_3e

    .line 109
    sget-object p2, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->CHRONOMETER:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object p2, v0, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 110
    iget-wide p2, p1, Ldev/android/dynamicisland/island/source/CastSource$Clock;->base:J

    iput-wide p2, v0, Ldev/android/dynamicisland/island/model/IslandItem;->chronoBase:J

    .line 111
    iget-boolean p1, p1, Ldev/android/dynamicisland/island/source/CastSource$Clock;->countDown:Z

    iput-boolean p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->chronoCountDown:Z

    .line 113
    :cond_3e
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/CastSource;->castController:Ljava/lang/Object;

    if-nez p1, :cond_44

    const/4 p1, 0x0

    goto :goto_4c

    :cond_44
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/CastSource;->castController:Ljava/lang/Object;

    const-string p2, "chipView"

    invoke-static {p1, p2}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 114
    :goto_4c
    instance-of p2, p1, Landroid/view/View;

    if-eqz p2, :cond_6a

    .line 115
    iget-object p2, v0, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    new-instance v1, Ldev/android/dynamicisland/island/model/IslandItem$Action;

    const-string p3, "Stop"

    const-string p4, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    invoke-static {p3, p4}, Ldev/android/dynamicisland/island/source/CastSource;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Ldev/android/dynamicisland/island/source/CastSource$0;

    invoke-direct {v5, p1}, Ldev/android/dynamicisland/island/source/CastSource$0;-><init>(Ljava/lang/Object;)V

    const/4 v6, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v6}, Ldev/android/dynamicisland/island/model/IslandItem$Action;-><init>(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Landroid/app/PendingIntent;Ljava/lang/Runnable;Z)V

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 117
    :cond_6a
    const-wide p1, 0x7ffffffffffffffeL

    iput-wide p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    .line 118
    return-object v0
.end method

.method static synthetic lambda$item$0(Ljava/lang/Object;)V
    .registers 1

    .line 115
    check-cast p0, Landroid/view/View;

    invoke-static {p0}, Ldev/android/dynamicisland/island/source/CastSource;->clickStopChip(Landroid/view/View;)V

    return-void
.end method

.method private static readClock(Ljava/lang/Object;)Ldev/android/dynamicisland/island/source/CastSource$Clock;
    .registers 6

    .line 162
    const/4 v0, 0x0

    if-eqz p0, :cond_5b

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "$Timer"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_14

    goto :goto_5b

    .line 165
    :cond_14
    const-string v1, "value"

    invoke-static {p0, v1}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 166
    if-nez p0, :cond_1d

    .line 167
    return-object v0

    .line 169
    :cond_1d
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 170
    const-string v2, "$Running"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_32

    .line 171
    invoke-static {p0}, Ldev/android/dynamicisland/island/source/CastSource;->runningClock(Ljava/lang/Object;)Ldev/android/dynamicisland/island/source/CastSource$Clock;

    move-result-object p0

    return-object p0

    .line 173
    :cond_32
    const-string v2, "$Paused"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5a

    const-string v1, "atDuration"

    invoke-static {p0, v1}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Ljava/time/Duration;

    if-eqz v2, :cond_5a

    .line 174
    invoke-static {p0, v1}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/time/Duration;

    .line 175
    new-instance v0, Ldev/android/dynamicisland/island/source/CastSource$Clock;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p0}, Ljava/time/Duration;->toMillis()J

    move-result-wide v3

    sub-long/2addr v1, v3

    const/4 p0, 0x0

    invoke-direct {v0, v1, v2, p0}, Ldev/android/dynamicisland/island/source/CastSource$Clock;-><init>(JZ)V

    return-object v0

    .line 177
    :cond_5a
    return-object v0

    .line 163
    :cond_5b
    :goto_5b
    return-object v0
.end method

.method private static runningClock(Ljava/lang/Object;)Ldev/android/dynamicisland/island/source/CastSource$Clock;
    .registers 6

    .line 181
    const-string v0, "isCountdown"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Ldev/android/dynamicisland/xposed/Refl;->getBool(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v0

    .line 182
    const-string v1, "eventTime"

    invoke-static {p0, v1}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 183
    const/4 v1, 0x0

    if-nez p0, :cond_11

    .line 184
    return-object v1

    .line 186
    :cond_11
    const-string v2, "elapsedRealtime"

    invoke-static {p0, v2}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 187
    instance-of v3, v2, Ljava/lang/Long;

    if-eqz v3, :cond_31

    .line 188
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    sub-long/2addr v3, v1

    .line 189
    new-instance p0, Ldev/android/dynamicisland/island/source/CastSource$Clock;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, v3

    invoke-direct {p0, v1, v2, v0}, Ldev/android/dynamicisland/island/source/CastSource$Clock;-><init>(JZ)V

    return-object p0

    .line 191
    :cond_31
    const-string v2, "instant"

    invoke-static {p0, v2}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 192
    instance-of v2, p0, Ljava/time/Instant;

    if-eqz v2, :cond_46

    new-instance v1, Ldev/android/dynamicisland/island/source/CastSource$Clock;

    check-cast p0, Ljava/time/Instant;

    invoke-virtual {p0}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v2

    invoke-direct {v1, v2, v3, v0}, Ldev/android/dynamicisland/island/source/CastSource$Clock;-><init>(JZ)V

    :cond_46
    return-object v1
.end method

.method private static tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 132
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ru"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    move-object p0, p1

    :cond_11
    return-object p0
.end method


# virtual methods
.method public collect(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;)V"
        }
    .end annotation

    .line 53
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 55
    :try_start_5
    invoke-direct {p0, p1, v0}, Ldev/android/dynamicisland/island/source/CastSource;->collectInto(Ljava/util/List;Ljava/util/Set;)V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_25

    .line 57
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_12

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    .line 58
    :cond_12
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/CastSource;->recordingPackages:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 59
    iput-object v0, p0, Ldev/android/dynamicisland/island/source/CastSource;->recordingPackages:Ljava/util/Set;

    .line 60
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/CastSource;->onRecordersChanged:Ljava/lang/Runnable;

    .line 61
    if-nez p1, :cond_23

    if-eqz v0, :cond_23

    .line 62
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 64
    :cond_23
    nop

    .line 65
    return-void

    .line 57
    :catchall_25
    move-exception p1

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    .line 58
    :cond_30
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/CastSource;->recordingPackages:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 59
    iput-object v0, p0, Ldev/android/dynamicisland/island/source/CastSource;->recordingPackages:Ljava/util/Set;

    .line 60
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/CastSource;->onRecordersChanged:Ljava/lang/Runnable;

    .line 61
    if-nez v1, :cond_41

    if-eqz v0, :cond_41

    .line 62
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 64
    :cond_41
    throw p1
.end method

.method public hidesOriginal(Ljava/lang/String;)Z
    .registers 6

    .line 44
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/CastSource;->recordingPackages:Ljava/util/Set;

    .line 45
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_21

    if-nez p1, :cond_c

    goto :goto_21

    .line 48
    :cond_c
    const-string v1, "\\|"

    const/4 v3, 0x3

    invoke-virtual {p1, v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    .line 49
    array-length v1, p1

    const/4 v3, 0x1

    if-le v1, v3, :cond_20

    aget-object p1, p1, v3

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_20

    move v2, v3

    :cond_20
    return v2

    .line 46
    :cond_21
    :goto_21
    return v2
.end method

.method public onBundle(Ljava/lang/Object;)V
    .registers 2

    .line 39
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/CastSource;->bundle:Ljava/lang/Object;

    .line 40
    return-void
.end method
