.class public final Ldev/android/dynamicisland/island/source/PeekSource;
.super Ljava/lang/Object;
.source "PeekSource.java"


# static fields
.field private static final MAX_ACTIONS:I = 0x2

.field private static final OTP_COPIED_MS:J = 0xdacL

.field private static final OTP_MS:J = 0x2ee0L


# instance fields
.field private final ctx:Landroid/content/Context;

.field private current:Ldev/android/dynamicisland/island/model/IslandItem;

.field private final main:Landroid/os/Handler;

.field private final onChange:Ljava/lang/Runnable;

.field private final tick:Ljava/lang/Runnable;


# direct methods
.method public static synthetic $r8$lambda$nvauNXIYDYpN0qSSLPOoCGzpXfA(Ldev/android/dynamicisland/island/source/PeekSource;Ljava/lang/String;Landroid/service/notification/StatusBarNotification;Ldev/android/dynamicisland/island/detect/OtpDetector$Match;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/android/dynamicisland/island/source/PeekSource;->lambda$otpItem$0(Ljava/lang/String;Landroid/service/notification/StatusBarNotification;Ldev/android/dynamicisland/island/detect/OtpDetector$Match;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetonChange(Ldev/android/dynamicisland/island/source/PeekSource;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/island/source/PeekSource;->onChange:Ljava/lang/Runnable;

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .registers 5

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Ldev/android/dynamicisland/island/source/PeekSource$1;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/island/source/PeekSource$1;-><init>(Ldev/android/dynamicisland/island/source/PeekSource;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/PeekSource;->tick:Ljava/lang/Runnable;

    .line 52
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/PeekSource;->ctx:Landroid/content/Context;

    .line 53
    iput-object p2, p0, Ldev/android/dynamicisland/island/source/PeekSource;->main:Landroid/os/Handler;

    .line 54
    iput-object p3, p0, Ldev/android/dynamicisland/island/source/PeekSource;->onChange:Ljava/lang/Runnable;

    .line 55
    return-void
.end method

.method private addWearableReply(Landroid/app/Notification;Ldev/android/dynamicisland/island/model/IslandItem;)V
    .registers 11

    .line 227
    iget-object v0, p2, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/model/IslandItem$Action;

    .line 228
    iget-object v1, v1, Ldev/android/dynamicisland/island/model/IslandItem$Action;->remoteInputs:[Landroid/app/RemoteInput;

    if-eqz v1, :cond_17

    .line 229
    return-void

    .line 231
    :cond_17
    goto :goto_6

    .line 233
    :cond_18
    :try_start_18
    new-instance v0, Landroid/app/Notification$WearableExtender;

    invoke-direct {v0, p1}, Landroid/app/Notification$WearableExtender;-><init>(Landroid/app/Notification;)V

    invoke-virtual {v0}, Landroid/app/Notification$WearableExtender;->getActions()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_25
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_62

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Notification$Action;

    .line 234
    invoke-virtual {v0}, Landroid/app/Notification$Action;->getRemoteInputs()[Landroid/app/RemoteInput;

    move-result-object v1

    if-eqz v1, :cond_61

    invoke-virtual {v0}, Landroid/app/Notification$Action;->getRemoteInputs()[Landroid/app/RemoteInput;

    move-result-object v1

    array-length v1, v1

    if-lez v1, :cond_61

    iget-object v1, v0, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    if-eqz v1, :cond_61

    .line 235
    new-instance v2, Ldev/android/dynamicisland/island/model/IslandItem$Action;

    const-string p1, "\ub2f5\uc7a5"

    const-string v1, "Reply"

    invoke-direct {p0, p1, v1}, Ldev/android/dynamicisland/island/source/PeekSource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v5, v0, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v2 .. v7}, Ldev/android/dynamicisland/island/model/IslandItem$Action;-><init>(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Landroid/app/PendingIntent;Ljava/lang/Runnable;Z)V

    .line 236
    invoke-virtual {v0}, Landroid/app/Notification$Action;->getRemoteInputs()[Landroid/app/RemoteInput;

    move-result-object p1

    iput-object p1, v2, Ldev/android/dynamicisland/island/model/IslandItem$Action;->remoteInputs:[Landroid/app/RemoteInput;

    .line 237
    iget-object p1, p2, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    const/4 p2, 0x0

    invoke-interface {p1, p2, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V
    :try_end_60
    .catchall {:try_start_18 .. :try_end_60} :catchall_63

    .line 238
    return-void

    .line 240
    :cond_61
    goto :goto_25

    .line 243
    :cond_62
    goto :goto_64

    .line 241
    :catchall_63
    move-exception v0

    .line 244
    :goto_64
    return-void
.end method

.method private appIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 3

    .line 332
    :try_start_0
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PeekSource;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    return-object p1

    .line 333
    :catchall_b
    move-exception p1

    .line 334
    const/4 p1, 0x0

    return-object p1
.end method

.method public static eligible(Landroid/service/notification/StatusBarNotification;)Z
    .registers 4

    .line 91
    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object p0

    .line 92
    const/4 v0, 0x0

    if-eqz p0, :cond_9d

    iget-object v1, p0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    if-nez v1, :cond_d

    goto/16 :goto_9d

    .line 95
    :cond_d
    iget-object v1, p0, Landroid/app/Notification;->fullScreenIntent:Landroid/app/PendingIntent;

    if-eqz v1, :cond_12

    .line 96
    return v0

    .line 98
    :cond_12
    iget v1, p0, Landroid/app/Notification;->flags:I

    and-int/lit16 v1, v1, 0x242

    if-eqz v1, :cond_19

    .line 99
    return v0

    .line 101
    :cond_19
    iget-object v1, p0, Landroid/app/Notification;->category:Ljava/lang/String;

    .line 102
    const-string v2, "call"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9c

    const-string v2, "alarm"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9c

    .line 103
    const-string v2, "navigation"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9c

    const-string v2, "transport"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9c

    .line 104
    const-string v2, "progress"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_44

    goto :goto_9c

    .line 107
    :cond_44
    iget-object v1, p0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v2, "android.template"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 108
    if-eqz v1, :cond_6f

    const-string v2, "$CallStyle"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6e

    const-string v2, "$MediaStyle"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6e

    .line 109
    const-string v2, "$DecoratedMediaCustomViewStyle"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6e

    const-string v2, "$ProgressStyle"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6f

    .line 110
    :cond_6e
    return v0

    .line 112
    :cond_6f
    iget-object v1, p0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v2, "android.mediaSession"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7a

    .line 113
    return v0

    .line 115
    :cond_7a
    iget-object p0, p0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    invoke-virtual {p0}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_84
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 116
    const-string v2, "android.ongoingActivityNoti"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_99

    .line 117
    return v0

    .line 119
    :cond_99
    goto :goto_84

    .line 120
    :cond_9a
    const/4 p0, 0x1

    return p0

    .line 105
    :cond_9c
    :goto_9c
    return v0

    .line 93
    :cond_9d
    :goto_9d
    return v0
.end method

.method private label(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 340
    :try_start_0
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PeekSource;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 341
    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1
    :try_end_13
    .catchall {:try_start_0 .. :try_end_13} :catchall_14

    return-object p1

    .line 342
    :catchall_14
    move-exception v0

    .line 343
    return-object p1
.end method

.method private synthetic lambda$otpItem$0(Ljava/lang/String;Landroid/service/notification/StatusBarNotification;Ldev/android/dynamicisland/island/detect/OtpDetector$Match;)V
    .registers 4

    .line 293
    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/source/PeekSource;->copy(Ljava/lang/String;)V

    .line 294
    const/4 p1, 0x1

    invoke-virtual {p0, p2, p3, p1}, Ldev/android/dynamicisland/island/source/PeekSource;->otpItem(Landroid/service/notification/StatusBarNotification;Ldev/android/dynamicisland/island/detect/OtpDetector$Match;Z)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object p1

    const-wide/16 p2, 0xdac

    invoke-virtual {p0, p1, p2, p3}, Ldev/android/dynamicisland/island/source/PeekSource;->show(Ldev/android/dynamicisland/island/model/IslandItem;J)V

    .line 295
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/PeekSource;->onChange:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 296
    return-void
.end method

.method private load(Landroid/graphics/drawable/Icon;)Landroid/graphics/drawable/Drawable;
    .registers 4

    .line 322
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/PeekSource;->ctx:Landroid/content/Context;

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Icon;->loadDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 323
    if-nez p1, :cond_a

    goto :goto_e

    :cond_a
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_f

    :goto_e
    return-object v0

    .line 324
    :catchall_f
    move-exception p1

    .line 325
    const-string v1, "PeekSource.icon"

    invoke-static {v1, p1}, Ldev/android/dynamicisland/xposed/XLog;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 326
    return-object v0
.end method

.method public static otpText(Landroid/app/Notification;)Ljava/lang/String;
    .registers 5

    .line 248
    iget-object v0, p0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 250
    :try_start_2
    const-string v1, "android.messages"

    const-class v2, Landroid/os/Parcelable;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getParcelableArray(Ljava/lang/String;Ljava/lang/Class;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/os/Parcelable;

    .line 251
    if-eqz v1, :cond_67

    array-length v2, v1

    if-lez v2, :cond_67

    .line 252
    invoke-static {v1}, Landroid/app/Notification$MessagingStyle$Message;->getMessagesFromBundleArray([Landroid/os/Parcelable;)Ljava/util/List;

    move-result-object v1

    .line 253
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_67

    .line 254
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Notification$MessagingStyle$Message;

    invoke-virtual {v1}, Landroid/app/Notification$MessagingStyle$Message;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    .line 255
    const-string v2, "android.title"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0
    :try_end_31
    .catchall {:try_start_2 .. :try_end_31} :catchall_68

    .line 256
    const-string v2, ""

    if-nez v0, :cond_37

    move-object v0, v2

    goto :goto_4e

    :cond_37
    :try_start_37
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_4e
    if-nez v1, :cond_51

    move-object v1, v2

    :cond_51
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_66
    .catchall {:try_start_37 .. :try_end_66} :catchall_68

    return-object p0

    .line 261
    :cond_67
    goto :goto_69

    .line 259
    :catchall_68
    move-exception v0

    .line 262
    :goto_69
    invoke-static {p0}, Ldev/android/dynamicisland/island/detect/NotificationText;->joined(Landroid/app/Notification;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 349
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PeekSource;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v0

    .line 350
    const-string v1, "ko"

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    goto :goto_21

    :cond_20
    move-object p1, p2

    :goto_21
    return-object p1
.end method


# virtual methods
.method public build(Landroid/service/notification/StatusBarNotification;)Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 3

    .line 124
    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/source/PeekSource;->buildOtp(Landroid/service/notification/StatusBarNotification;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v0

    .line 125
    if-eqz v0, :cond_7

    goto :goto_b

    :cond_7
    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/source/PeekSource;->buildMessage(Landroid/service/notification/StatusBarNotification;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v0

    :goto_b
    return-object v0
.end method

.method public buildMessage(Landroid/service/notification/StatusBarNotification;)Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 19

    .line 145
    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v1

    .line 146
    iget-object v2, v1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 147
    invoke-virtual/range {p1 .. p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 149
    const-string v4, "android.title"

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v4

    .line 150
    const-string v5, "android.bigText"

    invoke-virtual {v2, v5}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v5

    .line 151
    if-nez v5, :cond_20

    .line 152
    const-string v5, "android.text"

    invoke-virtual {v2, v5}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v5

    .line 154
    :cond_20
    nop

    .line 155
    const-string v6, "android.messages"

    const-class v7, Landroid/os/Parcelable;

    invoke-virtual {v2, v6, v7}, Landroid/os/Bundle;->getParcelableArray(Ljava/lang/String;Ljava/lang/Class;)[Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Landroid/os/Parcelable;

    .line 156
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eqz v6, :cond_b3

    array-length v10, v6

    if-lez v10, :cond_b3

    .line 157
    invoke-static {v6}, Landroid/app/Notification$MessagingStyle$Message;->getMessagesFromBundleArray([Landroid/os/Parcelable;)Ljava/util/List;

    move-result-object v6

    .line 158
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_b3

    .line 159
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v9

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/Notification$MessagingStyle$Message;

    .line 160
    const-string v6, "android.conversationTitle"

    invoke-virtual {v2, v6}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v6

    .line 161
    invoke-virtual {v5}, Landroid/app/Notification$MessagingStyle$Message;->getSenderPerson()Landroid/app/Person;

    move-result-object v10

    .line 162
    if-eqz v10, :cond_59

    invoke-virtual {v10}, Landroid/app/Person;->getName()Ljava/lang/CharSequence;

    move-result-object v11

    goto :goto_5a

    :cond_59
    move-object v11, v7

    .line 163
    :goto_5a
    const-string v12, "android.isGroupConversation"

    invoke-virtual {v2, v12, v8}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_67

    if-eqz v6, :cond_65

    goto :goto_67

    :cond_65
    move v2, v8

    goto :goto_68

    :cond_67
    :goto_67
    move v2, v9

    .line 164
    :goto_68
    if-eqz v2, :cond_9a

    if-eqz v6, :cond_9a

    .line 165
    nop

    .line 166
    if-eqz v11, :cond_93

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5}, Landroid/app/Notification$MessagingStyle$Message;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ": "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_97

    :cond_93
    invoke-virtual {v5}, Landroid/app/Notification$MessagingStyle$Message;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    :goto_97
    move-object v4, v6

    move-object v5, v2

    goto :goto_a2

    .line 168
    :cond_9a
    if-eqz v11, :cond_9d

    move-object v4, v11

    .line 169
    :cond_9d
    invoke-virtual {v5}, Landroid/app/Notification$MessagingStyle$Message;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    move-object v5, v2

    .line 171
    :goto_a2
    if-eqz v10, :cond_b3

    invoke-virtual {v10}, Landroid/app/Person;->getIcon()Landroid/graphics/drawable/Icon;

    move-result-object v2

    if-eqz v2, :cond_b3

    .line 172
    invoke-virtual {v10}, Landroid/app/Person;->getIcon()Landroid/graphics/drawable/Icon;

    move-result-object v2

    invoke-direct {v0, v2}, Ldev/android/dynamicisland/island/source/PeekSource;->load(Landroid/graphics/drawable/Icon;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    goto :goto_b4

    .line 176
    :cond_b3
    move-object v2, v7

    :goto_b4
    if-nez v4, :cond_b9

    if-nez v5, :cond_b9

    .line 177
    return-object v7

    .line 179
    :cond_b9
    invoke-direct {v0, v3}, Ldev/android/dynamicisland/island/source/PeekSource;->appIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    .line 180
    if-nez v2, :cond_d3

    invoke-virtual {v1}, Landroid/app/Notification;->getLargeIcon()Landroid/graphics/drawable/Icon;

    move-result-object v7

    if-eqz v7, :cond_d3

    .line 182
    iget-object v2, v0, Ldev/android/dynamicisland/island/source/PeekSource;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/app/Notification;->getLargeIcon()Landroid/graphics/drawable/Icon;

    move-result-object v7

    invoke-direct {v0, v7}, Ldev/android/dynamicisland/island/source/PeekSource;->load(Landroid/graphics/drawable/Icon;)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-static {v2, v7, v6}, Ldev/android/dynamicisland/island/detect/IconContrast;->readable(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 184
    :cond_d3
    if-eqz v2, :cond_d9

    if-eq v2, v6, :cond_d9

    move v7, v9

    goto :goto_da

    :cond_d9
    move v7, v8

    .line 186
    :goto_da
    new-instance v10, Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-virtual/range {p1 .. p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "peek:"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Ldev/android/dynamicisland/island/model/IslandItem;-><init>(Ljava/lang/String;)V

    .line 187
    sget-object v11, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->PEEK:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    iput-object v11, v10, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    .line 188
    iput-object v3, v10, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    .line 189
    invoke-direct {v0, v3}, Ldev/android/dynamicisland/island/source/PeekSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v10, Ldev/android/dynamicisland/island/model/IslandItem;->appName:Ljava/lang/CharSequence;

    .line 190
    if-eqz v4, :cond_105

    goto :goto_107

    :cond_105
    iget-object v4, v10, Ldev/android/dynamicisland/island/model/IslandItem;->appName:Ljava/lang/CharSequence;

    :goto_107
    iput-object v4, v10, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    .line 191
    iput-object v5, v10, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    .line 192
    iget-object v3, v1, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    iput-object v3, v10, Ldev/android/dynamicisland/island/model/IslandItem;->contentIntent:Landroid/app/PendingIntent;

    .line 193
    invoke-virtual/range {p1 .. p1}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v3

    iput-wide v3, v10, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    .line 194
    iget v3, v1, Landroid/app/Notification;->color:I

    if-eqz v3, :cond_120

    iget v3, v1, Landroid/app/Notification;->color:I

    invoke-static {v3}, Ldev/android/dynamicisland/island/graphics/Colors;->readableOnBlack(I)I

    move-result v3

    goto :goto_121

    :cond_120
    const/4 v3, -0x1

    :goto_121
    iput v3, v10, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    .line 195
    if-eqz v2, :cond_127

    move-object v3, v2

    goto :goto_128

    :cond_127
    move-object v3, v6

    :goto_128
    iput-object v3, v10, Ldev/android/dynamicisland/island/model/IslandItem;->cardImage:Landroid/graphics/drawable/Drawable;

    .line 196
    iput-boolean v9, v10, Ldev/android/dynamicisland/island/model/IslandItem;->cardImageIsImage:Z

    .line 197
    iput-boolean v7, v10, Ldev/android/dynamicisland/island/model/IslandItem;->cardImageRound:Z

    .line 198
    if-eqz v2, :cond_131

    move-object v6, v2

    :cond_131
    iput-object v6, v10, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    .line 199
    iput-boolean v9, v10, Ldev/android/dynamicisland/island/model/IslandItem;->iconIsImage:Z

    .line 200
    sget-object v2, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->TEXT:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object v2, v10, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 201
    iget-object v2, v10, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    iput-object v2, v10, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    .line 202
    iput v9, v10, Ldev/android/dynamicisland/island/model/IslandItem;->actionType:I

    .line 203
    iget-object v2, v1, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;

    if-eqz v2, :cond_1a3

    .line 204
    iget-object v2, v1, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;

    array-length v3, v2

    move v4, v8

    :goto_147
    if-ge v4, v3, :cond_1a3

    aget-object v5, v2, v4

    .line 205
    iget-object v6, v5, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    if-eqz v6, :cond_1a0

    iget-object v6, v5, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    if-eqz v6, :cond_1a0

    iget-object v6, v10, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    const/4 v7, 0x2

    if-lt v6, v7, :cond_15d

    .line 206
    goto :goto_1a0

    .line 208
    :cond_15d
    invoke-virtual {v5}, Landroid/app/Notification$Action;->getRemoteInputs()[Landroid/app/RemoteInput;

    move-result-object v6

    if-eqz v6, :cond_16c

    invoke-virtual {v5}, Landroid/app/Notification$Action;->getRemoteInputs()[Landroid/app/RemoteInput;

    move-result-object v6

    array-length v6, v6

    if-lez v6, :cond_16c

    move v6, v9

    goto :goto_16d

    :cond_16c
    move v6, v8

    .line 210
    :goto_16d
    new-instance v11, Ldev/android/dynamicisland/island/model/IslandItem$Action;

    if-eqz v6, :cond_17a

    const-string v7, "\ub2f5\uc7a5"

    const-string v12, "Reply"

    invoke-direct {v0, v7, v12}, Ldev/android/dynamicisland/island/source/PeekSource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_17c

    :cond_17a
    iget-object v7, v5, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    :goto_17c
    move-object v12, v7

    iget-object v14, v5, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    if-nez v6, :cond_18c

    iget-object v7, v5, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    .line 211
    invoke-static {v7}, Ldev/android/dynamicisland/island/source/OaSource;->isDestructive(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_18c

    move/from16 v16, v9

    goto :goto_18e

    :cond_18c
    move/from16 v16, v8

    :goto_18e
    const/4 v13, 0x0

    const/4 v15, 0x0

    invoke-direct/range {v11 .. v16}, Ldev/android/dynamicisland/island/model/IslandItem$Action;-><init>(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Landroid/app/PendingIntent;Ljava/lang/Runnable;Z)V

    .line 212
    if-eqz v6, :cond_19b

    .line 213
    invoke-virtual {v5}, Landroid/app/Notification$Action;->getRemoteInputs()[Landroid/app/RemoteInput;

    move-result-object v5

    iput-object v5, v11, Ldev/android/dynamicisland/island/model/IslandItem$Action;->remoteInputs:[Landroid/app/RemoteInput;

    .line 215
    :cond_19b
    iget-object v5, v10, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    invoke-interface {v5, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 204
    :cond_1a0
    :goto_1a0
    add-int/lit8 v4, v4, 0x1

    goto :goto_147

    .line 218
    :cond_1a3
    invoke-direct {v0, v1, v10}, Ldev/android/dynamicisland/island/source/PeekSource;->addWearableReply(Landroid/app/Notification;Ldev/android/dynamicisland/island/model/IslandItem;)V

    .line 219
    return-object v10
.end method

.method public buildOtp(Landroid/service/notification/StatusBarNotification;)Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 4

    .line 133
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->otpCard()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 134
    return-object v1

    .line 136
    :cond_8
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v0

    invoke-static {v0}, Ldev/android/dynamicisland/island/source/PeekSource;->otpText(Landroid/app/Notification;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/android/dynamicisland/island/detect/OtpDetector;->detect(Ljava/lang/String;)Ldev/android/dynamicisland/island/detect/OtpDetector$Match;

    move-result-object v0

    .line 137
    if-nez v0, :cond_17

    .line 138
    return-object v1

    .line 140
    :cond_17
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->otpAutoCopy()Z

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Ldev/android/dynamicisland/island/source/PeekSource;->otpItem(Landroid/service/notification/StatusBarNotification;Ldev/android/dynamicisland/island/detect/OtpDetector$Match;Z)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object p1

    return-object p1
.end method

.method public collect(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;)V"
        }
    .end annotation

    .line 79
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PeekSource;->current:Ldev/android/dynamicisland/island/model/IslandItem;

    if-nez v0, :cond_5

    .line 80
    return-void

    .line 82
    :cond_5
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PeekSource;->current:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-wide v0, v0, Ldev/android/dynamicisland/island/model/IslandItem;->expiresAtUptime:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-gtz v0, :cond_15

    .line 83
    const/4 p1, 0x0

    iput-object p1, p0, Ldev/android/dynamicisland/island/source/PeekSource;->current:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 84
    return-void

    .line 86
    :cond_15
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PeekSource;->current:Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 87
    return-void
.end method

.method public copy(Ljava/lang/String;)V
    .registers 6

    .line 306
    :try_start_0
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PeekSource;->ctx:Landroid/content/Context;

    const-class v1, Landroid/content/ClipboardManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 307
    if-nez v0, :cond_d

    .line 308
    return-void

    .line 310
    :cond_d
    const-string v1, "OTP"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    .line 311
    new-instance v1, Landroid/os/PersistableBundle;

    invoke-direct {v1}, Landroid/os/PersistableBundle;-><init>()V

    .line 312
    const-string v2, "android.content.extra.IS_SENSITIVE"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 313
    invoke-virtual {p1}, Landroid/content/ClipData;->getDescription()Landroid/content/ClipDescription;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/ClipDescription;->setExtras(Landroid/os/PersistableBundle;)V

    .line 314
    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V
    :try_end_28
    .catchall {:try_start_0 .. :try_end_28} :catchall_29

    .line 317
    goto :goto_2f

    .line 315
    :catchall_29
    move-exception p1

    .line 316
    const-string v0, "PeekSource.copy"

    invoke-static {v0, p1}, Ldev/android/dynamicisland/xposed/XLog;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 318
    :goto_2f
    return-void
.end method

.method public dismiss(Ldev/android/dynamicisland/island/model/IslandItem;)V
    .registers 3

    .line 73
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PeekSource;->current:Ldev/android/dynamicisland/island/model/IslandItem;

    if-ne v0, p1, :cond_7

    .line 74
    const/4 p1, 0x0

    iput-object p1, p0, Ldev/android/dynamicisland/island/source/PeekSource;->current:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 76
    :cond_7
    return-void
.end method

.method otpItem(Landroid/service/notification/StatusBarNotification;Ldev/android/dynamicisland/island/detect/OtpDetector$Match;Z)Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 16

    .line 267
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 268
    invoke-direct {p0, v0}, Ldev/android/dynamicisland/island/source/PeekSource;->appIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 269
    new-instance v2, Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "peek:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ldev/android/dynamicisland/island/model/IslandItem;-><init>(Ljava/lang/String;)V

    .line 270
    sget-object v3, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->PEEK:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    iput-object v3, v2, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    .line 271
    iput-object v0, v2, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    .line 272
    invoke-direct {p0, v0}, Ldev/android/dynamicisland/island/source/PeekSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Ldev/android/dynamicisland/island/model/IslandItem;->appName:Ljava/lang/CharSequence;

    .line 274
    const/4 v0, 0x1

    iput-boolean v0, v2, Ldev/android/dynamicisland/island/model/IslandItem;->bigNumber:Z

    .line 276
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v3

    iget-object v3, v3, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v4, "android.title"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v3

    .line 277
    if-eqz v3, :cond_58

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_58

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    goto :goto_5e

    :cond_58
    iget-object v3, v2, Ldev/android/dynamicisland/island/model/IslandItem;->appName:Ljava/lang/CharSequence;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 278
    :goto_5e
    const-string v4, "Copied"

    const-string v5, "\ubcf5\uc0ac\ub428"

    if-eqz p3, :cond_69

    invoke-direct {p0, v5, v4}, Ldev/android/dynamicisland/island/source/PeekSource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_71

    :cond_69
    const-string v6, "\uc778\uc99d\ubc88\ud638"

    const-string v7, "Verification code"

    invoke-direct {p0, v6, v7}, Ldev/android/dynamicisland/island/source/PeekSource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :goto_71
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, " \u00b7 "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    .line 279
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v3

    iget-object v3, v3, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    iput-object v3, v2, Ldev/android/dynamicisland/island/model/IslandItem;->contentIntent:Landroid/app/PendingIntent;

    .line 280
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v6

    iput-wide v6, v2, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    .line 281
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v3

    .line 282
    iget v6, v3, Landroid/app/Notification;->color:I

    if-eqz v6, :cond_a7

    iget v3, v3, Landroid/app/Notification;->color:I

    invoke-static {v3}, Ldev/android/dynamicisland/island/graphics/Colors;->readableOnBlack(I)I

    move-result v3

    goto :goto_a8

    :cond_a7
    const/4 v3, -0x1

    :goto_a8
    iput v3, v2, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    .line 283
    iput-object v1, v2, Ldev/android/dynamicisland/island/model/IslandItem;->cardImage:Landroid/graphics/drawable/Drawable;

    .line 284
    iput-boolean v0, v2, Ldev/android/dynamicisland/island/model/IslandItem;->cardImageIsImage:Z

    .line 285
    iput-object v1, v2, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    .line 286
    iput-boolean v0, v2, Ldev/android/dynamicisland/island/model/IslandItem;->iconIsImage:Z

    .line 287
    sget-object v0, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->TEXT:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object v0, v2, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 288
    invoke-virtual {p2}, Ldev/android/dynamicisland/island/detect/OtpDetector$Match;->display()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    .line 289
    const-wide/16 v0, 0x2ee0

    iput-wide v0, v2, Ldev/android/dynamicisland/island/model/IslandItem;->peekMillis:J

    .line 290
    iget-object v0, p2, Ldev/android/dynamicisland/island/detect/OtpDetector$Match;->code:Ljava/lang/String;

    iput-object v0, v2, Ldev/android/dynamicisland/island/model/IslandItem;->otpCode:Ljava/lang/String;

    .line 291
    iget-object v0, p2, Ldev/android/dynamicisland/island/detect/OtpDetector$Match;->code:Ljava/lang/String;

    .line 292
    new-instance v6, Ldev/android/dynamicisland/island/model/IslandItem$Action;

    if-eqz p3, :cond_cf

    invoke-direct {p0, v5, v4}, Ldev/android/dynamicisland/island/source/PeekSource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_d7

    :cond_cf
    const-string v1, "\ubcf5\uc0ac"

    const-string v3, "Copy"

    invoke-direct {p0, v1, v3}, Ldev/android/dynamicisland/island/source/PeekSource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_d7
    move-object v7, v1

    new-instance v10, Ldev/android/dynamicisland/island/source/PeekSource$0;

    invoke-direct {v10, p0, v0, p1, p2}, Ldev/android/dynamicisland/island/source/PeekSource$0;-><init>(Ldev/android/dynamicisland/island/source/PeekSource;Ljava/lang/String;Landroid/service/notification/StatusBarNotification;Ldev/android/dynamicisland/island/detect/OtpDetector$Match;)V

    const/4 v11, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v6 .. v11}, Ldev/android/dynamicisland/island/model/IslandItem$Action;-><init>(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Landroid/app/PendingIntent;Ljava/lang/Runnable;Z)V

    .line 297
    if-eqz p3, :cond_e8

    const/16 p1, 0xc

    goto :goto_ea

    :cond_e8
    const/16 p1, 0xb

    :goto_ea
    iput p1, v6, Ldev/android/dynamicisland/island/model/IslandItem$Action;->glyph:I

    .line 298
    iput-boolean p3, v6, Ldev/android/dynamicisland/island/model/IslandItem$Action;->active:Z

    .line 299
    iget-object p1, v2, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    invoke-interface {p1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 300
    return-object v2
.end method

.method public show(Ldev/android/dynamicisland/island/model/IslandItem;J)V
    .registers 7

    .line 59
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p2

    iput-wide v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->expiresAtUptime:J

    .line 60
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/PeekSource;->current:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 61
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/PeekSource;->main:Landroid/os/Handler;

    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PeekSource;->tick:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 62
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/PeekSource;->main:Landroid/os/Handler;

    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PeekSource;->tick:Ljava/lang/Runnable;

    const-wide/16 v1, 0x28

    add-long/2addr p2, v1

    invoke-virtual {p1, v0, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 63
    return-void
.end method

.method public showing()Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 6

    .line 67
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PeekSource;->current:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 68
    if-eqz v0, :cond_f

    iget-wide v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->expiresAtUptime:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-lez v1, :cond_f

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    return-object v0
.end method
