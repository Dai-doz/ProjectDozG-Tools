.class public final Ldev/android/dynamicisland/island/source/CallSource;
.super Ljava/lang/Object;
.source "CallSource.java"


# static fields
.field private static final CALL_GREEN:I = -0xcf2ea8


# instance fields
.field private final appIcons:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/drawable/Drawable$ConstantState;",
            ">;"
        }
    .end annotation
.end field

.field private final avatars:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final ctx:Landroid/content/Context;

.field private final items:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;"
        }
    .end annotation
.end field

.field private final labels:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final main:Landroid/os/Handler;

.field private final onChange:Ljava/lang/Runnable;

.field private final starts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .registers 5

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/CallSource;->items:Ljava/util/Map;

    .line 36
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/CallSource;->starts:Ljava/util/Map;

    .line 38
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/CallSource;->labels:Ljava/util/Map;

    .line 39
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/CallSource;->appIcons:Ljava/util/Map;

    .line 40
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/CallSource;->avatars:Ljava/util/Map;

    .line 43
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/CallSource;->ctx:Landroid/content/Context;

    .line 44
    iput-object p2, p0, Ldev/android/dynamicisland/island/source/CallSource;->main:Landroid/os/Handler;

    .line 45
    iput-object p3, p0, Ldev/android/dynamicisland/island/source/CallSource;->onChange:Ljava/lang/Runnable;

    .line 46
    return-void
.end method

