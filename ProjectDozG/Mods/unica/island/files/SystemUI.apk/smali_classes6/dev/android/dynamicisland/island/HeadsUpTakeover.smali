.class final Ldev/android/dynamicisland/island/HeadsUpTakeover;
.super Ljava/lang/Object;
.source "HeadsUpTakeover.java"


# static fields
.field private static final ALL_FRESH_MS:J = 0x1f40L

.field private static final DEFAULT_PEEK_MS:J = 0x1388L

.field private static final MAX_OTP_CHECKED:I = 0x80

.field private static final MAX_OTP_LOGS:I = 0x14

.field private static final MAX_PEEKED:I = 0x20

.field private static final OTP_CLOCK_SKEW_MS:J = 0x1388L

.field private static final OTP_FRESH_MS:J = 0x4e20L

.field private static final OTP_REPEAT_WINDOW_MS:J = 0x1d4c0L

.field private static final STOCK_DISMISS_DELAY_MS:J = 0x78L


# instance fields
.field private final allChecked:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private lastOtpAt:J

.field private lastOtpCode:Ljava/lang/String;

.field private final otpChecked:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private otpLogs:I

.field private final peeked:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final placement:Ldev/android/dynamicisland/island/IslandPlacement;

.field private final refreshNow:Ljava/lang/Runnable;

.field private rejectLogs:I

.field private final sources:Ldev/android/dynamicisland/island/IslandSources;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/IslandSources;Ldev/android/dynamicisland/island/IslandPlacement;Ljava/lang/Runnable;)V
    .registers 5

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->peeked:Ljava/util/Map;

    .line 48
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->otpChecked:Ljava/util/Set;

    .line 50
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->allChecked:Ljava/util/Set;

    .line 57
    iput-object p1, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->sources:Ldev/android/dynamicisland/island/IslandSources;

    .line 58
    iput-object p2, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    .line 59
    iput-object p3, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->refreshNow:Ljava/lang/Runnable;

    .line 60
    return-void
.end method

.method private alreadyHadCard(Landroid/service/notification/StatusBarNotification;)Z
    .registers 6

    .line 211
    iget-object v0, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->peeked:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 212
    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v2

    cmp-long p1, v0, v2

    if-nez p1, :cond_1c

    const/4 p1, 0x1

    goto :goto_1d

    :cond_1c
    const/4 p1, 0x0

    :goto_1d
    return p1
.end method

.method private isOnIslandNow(Landroid/service/notification/StatusBarNotification;)Z
    .registers 5

    .line 217
    iget-object v0, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v0, v0, Ldev/android/dynamicisland/island/IslandSources;->peeks:Ldev/android/dynamicisland/island/source/PeekSource;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/source/PeekSource;->showing()Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v0

    .line 218
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/HeadsUpTakeover;->alreadyHadCard(Landroid/service/notification/StatusBarNotification;)Z

    move-result v1

    if-eqz v1, :cond_31

    if-eqz v0, :cond_31

    iget-object v0, v0, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "peek:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_31

    const/4 p1, 0x1

    goto :goto_32

    :cond_31
    const/4 p1, 0x0

    :goto_32
    return p1
.end method

.method private isRepeat(Ljava/lang/String;)Z
    .registers 6

    .line 222
    if-eqz p1, :cond_1a

    iget-object v0, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->lastOtpCode:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1a

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->lastOtpAt:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x1d4c0

    cmp-long p1, v0, v2

    if-gez p1, :cond_1a

    const/4 p1, 0x1

    goto :goto_1b

    :cond_1a
    const/4 p1, 0x0

    :goto_1b
    return p1
.end method

