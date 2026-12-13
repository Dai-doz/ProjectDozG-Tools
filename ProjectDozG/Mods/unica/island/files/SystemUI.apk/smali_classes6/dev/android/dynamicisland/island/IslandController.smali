.class public final Ldev/android/dynamicisland/island/IslandController;
.super Ljava/lang/Object;
.source "IslandController.java"

# interfaces
.implements Ldev/android/dynamicisland/island/view/IslandHost;
.implements Ldev/android/dynamicisland/island/window/IslandWindow$Listener;


# static fields
.field private static final MIN_DEFERRED_REFRESH_MS:J = 0x10L

.field private static instance:Ldev/android/dynamicisland/island/IslandController;


# instance fields
.field private final audio:Ldev/android/dynamicisland/island/feedback/AudioLevels;

.field private final ctx:Landroid/content/Context;

.field private final haptics:Ldev/android/dynamicisland/island/feedback/Haptics;

.field private final headsUp:Ldev/android/dynamicisland/island/HeadsUpTakeover;

.field private lastItems:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final launcher:Ldev/android/dynamicisland/island/ItemLauncher;

.field private final ledger:Ldev/android/dynamicisland/island/ItemLedger;

.field private final main:Landroid/os/Handler;

.field private final placement:Ldev/android/dynamicisland/island/IslandPlacement;

.field private refreshPosted:Z

.field private final refreshRunnable:Ljava/lang/Runnable;

.field private final shadeDrag:Ldev/android/dynamicisland/island/ShadeDragRelay;

.field private final sources:Ldev/android/dynamicisland/island/IslandSources;


