.class public final Ldev/android/dynamicisland/island/source/RecorderNotificationSource;
.super Ljava/lang/Object;
.source "RecorderNotificationSource.java"


# static fields
.field private static final MAX_ACTIONS:I = 0x3

.field private static final RED:I = -0xc4d0

.field private static final SMART_CAPTURE:Ljava/lang/String; = "com.samsung.android.app.smartcapture"


# instance fields
.field private final apps:Ldev/android/dynamicisland/island/source/AppLook;

.field private volatile item:Ldev/android/dynamicisland/island/model/IslandItem;

.field private loggedKey:Ljava/lang/String;

.field private final onChange:Ljava/lang/Runnable;

.field private onShownChanged:Ljava/lang/Runnable;

.field private volatile shownOriginals:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    .registers 4

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/RecorderNotificationSource;->shownOriginals:Ljava/util/Set;

    .line 30
    new-instance v0, Ldev/android/dynamicisland/island/source/RecorderNotificationSource$0;

    invoke-direct {v0}, Ldev/android/dynamicisland/island/source/RecorderNotificationSource$0;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/RecorderNotificationSource;->onShownChanged:Ljava/lang/Runnable;

    .line 34
    new-instance v0, Ldev/android/dynamicisland/island/source/AppLook;

    invoke-direct {v0, p1}, Ldev/android/dynamicisland/island/source/AppLook;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/RecorderNotificationSource;->apps:Ldev/android/dynamicisland/island/source/AppLook;

    .line 35
    iput-object p2, p0, Ldev/android/dynamicisland/island/source/RecorderNotificationSource;->onChange:Ljava/lang/Runnable;

    .line 36
    return-void
.end method