.method private appIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 5

    .line 250
    :try_start_0
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/CallSource;->appIcons:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable$ConstantState;

    .line 251
    if-eqz v0, :cond_13

    .line 252
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1

    .line 254
    :cond_13
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/CallSource;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 255
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v1

    if-eqz v1, :cond_2c

    .line 256
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/CallSource;->appIcons:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v2

    invoke-interface {v1, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2c
    .catchall {:try_start_0 .. :try_end_2c} :catchall_2d

    .line 258
    :cond_2c
    return-object v0

    .line 259
    :catchall_2d
    move-exception p1

    .line 260
    const/4 p1, 0x0

    return-object p1
.end method

.method private static keysOf(Ljava/util/Map;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 82
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 83
    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 84
    iget-object v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    const-string v2, "callx:"

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 85
    goto :goto_d

    .line 86
    :cond_29
    return-object v0
.end method

.method private label(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 265
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/CallSource;->labels:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 266
    if-eqz v0, :cond_b

    .line 267
    return-object v0

    .line 269
    :cond_b
    nop

    .line 271
    :try_start_c
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/CallSource;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 272
    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_20

    .line 275
    goto :goto_22

    .line 273
    :catchall_20
    move-exception v0

    move-object v0, p1

    .line 276
    :goto_22
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/CallSource;->labels:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 277
    return-object v0
.end method

.method private load(Landroid/graphics/drawable/Icon;)Landroid/graphics/drawable/Drawable;
    .registers 4

    .line 240
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/CallSource;->ctx:Landroid/content/Context;

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Icon;->loadDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 241
    if-nez p1, :cond_a

    goto :goto_e

    :cond_a
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_f

    :goto_e
    return-object v0

    .line 242
    :catchall_f
    move-exception p1

    .line 243
    const-string v1, "CallSource.icon"

    invoke-static {v1, p1}, Ldev/android/dynamicisland/xposed/XLog;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 244
    return-object v0
.end method


# virtual methods
.method build(Landroid/service/notification/StatusBarNotification;)Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 20

    .line 109
    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v1

    .line 110
    invoke-virtual/range {p1 .. p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 111
    const/4 v3, 0x0

    if-eqz v1, :cond_28e

    iget-object v4, v1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    if-eqz v4, :cond_28e

    if-eqz v2, :cond_28e

    sget-object v4, Ldev/android/dynamicisland/island/detect/CallDetector;->NATIVE_PACKAGES:Ljava/util/Set;

    invoke-interface {v4, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_28e

    .line 112
    const-string v4, "android"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_28b

    const-string v4, "com.android.systemui"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_28b

    iget-object v4, v0, Ldev/android/dynamicisland/island/source/CallSource;->ctx:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3b

    move-object/from16 v17, v3

    goto/16 :goto_290

    .line 115
    :cond_3b
    iget v4, v1, Landroid/app/Notification;->flags:I

    and-int/lit8 v4, v4, 0x42

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-nez v4, :cond_4c

    .line 116
    invoke-virtual/range {p1 .. p1}, Landroid/service/notification/StatusBarNotification;->isClearable()Z

    move-result v4

    if-nez v4, :cond_4a

    goto :goto_4c

    :cond_4a
    move v4, v6

    goto :goto_4d

    :cond_4c
    :goto_4c
    move v4, v5

    .line 117
    :goto_4d
    if-nez v4, :cond_50

    .line 118
    return-object v3

    .line 121
    :cond_50
    iget-object v4, v1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v7, "android.mediaSession"

    invoke-virtual {v4, v7}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5b

    .line 122
    return-object v3

    .line 124
    :cond_5b
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 125
    iget-object v4, v1, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;

    if-eqz v4, :cond_80

    .line 126
    iget-object v4, v1, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;

    array-length v7, v4

    move v8, v6

    :goto_68
    if-ge v8, v7, :cond_80

    aget-object v9, v4, v8

    .line 127
    iget-object v10, v9, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    if-eqz v10, :cond_7d

    .line 128
    iget-object v9, v9, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    invoke-interface {v9}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v12, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 126
    :cond_7d
    add-int/lit8 v8, v8, 0x1

    goto :goto_68

    .line 132
    :cond_80
    nop

    .line 133
    iget-object v4, v1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v7, "android.showChronometer"

    invoke-virtual {v4, v7, v6}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    const-wide/16 v7, 0x0

    if-eqz v4, :cond_a1

    iget-object v4, v1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 134
    const-string v9, "android.chronometerCountDown"

    invoke-virtual {v4, v9, v6}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_a1

    iget-wide v9, v1, Landroid/app/Notification;->when:J

    cmp-long v4, v9, v7

    if-lez v4, :cond_a1

    .line 135
    iget-wide v9, v1, Landroid/app/Notification;->when:J

    move-wide v13, v9

    goto :goto_a2

    .line 137
    :cond_a1
    move-wide v13, v7

    :goto_a2
    sget-object v4, Ldev/android/dynamicisland/island/detect/CallDetector;->DISCORD_PACKAGES:Ljava/util/Set;

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v4, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    .line 138
    if-eqz v10, :cond_be

    const-string v4, "mediaConnections"

    invoke-virtual {v1}, Landroid/app/Notification;->getChannelId()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_be

    move v9, v5

    goto :goto_bf

    :cond_be
    move v9, v6

    .line 139
    :goto_bf
    const-string v4, "call"

    iget-object v11, v1, Landroid/app/Notification;->category:Ljava/lang/String;

    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 140
    invoke-static {v1}, Ldev/android/dynamicisland/island/detect/NotificationText;->parts(Landroid/app/Notification;)Ljava/util/List;

    move-result-object v11

    .line 139
    move-wide v15, v7

    const/4 v7, 0x1

    move-object/from16 v17, v3

    move v8, v4

    move-wide v3, v15

    invoke-static/range {v7 .. v14}, Ldev/android/dynamicisland/island/detect/CallDetector;->classify(ZZZZLjava/util/List;Ljava/util/List;J)Ldev/android/dynamicisland/island/detect/CallDetector$Verdict;

    move-result-object v7

    .line 141
    if-nez v7, :cond_d8

    .line 142
    return-object v17

    .line 145
    :cond_d8
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 146
    iget-object v10, v0, Ldev/android/dynamicisland/island/source/CallSource;->starts:Ljava/util/Map;

    invoke-virtual/range {p1 .. p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Long;

    .line 148
    iget-wide v11, v7, Ldev/android/dynamicisland/island/detect/CallDetector$Verdict;->explicitStartMillis:J

    cmp-long v11, v11, v3

    if-lez v11, :cond_f1

    .line 149
    iget-wide v10, v7, Ldev/android/dynamicisland/island/detect/CallDetector$Verdict;->explicitStartMillis:J

    goto :goto_111

    .line 150
    :cond_f1
    if-eqz v10, :cond_f8

    .line 151
    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    goto :goto_111

    .line 152
    :cond_f8
    iget-wide v10, v7, Ldev/android/dynamicisland/island/detect/CallDetector$Verdict;->elapsedMillis:J

    cmp-long v10, v10, v3

    if-ltz v10, :cond_103

    .line 153
    iget-wide v10, v7, Ldev/android/dynamicisland/island/detect/CallDetector$Verdict;->elapsedMillis:J

    sub-long v10, v8, v10

    goto :goto_111

    .line 155
    :cond_103
    invoke-virtual/range {p1 .. p1}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v10

    cmp-long v7, v10, v3

    if-lez v7, :cond_110

    invoke-virtual/range {p1 .. p1}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v10

    goto :goto_111

    :cond_110
    move-wide v10, v8

    .line 157
    :goto_111
    invoke-static {v10, v11, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    invoke-static {v3, v4, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    .line 158
    iget-object v7, v0, Ldev/android/dynamicisland/island/source/CallSource;->starts:Ljava/util/Map;

    invoke-virtual/range {p1 .. p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v7, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    iget-object v7, v1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 161
    const-string v8, "android.title"

    invoke-virtual {v7, v8}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v8

    .line 162
    const-string v9, "android.text"

    invoke-virtual {v7, v9}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v7

    .line 163
    invoke-direct {v0, v2}, Ldev/android/dynamicisland/island/source/CallSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 165
    new-instance v10, Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-virtual/range {p1 .. p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "callx:"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Ldev/android/dynamicisland/island/model/IslandItem;-><init>(Ljava/lang/String;)V

    .line 166
    sget-object v11, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->CALL:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    iput-object v11, v10, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    .line 167
    iput-object v2, v10, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    .line 168
    iput-object v9, v10, Ldev/android/dynamicisland/island/model/IslandItem;->appName:Ljava/lang/CharSequence;

    .line 169
    if-eqz v8, :cond_15f

    goto :goto_160

    :cond_15f
    move-object v8, v9

    :goto_160
    iput-object v8, v10, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    .line 170
    if-eqz v7, :cond_165

    goto :goto_166

    :cond_165
    move-object v7, v9

    :goto_166
    iput-object v7, v10, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    .line 171
    const v7, -0xcf2ea8

    iput v7, v10, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    .line 172
    iget-object v7, v1, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    iput-object v7, v10, Ldev/android/dynamicisland/island/model/IslandItem;->contentIntent:Landroid/app/PendingIntent;

    .line 173
    const-wide v7, 0x7fffffffffffffffL

    iput-wide v7, v10, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    .line 174
    sget-object v7, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->CHRONOMETER:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object v7, v10, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 175
    iput-wide v3, v10, Ldev/android/dynamicisland/island/model/IslandItem;->chronoBase:J

    .line 176
    iput-boolean v6, v10, Ldev/android/dynamicisland/island/model/IslandItem;->chronoCountDown:Z

    .line 177
    invoke-direct {v0, v2}, Ldev/android/dynamicisland/island/source/CallSource;->appIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 178
    invoke-virtual {v1}, Landroid/app/Notification;->getLargeIcon()Landroid/graphics/drawable/Icon;

    move-result-object v3

    .line 181
    iget-object v4, v0, Ldev/android/dynamicisland/island/source/CallSource;->avatars:Ljava/util/Map;

    invoke-virtual/range {p1 .. p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/Object;

    .line 182
    if-eqz v4, :cond_1a8

    aget-object v7, v4, v6

    if-ne v7, v3, :cond_1a8

    .line 183
    aget-object v3, v4, v5

    check-cast v3, Landroid/graphics/drawable/Drawable;

    .line 184
    const/4 v7, 0x2

    aget-object v4, v4, v7

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    goto :goto_1da

    .line 186
    :cond_1a8
    if-eqz v3, :cond_1af

    invoke-direct {v0, v3}, Ldev/android/dynamicisland/island/source/CallSource;->load(Landroid/graphics/drawable/Icon;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    goto :goto_1b1

    :cond_1af
    move-object/from16 v4, v17

    .line 187
    :goto_1b1
    if-eqz v4, :cond_1ba

    iget-object v7, v0, Ldev/android/dynamicisland/island/source/CallSource;->ctx:Landroid/content/Context;

    invoke-static {v7, v4, v2}, Ldev/android/dynamicisland/island/detect/IconContrast;->readable(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    goto :goto_1bc

    :cond_1ba
    move-object/from16 v4, v17

    .line 188
    :goto_1bc
    if-eqz v4, :cond_1c2

    if-eq v4, v2, :cond_1c2

    move v7, v5

    goto :goto_1c3

    :cond_1c2
    move v7, v6

    .line 189
    :goto_1c3
    if-nez v7, :cond_1c7

    .line 190
    move-object/from16 v4, v17

    .line 192
    :cond_1c7
    iget-object v8, v0, Ldev/android/dynamicisland/island/source/CallSource;->avatars:Ljava/util/Map;

    invoke-virtual/range {p1 .. p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v9

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    filled-new-array {v3, v4, v11}, [Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v8, v9, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v3, v4

    move v4, v7

    .line 194
    :goto_1da
    iput-object v2, v10, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    .line 195
    iput-boolean v5, v10, Ldev/android/dynamicisland/island/model/IslandItem;->iconIsImage:Z

    .line 196
    if-eqz v3, :cond_1e1

    move-object v2, v3

    :cond_1e1
    iput-object v2, v10, Ldev/android/dynamicisland/island/model/IslandItem;->cardImage:Landroid/graphics/drawable/Drawable;

    .line 197
    iput-boolean v5, v10, Ldev/android/dynamicisland/island/model/IslandItem;->cardImageIsImage:Z

    .line 198
    iput-boolean v4, v10, Ldev/android/dynamicisland/island/model/IslandItem;->cardImageRound:Z

    .line 200
    nop

    .line 201
    nop

    .line 202
    nop

    .line 203
    iget-object v2, v1, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;

    if-eqz v2, :cond_230

    .line 204
    iget-object v1, v1, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;

    array-length v2, v1

    move-object/from16 v3, v17

    move-object v4, v3

    move-object v5, v4

    :goto_1f5
    if-ge v6, v2, :cond_234

    aget-object v7, v1, v6

    .line 205
    iget-object v8, v7, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    if-eqz v8, :cond_22d

    iget-object v8, v7, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    if-eqz v8, :cond_22d

    iget-object v8, v7, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    invoke-static {v8}, Ldev/android/dynamicisland/island/detect/CallDetector;->isAnswerAction(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_20a

    .line 206
    goto :goto_22d

    .line 208
    :cond_20a
    iget-object v8, v7, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    invoke-static {v8}, Ldev/android/dynamicisland/island/detect/CallDetector;->isEndAction(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_216

    .line 209
    if-nez v5, :cond_22d

    .line 210
    move-object v5, v7

    goto :goto_22d

    .line 212
    :cond_216
    iget-object v8, v7, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    invoke-static {v8}, Ldev/android/dynamicisland/island/source/OaSource;->isSpeakerTitle(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_222

    .line 213
    if-nez v3, :cond_22d

    .line 214
    move-object v3, v7

    goto :goto_22d

    .line 216
    :cond_222
    if-nez v4, :cond_22d

    iget-object v8, v7, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    invoke-static {v8}, Ldev/android/dynamicisland/island/source/OaSource;->isMuteTitle(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_22d

    .line 217
    move-object v4, v7

    .line 204
    :cond_22d
    :goto_22d
    add-int/lit8 v6, v6, 0x1

    goto :goto_1f5

    .line 203
    :cond_230
    move-object/from16 v3, v17

    move-object v4, v3

    move-object v5, v4

    .line 221
    :cond_234
    if-eqz v3, :cond_24c

    .line 222
    new-instance v11, Ldev/android/dynamicisland/island/model/IslandItem$Action;

    iget-object v12, v3, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    iget-object v14, v3, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/4 v13, 0x0

    invoke-direct/range {v11 .. v16}, Ldev/android/dynamicisland/island/model/IslandItem$Action;-><init>(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Landroid/app/PendingIntent;Ljava/lang/Runnable;Z)V

    .line 223
    const/16 v1, 0xa

    iput v1, v11, Ldev/android/dynamicisland/island/model/IslandItem$Action;->glyph:I

    .line 224
    iget-object v1, v10, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    invoke-interface {v1, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 226
    :cond_24c
    if-eqz v4, :cond_271

    .line 227
    invoke-virtual {v4}, Landroid/app/Notification$Action;->getIcon()Landroid/graphics/drawable/Icon;

    move-result-object v1

    if-eqz v1, :cond_25e

    invoke-virtual {v4}, Landroid/app/Notification$Action;->getIcon()Landroid/graphics/drawable/Icon;

    move-result-object v1

    invoke-direct {v0, v1}, Ldev/android/dynamicisland/island/source/CallSource;->load(Landroid/graphics/drawable/Icon;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    move-object v13, v3

    goto :goto_260

    :cond_25e
    move-object/from16 v13, v17

    .line 228
    :goto_260
    iget-object v0, v10, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    new-instance v11, Ldev/android/dynamicisland/island/model/IslandItem$Action;

    iget-object v12, v4, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    iget-object v14, v4, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-direct/range {v11 .. v16}, Ldev/android/dynamicisland/island/model/IslandItem$Action;-><init>(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Landroid/app/PendingIntent;Ljava/lang/Runnable;Z)V

    invoke-interface {v0, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 230
    :cond_271
    if-eqz v5, :cond_28a

    .line 231
    new-instance v12, Ldev/android/dynamicisland/island/model/IslandItem$Action;

    iget-object v13, v5, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    iget-object v15, v5, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    const/16 v16, 0x0

    const/16 v17, 0x1

    const/4 v14, 0x0

    invoke-direct/range {v12 .. v17}, Ldev/android/dynamicisland/island/model/IslandItem$Action;-><init>(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Landroid/app/PendingIntent;Ljava/lang/Runnable;Z)V

    .line 232
    const/16 v0, 0x9

    iput v0, v12, Ldev/android/dynamicisland/island/model/IslandItem$Action;->glyph:I

    .line 233
    iget-object v0, v10, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    invoke-interface {v0, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 235
    :cond_28a
    return-object v10

    .line 112
    :cond_28b
    move-object/from16 v17, v3

    goto :goto_290

    .line 111
    :cond_28e
    move-object/from16 v17, v3

    .line 113
    :goto_290
    return-object v17
.end method

.method public collect(Ljava/util/List;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 91
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/CallSource;->items:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4f

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->thirdPartyCalls()Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_4f

    .line 94
    :cond_f
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 95
    iget-object v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    sget-object v2, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->CALL:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    if-ne v1, v2, :cond_26

    .line 96
    return-void

    .line 98
    :cond_26
    goto :goto_13

    .line 99
    :cond_27
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/CallSource;->items:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_31
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 100
    iget-object v2, v1, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    if-eqz v2, :cond_4a

    iget-object v2, v1, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4a

    .line 101
    goto :goto_31

    .line 103
    :cond_4a
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 104
    goto :goto_31

    .line 105
    :cond_4e
    return-void

    .line 92
    :cond_4f
    :goto_4f
    return-void
.end method

.method snapshot()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;"
        }
    .end annotation

    .line 282
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/CallSource;->items:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public update(Ljava/util/List;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/service/notification/StatusBarNotification;",
            ">;)V"
        }
    .end annotation

    .line 50
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 51
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/service/notification/StatusBarNotification;

    .line 52
    invoke-virtual {p0, v1}, Ldev/android/dynamicisland/island/source/CallSource;->build(Landroid/service/notification/StatusBarNotification;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v1

    .line 53
    if-eqz v1, :cond_20

    .line 54
    iget-object v2, v1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    :cond_20
    goto :goto_9

    .line 57
    :cond_21
    invoke-static {v0}, Ldev/android/dynamicisland/island/source/CallSource;->keysOf(Ljava/util/Map;)Ljava/util/List;

    move-result-object p1

    .line 58
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/CallSource;->starts:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 59
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/CallSource;->avatars:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 60
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result p1

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/CallSource;->items:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    const/4 v2, 0x1

    if-eq p1, v1, :cond_46

    move p1, v2

    goto :goto_47

    :cond_46
    const/4 p1, 0x0

    .line 61
    :goto_47
    if-nez p1, :cond_a1

    .line 62
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_51
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 63
    iget-object v4, p0, Ldev/android/dynamicisland/island/source/CallSource;->items:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 64
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 65
    if-eqz v4, :cond_9f

    iget-wide v5, v4, Ldev/android/dynamicisland/island/model/IslandItem;->chronoBase:J

    iget-wide v7, v3, Ldev/android/dynamicisland/island/model/IslandItem;->chronoBase:J

    cmp-long v5, v5, v7

    if-nez v5, :cond_9f

    iget-object v5, v4, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v3, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9f

    iget-object v4, v4, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    .line 66
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    iget-object v3, v3, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9e

    goto :goto_9f

    .line 70
    :cond_9e
    goto :goto_51

    .line 67
    :cond_9f
    :goto_9f
    nop

    .line 68
    goto :goto_a2

    .line 72
    :cond_a1
    move v2, p1

    :goto_a2
    if-nez v2, :cond_a5

    .line 73
    return-void

    .line 75
    :cond_a5
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/CallSource;->items:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 76
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/CallSource;->items:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 77
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/CallSource;->main:Landroid/os/Handler;

    iget-object v0, p0, Ldev/android/dynamicisland/island/source/CallSource;->onChange:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 78
    return-void
.end method