# direct methods
.method public static synthetic $r8$lambda$66EU622xBm--QPLvTMEaBJ9WQuc(Ldev/android/dynamicisland/island/IslandController;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/island/IslandController;->lambda$start$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$7EYCgg-fwCeKIKWPnQuznV_xfGA(Ldev/android/dynamicisland/island/IslandController;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/island/IslandController;->lambda$start$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$8eInFfn1XzvgIP5qLwtH_-LNsbE(Ldev/android/dynamicisland/island/IslandController;Ljava/util/List;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/IslandController;->lambda$onNotificationsSnapshot$5(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$9nnpxIyZ3fYa1ZiA4VYebJ_c1EQ(Ldev/android/dynamicisland/island/IslandController;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/island/IslandController;->refreshNow()V

    return-void
.end method

.method public static synthetic $r8$lambda$TsK7E6aRldDuYP67DKIfkrCHD0Y(Ldev/android/dynamicisland/island/IslandController;Landroid/media/AudioDeviceInfo;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/IslandController;->lambda$start$4(Landroid/media/AudioDeviceInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$aE7qLToML5fJVapz0CUA83gTamk(Ldev/android/dynamicisland/island/IslandController;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/island/IslandController;->lambda$start$3()V

    return-void
.end method

.method public static synthetic $r8$lambda$aI411HhmdVrR8Zy_X6BQUtrgERM(Ldev/android/dynamicisland/island/IslandController;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/island/IslandController;->lambda$start$2()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetlauncher(Ldev/android/dynamicisland/island/IslandController;)Ldev/android/dynamicisland/island/ItemLauncher;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/island/IslandController;->launcher:Ldev/android/dynamicisland/island/ItemLauncher;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mendReply(Ldev/android/dynamicisland/island/IslandController;Ldev/android/dynamicisland/island/window/IslandWindow;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/IslandController;->endReply(Ldev/android/dynamicisland/island/window/IslandWindow;)V

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Ljava/lang/ClassLoader;)V
    .registers 11

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->main:Landroid/os/Handler;

    .line 54
    new-instance v0, Ldev/android/dynamicisland/island/feedback/AudioLevels;

    invoke-direct {v0}, Ldev/android/dynamicisland/island/feedback/AudioLevels;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->audio:Ldev/android/dynamicisland/island/feedback/AudioLevels;

    .line 58
    new-instance v0, Ldev/android/dynamicisland/island/ItemLedger;

    invoke-direct {v0}, Ldev/android/dynamicisland/island/ItemLedger;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->ledger:Ldev/android/dynamicisland/island/ItemLedger;

    .line 65
    new-instance v0, Ldev/android/dynamicisland/island/IslandController$5;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/island/IslandController$5;-><init>(Ldev/android/dynamicisland/island/IslandController;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->refreshRunnable:Ljava/lang/Runnable;

    .line 67
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->lastItems:Ljava/util/Map;

    .line 70
    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandController;->ctx:Landroid/content/Context;

    .line 71
    new-instance v0, Ldev/android/dynamicisland/island/IslandSources;

    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandController;->main:Landroid/os/Handler;

    new-instance v2, Ldev/android/dynamicisland/island/IslandController$0;

    invoke-direct {v2, p0}, Ldev/android/dynamicisland/island/IslandController$0;-><init>(Ldev/android/dynamicisland/island/IslandController;)V

    invoke-direct {v0, p1, p2, v1, v2}, Ldev/android/dynamicisland/island/IslandSources;-><init>(Landroid/content/Context;Ljava/lang/ClassLoader;Landroid/os/Handler;Ljava/lang/Runnable;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->sources:Ldev/android/dynamicisland/island/IslandSources;

    .line 72
    new-instance v0, Ldev/android/dynamicisland/island/feedback/Haptics;

    invoke-direct {v0, p1}, Ldev/android/dynamicisland/island/feedback/Haptics;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->haptics:Ldev/android/dynamicisland/island/feedback/Haptics;

    .line 73
    new-instance v1, Ldev/android/dynamicisland/island/IslandPlacement;

    iget-object v3, p0, Ldev/android/dynamicisland/island/IslandController;->main:Landroid/os/Handler;

    iget-object v7, p0, Ldev/android/dynamicisland/island/IslandController;->audio:Ldev/android/dynamicisland/island/feedback/AudioLevels;

    move-object v6, p0

    move-object v5, p0

    move-object v2, p1

    move-object v4, p2

    invoke-direct/range {v1 .. v7}, Ldev/android/dynamicisland/island/IslandPlacement;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/ClassLoader;Ldev/android/dynamicisland/island/view/IslandHost;Ldev/android/dynamicisland/island/window/IslandWindow$Listener;Ldev/android/dynamicisland/island/feedback/AudioLevels;)V

    iput-object v1, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    .line 74
    new-instance p1, Ldev/android/dynamicisland/island/HeadsUpTakeover;

    iget-object p2, p0, Ldev/android/dynamicisland/island/IslandController;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    new-instance v1, Ldev/android/dynamicisland/island/IslandController$5;

    invoke-direct {v1, p0}, Ldev/android/dynamicisland/island/IslandController$5;-><init>(Ldev/android/dynamicisland/island/IslandController;)V

    invoke-direct {p1, p2, v0, v1}, Ldev/android/dynamicisland/island/HeadsUpTakeover;-><init>(Ldev/android/dynamicisland/island/IslandSources;Ldev/android/dynamicisland/island/IslandPlacement;Ljava/lang/Runnable;)V

    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandController;->headsUp:Ldev/android/dynamicisland/island/HeadsUpTakeover;

    .line 75
    new-instance p1, Ldev/android/dynamicisland/island/ItemLauncher;

    iget-object p2, p0, Ldev/android/dynamicisland/island/IslandController;->haptics:Ldev/android/dynamicisland/island/feedback/Haptics;

    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ldev/android/dynamicisland/island/IslandController$6;

    invoke-direct {v1, v0}, Ldev/android/dynamicisland/island/IslandController$6;-><init>(Ldev/android/dynamicisland/island/IslandPlacement;)V

    invoke-direct {p1, v2, p2, v1}, Ldev/android/dynamicisland/island/ItemLauncher;-><init>(Landroid/content/Context;Ldev/android/dynamicisland/island/feedback/Haptics;Ljava/util/function/Supplier;)V

    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandController;->launcher:Ldev/android/dynamicisland/island/ItemLauncher;

    .line 76
    new-instance p1, Ldev/android/dynamicisland/island/ShadeDragRelay;

    iget-object p2, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ldev/android/dynamicisland/island/IslandController$7;

    invoke-direct {v0, p2}, Ldev/android/dynamicisland/island/IslandController$7;-><init>(Ldev/android/dynamicisland/island/IslandPlacement;)V

    invoke-direct {p1, v2, v0}, Ldev/android/dynamicisland/island/ShadeDragRelay;-><init>(Landroid/content/Context;Ljava/util/function/Supplier;)V

    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandController;->shadeDrag:Ldev/android/dynamicisland/island/ShadeDragRelay;

    .line 77
    return-void
.end method

.method private endReply(Ldev/android/dynamicisland/island/window/IslandWindow;)V
    .registers 3

    .line 335
    invoke-virtual {p1}, Ldev/android/dynamicisland/island/window/IslandWindow;->hideReply()V

    .line 336
    iget-object p1, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/IslandPlacement;->view()Ldev/android/dynamicisland/island/view/IslandView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ldev/android/dynamicisland/island/view/IslandView;->setHeld(Z)V

    .line 337
    iget-object p1, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/IslandPlacement;->view()Ldev/android/dynamicisland/island/view/IslandView;

    move-result-object p1

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->collapse()V

    .line 338
    return-void
.end method

.method public static get()Ldev/android/dynamicisland/island/IslandController;
    .registers 1

    .line 92
    sget-object v0, Ldev/android/dynamicisland/island/IslandController;->instance:Ldev/android/dynamicisland/island/IslandController;

    return-object v0
.end method

.method public static declared-synchronized init(Landroid/content/Context;Ljava/lang/ClassLoader;)Ldev/android/dynamicisland/island/IslandController;
    .registers 4

    const-class v0, Ldev/android/dynamicisland/island/IslandController;

    monitor-enter v0

    .line 81
    :try_start_3
    sget-object v1, Ldev/android/dynamicisland/island/IslandController;->instance:Ldev/android/dynamicisland/island/IslandController;

    if-nez v1, :cond_27

    .line 82
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->ensureStarted()V

    .line 83
    new-instance v1, Ldev/android/dynamicisland/island/IslandController;

    invoke-direct {v1, p0, p1}, Ldev/android/dynamicisland/island/IslandController;-><init>(Landroid/content/Context;Ljava/lang/ClassLoader;)V

    sput-object v1, Ldev/android/dynamicisland/island/IslandController;->instance:Ldev/android/dynamicisland/island/IslandController;

    .line 84
    sget-object p0, Ldev/android/dynamicisland/island/IslandController;->instance:Ldev/android/dynamicisland/island/IslandController;

    iget-object p0, p0, Ldev/android/dynamicisland/island/IslandController;->main:Landroid/os/Handler;

    sget-object p1, Ldev/android/dynamicisland/island/IslandController;->instance:Ldev/android/dynamicisland/island/IslandController;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ldev/android/dynamicisland/island/IslandController$14;

    invoke-direct {v1, p1}, Ldev/android/dynamicisland/island/IslandController$14;-><init>(Ldev/android/dynamicisland/island/IslandController;)V

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 85
    const-string p0, "controller created"

    invoke-static {p0}, Ldev/android/dynamicisland/xposed/XLog;->i(Ljava/lang/String;)V

    .line 87
    :cond_27
    sget-object p0, Ldev/android/dynamicisland/island/IslandController;->instance:Ldev/android/dynamicisland/island/IslandController;
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_2b

    monitor-exit v0

    return-object p0

    .line 80
    :catchall_2b
    move-exception p0

    :try_start_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_2b

    throw p0
.end method

.method private synthetic lambda$onNotificationsSnapshot$5(Ljava/util/List;)V
    .registers 3

    .line 209
    :try_start_0
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->headsUp:Ldev/android/dynamicisland/island/HeadsUpTakeover;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/HeadsUpTakeover;->scanForCodes(Ljava/util/List;)V

    .line 210
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->headsUp:Ldev/android/dynamicisland/island/HeadsUpTakeover;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/HeadsUpTakeover;->scanAll(Ljava/util/List;)V
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    .line 213
    goto :goto_11

    .line 211
    :catchall_b
    move-exception p1

    .line 212
    const-string v0, "IslandController.showNewCodes"

    invoke-static {v0, p1}, Ldev/android/dynamicisland/xposed/XLog;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 214
    :goto_11
    return-void
.end method

.method private synthetic lambda$start$0()V
    .registers 1

    .line 109
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/IslandController;->requestRefresh()V

    .line 110
    invoke-static {}, Ldev/android/dynamicisland/xposed/hooks/HideDuplicated;->rebuild()V

    .line 111
    return-void
.end method

.method private synthetic lambda$start$1()V
    .registers 3

    .line 108
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->main:Landroid/os/Handler;

    new-instance v1, Ldev/android/dynamicisland/island/IslandController$9;

    invoke-direct {v1, p0}, Ldev/android/dynamicisland/island/IslandController$9;-><init>(Ldev/android/dynamicisland/island/IslandController;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private synthetic lambda$start$2()V
    .registers 2

    .line 113
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/IslandPlacement;->updateGeometry()V

    .line 114
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/IslandController;->requestRefresh()V

    .line 115
    return-void
.end method

.method private synthetic lambda$start$3()V
    .registers 3

    .line 112
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->main:Landroid/os/Handler;

    new-instance v1, Ldev/android/dynamicisland/island/IslandController$13;

    invoke-direct {v1, p0}, Ldev/android/dynamicisland/island/IslandController$13;-><init>(Ldev/android/dynamicisland/island/IslandController;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private synthetic lambda$start$4(Landroid/media/AudioDeviceInfo;)V
    .registers 2

    .line 143
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/IslandController;->requestRefresh()V

    return-void
.end method

.method private logItemChanges(Ldev/android/dynamicisland/island/ItemLedger$Arrangement;)V
    .registers 10

    .line 425
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 426
    iget-object v1, p1, Ldev/android/dynamicisland/island/ItemLedger$Arrangement;->shown:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, ""

    const-string v4, " "

    if-eqz v2, :cond_50

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 427
    iget-object v5, v2, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    iget-object v6, v2, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v2, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    if-nez v7, :cond_28

    goto :goto_3b

    :cond_28
    iget-object v2, v2, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_3b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 428
    goto :goto_b

    .line 429
    :cond_50
    iget-object p1, p1, Ldev/android/dynamicisland/island/ItemLedger$Arrangement;->bubbled:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_56
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 430
    iget-object v2, v1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    iget-object v5, v1, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v1, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    if-nez v6, :cond_70

    move-object v1, v3

    goto :goto_83

    :cond_70
    iget-object v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_83
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " minimized"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 431
    goto :goto_56

    .line 432
    :cond_9e
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_a6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, "]"

    const-string v3, " ["

    if-eqz v1, :cond_10a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 433
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    iget-object v5, p0, Ldev/android/dynamicisland/island/IslandController;->lastItems:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_109

    .line 434
    iget-object v4, p0, Ldev/android/dynamicisland/island/IslandController;->lastItems:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_db

    const-string v4, "item changed "

    goto :goto_dd

    :cond_db
    const-string v4, "item added "

    :goto_dd
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldev/android/dynamicisland/xposed/XLog;->event(Ljava/lang/String;)V

    .line 436
    :cond_109
    goto :goto_a6

    .line 437
    :cond_10a
    iget-object p1, p0, Ldev/android/dynamicisland/island/IslandController;->lastItems:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_114
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_159

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 438
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_158

    .line 439
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "item removed "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldev/android/dynamicisland/xposed/XLog;->event(Ljava/lang/String;)V

    .line 441
    :cond_158
    goto :goto_114

    .line 442
    :cond_159
    iput-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->lastItems:Ljava/util/Map;

    .line 443
    return-void
.end method

.method private refreshNow()V
    .registers 11

    .line 447
    invoke-static {}, Ldev/android/dynamicisland/island/NativeBridge;->shouldRun()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    iput-boolean v1, p0, Ldev/android/dynamicisland/island/IslandController;->refreshPosted:Z

    return-void

    .line 449
    :cond_a
    :try_start_a
    iput-boolean v1, p0, Ldev/android/dynamicisland/island/IslandController;->refreshPosted:Z

    .line 450
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/IslandPlacement;->ensureWindow(Z)V

    .line 451
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/IslandPlacement;->view()Ldev/android/dynamicisland/island/view/IslandView;

    move-result-object v0

    .line 452
    if-nez v0, :cond_1a

    .line 453
    return-void

    .line 455
    :cond_1a
    iget-object v2, p0, Ldev/android/dynamicisland/island/IslandController;->sources:Ldev/android/dynamicisland/island/IslandSources;

    invoke-virtual {v2}, Ldev/android/dynamicisland/island/IslandSources;->gather()Ldev/android/dynamicisland/island/IslandSources$Gathered;

    move-result-object v2

    .line 456
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 457
    iget-object v5, p0, Ldev/android/dynamicisland/island/IslandController;->ledger:Ldev/android/dynamicisland/island/ItemLedger;

    iget-object v6, v2, Ldev/android/dynamicisland/island/IslandSources$Gathered;->items:Ljava/util/List;

    iget-object v7, v2, Ldev/android/dynamicisland/island/IslandSources$Gathered;->hiddenByForeground:Ljava/util/Set;

    invoke-virtual {v5, v6, v7, v3, v4}, Ldev/android/dynamicisland/island/ItemLedger;->arrange(Ljava/util/List;Ljava/util/Set;J)Ldev/android/dynamicisland/island/ItemLedger$Arrangement;

    move-result-object v5

    .line 458
    iget-object v6, v5, Ldev/android/dynamicisland/island/ItemLedger$Arrangement;->shown:Ljava/util/List;

    iget v7, v5, Ldev/android/dynamicisland/island/ItemLedger$Arrangement;->hint:I

    iget-object v8, v5, Ldev/android/dynamicisland/island/ItemLedger$Arrangement;->bubbled:Ljava/util/List;

    invoke-virtual {v0, v6, v7, v8}, Ldev/android/dynamicisland/island/view/IslandView;->setItems(Ljava/util/List;ILjava/util/List;)V

    .line 459
    invoke-direct {p0, v5}, Ldev/android/dynamicisland/island/IslandController;->logItemChanges(Ldev/android/dynamicisland/island/ItemLedger$Arrangement;)V

    .line 460
    const-string v6, "islands"

    iget-object v7, v5, Ldev/android/dynamicisland/island/ItemLedger$Arrangement;->shown:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    iget-object v8, v5, Ldev/android/dynamicisland/island/ItemLedger$Arrangement;->bubbled:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " shown, "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " minimized"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Ldev/android/dynamicisland/xposed/Diagnostics;->fact(Ljava/lang/String;Ljava/lang/String;)V

    .line 461
    iget-object v6, p0, Ldev/android/dynamicisland/island/IslandController;->ctx:Landroid/content/Context;

    invoke-static {v6}, Ldev/android/dynamicisland/xposed/Diagnostics;->publish(Landroid/content/Context;)V

    .line 462
    iget-boolean v6, v5, Ldev/android/dynamicisland/island/ItemLedger$Arrangement;->flyIn:Z

    if-eqz v6, :cond_74

    .line 463
    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/IslandView;->absorb()V

    .line 465
    :cond_74
    iget-wide v6, v5, Ldev/android/dynamicisland/island/ItemLedger$Arrangement;->nextDeferredAt:J

    const-wide v8, 0x7fffffffffffffffL

    cmp-long v0, v6, v8

    if-eqz v0, :cond_92

    .line 466
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->main:Landroid/os/Handler;

    new-instance v6, Ldev/android/dynamicisland/island/IslandController$0;

    invoke-direct {v6, p0}, Ldev/android/dynamicisland/island/IslandController$0;-><init>(Ldev/android/dynamicisland/island/IslandController;)V

    iget-wide v7, v5, Ldev/android/dynamicisland/island/ItemLedger$Arrangement;->nextDeferredAt:J

    sub-long/2addr v7, v3

    const-wide/16 v3, 0x10

    invoke-static {v3, v4, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    invoke-virtual {v0, v6, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 468
    :cond_92
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    iget-object v2, v2, Ldev/android/dynamicisland/island/IslandSources$Gathered;->packages:Ljava/util/Set;

    invoke-virtual {v0, v2}, Ldev/android/dynamicisland/island/IslandPlacement;->updateExitPackages(Ljava/util/Set;)V

    .line 469
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/IslandController;->onIslandFrame()V
    :try_end_9c
    .catchall {:try_start_a .. :try_end_9c} :catchall_9d

    .line 474
    goto :goto_a8

    .line 470
    :catchall_9d
    move-exception v0

    .line 471
    iput-boolean v1, p0, Ldev/android/dynamicisland/island/IslandController;->refreshPosted:Z

    .line 472
    const-string v1, "IslandController.refreshNow"

    invoke-static {v1, v0}, Ldev/android/dynamicisland/xposed/XLog;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 473
    invoke-static {v0}, Ldev/android/dynamicisland/island/NativeBridge;->fail(Ljava/lang/Throwable;)V

    .line 475
    :goto_a8
    return-void
.end method

.method private startReply(Ldev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/model/IslandItem$Action;)Z
    .registers 10

    .line 305
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/IslandPlacement;->window()Ldev/android/dynamicisland/island/window/IslandWindow;

    move-result-object v0

    .line 306
    const/4 v1, 0x0

    if-nez v0, :cond_a

    .line 307
    return v1

    .line 309
    :cond_a
    iget-object v2, p0, Ldev/android/dynamicisland/island/IslandController;->ctx:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ko"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 310
    iget-object v2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    if-nez v2, :cond_2d

    const-string v2, ""

    goto :goto_2f

    :cond_2d
    iget-object v2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    .line 311
    :goto_2f
    iget-wide v3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->expiresAtUptime:J

    .line 312
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    if-eqz v1, :cond_47

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "\uc5d0\uac8c \ub2f5\uc7a5"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    goto :goto_54

    :cond_47
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Reply to "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    :goto_54
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz v1, :cond_5d

    const-string v1, "\uc804\uc1a1"

    goto :goto_5f

    :cond_5d
    const-string v1, "Send"

    :goto_5f
    new-instance v5, Ldev/android/dynamicisland/island/IslandController$3;

    invoke-direct {v5, p0, p2, v0}, Ldev/android/dynamicisland/island/IslandController$3;-><init>(Ldev/android/dynamicisland/island/IslandController;Ldev/android/dynamicisland/island/model/IslandItem$Action;Ldev/android/dynamicisland/island/window/IslandWindow;)V

    invoke-virtual {v0, v2, v1, v5}, Ldev/android/dynamicisland/island/window/IslandWindow;->showReply(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ldev/android/dynamicisland/island/window/IslandWindow$ReplyListener;)Z

    move-result p2

    .line 324
    if-eqz p2, :cond_7c

    .line 326
    const-wide v0, 0x3fffffffffffffffL    # 1.9999999999999998

    iput-wide v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->expiresAtUptime:J

    .line 327
    iget-object p1, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/IslandPlacement;->view()Ldev/android/dynamicisland/island/view/IslandView;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ldev/android/dynamicisland/island/view/IslandView;->setHeld(Z)V

    goto :goto_7e

    .line 329
    :cond_7c
    iput-wide v3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->expiresAtUptime:J

    .line 331
    :goto_7e
    return p2
.end method


# virtual methods
.method public audio()Ldev/android/dynamicisland/island/feedback/AudioLevels;
    .registers 2

    .line 406
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->audio:Ldev/android/dynamicisland/island/feedback/AudioLevels;

    return-object v0
.end method

.method public hasMinimized()Z
    .registers 2

    .line 396
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->ledger:Ldev/android/dynamicisland/island/ItemLedger;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/ItemLedger;->hasMinimized()Z

    move-result v0

    return v0
.end method

.method public hidesOriginal(Ljava/lang/String;)Z
    .registers 3

    .line 186
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->hideProgressOriginals()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v0, v0, Ldev/android/dynamicisland/island/IslandSources;->progress:Ldev/android/dynamicisland/island/source/ProgressSource;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/source/ProgressSource;->isShownOnIsland(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5d

    .line 187
    :cond_10
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->hideProgressOriginals()Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v0, v0, Ldev/android/dynamicisland/island/IslandSources;->promoted:Ldev/android/dynamicisland/island/source/PromotedSource;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/source/PromotedSource;->isShownOnIsland(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5d

    .line 188
    :cond_20
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->hideProgressOriginals()Z

    move-result v0

    if-eqz v0, :cond_30

    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v0, v0, Ldev/android/dynamicisland/island/IslandSources;->recorder:Ldev/android/dynamicisland/island/source/RecorderNotificationSource;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/source/RecorderNotificationSource;->isShownOnIsland(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5d

    :cond_30
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v0, v0, Ldev/android/dynamicisland/island/IslandSources;->rules:Ldev/android/dynamicisland/island/source/RuleSource;

    .line 189
    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/source/RuleSource;->isShownOnIsland(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5d

    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v0, v0, Ldev/android/dynamicisland/island/IslandSources;->torch:Ldev/android/dynamicisland/island/source/TorchSource;

    .line 190
    invoke-virtual {v0}, Ldev/android/dynamicisland/island/source/TorchSource;->replacesStockNotification()Z

    move-result v0

    if-eqz v0, :cond_4a

    invoke-static {p1}, Ldev/android/dynamicisland/island/source/TorchSource;->isStockNotification(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5d

    .line 191
    :cond_4a
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->hideProgressOriginals()Z

    move-result v0

    if-eqz v0, :cond_5b

    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v0, v0, Ldev/android/dynamicisland/island/IslandSources;->cast:Ldev/android/dynamicisland/island/source/CastSource;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/source/CastSource;->hidesOriginal(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5b

    goto :goto_5d

    :cond_5b
    const/4 p1, 0x0

    goto :goto_5e

    :cond_5d
    :goto_5d
    const/4 p1, 0x1

    .line 186
    :goto_5e
    return p1
.end method

.method public itemForKey(Ljava/lang/String;)Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 3

    .line 98
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v0, v0, Ldev/android/dynamicisland/island/IslandSources;->oa:Ldev/android/dynamicisland/island/source/OaSource;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/source/OaSource;->itemForKey(Ljava/lang/String;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object p1

    return-object p1
.end method

.method public mediaItemForSession(Landroid/media/session/MediaSession$Token;)Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 3

    .line 102
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v0, v0, Ldev/android/dynamicisland/island/IslandSources;->media:Ldev/android/dynamicisland/island/source/MediaSource;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/source/MediaSource;->itemForSession(Landroid/media/session/MediaSession$Token;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object p1

    return-object p1
.end method

.method public onCycle(I)V
    .registers 3

    .line 365
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->ledger:Ldev/android/dynamicisland/island/ItemLedger;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/ItemLedger;->cycle(I)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 366
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/IslandController;->requestRefresh()V

    .line 368
    :cond_b
    return-void
.end method

.method public onExitTargetsRequested()V
    .registers 3

    .line 270
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/IslandPlacement;->pushExitTargets(Z)V

    .line 271
    return-void
.end method

.method public onExpandedChanged(Z)V
    .registers 4

    .line 355
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->haptics:Ldev/android/dynamicisland/island/feedback/Haptics;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/feedback/Haptics;->tick()V

    .line 356
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/IslandPlacement;->window()Ldev/android/dynamicisland/island/window/IslandWindow;

    move-result-object v0

    .line 357
    const/4 v1, 0x0

    if-eqz v0, :cond_22

    .line 358
    if-eqz p1, :cond_1e

    iget-object p1, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/IslandPlacement;->view()Ldev/android/dynamicisland/island/view/IslandView;

    move-result-object p1

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/IslandView;->isPeekOpen()Z

    move-result p1

    if-nez p1, :cond_1e

    const/4 p1, 0x1

    goto :goto_1f

    :cond_1e
    move p1, v1

    :goto_1f
    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/window/IslandWindow;->setWatchOutsideTouch(Z)V

    .line 360
    :cond_22
    iget-object p1, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {p1, v1}, Ldev/android/dynamicisland/island/IslandPlacement;->pushExitTargets(Z)V

    .line 361
    return-void
.end method

.method public onIslandFrame()V
    .registers 2

    .line 283
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/IslandPlacement;->onFrame()V

    .line 284
    return-void
.end method

.method public onItemAction(Ldev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/model/IslandItem$Action;)V
    .registers 4

    .line 293
    iget-object v0, p2, Ldev/android/dynamicisland/island/model/IslandItem$Action;->remoteInputs:[Landroid/app/RemoteInput;

    if-eqz v0, :cond_f

    iget-object v0, p2, Ldev/android/dynamicisland/island/model/IslandItem$Action;->intent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_f

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/island/IslandController;->startReply(Ldev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/model/IslandItem$Action;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 294
    return-void

    .line 296
    :cond_f
    iget-object v0, p2, Ldev/android/dynamicisland/island/model/IslandItem$Action;->remoteInputs:[Landroid/app/RemoteInput;

    if-eqz v0, :cond_1e

    iget-object v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->contentIntent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_1e

    .line 297
    iget-object p2, p0, Ldev/android/dynamicisland/island/IslandController;->launcher:Ldev/android/dynamicisland/island/ItemLauncher;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Ldev/android/dynamicisland/island/ItemLauncher;->open(Ldev/android/dynamicisland/island/model/IslandItem;Landroid/graphics/RectF;)V

    .line 298
    return-void

    .line 300
    :cond_1e
    iget-object p1, p0, Ldev/android/dynamicisland/island/IslandController;->launcher:Ldev/android/dynamicisland/island/ItemLauncher;

    invoke-virtual {p1, p2}, Ldev/android/dynamicisland/island/ItemLauncher;->runAction(Ldev/android/dynamicisland/island/model/IslandItem$Action;)V

    .line 301
    return-void
.end method

.method public onMinimize(Ldev/android/dynamicisland/island/model/IslandItem;)V
    .registers 3

    .line 382
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->ledger:Ldev/android/dynamicisland/island/ItemLedger;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/ItemLedger;->minimize(Ldev/android/dynamicisland/island/model/IslandItem;)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 383
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/IslandController;->requestRefresh()V

    .line 385
    :cond_b
    return-void
.end method

.method public onNotificationsSnapshot(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/service/notification/StatusBarNotification;",
            ">;)V"
        }
    .end annotation

    .line 196
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 197
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_29

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/service/notification/StatusBarNotification;

    .line 198
    if-eqz v2, :cond_25

    invoke-virtual {v2}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ldev/android/dynamicisland/settings/ModuleSettings;->appAllowed(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_28

    .line 199
    :cond_25
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 201
    :cond_28
    goto :goto_d

    .line 202
    :cond_29
    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandController;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v1, v1, Ldev/android/dynamicisland/island/IslandSources;->recorder:Ldev/android/dynamicisland/island/source/RecorderNotificationSource;

    invoke-virtual {v1, v0}, Ldev/android/dynamicisland/island/source/RecorderNotificationSource;->update(Ljava/util/List;)V

    .line 203
    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandController;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v1, v1, Ldev/android/dynamicisland/island/IslandSources;->promoted:Ldev/android/dynamicisland/island/source/PromotedSource;

    invoke-virtual {v1, v0}, Ldev/android/dynamicisland/island/source/PromotedSource;->update(Ljava/util/List;)V

    .line 204
    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandController;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v1, v1, Ldev/android/dynamicisland/island/IslandSources;->progress:Ldev/android/dynamicisland/island/source/ProgressSource;

    invoke-virtual {v1, v0}, Ldev/android/dynamicisland/island/source/ProgressSource;->update(Ljava/util/List;)V

    .line 205
    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandController;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v1, v1, Ldev/android/dynamicisland/island/IslandSources;->rules:Ldev/android/dynamicisland/island/source/RuleSource;

    invoke-virtual {v1, v0}, Ldev/android/dynamicisland/island/source/RuleSource;->update(Ljava/util/List;)V

    .line 206
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 207
    new-instance v0, Ldev/android/dynamicisland/island/IslandController$8;

    invoke-direct {v0, p0, v1}, Ldev/android/dynamicisland/island/IslandController$8;-><init>(Ldev/android/dynamicisland/island/IslandController;Ljava/util/List;)V

    .line 216
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne v1, v2, :cond_5d

    .line 217
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_62

    .line 219
    :cond_5d
    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandController;->main:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 221
    :goto_62
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v0, v0, Ldev/android/dynamicisland/island/IslandSources;->calls:Ldev/android/dynamicisland/island/source/CallSource;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/source/CallSource;->update(Ljava/util/List;)V

    .line 222
    return-void
.end method

.method public onOpenItem(Ldev/android/dynamicisland/island/model/IslandItem;Landroid/graphics/RectF;)V
    .registers 4

    .line 288
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->launcher:Ldev/android/dynamicisland/island/ItemLauncher;

    invoke-virtual {v0, p1, p2}, Ldev/android/dynamicisland/island/ItemLauncher;->open(Ldev/android/dynamicisland/island/model/IslandItem;Landroid/graphics/RectF;)V

    .line 289
    return-void
.end method

.method public onPeekClosed()V
    .registers 3

    .line 342
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/IslandPlacement;->window()Ldev/android/dynamicisland/island/window/IslandWindow;

    move-result-object v0

    .line 343
    if-eqz v0, :cond_11

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/window/IslandWindow;->isReplying()Z

    move-result v1

    if-eqz v1, :cond_11

    .line 344
    invoke-virtual {v0}, Ldev/android/dynamicisland/island/window/IslandWindow;->hideReply()V

    .line 346
    :cond_11
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v0, v0, Ldev/android/dynamicisland/island/IslandSources;->peeks:Ldev/android/dynamicisland/island/source/PeekSource;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/source/PeekSource;->showing()Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v0

    .line 347
    if-eqz v0, :cond_22

    .line 348
    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandController;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v1, v1, Ldev/android/dynamicisland/island/IslandSources;->peeks:Ldev/android/dynamicisland/island/source/PeekSource;

    invoke-virtual {v1, v0}, Ldev/android/dynamicisland/island/source/PeekSource;->dismiss(Ldev/android/dynamicisland/island/model/IslandItem;)V

    .line 350
    :cond_22
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/IslandController;->requestRefresh()V

    .line 351
    return-void
.end method

.method public onRestore()V
    .registers 2

    .line 389
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->ledger:Ldev/android/dynamicisland/island/ItemLedger;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/ItemLedger;->restore()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 390
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/IslandController;->requestRefresh()V

    .line 392
    :cond_b
    return-void
.end method

.method public onShadeDragEvent(Landroid/view/MotionEvent;)V
    .registers 3

    .line 377
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->shadeDrag:Ldev/android/dynamicisland/island/ShadeDragRelay;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/ShadeDragRelay;->move(Landroid/view/MotionEvent;)V

    .line 378
    return-void
.end method

.method public onShadeDragStart(FFJ)V
    .registers 6

    .line 372
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->shadeDrag:Ldev/android/dynamicisland/island/ShadeDragRelay;

    invoke-virtual {v0, p1, p2, p3, p4}, Ldev/android/dynamicisland/island/ShadeDragRelay;->start(FFJ)V

    .line 373
    return-void
.end method

.method public onShadeFade(FFFF)Z
    .registers 6

    .line 277
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/IslandPlacement;->window()Ldev/android/dynamicisland/island/window/IslandWindow;

    move-result-object v0

    .line 278
    if-eqz v0, :cond_10

    invoke-virtual {v0, p1, p2, p3, p4}, Ldev/android/dynamicisland/island/window/IslandWindow;->setSurfaceFade(FFFF)Z

    move-result p1

    if-eqz p1, :cond_10

    const/4 p1, 0x1

    goto :goto_11

    :cond_10
    const/4 p1, 0x0

    :goto_11
    return p1
.end method

.method public onStatusBarViewAttached(Landroid/view/View;)V
    .registers 3

    .line 163
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/IslandPlacement;->statusBar()Landroid/view/View;

    move-result-object v0

    if-ne v0, p1, :cond_9

    .line 164
    return-void

    .line 166
    :cond_9
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/IslandPlacement;->statusBarAttached(Landroid/view/View;)V

    .line 167
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/IslandController;->requestRefresh()V

    .line 168
    return-void
.end method

.method public onStatusBarViewDetached(Landroid/view/View;)V
    .registers 3

    .line 171
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/IslandPlacement;->statusBarDetached(Landroid/view/View;)V

    .line 172
    return-void
.end method

.method public onWindowConfigurationChanged()V
    .registers 4

    .line 413
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->main:Landroid/os/Handler;

    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Ldev/android/dynamicisland/island/IslandController$4;

    invoke-direct {v2, v1}, Ldev/android/dynamicisland/island/IslandController$4;-><init>(Ldev/android/dynamicisland/island/IslandPlacement;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 414
    return-void
.end method

.method public onWindowHeightNeeded(I)V
    .registers 3

    .line 401
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/IslandPlacement;->setNeededHeight(I)V

    .line 402
    return-void
.end method

.method public onWindowInsetsChanged()V
    .registers 2

    .line 418
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/IslandPlacement;->updateGeometry()V

    .line 419
    return-void
.end method

.method public peekHeadsUp(Landroid/service/notification/StatusBarNotification;)Z
    .registers 3

    .line 181
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->headsUp:Ldev/android/dynamicisland/island/HeadsUpTakeover;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/HeadsUpTakeover;->take(Landroid/service/notification/StatusBarNotification;)Z

    move-result p1

    return p1
.end method

.method public requestRefresh()V
    .registers 3

    .line 153
    invoke-static {}, Ldev/android/dynamicisland/island/NativeBridge;->shouldRun()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 154
    :cond_7
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandController;->main:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_1e

    .line 155
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->main:Landroid/os/Handler;

    new-instance v1, Ldev/android/dynamicisland/island/IslandController$0;

    invoke-direct {v1, p0}, Ldev/android/dynamicisland/island/IslandController$0;-><init>(Ldev/android/dynamicisland/island/IslandController;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2c

    .line 156
    :cond_1e
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/IslandController;->refreshPosted:Z

    if-nez v0, :cond_2c

    .line 157
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/IslandController;->refreshPosted:Z

    .line 158
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->main:Landroid/os/Handler;

    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandController;->refreshRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 160
    :cond_2c
    :goto_2c
    return-void
.end method

.method public setBarState(I)V
    .registers 3

    .line 249
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/IslandPlacement;->setBarState(I)V

    .line 250
    return-void
.end method

.method public setCallController(Ljava/lang/Object;)V
    .registers 3

    .line 230
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v0, v0, Ldev/android/dynamicisland/island/IslandSources;->oa:Ldev/android/dynamicisland/island/source/OaSource;

    iput-object p1, v0, Ldev/android/dynamicisland/island/source/OaSource;->callController:Ljava/lang/Object;

    .line 231
    return-void
.end method

.method public setCastBundle(Ljava/lang/Object;)V
    .registers 3

    .line 234
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v0, v0, Ldev/android/dynamicisland/island/IslandSources;->cast:Ldev/android/dynamicisland/island/source/CastSource;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/source/CastSource;->onBundle(Ljava/lang/Object;)V

    .line 235
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/IslandController;->requestRefresh()V

    .line 236
    return-void
.end method

.method public setCastController(Ljava/lang/Object;)V
    .registers 3

    .line 244
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v0, v0, Ldev/android/dynamicisland/island/IslandSources;->cast:Ldev/android/dynamicisland/island/source/CastSource;

    iput-object p1, v0, Ldev/android/dynamicisland/island/source/CastSource;->castController:Ljava/lang/Object;

    .line 245
    return-void
.end method

.method public setDozing(Z)V
    .registers 3

    .line 253
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/IslandPlacement;->setDozing(Z)V

    .line 254
    return-void
.end method

.method public setFlashlightController(Ljava/lang/Object;)V
    .registers 3

    .line 240
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->sources:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v0, v0, Ldev/android/dynamicisland/island/IslandSources;->torch:Ldev/android/dynamicisland/island/source/TorchSource;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/source/TorchSource;->setSamsungController(Ljava/lang/Object;)V

    .line 241
    return-void
.end method

.method public setOngoingActivityController(Ljava/lang/Object;)V
    .registers 3

    .line 225
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/IslandPlacement;->setOngoingActivityController(Ljava/lang/Object;)V

    .line 226
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/IslandController;->requestRefresh()V

    .line 227
    return-void
.end method

.method public setShadeExpansion(F)V
    .registers 3

    .line 262
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/IslandPlacement;->view()Ldev/android/dynamicisland/island/view/IslandView;

    move-result-object v0

    .line 263
    if-eqz v0, :cond_b

    .line 264
    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/view/IslandView;->setShadeFraction(F)V

    .line 266
    :cond_b
    return-void
.end method

.method public setStatusBarWindowState(I)V
    .registers 3

    .line 258
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->placement:Ldev/android/dynamicisland/island/IslandPlacement;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/IslandPlacement;->setStatusBarWindowState(I)V

    .line 259
    return-void
.end method

.method public start()V
    .registers 9

    .line 106
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->sources:Ldev/android/dynamicisland/island/IslandSources;

    new-instance v1, Ldev/android/dynamicisland/island/IslandController$0;

    invoke-direct {v1, p0}, Ldev/android/dynamicisland/island/IslandController$0;-><init>(Ldev/android/dynamicisland/island/IslandController;)V

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/IslandSources;->start(Ljava/lang/Runnable;)V

    .line 108
    new-instance v0, Ldev/android/dynamicisland/island/IslandController$10;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/island/IslandController$10;-><init>(Ldev/android/dynamicisland/island/IslandController;)V

    invoke-static {v0}, Ldev/android/dynamicisland/settings/ModuleSettings;->setOnSwitchesChanged(Ljava/lang/Runnable;)V

    .line 112
    new-instance v0, Ldev/android/dynamicisland/island/IslandController$11;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/island/IslandController$11;-><init>(Ldev/android/dynamicisland/island/IslandController;)V

    invoke-static {v0}, Ldev/android/dynamicisland/settings/ModuleSettings;->setOnPlacementChanged(Ljava/lang/Runnable;)V

    .line 117
    :try_start_1a
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->ctx:Landroid/content/Context;

    new-instance v1, Ldev/android/dynamicisland/island/IslandController$1;

    invoke-direct {v1, p0}, Ldev/android/dynamicisland/island/IslandController$1;-><init>(Ldev/android/dynamicisland/island/IslandController;)V

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.media.action.MICROPHONE_MUTE_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;
    :try_end_2c
    .catchall {:try_start_1a .. :try_end_2c} :catchall_2d

    .line 125
    goto :goto_33

    .line 123
    :catchall_2d
    move-exception v0

    .line 124
    const-string v1, "mute receiver failed"

    invoke-static {v1, v0}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 128
    :goto_33
    :try_start_33
    iget-object v2, p0, Ldev/android/dynamicisland/island/IslandController;->ctx:Landroid/content/Context;

    new-instance v3, Ldev/android/dynamicisland/island/IslandController$2;

    invoke-direct {v3, p0}, Ldev/android/dynamicisland/island/IslandController$2;-><init>(Ldev/android/dynamicisland/island/IslandController;)V

    new-instance v4, Landroid/content/IntentFilter;

    const-string v0, "dev.android.dynamicisland.action.PILL_PREVIEW"

    invoke-direct {v4, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v5, "android.permission.WRITE_SECURE_SETTINGS"

    iget-object v6, p0, Ldev/android/dynamicisland/island/IslandController;->main:Landroid/os/Handler;

    const/4 v7, 0x2

    invoke-virtual/range {v2 .. v7}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;
    :try_end_49
    .catchall {:try_start_33 .. :try_end_49} :catchall_4a

    .line 140
    goto :goto_50

    .line 138
    :catchall_4a
    move-exception v0

    .line 139
    const-string v1, "position preview receiver failed"

    invoke-static {v1, v0}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 142
    :goto_50
    :try_start_50
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController;->ctx:Landroid/content/Context;

    const-class v1, Landroid/media/AudioManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandController;->ctx:Landroid/content/Context;

    .line 143
    invoke-virtual {v1}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    new-instance v2, Ldev/android/dynamicisland/island/IslandController$12;

    invoke-direct {v2, p0}, Ldev/android/dynamicisland/island/IslandController$12;-><init>(Ldev/android/dynamicisland/island/IslandController;)V

    invoke-virtual {v0, v1, v2}, Landroid/media/AudioManager;->addOnCommunicationDeviceChangedListener(Ljava/util/concurrent/Executor;Landroid/media/AudioManager$OnCommunicationDeviceChangedListener;)V
    :try_end_68
    .catchall {:try_start_50 .. :try_end_68} :catchall_69

    .line 146
    goto :goto_6f

    .line 144
    :catchall_69
    move-exception v0

    .line 145
    const-string v1, "speaker listener failed"

    invoke-static {v1, v0}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 147
    :goto_6f
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/IslandController;->requestRefresh()V

    .line 149
    return-void
.end method