.method private build(Landroid/service/notification/StatusBarNotification;)Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 15

    .line 102
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v0

    .line 103
    iget-object v1, v0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    if-nez v1, :cond_e

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    goto :goto_10

    :cond_e
    iget-object v1, v0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 104
    :goto_10
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 105
    new-instance v3, Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "rec:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ldev/android/dynamicisland/island/model/IslandItem;-><init>(Ljava/lang/String;)V

    .line 106
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Ldev/android/dynamicisland/island/model/IslandItem;->sourceKey:Ljava/lang/String;

    .line 107
    sget-object v4, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->RECORDING:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    iput-object v4, v3, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    .line 108
    const v4, -0xc4d0

    iput v4, v3, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    .line 109
    const/4 v4, 0x1

    iput-boolean v4, v3, Ldev/android/dynamicisland/island/model/IslandItem;->pulsingDot:Z

    .line 110
    iput-object v2, v3, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    .line 111
    const-string v5, "android.title"

    invoke-virtual {v1, v5}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v5

    .line 112
    if-eqz v5, :cond_4d

    goto :goto_4f

    :cond_4d
    const-string v5, "Screen recording"

    :goto_4f
    iput-object v5, v3, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    .line 113
    iget-object v5, v3, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    iput-object v5, v3, Ldev/android/dynamicisland/island/model/IslandItem;->appName:Ljava/lang/CharSequence;

    .line 114
    const-string v5, "android.text"

    invoke-virtual {v1, v5}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v5

    iput-object v5, v3, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    .line 115
    iget-object v5, v0, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    iput-object v5, v3, Ldev/android/dynamicisland/island/model/IslandItem;->contentIntent:Landroid/app/PendingIntent;

    .line 116
    const-wide v5, 0x7ffffffffffffffeL

    iput-wide v5, v3, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    .line 117
    sget-object v5, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->CHRONOMETER:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object v5, v3, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 118
    const-string v5, "android.showChronometer"

    const/4 v6, 0x0

    invoke-virtual {v1, v5, v6}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_80

    iget-wide v7, v0, Landroid/app/Notification;->when:J

    const-wide/16 v9, 0x0

    cmp-long v1, v7, v9

    if-lez v1, :cond_80

    iget-wide v7, v0, Landroid/app/Notification;->when:J

    goto :goto_84

    :cond_80
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v7

    :goto_84
    iput-wide v7, v3, Ldev/android/dynamicisland/island/model/IslandItem;->chronoBase:J

    .line 119
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/RecorderNotificationSource;->apps:Ldev/android/dynamicisland/island/source/AppLook;

    invoke-virtual {p1, v2}, Ldev/android/dynamicisland/island/source/AppLook;->icon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 120
    iput-object p1, v3, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    .line 121
    iput-boolean v4, v3, Ldev/android/dynamicisland/island/model/IslandItem;->iconIsImage:Z

    .line 122
    iput-object p1, v3, Ldev/android/dynamicisland/island/model/IslandItem;->cardImage:Landroid/graphics/drawable/Drawable;

    .line 123
    iput-boolean v4, v3, Ldev/android/dynamicisland/island/model/IslandItem;->cardImageIsImage:Z

    .line 124
    iput v4, v3, Ldev/android/dynamicisland/island/model/IslandItem;->actionType:I

    .line 125
    iget-object p1, v0, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;

    if-eqz p1, :cond_cb

    .line 126
    iget-object p1, v0, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;

    array-length v1, p1

    :goto_9d
    if-ge v6, v1, :cond_cb

    aget-object v2, p1, v6

    .line 127
    iget-object v4, v2, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    if-eqz v4, :cond_c8

    iget-object v4, v2, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    if-eqz v4, :cond_c8

    iget-object v4, v3, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x3

    if-ge v4, v5, :cond_c8

    .line 128
    iget-object v4, v3, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    new-instance v7, Ldev/android/dynamicisland/island/model/IslandItem$Action;

    iget-object v8, v2, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    iget-object v10, v2, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    iget-object v2, v2, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    invoke-static {v2}, Ldev/android/dynamicisland/island/source/OaSource;->isDestructive(Ljava/lang/CharSequence;)Z

    move-result v12

    const/4 v9, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v7 .. v12}, Ldev/android/dynamicisland/island/model/IslandItem$Action;-><init>(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Landroid/app/PendingIntent;Ljava/lang/Runnable;Z)V

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 126
    :cond_c8
    add-int/lit8 v6, v6, 0x1

    goto :goto_9d

    .line 132
    :cond_cb
    iget-object p1, v3, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_108

    iget-object p1, v0, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    if-eqz p1, :cond_108

    .line 134
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p1

    const-string v1, "ko"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 135
    iget-object v1, v3, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    new-instance v4, Ldev/android/dynamicisland/island/model/IslandItem$Action;

    if-eqz p1, :cond_ee

    const-string v2, "\uc911\uc9c0"

    goto :goto_f0

    :cond_ee
    const-string v2, "Stop"

    :goto_f0
    move-object v5, v2

    iget-object v7, v0, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v6, 0x0

    invoke-direct/range {v4 .. v9}, Ldev/android/dynamicisland/island/model/IslandItem$Action;-><init>(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Landroid/app/PendingIntent;Ljava/lang/Runnable;Z)V

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 136
    if-eqz p1, :cond_101

    const-string p1, "\ub179\ud654 \uc911"

    goto :goto_103

    :cond_101
    const-string p1, "Recording"

    :goto_103
    iput-object p1, v3, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    .line 137
    const/4 p1, 0x0

    iput-object p1, v3, Ldev/android/dynamicisland/island/model/IslandItem;->contentIntent:Landroid/app/PendingIntent;

    .line 139
    :cond_108
    return-object v3
.end method

.method static isRecorder(Landroid/service/notification/StatusBarNotification;)Z
    .registers 4

    .line 40
    if-nez p0, :cond_4

    const/4 v0, 0x0

    goto :goto_8

    :cond_4
    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v0

    .line 41
    :goto_8
    const/4 v1, 0x0

    if-eqz v0, :cond_4b

    iget v2, v0, Landroid/app/Notification;->flags:I

    and-int/lit8 v2, v2, 0x42

    if-nez v2, :cond_12

    goto :goto_4b

    .line 44
    :cond_12
    invoke-virtual {v0}, Landroid/app/Notification;->getChannelId()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1b

    const-string v0, ""

    goto :goto_25

    :cond_1b
    invoke-virtual {v0}, Landroid/app/Notification;->getChannelId()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 45
    :goto_25
    const-string v2, "screen"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_35

    const-string v2, "record"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_49

    :cond_35
    const-string v2, "screenrecord"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_49

    .line 46
    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "com.samsung.android.app.smartcapture"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4a

    :cond_49
    const/4 v1, 0x1

    .line 45
    :cond_4a
    return v1

    .line 42
    :cond_4b
    :goto_4b
    return v1
