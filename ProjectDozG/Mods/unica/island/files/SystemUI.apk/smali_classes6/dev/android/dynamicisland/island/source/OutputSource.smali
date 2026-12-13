.class public final Ldev/android/dynamicisland/island/source/OutputSource;
.super Ljava/lang/Object;
.source "OutputSource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/island/source/OutputSource$Output;
    }
.end annotation


# static fields
.field private static final MAX_AGE_MS:J = 0x2710L


# instance fields
.field private cached:Ldev/android/dynamicisland/island/source/OutputSource$Output;

.field private cachedAt:J

.field private final ctx:Landroid/content/Context;

.field private final main:Landroid/os/Handler;

.field private final onChanged:Ljava/lang/Runnable;

.field private final probe:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Ldev/android/dynamicisland/island/source/OutputSource$Output;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$minvalidate(Ldev/android/dynamicisland/island/source/OutputSource;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/island/source/OutputSource;->invalidate()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .registers 5

    .line 54
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Ldev/android/dynamicisland/island/source/OutputSource;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;Ljava/util/function/Supplier;)V

    .line 55
    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;Ljava/util/function/Supplier;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/os/Handler;",
            "Ljava/lang/Runnable;",
            "Ljava/util/function/Supplier<",
            "Ldev/android/dynamicisland/island/source/OutputSource$Output;",
            ">;)V"
        }
    .end annotation

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    const-wide/16 v0, -0x2710

    iput-wide v0, p0, Ldev/android/dynamicisland/island/source/OutputSource;->cachedAt:J

    .line 59
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/OutputSource;->ctx:Landroid/content/Context;

    .line 60
    iput-object p2, p0, Ldev/android/dynamicisland/island/source/OutputSource;->main:Landroid/os/Handler;

    .line 61
    iput-object p3, p0, Ldev/android/dynamicisland/island/source/OutputSource;->onChanged:Ljava/lang/Runnable;

    .line 62
    iput-object p4, p0, Ldev/android/dynamicisland/island/source/OutputSource;->probe:Ljava/util/function/Supplier;

    .line 63
    return-void
.end method