.method static synthetic lambda$take$0(Ljava/lang/String;)V
    .registers 1

    .line 102
    invoke-static {p0}, Ldev/android/dynamicisland/xposed/hooks/HeadsUpHooks;->dismissStock(Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method private log(Ljava/lang/String;)V
    .registers 4

    .line 250
    iget v0, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->otpLogs:I

    const/16 v1, 0x14

    if-ge v0, v1, :cond_22

    .line 251
    iget v0, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->otpLogs:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->otpLogs:I

    .line 252
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "verification code card "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldev/android/dynamicisland/xposed/XLog;->i(Ljava/lang/String;)V

    .line 254
    :cond_22
    return-void
.end method

.method private note(Ljava/lang/String;)V
    .registers 4

    .line 158
    iget v0, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->rejectLogs:I

    const/16 v1, 0x14

    if-ge v0, v1, :cond_22

    .line 159
    iget v0, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->rejectLogs:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->rejectLogs:I

    .line 160
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notification card: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldev/android/dynamicisland/xposed/XLog;->event(Ljava/lang/String;)V

    .line 162
    :cond_22
    return-void
.end method

.method private reject(Ljava/lang/String;)V
    .registers 4

    .line 166
    iget v0, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->rejectLogs:I

    const/16 v1, 0x14

    if-ge v0, v1, :cond_22

    .line 167
    iget v0, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->rejectLogs:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->rejectLogs:I

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notification card not shown: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldev/android/dynamicisland/xposed/XLog;->event(Ljava/lang/String;)V

    .line 170
    :cond_22
    return-void
.end method

.method private show(Landroid/service/notification/StatusBarNotification;Ldev/android/dynamicisland/island/model/IslandItem;)Z
    .registers 7

    .line 227
    iget-wide v0, p2, Ldev/android/dynamicisland/island/model/IslandItem;->peekMillis:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_b

    iget-wide v0, p2, Ldev/android/dynamicisland/island/model/IslandItem;->peekMillis:J

    goto :goto_d

    :cond_b
    const-wide/16 v0, 0x1388

    .line 228
    :goto_d
    iget-object v2, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v2, v2, Ldev/android/dynamicisland/island/IslandSources;->peeks:Ldev/android/dynamicisland/island/source/PeekSource;

    invoke-virtual {v2, p2, v0, v1}, Ldev/android/dynamicisland/island/source/PeekSource;->show(Ldev/android/dynamicisland/island/model/IslandItem;J)V

    .line 229
    iget-object v2, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->refreshNow:Ljava/lang/Runnable;

    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    .line 230
    iget-object v2, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {v2}, Ldev/android/dynamicisland/island/IslandPlacement;->view()Ldev/android/dynamicisland/island/view/IslandView;

    move-result-object v2

    invoke-virtual {v2, p2, v0, v1}, Ldev/android/dynamicisland/island/view/IslandView;->peek(Ldev/android/dynamicisland/island/model/IslandItem;J)Z

    move-result v0

    if-nez v0, :cond_33

    .line 231
    iget-object p1, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object p1, p1, Ldev/android/dynamicisland/island/IslandSources;->peeks:Ldev/android/dynamicisland/island/source/PeekSource;

    invoke-virtual {p1, p2}, Ldev/android/dynamicisland/island/source/PeekSource;->dismiss(Ldev/android/dynamicisland/island/model/IslandItem;)V

    .line 232
    iget-object p1, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->refreshNow:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 233
    const/4 p1, 0x0

    return p1

    .line 235
    :cond_33
    iget-object v0, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->peeked:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    const/16 v1, 0x20

    if-le v0, v1, :cond_42

    .line 236
    iget-object v0, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->peeked:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 238
    :cond_42
    iget-object v0, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->peeked:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 239
    iget-object p1, p2, Ldev/android/dynamicisland/island/model/IslandItem;->otpCode:Ljava/lang/String;

    if-eqz p1, :cond_70

    .line 240
    iget-object p1, p2, Ldev/android/dynamicisland/island/model/IslandItem;->otpCode:Ljava/lang/String;

    iput-object p1, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->lastOtpCode:Ljava/lang/String;

    .line 241
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->lastOtpAt:J

    .line 242
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->otpAutoCopy()Z

    move-result p1

    if-eqz p1, :cond_70

    .line 243
    iget-object p1, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object p1, p1, Ldev/android/dynamicisland/island/IslandSources;->peeks:Ldev/android/dynamicisland/island/source/PeekSource;

    iget-object p2, p2, Ldev/android/dynamicisland/island/model/IslandItem;->otpCode:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ldev/android/dynamicisland/island/source/PeekSource;->copy(Ljava/lang/String;)V

    .line 246
    :cond_70
    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method scanAll(Ljava/util/List;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/service/notification/StatusBarNotification;",
            ">;)V"
        }
    .end annotation

    .line 117
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->allNotifications()Z

    move-result v0

    if-eqz v0, :cond_111

    iget-object v0, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/IslandPlacement;->ready()Z

    move-result v0

    if-nez v0, :cond_10

    goto/16 :goto_111

    .line 120
    :cond_10
    iget-object v0, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->allChecked:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    const/16 v1, 0x80

    if-le v0, v1, :cond_1f

    .line 121
    iget-object v0, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->allChecked:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 123
    :cond_1f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 124
    nop

    .line 125
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v2, 0x0

    :cond_29
    :goto_29
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/service/notification/StatusBarNotification;

    .line 126
    invoke-virtual {v3}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v4

    sub-long v4, v0, v4

    .line 127
    const-wide/16 v6, 0x1f40

    cmp-long v6, v4, v6

    if-gtz v6, :cond_29

    const-wide/16 v6, -0x1388

    cmp-long v4, v4, v6

    if-ltz v4, :cond_29

    iget-object v4, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->allChecked:Ljava/util/Set;

    invoke-virtual {v3}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "@"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6f

    .line 128
    goto :goto_29

    .line 130
    :cond_6f
    invoke-direct {p0, v3}, Ldev/android/dynamicisland/island/HeadsUpTakeover;->alreadyHadCard(Landroid/service/notification/StatusBarNotification;)Z

    move-result v4

    if-nez v4, :cond_29

    invoke-static {v3}, Ldev/android/dynamicisland/island/source/PeekSource;->eligible(Landroid/service/notification/StatusBarNotification;)Z

    move-result v4

    if-eqz v4, :cond_29

    invoke-virtual {v3}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ldev/android/dynamicisland/settings/ModuleSettings;->appAllowed(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_29

    .line 131
    invoke-virtual {v3}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->sources:Ldev/android/dynamicisland/island/IslandSources;

    invoke-virtual {v5}, Ldev/android/dynamicisland/island/IslandSources;->foregroundPackage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_96

    .line 132
    goto :goto_29

    .line 134
    :cond_96
    if-eqz v2, :cond_a4

    invoke-virtual {v3}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v4

    invoke-virtual {v2}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v6

    cmp-long v4, v4, v6

    if-ltz v4, :cond_a5

    .line 135
    :cond_a4
    move-object v2, v3

    .line 137
    :cond_a5
    goto :goto_29

    .line 138
    :cond_a6
    if-nez v2, :cond_a9

    .line 139
    return-void

    .line 141
    :cond_a9
    iget-object p1, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/IslandPlacement;->view()Ldev/android/dynamicisland/island/view/IslandView;

    move-result-object p1

    .line 142
    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->isSuppressedNow()Z

    move-result v0

    if-nez v0, :cond_10b

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->isExpanded()Z

    move-result v0

    if-eqz v0, :cond_c2

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->isPeekOpen()Z

    move-result p1

    if-nez p1, :cond_c2

    goto :goto_10b

    .line 146
    :cond_c2
    iget-object p1, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object p1, p1, Ldev/android/dynamicisland/island/IslandSources;->peeks:Ldev/android/dynamicisland/island/source/PeekSource;

    invoke-virtual {p1, v2}, Ldev/android/dynamicisland/island/source/PeekSource;->build(Landroid/service/notification/StatusBarNotification;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object p1

    .line 147
    if-eqz p1, :cond_10a

    .line 148
    invoke-direct {p0, v2, p1}, Ldev/android/dynamicisland/island/HeadsUpTakeover;->show(Landroid/service/notification/StatusBarNotification;Ldev/android/dynamicisland/island/model/IslandItem;)Z

    move-result p1

    if-eqz p1, :cond_105

    .line 149
    invoke-virtual {v2}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object p1

    .line 150
    invoke-virtual {v2}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/android/dynamicisland/xposed/hooks/HeadsUpHooks;->dismissStock(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "card for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " from the notification list (stock banner asked to leave: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 149
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/HeadsUpTakeover;->note(Ljava/lang/String;)V

    goto :goto_10a

    .line 152
    :cond_105
    const-string p1, "all notifications: the island could not open"

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/HeadsUpTakeover;->reject(Ljava/lang/String;)V

    .line 155
    :cond_10a
    :goto_10a
    return-void

    .line 143
    :cond_10b
    :goto_10b
    const-string p1, "all notifications: the island is hidden or open"

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/HeadsUpTakeover;->reject(Ljava/lang/String;)V

    .line 144
    return-void

    .line 118
    :cond_111
    :goto_111
    return-void
.end method

.method scanForCodes(Ljava/util/List;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/service/notification/StatusBarNotification;",
            ">;)V"
        }
    .end annotation

    .line 177
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->otpCard()Z

    move-result v0

    if-eqz v0, :cond_d4

    iget-object v0, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/IslandPlacement;->ready()Z

    move-result v0

    if-nez v0, :cond_10

    goto/16 :goto_d4

    .line 180
    :cond_10
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 181
    iget-object v2, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->otpChecked:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    const/16 v3, 0x80

    if-le v2, v3, :cond_23

    .line 182
    iget-object v2, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->otpChecked:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 184
    :cond_23
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_27
    :goto_27
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_d3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/service/notification/StatusBarNotification;

    .line 185
    invoke-virtual {v2}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v3

    sub-long v3, v0, v3

    .line 186
    const-wide/16 v5, 0x4e20

    cmp-long v5, v3, v5

    if-gtz v5, :cond_27

    const-wide/16 v5, -0x1388

    cmp-long v3, v3, v5

    if-ltz v3, :cond_27

    invoke-direct {p0, v2}, Ldev/android/dynamicisland/island/HeadsUpTakeover;->alreadyHadCard(Landroid/service/notification/StatusBarNotification;)Z

    move-result v3

    if-eqz v3, :cond_4c

    .line 187
    goto :goto_27

    .line 189
    :cond_4c
    iget-object v3, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->otpChecked:Ljava/util/Set;

    invoke-virtual {v2}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, "@"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_27

    invoke-static {v2}, Ldev/android/dynamicisland/island/source/PeekSource;->eligible(Landroid/service/notification/StatusBarNotification;)Z

    move-result v3

    if-nez v3, :cond_7a

    .line 190
    goto :goto_27

    .line 192
    :cond_7a
    invoke-virtual {v2}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v3

    invoke-static {v3}, Ldev/android/dynamicisland/island/source/PeekSource;->otpText(Landroid/app/Notification;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ldev/android/dynamicisland/island/detect/OtpDetector;->detect(Ljava/lang/String;)Ldev/android/dynamicisland/island/detect/OtpDetector$Match;

    move-result-object v3

    .line 194
    if-eqz v3, :cond_27

    iget-object v3, v3, Ldev/android/dynamicisland/island/detect/OtpDetector$Match;->code:Ljava/lang/String;

    invoke-direct {p0, v3}, Ldev/android/dynamicisland/island/HeadsUpTakeover;->isRepeat(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_91

    .line 195
    goto :goto_27

    .line 197
    :cond_91
    invoke-virtual {v2}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->sources:Ldev/android/dynamicisland/island/IslandSources;

    invoke-virtual {v4}, Ldev/android/dynamicisland/island/IslandSources;->foregroundPackage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a7

    .line 198
    const-string v2, "not shown: the messages app is open"

    invoke-direct {p0, v2}, Ldev/android/dynamicisland/island/HeadsUpTakeover;->log(Ljava/lang/String;)V

    goto :goto_d1

    .line 199
    :cond_a7
    iget-object v3, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {v3}, Ldev/android/dynamicisland/island/IslandPlacement;->view()Ldev/android/dynamicisland/island/view/IslandView;

    move-result-object v3

    invoke-virtual {v3}, Ldev/android/dynamicisland/island/view/IslandView;->isSuppressedNow()Z

    move-result v3

    if-eqz v3, :cond_b9

    .line 200
    const-string v2, "not shown: island hidden (lock screen, full screen or landscape)"

    invoke-direct {p0, v2}, Ldev/android/dynamicisland/island/HeadsUpTakeover;->log(Ljava/lang/String;)V

    goto :goto_d1

    .line 202
    :cond_b9
    iget-object v3, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v3, v3, Ldev/android/dynamicisland/island/IslandSources;->peeks:Ldev/android/dynamicisland/island/source/PeekSource;

    invoke-virtual {v3, v2}, Ldev/android/dynamicisland/island/source/PeekSource;->buildOtp(Landroid/service/notification/StatusBarNotification;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v3

    .line 203
    if-eqz v3, :cond_d1

    .line 204
    invoke-direct {p0, v2, v3}, Ldev/android/dynamicisland/island/HeadsUpTakeover;->show(Landroid/service/notification/StatusBarNotification;Ldev/android/dynamicisland/island/model/IslandItem;)Z

    move-result v2

    if-eqz v2, :cond_cc

    const-string v2, "shown from the notification list"

    goto :goto_ce

    :cond_cc
    const-string v2, "not shown: the island could not open"

    :goto_ce
    invoke-direct {p0, v2}, Ldev/android/dynamicisland/island/HeadsUpTakeover;->log(Ljava/lang/String;)V

    .line 207
    :cond_d1
    :goto_d1
    goto/16 :goto_27

    .line 208
    :cond_d3
    return-void

    .line 178
    :cond_d4
    :goto_d4
    return-void
.end method

.method take(Landroid/service/notification/StatusBarNotification;)Z
    .registers 10

    .line 65
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/IslandPlacement;->view()Ldev/android/dynamicisland/island/view/IslandView;

    move-result-object v1

    .line 66
    if-eqz p1, :cond_15c

    iget-object v2, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {v2}, Ldev/android/dynamicisland/island/IslandPlacement;->ready()Z

    move-result v2

    if-nez v2, :cond_13

    goto/16 :goto_15c

    .line 69
    :cond_13
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldev/android/dynamicisland/settings/ModuleSettings;->appAllowed(Ljava/lang/String;)Z

    move-result v2
    :try_end_1b
    .catchall {:try_start_1 .. :try_end_1b} :catchall_15d

    const-string v3, "banner of "

    if-nez v2, :cond_3e

    .line 70
    :try_start_1f
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ": the app is kept out of the island"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/HeadsUpTakeover;->reject(Ljava/lang/String;)V

    .line 71
    return v0

    .line 73
    :cond_3e
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/HeadsUpTakeover;->isOnIslandNow(Landroid/service/notification/StatusBarNotification;)Z

    move-result v2

    const/4 v4, 0x1

    if-eqz v2, :cond_46

    .line 74
    return v4

    .line 76
    :cond_46
    invoke-virtual {v1}, Ldev/android/dynamicisland/island/view/IslandView;->isSuppressedNow()Z

    move-result v2
    :try_end_4a
    .catchall {:try_start_1f .. :try_end_4a} :catchall_15d

    const-string v5, ": "

    if-nez v2, :cond_127

    :try_start_4e
    invoke-static {p1}, Ldev/android/dynamicisland/island/source/PeekSource;->eligible(Landroid/service/notification/StatusBarNotification;)Z

    move-result v2

    if-eqz v2, :cond_127

    .line 77
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v2

    iget-object v6, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->sources:Ldev/android/dynamicisland/island/IslandSources;

    invoke-virtual {v6}, Ldev/android/dynamicisland/island/IslandSources;->foregroundPackage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_66

    goto/16 :goto_127

    .line 82
    :cond_66
    iget-object v2, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v2, v2, Ldev/android/dynamicisland/island/IslandSources;->peeks:Ldev/android/dynamicisland/island/source/PeekSource;

    invoke-virtual {v2, p1}, Ldev/android/dynamicisland/island/source/PeekSource;->buildOtp(Landroid/service/notification/StatusBarNotification;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v2

    .line 83
    if-eqz v2, :cond_9d

    .line 84
    iget-object v1, v2, Ldev/android/dynamicisland/island/model/IslandItem;->otpCode:Ljava/lang/String;

    invoke-direct {p0, v1}, Ldev/android/dynamicisland/island/HeadsUpTakeover;->isRepeat(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8e

    .line 86
    iget-object p1, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object p1, p1, Ldev/android/dynamicisland/island/IslandSources;->peeks:Ldev/android/dynamicisland/island/source/PeekSource;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/source/PeekSource;->showing()Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object p1

    .line 87
    if-eqz p1, :cond_8d

    iget-object v1, v2, Ldev/android/dynamicisland/island/model/IslandItem;->otpCode:Ljava/lang/String;

    iget-object p1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->otpCode:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8d

    move v0, v4

    :cond_8d
    return v0

    .line 89
    :cond_8e
    invoke-direct {p0, p1, v2}, Ldev/android/dynamicisland/island/HeadsUpTakeover;->show(Landroid/service/notification/StatusBarNotification;Ldev/android/dynamicisland/island/model/IslandItem;)Z

    move-result p1

    .line 90
    if-eqz p1, :cond_97

    const-string v1, "shown with its heads-up"

    goto :goto_99

    :cond_97
    const-string v1, "not shown: the island could not open"

    :goto_99
    invoke-direct {p0, v1}, Ldev/android/dynamicisland/island/HeadsUpTakeover;->log(Ljava/lang/String;)V

    .line 91
    return p1

    .line 93
    :cond_9d
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->headsUpIsland()Z

    move-result v2

    if-nez v2, :cond_a9

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->allNotifications()Z

    move-result v2

    if-eqz v2, :cond_b5

    :cond_a9
    invoke-virtual {v1}, Ldev/android/dynamicisland/island/view/IslandView;->isExpanded()Z

    move-result v2

    if-eqz v2, :cond_e1

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/view/IslandView;->isPeekOpen()Z

    move-result v2

    if-nez v2, :cond_e1

    .line 94
    :cond_b5
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/view/IslandView;->isExpanded()Z

    move-result v1

    if-eqz v1, :cond_c2

    const-string v1, "a card is open"

    goto :goto_c4

    :cond_c2
    const-string v1, "the notification settings are off"

    :goto_c4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/HeadsUpTakeover;->reject(Ljava/lang/String;)V

    .line 95
    return v0

    .line 97
    :cond_e1
    iget-object v2, p0, Ldev/android/dynamicisland/island/HeadsUpTakeover;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v2, v2, Ldev/android/dynamicisland/island/IslandSources;->peeks:Ldev/android/dynamicisland/island/source/PeekSource;

    invoke-virtual {v2, p1}, Ldev/android/dynamicisland/island/source/PeekSource;->buildMessage(Landroid/service/notification/StatusBarNotification;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v2

    .line 98
    if-eqz v2, :cond_f2

    invoke-direct {p0, p1, v2}, Ldev/android/dynamicisland/island/HeadsUpTakeover;->show(Landroid/service/notification/StatusBarNotification;Ldev/android/dynamicisland/island/model/IslandItem;)Z

    move-result v2

    if-eqz v2, :cond_f2

    goto :goto_f3

    :cond_f2
    move v4, v0

    .line 99
    :goto_f3
    if-eqz v4, :cond_103

    .line 101
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v2

    .line 102
    new-instance v5, Ldev/android/dynamicisland/island/HeadsUpTakeover$0;

    invoke-direct {v5, v2}, Ldev/android/dynamicisland/island/HeadsUpTakeover$0;-><init>(Ljava/lang/String;)V

    const-wide/16 v6, 0x78

    invoke-virtual {v1, v5, v6, v7}, Ldev/android/dynamicisland/island/view/IslandView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 104
    :cond_103
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object p1

    if-eqz v4, :cond_10c

    const-string v1, " taken by the island"

    goto :goto_10e

    :cond_10c
    const-string v1, " left to the stock banner: no card could be built or opened"

    :goto_10e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/HeadsUpTakeover;->note(Ljava/lang/String;)V

    .line 105
    return v4

    .line 78
    :cond_127
    :goto_127
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/view/IslandView;->isSuppressedNow()Z

    move-result v1

    if-eqz v1, :cond_134

    const-string p1, "island hidden"

    goto :goto_13f

    :cond_134
    invoke-static {p1}, Ldev/android/dynamicisland/island/source/PeekSource;->eligible(Landroid/service/notification/StatusBarNotification;)Z

    move-result p1

    if-nez p1, :cond_13d

    const-string p1, "not an ordinary notification"

    goto :goto_13f

    :cond_13d
    const-string p1, "its app is open"

    :goto_13f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/HeadsUpTakeover;->reject(Ljava/lang/String;)V
    :try_end_15b
    .catchall {:try_start_4e .. :try_end_15b} :catchall_15d

    .line 79
    return v0

    .line 67
    :cond_15c
    :goto_15c
    return v0

    .line 106
    :catchall_15d
    move-exception p1

    .line 107
    const-string v1, "IslandController.peekHeadsUp"

    invoke-static {v1, p1}, Ldev/android/dynamicisland/xposed/XLog;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 108
    return v0
.end method