.end method

.method static synthetic lambda$new$0()V
    .registers 0

    .line 30
    return-void
.end method

.method private publish(Ljava/util/Set;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 95
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/RecorderNotificationSource;->shownOriginals:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    .line 96
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/RecorderNotificationSource;->shownOriginals:Ljava/util/Set;

    .line 97
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/RecorderNotificationSource;->onShownChanged:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 99
    :cond_14
    return-void
.end method


# virtual methods
.method public collect(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;)V"
        }
    .end annotation

    .line 70
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/RecorderNotificationSource;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 71
    nop

    .line 72
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_27

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 73
    iget-object v3, v2, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    sget-object v4, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->RECORDING:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    if-ne v3, v4, :cond_26

    iget-object v2, v2, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    const-string v3, "rec:"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_26

    .line 74
    nop

    .line 75
    const/4 v1, 0x1

    goto :goto_28

    .line 77
    :cond_26
    goto :goto_7

    .line 72
    :cond_27
    const/4 v1, 0x0

    .line 78
    :goto_28
    if-eqz v0, :cond_3a

    if-eqz v1, :cond_2d

    goto :goto_3a

    .line 82
    :cond_2d
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 83
    iget-object p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->sourceKey:Ljava/lang/String;

    invoke-static {p1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/source/RecorderNotificationSource;->publish(Ljava/util/Set;)V

    .line 84
    return-void

    .line 79
    :cond_3a
    :goto_3a
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/source/RecorderNotificationSource;->publish(Ljava/util/Set;)V

    .line 80
    return-void
.end method

.method public isShownOnIsland(Ljava/lang/String;)Z
    .registers 3

    .line 87
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/RecorderNotificationSource;->shownOriginals:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public setOnShownChanged(Ljava/lang/Runnable;)V
    .registers 2

    .line 91
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/RecorderNotificationSource;->onShownChanged:Ljava/lang/Runnable;

    .line 92
    return-void
.end method

.method public update(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/service/notification/StatusBarNotification;",
            ">;)V"
        }
    .end annotation

    .line 50
    nop

    .line 51
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/service/notification/StatusBarNotification;

    .line 52
    invoke-static {v0}, Ldev/android/dynamicisland/island/source/RecorderNotificationSource;->isRecorder(Landroid/service/notification/StatusBarNotification;)Z

    move-result v1

    if-eqz v1, :cond_5a

    .line 53
    invoke-direct {p0, v0}, Ldev/android/dynamicisland/island/source/RecorderNotificationSource;->build(Landroid/service/notification/StatusBarNotification;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object p1

    .line 54
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Ldev/android/dynamicisland/island/source/RecorderNotificationSource;->loggedKey:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5c

    .line 55
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ldev/android/dynamicisland/island/source/RecorderNotificationSource;->loggedKey:Ljava/lang/String;

    .line 56
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Notification;->getChannelId()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "screen recorder notification "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " channel="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/android/dynamicisland/xposed/XLog;->event(Ljava/lang/String;)V

    goto :goto_5c

    .line 60
    :cond_5a
    goto :goto_5

    .line 51
    :cond_5b
    const/4 p1, 0x0

    .line 61
    :cond_5c
    :goto_5c
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/RecorderNotificationSource;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 62
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/RecorderNotificationSource;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 63
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_66

    move v3, v1

    goto :goto_67

    :cond_66
    move v3, v2

    :goto_67
    if-nez p1, :cond_6a

    goto :goto_6b

    :cond_6a
    move v1, v2

    :goto_6b
    if-ne v3, v1, :cond_79

    if-eqz v0, :cond_7e

    iget-object v0, v0, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    iget-object p1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7e

    .line 64
    :cond_79
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/RecorderNotificationSource;->onChange:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 66
    :cond_7e
    return-void
.end method