.method private bluetooth(Ljava/lang/String;)Ldev/android/dynamicisland/island/source/OutputSource$Output;
    .registers 10

    .line 148
    sget-object v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->HEADPHONES:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    .line 149
    nop

    .line 151
    const/4 v1, -0x1

    :try_start_4
    iget-object v2, p0, Ldev/android/dynamicisland/island/source/OutputSource;->ctx:Landroid/content/Context;

    const-class v3, Landroid/bluetooth/BluetoothManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/bluetooth/BluetoothManager;

    invoke-virtual {v2}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v2

    .line 152
    if-nez v2, :cond_16

    const/4 v2, 0x0

    goto :goto_1a

    :cond_16
    invoke-virtual {v2}, Landroid/bluetooth/BluetoothAdapter;->getBondedDevices()Ljava/util/Set;

    move-result-object v2

    .line 153
    :goto_1a
    if-eqz v2, :cond_80

    .line 154
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_20
    :goto_20
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_80

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/bluetooth/BluetoothDevice;

    .line 155
    invoke-virtual {v3}, Landroid/bluetooth/BluetoothDevice;->getAlias()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_37

    invoke-virtual {v3}, Landroid/bluetooth/BluetoothDevice;->getAlias()Ljava/lang/String;

    move-result-object v4

    goto :goto_3b

    :cond_37
    invoke-virtual {v3}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v4

    .line 156
    :goto_3b
    if-eqz v4, :cond_20

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_20

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v5, "isConnected"

    const/4 v6, 0x0

    new-array v7, v6, [Ljava/lang/Object;

    invoke-static {v3, v5, v7}, Ldev/android/dynamicisland/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_55

    .line 157
    goto :goto_20

    .line 159
    :cond_55
    const-string v2, "getBatteryLevel"

    new-array v4, v6, [Ljava/lang/Object;

    invoke-static {v3, v2, v4}, Ldev/android/dynamicisland/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 160
    instance-of v4, v2, Ljava/lang/Integer;

    if-eqz v4, :cond_70

    move-object v4, v2

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ltz v4, :cond_70

    .line 161
    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 163
    :cond_70
    invoke-virtual {v3}, Landroid/bluetooth/BluetoothDevice;->getBluetoothClass()Landroid/bluetooth/BluetoothClass;

    move-result-object v2

    .line 164
    if-eqz v2, :cond_80

    invoke-virtual {v2}, Landroid/bluetooth/BluetoothClass;->getDeviceClass()I

    move-result v2

    const/16 v3, 0x414

    if-ne v2, v3, :cond_80

    .line 165
    sget-object v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->SPEAKER:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;
    :try_end_80
    .catchall {:try_start_4 .. :try_end_80} :catchall_81

    .line 172
    :cond_80
    goto :goto_87

    .line 170
    :catchall_81
    move-exception v2

    .line 171
    const-string v3, "OutputSource.bluetooth"

    invoke-static {v3, v2}, Ldev/android/dynamicisland/xposed/XLog;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 173
    :goto_87
    new-instance v2, Ldev/android/dynamicisland/island/source/OutputSource$Output;

    invoke-direct {v2, p1, v0, v1}, Ldev/android/dynamicisland/island/source/OutputSource$Output;-><init>(Ljava/lang/String;Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;I)V

    return-object v2
.end method

.method private invalidate()V
    .registers 3

    .line 101
    const-wide/16 v0, -0x2710

    iput-wide v0, p0, Ldev/android/dynamicisland/island/source/OutputSource;->cachedAt:J

    .line 102
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OutputSource;->onChanged:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 103
    return-void
.end method

.method private lookup()Ldev/android/dynamicisland/island/source/OutputSource$Output;
    .registers 5

    .line 123
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OutputSource;->ctx:Landroid/content/Context;

    invoke-static {v0}, Landroid/media/MediaRouter2;->getInstance(Landroid/content/Context;)Landroid/media/MediaRouter2;

    move-result-object v0

    .line 124
    invoke-virtual {v0}, Landroid/media/MediaRouter2;->getSystemController()Landroid/media/MediaRouter2$RoutingController;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaRouter2$RoutingController;->getSelectedRoutes()Ljava/util/List;

    move-result-object v0

    .line 125
    const/4 v1, 0x0

    if-eqz v0, :cond_4d

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_18

    goto :goto_4d

    .line 128
    :cond_18
    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/MediaRoute2Info;

    .line 129
    invoke-virtual {v0}, Landroid/media/MediaRoute2Info;->getType()I

    move-result v2

    .line 130
    invoke-virtual {v0}, Landroid/media/MediaRoute2Info;->getName()Ljava/lang/CharSequence;

    move-result-object v3

    if-nez v3, :cond_2b

    move-object v0, v1

    goto :goto_33

    :cond_2b
    invoke-virtual {v0}, Landroid/media/MediaRoute2Info;->getName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 131
    :goto_33
    const/4 v3, -0x1

    sparse-switch v2, :sswitch_data_4e

    .line 143
    new-instance v1, Ldev/android/dynamicisland/island/source/OutputSource$Output;

    sget-object v2, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->SPEAKER:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    invoke-direct {v1, v0, v2, v3}, Ldev/android/dynamicisland/island/source/OutputSource$Output;-><init>(Ljava/lang/String;Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;I)V

    return-object v1

    .line 137
    :sswitch_3f
    invoke-direct {p0, v0}, Ldev/android/dynamicisland/island/source/OutputSource;->bluetooth(Ljava/lang/String;)Ldev/android/dynamicisland/island/source/OutputSource$Output;

    move-result-object v0

    return-object v0

    .line 141
    :sswitch_44
    new-instance v1, Ldev/android/dynamicisland/island/source/OutputSource$Output;

    sget-object v2, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->HEADPHONES:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    invoke-direct {v1, v0, v2, v3}, Ldev/android/dynamicisland/island/source/OutputSource$Output;-><init>(Ljava/lang/String;Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;I)V

    return-object v1

    .line 133
    :sswitch_4c
    return-object v1

    .line 126
    :cond_4d
    :goto_4d
    return-object v1

    :sswitch_data_4e
    .sparse-switch
        0x2 -> :sswitch_4c
        0x3 -> :sswitch_44
        0x4 -> :sswitch_44
        0x8 -> :sswitch_3f
        0x16 -> :sswitch_44
        0x17 -> :sswitch_3f
        0x1a -> :sswitch_3f
    .end sparse-switch
.end method


# virtual methods
.method current()Ldev/android/dynamicisland/island/source/OutputSource$Output;
    .registers 7

    .line 107
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 108
    iget-wide v2, p0, Ldev/android/dynamicisland/island/source/OutputSource;->cachedAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x2710

    cmp-long v2, v2, v4

    if-gez v2, :cond_11

    .line 109
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OutputSource;->cached:Ldev/android/dynamicisland/island/source/OutputSource$Output;

    return-object v0

    .line 111
    :cond_11
    nop

    .line 113
    :try_start_12
    iget-object v2, p0, Ldev/android/dynamicisland/island/source/OutputSource;->probe:Ljava/util/function/Supplier;

    if-eqz v2, :cond_1f

    iget-object v2, p0, Ldev/android/dynamicisland/island/source/OutputSource;->probe:Ljava/util/function/Supplier;

    invoke-interface {v2}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/android/dynamicisland/island/source/OutputSource$Output;

    goto :goto_23

    :cond_1f
    invoke-direct {p0}, Ldev/android/dynamicisland/island/source/OutputSource;->lookup()Ldev/android/dynamicisland/island/source/OutputSource$Output;

    move-result-object v2
    :try_end_23
    .catchall {:try_start_12 .. :try_end_23} :catchall_24

    .line 116
    :goto_23
    goto :goto_2b

    .line 114
    :catchall_24
    move-exception v2

    .line 115
    const-string v3, "OutputSource.lookup"

    invoke-static {v3, v2}, Ldev/android/dynamicisland/xposed/XLog;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v2, 0x0

    .line 117
    :goto_2b
    iput-object v2, p0, Ldev/android/dynamicisland/island/source/OutputSource;->cached:Ldev/android/dynamicisland/island/source/OutputSource$Output;

    .line 118
    iput-wide v0, p0, Ldev/android/dynamicisland/island/source/OutputSource;->cachedAt:J

    .line 119
    return-object v2
.end method

.method start()V
    .registers 7

    .line 68
    :try_start_0
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OutputSource;->ctx:Landroid/content/Context;

    const-class v1, Landroid/media/AudioManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 69
    new-instance v1, Ldev/android/dynamicisland/island/source/OutputSource$1;

    invoke-direct {v1, p0}, Ldev/android/dynamicisland/island/source/OutputSource$1;-><init>(Ldev/android/dynamicisland/island/source/OutputSource;)V

    iget-object v2, p0, Ldev/android/dynamicisland/island/source/OutputSource;->main:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2}, Landroid/media/AudioManager;->registerAudioDeviceCallback(Landroid/media/AudioDeviceCallback;Landroid/os/Handler;)V
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    .line 82
    goto :goto_1b

    .line 80
    :catchall_15
    move-exception v0

    .line 81
    const-string v1, "output device callback not registered"

    invoke-static {v1, v0}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 86
    :goto_1b
    :try_start_1b
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OutputSource;->ctx:Landroid/content/Context;

    invoke-static {v0}, Landroid/media/MediaRouter2;->getInstance(Landroid/content/Context;)Landroid/media/MediaRouter2;

    move-result-object v0

    .line 87
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/OutputSource;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    new-instance v2, Ldev/android/dynamicisland/island/source/OutputSource$2;

    invoke-direct {v2, p0}, Ldev/android/dynamicisland/island/source/OutputSource$2;-><init>(Ldev/android/dynamicisland/island/source/OutputSource;)V

    new-instance v3, Landroid/media/RouteDiscoveryPreference$Builder;

    .line 88
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {v3, v4, v5}, Landroid/media/RouteDiscoveryPreference$Builder;-><init>(Ljava/util/List;Z)V

    invoke-virtual {v3}, Landroid/media/RouteDiscoveryPreference$Builder;->build()Landroid/media/RouteDiscoveryPreference;

    move-result-object v3

    .line 87
    invoke-virtual {v0, v1, v2, v3}, Landroid/media/MediaRouter2;->registerRouteCallback(Ljava/util/concurrent/Executor;Landroid/media/MediaRouter2$RouteCallback;Landroid/media/RouteDiscoveryPreference;)V

    .line 89
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/OutputSource;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    new-instance v2, Ldev/android/dynamicisland/island/source/OutputSource$3;

    invoke-direct {v2, p0}, Ldev/android/dynamicisland/island/source/OutputSource$3;-><init>(Ldev/android/dynamicisland/island/source/OutputSource;)V

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaRouter2;->registerControllerCallback(Ljava/util/concurrent/Executor;Landroid/media/MediaRouter2$ControllerCallback;)V
    :try_end_4b
    .catchall {:try_start_1b .. :try_end_4b} :catchall_4c

    .line 97
    goto :goto_52

    .line 95
    :catchall_4c
    move-exception v0

    .line 96
    const-string v1, "media route callback not registered"

    invoke-static {v1, v0}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 98
    :goto_52
    return-void
.end method
