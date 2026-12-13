.class public final Ldev/android/dynamicisland/island/NativeBridge;
.super Ljava/lang/Object;
.source "NativeBridge.java"


# static fields
.field private static final HIDDEN:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final KEY:Ljava/lang/String; = "unica_dynamic_island"

.field private static final LISTENING:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAIN:Landroid/os/Handler;

.field private static final SOURCES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static final SYNC:Ljava/lang/Runnable;

.field private static active:Z

.field private static boundBundle:Ljava/lang/Object;

.field private static boundOa:Ljava/lang/Object;

.field private static context:Landroid/content/Context;

.field private static controller:Ljava/lang/Object;

.field private static dataDirty:Z

.field private static enabled:Z

.field private static listBuilder:Ljava/lang/Object;

.field private static mediaStarted:Z

.field private static notificationFilter:Ljava/lang/Object;

.field private static posted:Z

.field private static rebuildPosted:Z

.field private static restoring:Z

.field private static statusBar:Landroid/view/View;


# direct methods
.method public static synthetic $r8$lambda$Q2c07iGXboLZtmARyzi_tq1_2cM()V
    .registers 0

    invoke-static {}, Ldev/android/dynamicisland/island/NativeBridge;->schedule()V

    return-void
.end method

.method public static synthetic $r8$lambda$i45eo9stdo0cURc2Q1WkEVf8wns()V
    .registers 0

    invoke-static {}, Ldev/android/dynamicisland/island/NativeBridge;->finishEnable()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smschedule()V
    .registers 0

    invoke-static {}, Ldev/android/dynamicisland/island/NativeBridge;->schedule()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 24
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldev/android/dynamicisland/island/NativeBridge;->MAIN:Landroid/os/Handler;

    .line 25
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/android/dynamicisland/island/NativeBridge;->SOURCES:Ljava/util/Map;

    .line 26
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/NativeBridge;->LISTENING:Ljava/util/Set;

    .line 27
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/android/dynamicisland/island/NativeBridge;->HIDDEN:Ljava/util/Map;

    .line 33
    const/4 v0, 0x1

    sput-boolean v0, Ldev/android/dynamicisland/island/NativeBridge;->dataDirty:Z

    .line 34
    new-instance v0, Ldev/android/dynamicisland/island/NativeBridge$8;

    invoke-direct {v0}, Ldev/android/dynamicisland/island/NativeBridge$8;-><init>()V

    sput-object v0, Ldev/android/dynamicisland/island/NativeBridge;->SYNC:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attached(Ljava/lang/Object;)V
    .registers 3

    .line 49
    :try_start_0
    const-string v0, "mView"

    invoke-static {p0, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 50
    instance-of v0, p0, Landroid/view/View;

    if-nez v0, :cond_b

    return-void

    .line 51
    :cond_b
    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->MAIN:Landroid/os/Handler;

    new-instance v1, Ldev/android/dynamicisland/island/NativeBridge$9;

    invoke-direct {v1, p0}, Ldev/android/dynamicisland/island/NativeBridge$9;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_15
    .catchall {:try_start_0 .. :try_end_15} :catchall_16

    .line 63
    goto :goto_1a

    :catchall_16
    move-exception p0

    invoke-static {p0}, Ldev/android/dynamicisland/island/NativeBridge;->fail(Ljava/lang/Throwable;)V

    .line 64
    :goto_1a
    return-void
.end method

.method public static capture(Ljava/lang/Object;)V
    .registers 3

    .line 39
    :try_start_0
    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->MAIN:Landroid/os/Handler;

    new-instance v1, Ldev/android/dynamicisland/island/NativeBridge$3;

    invoke-direct {v1, p0}, Ldev/android/dynamicisland/island/NativeBridge$3;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    .line 45
    goto :goto_11

    :catchall_b
    move-exception p0

    const-string v0, "capture"

    invoke-static {v0, p0}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 46
    :goto_11
    return-void
.end method

.method public static captureListBuilder(Ljava/lang/Object;)V
    .registers 1

    .line 195
    sput-object p0, Ldev/android/dynamicisland/island/NativeBridge;->listBuilder:Ljava/lang/Object;

    return-void
.end method

.method public static detached(Ljava/lang/Object;)V
    .registers 3

    .line 66
    const-string v0, "mView"

    invoke-static {p0, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 67
    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->MAIN:Landroid/os/Handler;

    new-instance v1, Ldev/android/dynamicisland/island/NativeBridge$5;

    invoke-direct {v1, p0}, Ldev/android/dynamicisland/island/NativeBridge$5;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 68
    return-void
.end method

.method public static exitTargets(Ljava/lang/Object;)Z
    .registers 4

    .line 191
    invoke-static {}, Ldev/android/dynamicisland/island/NativeBridge;->shouldReplace()Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_8

    return v0

    .line 192
    :cond_8
    :try_start_8
    sget-object p0, Ldev/android/dynamicisland/island/NativeBridge;->controller:Ljava/lang/Object;

    const-string v1, "onExitTargetsRequested"

    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {p0, v1, v2}, Ldev/android/dynamicisland/island/NativeBridge;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_11
    .catchall {:try_start_8 .. :try_end_11} :catchall_13

    const/4 p0, 0x1

    return p0

    .line 193
    :catchall_13
    move-exception p0

    invoke-static {p0}, Ldev/android/dynamicisland/island/NativeBridge;->fail(Ljava/lang/Throwable;)V

    return v0
.end method

.method public static fail(Ljava/lang/Throwable;)V
    .registers 2

    .line 256
    const-string v0, "Native island disabled after failure"

    invoke-static {v0, p0}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 258
    const/4 p0, 0x0

    sput-boolean p0, Ldev/android/dynamicisland/island/NativeBridge;->active:Z

    sput-boolean p0, Ldev/android/dynamicisland/island/NativeBridge;->enabled:Z

    .line 259
    sget-object p0, Ldev/android/dynamicisland/island/NativeBridge;->MAIN:Landroid/os/Handler;

    new-instance v0, Ldev/android/dynamicisland/island/NativeBridge$6;

    invoke-direct {v0}, Ldev/android/dynamicisland/island/NativeBridge$6;-><init>()V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 263
    return-void
.end method

.method private static finishEnable()V
    .registers 11

    .line 99
    sget-boolean v0, Ldev/android/dynamicisland/island/NativeBridge;->enabled:Z

    if-eqz v0, :cond_16d

    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->statusBar:Landroid/view/View;

    if-nez v0, :cond_a

    goto/16 :goto_16d

    .line 101
    :cond_a
    :try_start_a
    const-string v0, "OngoingActivityController"

    invoke-static {v0}, Ldev/android/dynamicisland/island/NativeBridge;->source(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "SamsungOngoingCallController"

    invoke-static {v1}, Ldev/android/dynamicisland/island/NativeBridge;->source(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 102
    const-string v2, "SamsungOngoingCastController"

    invoke-static {v2}, Ldev/android/dynamicisland/island/NativeBridge;->source(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "SamsungCastChipBundle"

    invoke-static {v3}, Ldev/android/dynamicisland/island/NativeBridge;->source(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 103
    const-string v4, "StatusBarStateControllerImpl"

    invoke-static {v4}, Ldev/android/dynamicisland/island/NativeBridge;->source(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    const-string v5, "ShadeExpansionStateManager"

    invoke-static {v5}, Ldev/android/dynamicisland/island/NativeBridge;->source(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 104
    const-string v6, "StatusBarWindowStateController"

    invoke-static {v6}, Ldev/android/dynamicisland/island/NativeBridge;->source(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 105
    if-eqz v0, :cond_160

    if-eqz v4, :cond_160

    if-eqz v5, :cond_160

    if-eqz v6, :cond_160

    .line 107
    const-string v7, "com.android.systemui.plugins.statusbar.StatusBarStateController$StateListener"

    const-string v8, "addCallback"

    invoke-static {v4, v7, v8}, Ldev/android/dynamicisland/island/NativeBridge;->listen(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    const-string v7, "com.android.systemui.shade.ShadeExpansionListener"

    const-string v8, "addExpansionListener"

    invoke-static {v5, v7, v8}, Ldev/android/dynamicisland/island/NativeBridge;->listen(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    invoke-static {v6}, Ldev/android/dynamicisland/island/NativeBridge;->listenWindow(Ljava/lang/Object;)V

    .line 110
    sget-boolean v7, Ldev/android/dynamicisland/island/NativeBridge;->active:Z

    .line 111
    if-eqz v7, :cond_55

    sget-object v8, Ldev/android/dynamicisland/island/NativeBridge;->boundOa:Ljava/lang/Object;

    if-eq v8, v0, :cond_62

    :cond_55
    sget-object v8, Ldev/android/dynamicisland/island/NativeBridge;->controller:Ljava/lang/Object;

    const-string v9, "setOngoingActivityController"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v8, v9, v10}, Ldev/android/dynamicisland/island/NativeBridge;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    sput-object v0, Ldev/android/dynamicisland/island/NativeBridge;->boundOa:Ljava/lang/Object;

    .line 112
    :cond_62
    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->controller:Ljava/lang/Object;

    const-string v8, "setCallController"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v8, v1}, Ldev/android/dynamicisland/island/NativeBridge;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 113
    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->controller:Ljava/lang/Object;

    const-string v1, "setCastController"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v1, v2}, Ldev/android/dynamicisland/island/NativeBridge;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    const/4 v0, 0x1

    if-eqz v3, :cond_90

    if-eqz v7, :cond_81

    sget-object v1, Ldev/android/dynamicisland/island/NativeBridge;->boundBundle:Ljava/lang/Object;

    if-eq v1, v3, :cond_90

    .line 115
    :cond_81
    sget-object v1, Ldev/android/dynamicisland/island/NativeBridge;->controller:Ljava/lang/Object;

    const-string v2, "setCastBundle"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v1, v2, v8}, Ldev/android/dynamicisland/island/NativeBridge;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    sput-object v3, Ldev/android/dynamicisland/island/NativeBridge;->boundBundle:Ljava/lang/Object;

    sput-boolean v0, Ldev/android/dynamicisland/island/NativeBridge;->dataDirty:Z

    .line 117
    :cond_90
    sget-object v1, Ldev/android/dynamicisland/island/NativeBridge;->controller:Ljava/lang/Object;

    const-string v2, "setBarState"

    const-string v3, "mState"

    invoke-static {v4, v3, v0}, Ldev/android/dynamicisland/xposed/Refl;->getInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v2, v3}, Ldev/android/dynamicisland/island/NativeBridge;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 118
    sget-object v1, Ldev/android/dynamicisland/island/NativeBridge;->controller:Ljava/lang/Object;

    const-string v2, "setDozing"

    const-string v3, "mIsDozing"

    invoke-static {v4, v3, v0}, Ldev/android/dynamicisland/xposed/Refl;->getBool(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v2, v3}, Ldev/android/dynamicisland/island/NativeBridge;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    sget-object v1, Ldev/android/dynamicisland/island/NativeBridge;->controller:Ljava/lang/Object;

    const-string v2, "setStatusBarWindowState"

    const-string v3, "windowState"

    const/4 v4, 0x2

    invoke-static {v6, v3, v4}, Ldev/android/dynamicisland/xposed/Refl;->getInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v2, v3}, Ldev/android/dynamicisland/island/NativeBridge;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    const-string v1, "fraction"

    invoke-static {v5, v1}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 121
    sget-object v2, Ldev/android/dynamicisland/island/NativeBridge;->controller:Ljava/lang/Object;

    const-string v3, "setShadeExpansion"

    instance-of v4, v1, Ljava/lang/Float;

    if-eqz v4, :cond_df

    goto :goto_e4

    :cond_df
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    :goto_e4
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v3, v1}, Ldev/android/dynamicisland/island/NativeBridge;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    sget-object v1, Ldev/android/dynamicisland/island/NativeBridge;->controller:Ljava/lang/Object;

    const-string v2, "onStatusBarViewAttached"

    sget-object v3, Ldev/android/dynamicisland/island/NativeBridge;->statusBar:Landroid/view/View;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v2, v3}, Ldev/android/dynamicisland/island/NativeBridge;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    sget-object v1, Ldev/android/dynamicisland/island/NativeBridge;->controller:Ljava/lang/Object;

    const-string v2, "placement"

    invoke-static {v1, v2}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 124
    const-string v2, "window"

    invoke-static {v1, v2}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 125
    if-eqz v1, :cond_158

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v3, "isAdded"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Object;

    invoke-static {v1, v3, v5}, Ldev/android/dynamicisland/island/NativeBridge;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_158

    .line 127
    sget-boolean v1, Ldev/android/dynamicisland/island/NativeBridge;->mediaStarted:Z

    if-nez v1, :cond_134

    .line 129
    sget-object v1, Ldev/android/dynamicisland/island/NativeBridge;->controller:Ljava/lang/Object;

    const-string v2, "sources"

    invoke-static {v1, v2}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "media"

    invoke-static {v1, v2}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 130
    const-string v2, "nativeResume"

    new-array v3, v4, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Ldev/android/dynamicisland/island/NativeBridge;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    sput-boolean v0, Ldev/android/dynamicisland/island/NativeBridge;->mediaStarted:Z

    .line 133
    :cond_134
    sput-boolean v0, Ldev/android/dynamicisland/island/NativeBridge;->active:Z

    .line 134
    invoke-static {}, Ldev/android/dynamicisland/island/NativeBridge;->hideStock()V

    .line 135
    sget-boolean v1, Ldev/android/dynamicisland/island/NativeBridge;->dataDirty:Z

    if-nez v1, :cond_13f

    if-nez v7, :cond_14a

    :cond_13f
    sget-object v1, Ldev/android/dynamicisland/island/NativeBridge;->controller:Ljava/lang/Object;

    const-string v2, "requestRefresh"

    new-array v3, v4, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Ldev/android/dynamicisland/island/NativeBridge;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    sput-boolean v4, Ldev/android/dynamicisland/island/NativeBridge;->dataDirty:Z

    .line 136
    :cond_14a
    if-nez v7, :cond_157

    sget-object v1, Ldev/android/dynamicisland/island/NativeBridge;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "unica_dynamic_island_state"

    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 137
    :cond_157
    goto :goto_16c

    .line 126
    :cond_158
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Island window did not attach"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 106
    :cond_160
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Required SystemUI controller unavailable"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_168
    .catchall {:try_start_a .. :try_end_168} :catchall_168

    .line 137
    :catchall_168
    move-exception v0

    invoke-static {v0}, Ldev/android/dynamicisland/island/NativeBridge;->fail(Ljava/lang/Throwable;)V

    .line 138
    :goto_16c
    return-void

    .line 99
    :cond_16d
    :goto_16d
    return-void
.end method

.method public static headsUp(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 5

    .line 217
    invoke-static {}, Ldev/android/dynamicisland/island/NativeBridge;->shouldReplace()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 218
    :cond_8
    sput-object p0, Ldev/android/dynamicisland/xposed/hooks/HeadsUpHooks;->manager:Ljava/lang/Object;

    .line 219
    const-string p0, "mSbn"

    invoke-static {p1, p0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 220
    instance-of p1, p0, Landroid/service/notification/StatusBarNotification;

    if-eqz p1, :cond_29

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->controller:Ljava/lang/Object;

    const-string v2, "peekHeadsUp"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, v2, p0}, Ldev/android/dynamicisland/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_29

    const/4 v1, 0x1

    :cond_29
    return v1
.end method

.method private static hide(Landroid/view/View;)V
    .registers 3

    .line 168
    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->HIDDEN:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->HIDDEN:Ljava/util/Map;

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 169
    :cond_15
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 170
    return-void
.end method

.method public static hideCapsule(Landroid/view/View;)Z
    .registers 2

    .line 166
    const/4 v0, 0x0

    invoke-static {p0, v0}, Ldev/android/dynamicisland/island/NativeBridge;->hideView(Landroid/view/View;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static hideNotification(Ljava/lang/Object;)Z
    .registers 5

    .line 212
    invoke-static {}, Ldev/android/dynamicisland/island/NativeBridge;->shouldReplace()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 213
    :cond_8
    const-string v0, "mSbn"

    invoke-static {p0, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 214
    instance-of v0, p0, Landroid/service/notification/StatusBarNotification;

    if-eqz v0, :cond_2d

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v2, Ldev/android/dynamicisland/island/NativeBridge;->controller:Ljava/lang/Object;

    check-cast p0, Landroid/service/notification/StatusBarNotification;

    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v3, "hidesOriginal"

    invoke-static {v2, v3, p0}, Ldev/android/dynamicisland/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2d

    const/4 v1, 0x1

    :cond_2d
    return v1
.end method

.method public static hideParent(Ljava/lang/Object;)Z
    .registers 5

    .line 182
    invoke-static {}, Ldev/android/dynamicisland/island/NativeBridge;->shouldReplace()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 184
    :cond_8
    :try_start_8
    const-string v0, "mParentView"

    invoke-static {p0, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v2, v0, Landroid/view/View;

    if-eqz v2, :cond_17

    check-cast v0, Landroid/view/View;

    invoke-static {v0}, Ldev/android/dynamicisland/island/NativeBridge;->hide(Landroid/view/View;)V

    .line 185
    :cond_17
    const-string v0, "showingOAChip"

    invoke-static {p0, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 186
    if-eqz p0, :cond_2b

    const-string v0, "updateState"

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 v3, 0x0

    filled-new-array {v3, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {p0, v0, v2}, Ldev/android/dynamicisland/island/NativeBridge;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2b
    .catchall {:try_start_8 .. :try_end_2b} :catchall_2d

    .line 187
    :cond_2b
    const/4 p0, 0x1

    return p0

    .line 188
    :catchall_2d
    move-exception p0

    invoke-static {p0}, Ldev/android/dynamicisland/island/NativeBridge;->fail(Ljava/lang/Throwable;)V

    return v1
.end method

.method private static hideStock()V
    .registers 6

    .line 172
    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->statusBar:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    .line 173
    :cond_5
    const-string v0, "samsung_ongoing_cast_chip"

    const-string v1, "ongoing_call_chip"

    const-string v2, "ongoing_activity_capsule"

    const-string v3, "samsung_ongoing_activity_chip_container"

    const-string v4, "samsung_status_bar_chips_container"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_14
    const/4 v2, 0x5

    if-ge v1, v2, :cond_39

    aget-object v2, v0, v1

    .line 175
    sget-object v3, Ldev/android/dynamicisland/island/NativeBridge;->statusBar:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "id"

    const-string v5, "com.android.systemui"

    invoke-virtual {v3, v2, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 176
    if-nez v2, :cond_2b

    const/4 v2, 0x0

    goto :goto_31

    :cond_2b
    sget-object v3, Ldev/android/dynamicisland/island/NativeBridge;->statusBar:Landroid/view/View;

    invoke-virtual {v3, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    :goto_31
    if-eqz v2, :cond_36

    invoke-static {v2}, Ldev/android/dynamicisland/island/NativeBridge;->hide(Landroid/view/View;)V

    .line 173
    :cond_36
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 178
    :cond_39
    const-string v0, "OngoingActivityController"

    invoke-static {v0}, Ldev/android/dynamicisland/island/NativeBridge;->source(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "mParentView"

    invoke-static {v0, v1}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 179
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_4e

    check-cast v0, Landroid/view/View;

    invoke-static {v0}, Ldev/android/dynamicisland/island/NativeBridge;->hide(Landroid/view/View;)V

    .line 180
    :cond_4e
    return-void
.end method

.method public static hideView(Landroid/view/View;Ljava/lang/Object;)Z
    .registers 5

    .line 157
    invoke-static {}, Ldev/android/dynamicisland/island/NativeBridge;->shouldReplace()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5f

    if-eqz p0, :cond_5f

    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->context:Landroid/content/Context;

    if-nez v0, :cond_e

    goto :goto_5f

    .line 159
    :cond_e
    :try_start_e
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v0
    :try_end_1a
    .catchall {:try_start_e .. :try_end_1a} :catchall_5d

    .line 160
    const-string v2, "samsung_ongoing_activity_chip_container"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_43

    const-string v2, "samsung_status_bar_chips_container"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_43

    .line 161
    const-string v2, "samsung_ongoing_cast_chip"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_43

    const-string v2, "ongoing_call_chip"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_43

    .line 162
    const-string v2, "ongoing_activity_capsule"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    return v1

    .line 163
    :cond_43
    if-eqz p1, :cond_58

    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->HIDDEN:Ljava/util/Map;

    const-string v1, "visibility"

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v2

    invoke-static {p1, v1, v2}, Ldev/android/dynamicisland/xposed/Refl;->getInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    :cond_58
    invoke-static {p0}, Ldev/android/dynamicisland/island/NativeBridge;->hide(Landroid/view/View;)V

    const/4 p0, 0x1

    return p0

    .line 159
    :catchall_5d
    move-exception p0

    return v1

    .line 157
    :cond_5f
    :goto_5f
    return v1
.end method

.method private static varargs invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 78
    if-eqz p0, :cond_37

    .line 79
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    array-length v1, p2

    invoke-static {v0, p1, v1}, Ldev/android/dynamicisland/xposed/Refl;->method(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 80
    if-eqz v0, :cond_12

    .line 81
    invoke-virtual {v0, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 80
    :cond_12
    new-instance p2, Ljava/lang/NoSuchMethodException;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "#"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 78
    :cond_37
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Missing receiver for "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$attached$2(Ljava/lang/Object;)V
    .registers 4

    .line 52
    check-cast p0, Landroid/view/View;

    .line 53
    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->statusBar:Landroid/view/View;

    if-eqz v0, :cond_d

    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->statusBar:Landroid/view/View;

    if-eq v0, p0, :cond_d

    invoke-static {}, Ldev/android/dynamicisland/island/NativeBridge;->stop()V

    .line 54
    :cond_d
    sput-object p0, Ldev/android/dynamicisland/island/NativeBridge;->statusBar:Landroid/view/View;

    .line 55
    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->context:Landroid/content/Context;

    if-nez v0, :cond_39

    .line 56
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Ldev/android/dynamicisland/island/NativeBridge;->context:Landroid/content/Context;

    .line 57
    sget-object p0, Ldev/android/dynamicisland/island/NativeBridge;->context:Landroid/content/Context;

    invoke-static {p0}, Ldev/android/dynamicisland/settings/GlobalPrefs;->bind(Landroid/content/Context;)V

    .line 58
    sget-object p0, Ldev/android/dynamicisland/island/NativeBridge;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "unica_dynamic_island"

    invoke-static {v0}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    new-instance v1, Ldev/android/dynamicisland/island/NativeBridge$1;

    sget-object v2, Ldev/android/dynamicisland/island/NativeBridge;->MAIN:Landroid/os/Handler;

    invoke-direct {v1, v2}, Ldev/android/dynamicisland/island/NativeBridge$1;-><init>(Landroid/os/Handler;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 61
    :cond_39
    invoke-static {}, Ldev/android/dynamicisland/island/NativeBridge;->schedule()V

    .line 62
    return-void
.end method

.method static synthetic lambda$capture$1(Ljava/lang/Object;)V
    .registers 3

    .line 40
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StatusBarWindowStateController"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 41
    const-string v0, "displayId"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Ldev/android/dynamicisland/xposed/Refl;->getInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_1a

    return-void

    .line 42
    :cond_1a
    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->SOURCES:Ljava/util/Map;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    const/4 p0, 0x1

    sput-boolean p0, Ldev/android/dynamicisland/island/NativeBridge;->dataDirty:Z

    .line 44
    invoke-static {}, Ldev/android/dynamicisland/island/NativeBridge;->schedule()V

    .line 45
    return-void
.end method

.method static synthetic lambda$detached$3(Ljava/lang/Object;)V
    .registers 2

    .line 67
    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->statusBar:Landroid/view/View;

    if-ne p0, v0, :cond_a

    invoke-static {}, Ldev/android/dynamicisland/island/NativeBridge;->stop()V

    const/4 p0, 0x0

    sput-object p0, Ldev/android/dynamicisland/island/NativeBridge;->statusBar:Landroid/view/View;

    :cond_a
    return-void
.end method

.method static synthetic lambda$fail$7()V
    .registers 3

    .line 260
    :try_start_0
    invoke-static {}, Ldev/android/dynamicisland/island/NativeBridge;->stop()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    goto :goto_a

    :catchall_4
    move-exception v0

    const-string v1, "cleanup"

    invoke-static {v1, v0}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 261
    :goto_a
    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->context:Landroid/content/Context;

    if-eqz v0, :cond_1a

    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "unica_dynamic_island"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 262
    :cond_1a
    return-void
.end method

.method static synthetic lambda$listen$4(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 144
    sget-boolean p0, Ldev/android/dynamicisland/island/NativeBridge;->enabled:Z

    if-eqz p0, :cond_7

    invoke-static {}, Ldev/android/dynamicisland/island/NativeBridge;->schedule()V

    :cond_7
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$listenWindow$5(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 153
    sget-boolean p0, Ldev/android/dynamicisland/island/NativeBridge;->enabled:Z

    if-eqz p0, :cond_7

    invoke-static {}, Ldev/android/dynamicisland/island/NativeBridge;->schedule()V

    :cond_7
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$rebuildNotifications$6()V
    .registers 3

    .line 209
    const/4 v0, 0x0

    sput-boolean v0, Ldev/android/dynamicisland/island/NativeBridge;->rebuildPosted:Z

    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->notificationFilter:Ljava/lang/Object;

    const-string v1, "native island update"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "invalidateList"

    invoke-static {v0, v2, v1}, Ldev/android/dynamicisland/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static synthetic lambda$static$0()V
    .registers 1

    .line 34
    const/4 v0, 0x0

    sput-boolean v0, Ldev/android/dynamicisland/island/NativeBridge;->posted:Z

    invoke-static {}, Ldev/android/dynamicisland/island/NativeBridge;->sync()V

    return-void
.end method

.method private static listen(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 140
    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->LISTENING:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 141
    :cond_9
    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 142
    new-instance v0, Ldev/android/dynamicisland/island/NativeBridge$10;

    invoke-direct {v0}, Ldev/android/dynamicisland/island/NativeBridge$10;-><init>()V

    invoke-static {p1, v0}, Ldev/android/dynamicisland/xposed/Refl;->proxy(Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1

    .line 146
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p2, p1}, Ldev/android/dynamicisland/island/NativeBridge;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Ldev/android/dynamicisland/island/NativeBridge;->LISTENING:Ljava/util/Set;

    invoke-interface {p1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 147
    return-void
.end method

.method private static listenWindow(Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 149
    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->LISTENING:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 150
    :cond_9
    const-string v0, "listeners"

    invoke-static {p0, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 151
    instance-of v1, v0, Ljava/util/Set;

    if-eqz v1, :cond_34

    .line 152
    sget-object v1, Ldev/android/dynamicisland/island/NativeBridge;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    const-string v2, "com.android.systemui.statusbar.window.StatusBarWindowStateListener"

    const/4 v3, 0x0

    invoke-static {v2, v3, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 153
    check-cast v0, Ljava/util/Set;

    new-instance v2, Ldev/android/dynamicisland/island/NativeBridge$7;

    invoke-direct {v2}, Ldev/android/dynamicisland/island/NativeBridge$7;-><init>()V

    invoke-static {v1, v2}, Ldev/android/dynamicisland/xposed/Refl;->proxy(Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 154
    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->LISTENING:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 155
    return-void

    .line 151
    :cond_34
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Window listeners changed"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static notifications(Ljava/lang/Object;Ljava/util/Collection;Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/Collection<",
            "*>;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 198
    sget-boolean v0, Ldev/android/dynamicisland/island/NativeBridge;->enabled:Z

    if-eqz v0, :cond_59

    const-string v0, "mNotifPreGroupFilters"

    invoke-static {p0, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eq p2, p0, :cond_d

    goto :goto_59

    .line 200
    :cond_d
    :try_start_d
    instance-of p0, p2, Ljava/util/List;

    if-eqz p0, :cond_23

    move-object p0, p2

    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_23

    check-cast p2, Ljava/util/List;

    const/4 p0, 0x0

    invoke-interface {p2, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    sput-object p0, Ldev/android/dynamicisland/island/NativeBridge;->notificationFilter:Ljava/lang/Object;

    .line 201
    :cond_23
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 202
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2c
    :goto_2c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_46

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    const-string v0, "mSbn"

    invoke-static {p2, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    instance-of v0, p2, Landroid/service/notification/StatusBarNotification;

    if-eqz v0, :cond_2c

    check-cast p2, Landroid/service/notification/StatusBarNotification;

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2c

    .line 203
    :cond_46
    sget-object p1, Ldev/android/dynamicisland/island/NativeBridge;->controller:Ljava/lang/Object;

    const-string p2, "onNotificationsSnapshot"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p1, p2, p0}, Ldev/android/dynamicisland/island/NativeBridge;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_51
    .catchall {:try_start_d .. :try_end_51} :catchall_52

    .line 204
    goto :goto_58

    :catchall_52
    move-exception p0

    const-string p1, "native notifications"

    invoke-static {p1, p0}, Ldev/android/dynamicisland/xposed/XLog;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 205
    :goto_58
    return-void

    .line 198
    :cond_59
    :goto_59
    return-void
.end method

.method public static pinStatus(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 223
    if-eqz p2, :cond_27

    const-string v0, "PinnedBySystem"

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    const-string v0, "mEntry"

    invoke-static {p1, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Ldev/android/dynamicisland/island/NativeBridge;->headsUp(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_27

    .line 224
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "NotPinned"

    invoke-static {p0, p1}, Ldev/android/dynamicisland/xposed/Refl;->getStatic(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_27

    return-object p0

    .line 226
    :cond_27
    return-object p2
.end method

.method public static rebuildNotifications()V
    .registers 2

    .line 208
    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->notificationFilter:Ljava/lang/Object;

    if-eqz v0, :cond_17

    sget-boolean v0, Ldev/android/dynamicisland/island/NativeBridge;->rebuildPosted:Z

    if-eqz v0, :cond_9

    goto :goto_17

    :cond_9
    const/4 v0, 0x1

    sput-boolean v0, Ldev/android/dynamicisland/island/NativeBridge;->rebuildPosted:Z

    .line 209
    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->MAIN:Landroid/os/Handler;

    new-instance v1, Ldev/android/dynamicisland/island/NativeBridge$4;

    invoke-direct {v1}, Ldev/android/dynamicisland/island/NativeBridge$4;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 210
    return-void

    .line 208
    :cond_17
    :goto_17
    return-void
.end method

.method public static refresh()V
    .registers 1

    .line 69
    sget-boolean v0, Ldev/android/dynamicisland/island/NativeBridge;->enabled:Z

    if-eqz v0, :cond_e

    sget-boolean v0, Ldev/android/dynamicisland/island/NativeBridge;->restoring:Z

    if-nez v0, :cond_e

    const/4 v0, 0x1

    sput-boolean v0, Ldev/android/dynamicisland/island/NativeBridge;->dataDirty:Z

    invoke-static {}, Ldev/android/dynamicisland/island/NativeBridge;->schedule()V

    :cond_e
    return-void
.end method

.method private static schedule()V
    .registers 2

    .line 71
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    sget-object v1, Ldev/android/dynamicisland/island/NativeBridge;->MAIN:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_17

    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->MAIN:Landroid/os/Handler;

    new-instance v1, Ldev/android/dynamicisland/island/NativeBridge$0;

    invoke-direct {v1}, Ldev/android/dynamicisland/island/NativeBridge$0;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 72
    :cond_17
    sget-boolean v0, Ldev/android/dynamicisland/island/NativeBridge;->posted:Z

    if-nez v0, :cond_25

    const/4 v0, 0x1

    sput-boolean v0, Ldev/android/dynamicisland/island/NativeBridge;->posted:Z

    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/android/dynamicisland/island/NativeBridge;->SYNC:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 73
    :cond_25
    return-void
.end method

.method public static shouldReplace()Z
    .registers 1

    .line 75
    sget-boolean v0, Ldev/android/dynamicisland/island/NativeBridge;->active:Z

    if-eqz v0, :cond_a

    sget-boolean v0, Ldev/android/dynamicisland/island/NativeBridge;->restoring:Z

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public static shouldRun()Z
    .registers 1

    .line 74
    sget-boolean v0, Ldev/android/dynamicisland/island/NativeBridge;->enabled:Z

    return v0
.end method

.method public static snapshot(Ljava/util/Collection;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 196
    sget-object p1, Ldev/android/dynamicisland/island/NativeBridge;->listBuilder:Ljava/lang/Object;

    invoke-static {p1, p0, p2}, Ldev/android/dynamicisland/island/NativeBridge;->notifications(Ljava/lang/Object;Ljava/util/Collection;Ljava/lang/Object;)V

    return-void
.end method

.method private static source(Ljava/lang/String;)Ljava/lang/Object;
    .registers 2

    .line 76
    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->SOURCES:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static stop()V
    .registers 6

    .line 229
    const/4 v0, 0x0

    .line 233
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 229
    sput-boolean v0, Ldev/android/dynamicisland/island/NativeBridge;->active:Z

    sput-boolean v0, Ldev/android/dynamicisland/island/NativeBridge;->enabled:Z

    .line 230
    sget-object v2, Ldev/android/dynamicisland/island/NativeBridge;->controller:Ljava/lang/Object;

    if-eqz v2, :cond_75

    .line 231
    sget-object v2, Ldev/android/dynamicisland/island/NativeBridge;->controller:Ljava/lang/Object;

    const-string v3, "main"

    invoke-static {v2, v3}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 232
    instance-of v3, v2, Landroid/os/Handler;

    if-eqz v3, :cond_1f

    check-cast v2, Landroid/os/Handler;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 233
    :cond_1f
    sget-object v2, Ldev/android/dynamicisland/island/NativeBridge;->controller:Ljava/lang/Object;

    const-string v3, "refreshPosted"

    invoke-static {v2, v3, v1}, Ldev/android/dynamicisland/xposed/Refl;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 234
    sget-object v2, Ldev/android/dynamicisland/island/NativeBridge;->controller:Ljava/lang/Object;

    const-string v3, "placement"

    invoke-static {v2, v3}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 235
    const-string v4, "revealPending"

    invoke-static {v2, v4, v1}, Ldev/android/dynamicisland/xposed/Refl;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 236
    sget-object v2, Ldev/android/dynamicisland/island/NativeBridge;->controller:Ljava/lang/Object;

    sget-object v4, Ldev/android/dynamicisland/island/NativeBridge;->statusBar:Landroid/view/View;

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "onStatusBarViewDetached"

    invoke-static {v2, v5, v4}, Ldev/android/dynamicisland/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 237
    sget-object v2, Ldev/android/dynamicisland/island/NativeBridge;->controller:Ljava/lang/Object;

    invoke-static {v2, v3}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "nativeStop"

    new-array v4, v0, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Ldev/android/dynamicisland/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 239
    sget-object v2, Ldev/android/dynamicisland/island/NativeBridge;->controller:Ljava/lang/Object;

    const-string v3, "audio"

    invoke-static {v2, v3}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "setActive"

    invoke-static {v2, v4, v3}, Ldev/android/dynamicisland/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 240
    sget-object v2, Ldev/android/dynamicisland/island/NativeBridge;->controller:Ljava/lang/Object;

    const-string v3, "sources"

    invoke-static {v2, v3}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "media"

    invoke-static {v2, v3}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 241
    const-string v3, "nativePause"

    new-array v4, v0, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Ldev/android/dynamicisland/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    sput-boolean v0, Ldev/android/dynamicisland/island/NativeBridge;->mediaStarted:Z

    .line 243
    :cond_75
    const/4 v2, 0x1

    sput-boolean v2, Ldev/android/dynamicisland/island/NativeBridge;->restoring:Z

    .line 245
    :try_start_78
    new-instance v2, Ljava/util/ArrayList;

    sget-object v3, Ldev/android/dynamicisland/island/NativeBridge;->HIDDEN:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_87
    :goto_87
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_ad

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_87

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v4, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_87

    .line 246
    :cond_ad
    sget-object v2, Ldev/android/dynamicisland/island/NativeBridge;->HIDDEN:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 247
    const-string v2, "OngoingActivityController"

    invoke-static {v2}, Ldev/android/dynamicisland/island/NativeBridge;->source(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 248
    const-string v3, "updateParentViewVisibility"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v3, v1}, Ldev/android/dynamicisland/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 249
    const-string v1, "sendChipInfoForAppExitAnimation"

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {v2, v1, v3}, Ldev/android/dynamicisland/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 250
    const-string v1, "SamsungOngoingCallController"

    invoke-static {v1}, Ldev/android/dynamicisland/island/NativeBridge;->source(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "updateChip"

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Ldev/android/dynamicisland/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 251
    invoke-static {}, Ldev/android/dynamicisland/island/NativeBridge;->rebuildNotifications()V
    :try_end_d8
    .catchall {:try_start_78 .. :try_end_d8} :catchall_ea

    .line 252
    sput-boolean v0, Ldev/android/dynamicisland/island/NativeBridge;->restoring:Z

    .line 253
    sget-object v1, Ldev/android/dynamicisland/island/NativeBridge;->context:Landroid/content/Context;

    if-eqz v1, :cond_e9

    sget-object v1, Ldev/android/dynamicisland/island/NativeBridge;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "unica_dynamic_island_state"

    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 254
    :cond_e9
    return-void

    .line 252
    :catchall_ea
    move-exception v1

    sput-boolean v0, Ldev/android/dynamicisland/island/NativeBridge;->restoring:Z

    throw v1
.end method

.method private static sync()V
    .registers 7

    .line 85
    :try_start_0
    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->context:Landroid/content/Context;

    if-eqz v0, :cond_72

    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->statusBar:Landroid/view/View;

    if-eqz v0, :cond_72

    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->statusBar:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_72

    .line 86
    :cond_11
    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "unica_dynamic_island"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_23

    move v0, v1

    goto :goto_24

    :cond_23
    move v0, v2

    .line 87
    :goto_24
    if-nez v0, :cond_32

    sget-boolean v0, Ldev/android/dynamicisland/island/NativeBridge;->enabled:Z

    if-nez v0, :cond_2e

    sget-boolean v0, Ldev/android/dynamicisland/island/NativeBridge;->active:Z

    if-eqz v0, :cond_31

    :cond_2e
    invoke-static {}, Ldev/android/dynamicisland/island/NativeBridge;->stop()V

    :cond_31
    return-void

    .line 88
    :cond_32
    sput-boolean v1, Ldev/android/dynamicisland/island/NativeBridge;->enabled:Z

    .line 89
    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 90
    sget-object v3, Ldev/android/dynamicisland/island/NativeBridge;->controller:Ljava/lang/Object;

    if-nez v3, :cond_6d

    .line 91
    const-string v3, "dev.android.dynamicisland.island.IslandController"

    invoke-static {v3, v1, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 92
    const-string v4, "init"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Class;

    const-class v6, Landroid/content/Context;

    aput-object v6, v5, v2

    const-class v2, Ljava/lang/ClassLoader;

    aput-object v2, v5, v1

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sget-object v2, Ldev/android/dynamicisland/island/NativeBridge;->context:Landroid/content/Context;

    filled-new-array {v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/NativeBridge;->controller:Ljava/lang/Object;

    .line 94
    sget-object v0, Ldev/android/dynamicisland/island/NativeBridge;->MAIN:Landroid/os/Handler;

    new-instance v1, Ldev/android/dynamicisland/island/NativeBridge$2;

    invoke-direct {v1}, Ldev/android/dynamicisland/island/NativeBridge$2;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_70

    .line 95
    :cond_6d
    invoke-static {}, Ldev/android/dynamicisland/island/NativeBridge;->finishEnable()V
    :try_end_70
    .catchall {:try_start_0 .. :try_end_70} :catchall_73

    :goto_70
    nop

    .line 96
    goto :goto_77

    .line 85
    :cond_72
    :goto_72
    return-void

    .line 96
    :catchall_73
    move-exception v0

    invoke-static {v0}, Ldev/android/dynamicisland/island/NativeBridge;->fail(Ljava/lang/Throwable;)V

    .line 97
    :goto_77
    return-void
.end method
