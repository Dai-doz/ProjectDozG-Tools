.class public final Ldev/android/dynamicisland/island/source/EventSource;
.super Ljava/lang/Object;
.source "EventSource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/island/source/EventSource$Handle;
    }
.end annotation


# static fields
.field private static final BLUE:I = -0xf57b01

.field private static final BLUETOOTH_MS:J = 0x1194L

.field static final BT_BATTERY_ACTION:Ljava/lang/String; = "android.bluetooth.device.action.BATTERY_LEVEL_CHANGED"

.field static final BT_BATTERY_EXTRA:Ljava/lang/String; = "android.bluetooth.device.extra.BATTERY_LEVEL"

.field private static final CHARGING_MS:J = 0xfa0L

.field private static final GREEN:I = -0xcf2ea8

.field private static final GREY:I = -0x71716d

.field private static final HOTSPOT_ACTION:Ljava/lang/String; = "android.net.wifi.WIFI_AP_STATE_CHANGED"

.field private static final HOTSPOT_DISABLED:I = 0xb

.field private static final HOTSPOT_ENABLED:I = 0xd

.field private static final INDIGO:I = -0x828501

.field private static final LOW_BATTERY_MS:J = 0x1770L

.field private static final LOW_BATTERY_PERCENT:I = 0xf

.field private static final ORANGE:I = -0x60f6

.field private static final RED:I = -0xbac6

.field private static final RINGER_MS:J = 0x9c4L

.field private static final TOGGLE_MS:J = 0x898L

.field private static final YELLOW:I = -0x29f6


# instance fields
.field private baseline:Z

.field private final ctx:Landroid/content/Context;

.field private final events:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;"
        }
    .end annotation
.end field

.field private lastPlugged:I

.field private lastRinger:I

.field private lowShown:Z

.field private final main:Landroid/os/Handler;

.field private final onChange:Ljava/lang/Runnable;

.field private final tick:Ljava/lang/Runnable;

.field private final toggleState:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final torchState:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$I8FMCZA5p4byukIqOn809jyCCbM(Ldev/android/dynamicisland/island/source/EventSource;Landroid/content/Intent;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/source/EventSource;->lambda$startToggles$1(Landroid/content/Intent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$dPguCmxHpxE8ANVRd3K6Uegwkbw(Ldev/android/dynamicisland/island/source/EventSource;Landroid/content/Intent;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/source/EventSource;->lambda$startToggles$2(Landroid/content/Intent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$e4SHewXF8gIjqU566A301jXJjCc(Ldev/android/dynamicisland/island/source/EventSource;Landroid/content/Intent;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/source/EventSource;->lambda$startToggles$3(Landroid/content/Intent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$kwRe42PiPRrBQirDkWpFzkd5cG8(Ldev/android/dynamicisland/island/source/EventSource;Landroid/content/Intent;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/source/EventSource;->lambda$startToggles$0(Landroid/content/Intent;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetctx(Ldev/android/dynamicisland/island/source/EventSource;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/island/source/EventSource;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetonChange(Ldev/android/dynamicisland/island/source/EventSource;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/island/source/EventSource;->onChange:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputbaseline(Ldev/android/dynamicisland/island/source/EventSource;Z)V
    .registers 2

    iput-boolean p1, p0, Ldev/android/dynamicisland/island/source/EventSource;->baseline:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .registers 5

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-instance v0, Ldev/android/dynamicisland/island/source/EventSource$1;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/island/source/EventSource$1;-><init>(Ldev/android/dynamicisland/island/source/EventSource;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/EventSource;->tick:Ljava/lang/Runnable;

    .line 69
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/EventSource;->events:Ljava/util/Map;

    .line 71
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/EventSource;->toggleState:Ljava/util/Map;

    .line 73
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/EventSource;->torchState:Ljava/util/Map;

    .line 75
    const/4 v0, -0x1

    iput v0, p0, Ldev/android/dynamicisland/island/source/EventSource;->lastPlugged:I

    .line 77
    iput v0, p0, Ldev/android/dynamicisland/island/source/EventSource;->lastRinger:I

    .line 85
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/EventSource;->ctx:Landroid/content/Context;

    .line 86
    iput-object p2, p0, Ldev/android/dynamicisland/island/source/EventSource;->main:Landroid/os/Handler;

    .line 87
    iput-object p3, p0, Ldev/android/dynamicisland/island/source/EventSource;->onChange:Ljava/lang/Runnable;

    .line 88
    return-void
.end method

.method private base(Ljava/lang/String;)Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 3

    .line 494
    new-instance v0, Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-direct {v0, p1}, Ldev/android/dynamicisland/island/model/IslandItem;-><init>(Ljava/lang/String;)V

    .line 495
    sget-object p1, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->EVENT:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    iput-object p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    .line 496
    const/4 p1, 0x0

    iput-boolean p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->iconIsImage:Z

    .line 497
    iput p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->pillColor:I

    .line 498
    return-object v0
.end method

.method private static batteryOf(Landroid/bluetooth/BluetoothDevice;)I
    .registers 3

    .line 461
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "getBatteryLevel"

    invoke-static {p0, v1, v0}, Ldev/android/dynamicisland/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 462
    instance-of v0, p0, Ljava/lang/Integer;

    if-eqz v0, :cond_14

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_15

    :cond_14
    const/4 p0, -0x1

    :goto_15
    return p0
.end method

.method private chargingItem(IILandroid/content/Intent;)Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 7

    .line 347
    const-string v0, "event:charging"

    invoke-direct {p0, v0}, Ldev/android/dynamicisland/island/source/EventSource;->base(Ljava/lang/String;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v0

    .line 348
    const-string v1, "\ucda9\uc804 \uc911"

    const-string v2, "Charging"

    invoke-direct {p0, v1, v2}, Ldev/android/dynamicisland/island/source/EventSource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    .line 349
    invoke-direct {p0, p2, p3}, Ldev/android/dynamicisland/island/source/EventSource;->chargingLabel(ILandroid/content/Intent;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    .line 350
    const p2, -0xcf2ea8

    iput p2, v0, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    .line 351
    int-to-float p2, p1

    const/high16 p3, 0x42c80000    # 100.0f

    div-float/2addr p2, p3

    const/4 p3, 0x1

    invoke-static {p2, p3}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->battery(FZ)Ldev/android/dynamicisland/island/graphics/GlyphIcon;

    move-result-object p3

    iput-object p3, v0, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    .line 352
    iput p2, v0, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    .line 353
    sget-object p2, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->TEXT:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object p2, v0, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 354
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "%"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    .line 355
    return-object v0
.end method

.method private chargingLabel(ILandroid/content/Intent;)Ljava/lang/String;
    .registers 11

    .line 372
    const-string v0, "max_charging_current"

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    int-to-long v2, v0

    .line 373
    const-string v0, "max_charging_voltage"

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    int-to-long v4, p2

    .line 374
    long-to-double v2, v2

    const-wide v6, 0x412e848000000000L    # 1000000.0

    div-double/2addr v2, v6

    long-to-double v4, v4

    div-double/2addr v4, v6

    mul-double/2addr v2, v4

    .line 375
    and-int/lit8 p1, p1, 0x4

    if-eqz p1, :cond_1e

    const/4 v1, 0x1

    .line 376
    :cond_1e
    const-wide/high16 p1, 0x4039000000000000L    # 25.0

    cmpl-double p1, v2, p1

    if-ltz p1, :cond_34

    .line 377
    if-eqz v1, :cond_2b

    const-string p1, "\ubb34\uc120 \ucd08\uace0\uc18d \ucda9\uc804"

    const-string p2, "Super fast wireless charging"

    goto :goto_2f

    :cond_2b
    const-string p1, "\ucd08\uace0\uc18d \ucda9\uc804"

    const-string p2, "Super fast charging"

    :goto_2f
    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/island/source/EventSource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 379
    :cond_34
    const-wide/high16 p1, 0x402e000000000000L    # 15.0

    cmpl-double p1, v2, p1

    if-ltz p1, :cond_4a

    .line 380
    if-eqz v1, :cond_41

    const-string p1, "\ubb34\uc120 \uace0\uc18d \ucda9\uc804"

    const-string p2, "Fast wireless charging"

    goto :goto_45

    :cond_41
    const-string p1, "\uace0\uc18d \ucda9\uc804"

    const-string p2, "Fast charging"

    :goto_45
    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/island/source/EventSource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 382
    :cond_4a
    if-eqz v1, :cond_51

    const-string p1, "\ubb34\uc120 \ucda9\uc804"

    const-string p2, "Wireless charging"

    goto :goto_55

    :cond_51
    const-string p1, "\ucda9\uc804 \uc911"

    const-string p2, "Charging"

    :goto_55
    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/island/source/EventSource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static isAudio(Landroid/bluetooth/BluetoothDevice;)Z
    .registers 3

    .line 453
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothDevice;->getBluetoothClass()Landroid/bluetooth/BluetoothClass;

    move-result-object p0

    .line 454
    if-eqz p0, :cond_10

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothClass;->getMajorDeviceClass()I

    move-result p0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_11

    const/16 v1, 0x400

    if-ne p0, v1, :cond_10

    const/4 v0, 0x1

    :cond_10
    return v0

    .line 455
    :catchall_11
    move-exception p0

    .line 456
    return v0
.end method

.method private synthetic lambda$startToggles$0(Landroid/content/Intent;)V
    .registers 3

    .line 143
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/EventSource;->ctx:Landroid/content/Context;

    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/NotificationManager;

    .line 144
    if-eqz p1, :cond_14

    invoke-virtual {p1}, Landroid/app/NotificationManager;->getCurrentInterruptionFilter()I

    move-result p1

    const/4 v0, 0x1

    if-le p1, v0, :cond_14

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    const-string p1, "dnd"

    invoke-virtual {p0, p1, v0}, Ldev/android/dynamicisland/island/source/EventSource;->onToggle(Ljava/lang/String;Z)V

    .line 145
    return-void
.end method

.method private synthetic lambda$startToggles$1(Landroid/content/Intent;)V
    .registers 4

    .line 147
    const-string v0, "state"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    const-string v0, "airplane"

    invoke-virtual {p0, v0, p1}, Ldev/android/dynamicisland/island/source/EventSource;->onToggle(Ljava/lang/String;Z)V

    return-void
.end method

.method private synthetic lambda$startToggles$2(Landroid/content/Intent;)V
    .registers 3

    .line 149
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/EventSource;->ctx:Landroid/content/Context;

    const-class v0, Landroid/os/PowerManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    .line 150
    if-eqz p1, :cond_14

    invoke-virtual {p1}, Landroid/os/PowerManager;->isPowerSaveMode()Z

    move-result p1

    if-eqz p1, :cond_14

    const/4 p1, 0x1

    goto :goto_15

    :cond_14
    const/4 p1, 0x0

    :goto_15
    const-string v0, "powersave"

    invoke-virtual {p0, v0, p1}, Ldev/android/dynamicisland/island/source/EventSource;->onToggle(Ljava/lang/String;Z)V

    .line 151
    return-void
.end method

.method private synthetic lambda$startToggles$3(Landroid/content/Intent;)V
    .registers 4

    .line 153
    const-string v0, "wifi_state"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 154
    const/16 v0, 0xd

    if-eq p1, v0, :cond_f

    const/16 v1, 0xb

    if-ne p1, v1, :cond_19

    .line 155
    :cond_f
    if-ne p1, v0, :cond_13

    const/4 p1, 0x1

    goto :goto_14

    :cond_13
    const/4 p1, 0x0

    :goto_14
    const-string v0, "hotspot"

    invoke-virtual {p0, v0, p1}, Ldev/android/dynamicisland/island/source/EventSource;->onToggle(Ljava/lang/String;Z)V

    .line 157
    :cond_19
    return-void
.end method

.method private lowBatteryItem(I)Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 6

    .line 359
    const-string v0, "event:lowbattery"

    invoke-direct {p0, v0}, Ldev/android/dynamicisland/island/source/EventSource;->base(Ljava/lang/String;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v0

    .line 360
    const-string v1, "\ubc30\ud130\ub9ac \ubd80\uc871"

    const-string v2, "Low battery"

    invoke-direct {p0, v1, v2}, Ldev/android/dynamicisland/island/source/EventSource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    .line 361
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "% \ub0a8\uc558\uc5b4\uc694"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "% remaining"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Ldev/android/dynamicisland/island/source/EventSource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    .line 362
    const v1, -0xbac6

    iput v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    .line 363
    int-to-float v1, p1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->battery(FZ)Ldev/android/dynamicisland/island/graphics/GlyphIcon;

    move-result-object v2

    iput-object v2, v0, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    .line 364
    iput v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    .line 365
    sget-object v1, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->TEXT:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 366
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "%"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    .line 367
    return-object v0
.end method

.method private register(Ljava/lang/String;Landroid/content/IntentFilter;Ljava/lang/String;ILdev/android/dynamicisland/island/source/EventSource$Handle;)V
    .registers 12

    .line 107
    :try_start_0
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/EventSource;->ctx:Landroid/content/Context;

    new-instance v1, Ldev/android/dynamicisland/island/source/EventSource$2;

    invoke-direct {v1, p0, p5, p1}, Ldev/android/dynamicisland/island/source/EventSource$2;-><init>(Ldev/android/dynamicisland/island/source/EventSource;Ldev/android/dynamicisland/island/source/EventSource$Handle;Ljava/lang/String;)V

    const/4 v4, 0x0

    move-object v2, p2

    move-object v3, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_f

    .line 122
    goto :goto_2d

    .line 120
    :catchall_f
    move-exception v0

    move-object p2, v0

    .line 121
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "event receiver "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " not registered"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 123
    :goto_2d
    return-void
.end method

.method private show(Ldev/android/dynamicisland/island/model/IslandItem;J)V
    .registers 6

    .line 297
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p2

    iput-wide v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->expiresAtUptime:J

    .line 298
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p2

    iput-wide p2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    .line 299
    iget-object p2, p0, Ldev/android/dynamicisland/island/source/EventSource;->events:Ljava/util/Map;

    iget-object p3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {p2, p3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 300
    iget-object p2, p0, Ldev/android/dynamicisland/island/source/EventSource;->events:Ljava/util/Map;

    iget-object p3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {p2, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 301
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/EventSource;->onChange:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 302
    return-void
.end method

.method private startToggles()V
    .registers 10

    .line 129
    const-string v7, "accelerometer_rotation"

    const/4 v8, 0x0

    :try_start_3
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/EventSource;->ctx:Landroid/content/Context;

    const-class v2, Landroid/app/NotificationManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 130
    iget-object v2, p0, Ldev/android/dynamicisland/island/source/EventSource;->toggleState:Ljava/util/Map;

    const-string v3, "dnd"

    const/4 v4, 0x1

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Landroid/app/NotificationManager;->getCurrentInterruptionFilter()I

    move-result v0

    if-le v0, v4, :cond_1c

    move v0, v4

    goto :goto_1d

    :cond_1c
    move v0, v8

    :goto_1d
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/EventSource;->toggleState:Ljava/util/Map;

    const-string v2, "airplane"

    iget-object v3, p0, Ldev/android/dynamicisland/island/source/EventSource;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v5, "airplane_mode_on"

    invoke-static {v3, v5, v8}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v3

    if-eqz v3, :cond_38

    move v3, v4

    goto :goto_39

    :cond_38
    move v3, v8

    :goto_39
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/EventSource;->ctx:Landroid/content/Context;

    const-class v2, Landroid/os/PowerManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 133
    iget-object v2, p0, Ldev/android/dynamicisland/island/source/EventSource;->toggleState:Ljava/util/Map;

    const-string v3, "powersave"

    if-eqz v0, :cond_58

    invoke-virtual {v0}, Landroid/os/PowerManager;->isPowerSaveMode()Z

    move-result v0

    if-eqz v0, :cond_58

    move v0, v4

    goto :goto_59

    :cond_58
    move v0, v8

    :goto_59
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/EventSource;->toggleState:Ljava/util/Map;

    const-string v2, "rotate"

    iget-object v3, p0, Ldev/android/dynamicisland/island/source/EventSource;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-static {v3, v7, v4}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v3

    if-eqz v3, :cond_72

    move v3, v4

    goto :goto_73

    :cond_72
    move v3, v8

    :goto_73
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 135
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/EventSource;->ctx:Landroid/content/Context;

    const-string v2, "wifi"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "getWifiApState"

    new-array v3, v8, [Ljava/lang/Object;

    invoke-static {v0, v2, v3}, Ldev/android/dynamicisland/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 136
    instance-of v2, v0, Ljava/lang/Integer;

    if-eqz v2, :cond_a5

    .line 137
    iget-object v2, p0, Ldev/android/dynamicisland/island/source/EventSource;->toggleState:Ljava/util/Map;

    const-string v3, "hotspot"

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v5, 0xd

    if-ne v0, v5, :cond_9d

    goto :goto_9e

    :cond_9d
    move v4, v8

    :goto_9e
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a5
    .catchall {:try_start_3 .. :try_end_a5} :catchall_a6

    .line 141
    :cond_a5
    goto :goto_ac

    .line 139
    :catchall_a6
    move-exception v0

    .line 140
    const-string v2, "toggle baseline failed"

    invoke-static {v2, v0}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 142
    :goto_ac
    new-instance v3, Landroid/content/IntentFilter;

    const-string v0, "android.app.action.INTERRUPTION_FILTER_CHANGED"

    invoke-direct {v3, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    new-instance v6, Ldev/android/dynamicisland/island/source/EventSource$7;

    invoke-direct {v6, p0}, Ldev/android/dynamicisland/island/source/EventSource$7;-><init>(Ldev/android/dynamicisland/island/source/EventSource;)V

    const-string v2, "dnd"

    const/4 v4, 0x0

    const/4 v5, 0x4

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Ldev/android/dynamicisland/island/source/EventSource;->register(Ljava/lang/String;Landroid/content/IntentFilter;Ljava/lang/String;ILdev/android/dynamicisland/island/source/EventSource$Handle;)V

    .line 146
    new-instance v3, Landroid/content/IntentFilter;

    const-string v0, "android.intent.action.AIRPLANE_MODE"

    invoke-direct {v3, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    new-instance v6, Ldev/android/dynamicisland/island/source/EventSource$8;

    invoke-direct {v6, p0}, Ldev/android/dynamicisland/island/source/EventSource$8;-><init>(Ldev/android/dynamicisland/island/source/EventSource;)V

    const-string v2, "airplane"

    invoke-direct/range {v1 .. v6}, Ldev/android/dynamicisland/island/source/EventSource;->register(Ljava/lang/String;Landroid/content/IntentFilter;Ljava/lang/String;ILdev/android/dynamicisland/island/source/EventSource$Handle;)V

    .line 148
    new-instance v3, Landroid/content/IntentFilter;

    const-string v0, "android.os.action.POWER_SAVE_MODE_CHANGED"

    invoke-direct {v3, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    new-instance v6, Ldev/android/dynamicisland/island/source/EventSource$9;

    invoke-direct {v6, p0}, Ldev/android/dynamicisland/island/source/EventSource$9;-><init>(Ldev/android/dynamicisland/island/source/EventSource;)V

    const-string v2, "powersave"

    invoke-direct/range {v1 .. v6}, Ldev/android/dynamicisland/island/source/EventSource;->register(Ljava/lang/String;Landroid/content/IntentFilter;Ljava/lang/String;ILdev/android/dynamicisland/island/source/EventSource$Handle;)V

    .line 152
    new-instance v3, Landroid/content/IntentFilter;

    const-string v0, "android.net.wifi.WIFI_AP_STATE_CHANGED"

    invoke-direct {v3, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    new-instance v6, Ldev/android/dynamicisland/island/source/EventSource$10;

    invoke-direct {v6, p0}, Ldev/android/dynamicisland/island/source/EventSource$10;-><init>(Ldev/android/dynamicisland/island/source/EventSource;)V

    const-string v2, "hotspot"

    invoke-direct/range {v1 .. v6}, Ldev/android/dynamicisland/island/source/EventSource;->register(Ljava/lang/String;Landroid/content/IntentFilter;Ljava/lang/String;ILdev/android/dynamicisland/island/source/EventSource$Handle;)V

    .line 159
    :try_start_f3
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/EventSource;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v7}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    new-instance v3, Ldev/android/dynamicisland/island/source/EventSource$3;

    iget-object v4, p0, Ldev/android/dynamicisland/island/source/EventSource;->main:Landroid/os/Handler;

    invoke-direct {v3, p0, v4}, Ldev/android/dynamicisland/island/source/EventSource$3;-><init>(Ldev/android/dynamicisland/island/source/EventSource;Landroid/os/Handler;)V

    invoke-virtual {v0, v2, v8, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_107
    .catchall {:try_start_f3 .. :try_end_107} :catchall_108

    .line 172
    goto :goto_10e

    .line 170
    :catchall_108
    move-exception v0

    .line 171
    const-string v2, "rotation observer not registered"

    invoke-static {v2, v0}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 174
    :goto_10e
    :try_start_10e
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/EventSource;->ctx:Landroid/content/Context;

    const-class v2, Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CameraManager;

    .line 175
    iget-object v2, p0, Ldev/android/dynamicisland/island/source/EventSource;->ctx:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    new-instance v3, Ldev/android/dynamicisland/island/source/EventSource$4;

    invoke-direct {v3, p0}, Ldev/android/dynamicisland/island/source/EventSource$4;-><init>(Ldev/android/dynamicisland/island/source/EventSource;)V

    invoke-virtual {v0, v2, v3}, Landroid/hardware/camera2/CameraManager;->registerTorchCallback(Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraManager$TorchCallback;)V
    :try_end_126
    .catchall {:try_start_10e .. :try_end_126} :catchall_127

    .line 187
    goto :goto_12d

    .line 185
    :catchall_127
    move-exception v0

    .line 186
    const-string v1, "torch callback not registered"

    invoke-static {v1, v0}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 188
    :goto_12d
    return-void
.end method

.method private t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 503
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/EventSource;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v0

    .line 504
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
.method bluetoothItem(Landroid/bluetooth/BluetoothDevice;I)Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 9

    .line 466
    nop

    .line 468
    :try_start_1
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAlias()Ljava/lang/String;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_f

    .line 469
    if-nez v0, :cond_e

    .line 470
    :try_start_7
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v0
    :try_end_b
    .catchall {:try_start_7 .. :try_end_b} :catchall_c

    goto :goto_e

    .line 472
    :catchall_c
    move-exception v1

    goto :goto_11

    .line 474
    :cond_e
    :goto_e
    goto :goto_11

    .line 472
    :catchall_f
    move-exception v0

    const/4 v0, 0x0

    .line 475
    :goto_11
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "event:bt:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/source/EventSource;->base(Ljava/lang/String;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object p1

    .line 476
    if-eqz v0, :cond_2f

    goto :goto_37

    :cond_2f
    const-string v0, "\ube14\ub8e8\ud22c\uc2a4 \uae30\uae30"

    const-string v1, "Bluetooth device"

    invoke-direct {p0, v0, v1}, Ldev/android/dynamicisland/island/source/EventSource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_37
    iput-object v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    .line 477
    const-string v0, "%"

    const-string v1, "Connected"

    const-string v2, "\uc5f0\uacb0\ub428"

    if-ltz p2, :cond_76

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\uc5f0\uacb0\ub428 \u00b7 \ubc30\ud130\ub9ac "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Connected \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "% battery"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v3, v4}, Ldev/android/dynamicisland/island/source/EventSource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_7a

    :cond_76
    invoke-direct {p0, v2, v1}, Ldev/android/dynamicisland/island/source/EventSource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_7a
    iput-object v3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    .line 478
    const v3, -0xf57b01

    iput v3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    .line 479
    sget-object v3, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->HEADPHONES:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    invoke-static {v3}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->of(Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;)Ldev/android/dynamicisland/island/graphics/GlyphIcon;

    move-result-object v3

    iput-object v3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    .line 480
    if-ltz p2, :cond_a9

    .line 481
    int-to-float v1, p2

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    iput v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    .line 482
    sget-object v1, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->TEXT:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 483
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    goto :goto_b3

    .line 485
    :cond_a9
    sget-object p2, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->TEXT:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object p2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 486
    invoke-direct {p0, v2, v1}, Ldev/android/dynamicisland/island/source/EventSource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    .line 488
    :goto_b3
    return-object p1
.end method

.method public collect(Ljava/util/List;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;)V"
        }
    .end annotation

    .line 276
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/EventSource;->events:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 277
    return-void

    .line 279
    :cond_9
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 280
    nop

    .line 281
    iget-object v2, p0, Ldev/android/dynamicisland/island/source/EventSource;->events:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const-wide v3, 0x7fffffffffffffffL

    move-wide v5, v3

    :goto_1e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3e

    .line 282
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 283
    iget-wide v8, v7, Ldev/android/dynamicisland/island/model/IslandItem;->expiresAtUptime:J

    cmp-long v8, v8, v0

    if-gtz v8, :cond_34

    .line 284
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    .line 285
    goto :goto_1e

    .line 287
    :cond_34
    invoke-interface {p1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 288
    iget-wide v7, v7, Ldev/android/dynamicisland/island/model/IslandItem;->expiresAtUptime:J

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    .line 289
    goto :goto_1e

    .line 290
    :cond_3e
    cmp-long p1, v5, v3

    if-eqz p1, :cond_5a

    .line 291
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/EventSource;->main:Landroid/os/Handler;

    iget-object v2, p0, Ldev/android/dynamicisland/island/source/EventSource;->tick:Ljava/lang/Runnable;

    invoke-virtual {p1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 292
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/EventSource;->main:Landroid/os/Handler;

    iget-object v2, p0, Ldev/android/dynamicisland/island/source/EventSource;->tick:Ljava/lang/Runnable;

    sub-long/2addr v5, v0

    const-wide/16 v0, 0x14

    add-long/2addr v5, v0

    const-wide/16 v0, 0x10

    invoke-static {v0, v1, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 294
    :cond_5a
    return-void
.end method

.method onBattery(Landroid/content/Intent;)V
    .registers 9

    .line 307
    const-string v0, "level"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 308
    const-string v1, "scale"

    const/16 v2, 0x64

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 309
    const-string v2, "plugged"

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 310
    if-lez v1, :cond_22

    int-to-float v0, v0

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v0, v4

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 311
    :cond_22
    if-gez v0, :cond_25

    .line 312
    return-void

    .line 314
    :cond_25
    iget v1, p0, Ldev/android/dynamicisland/island/source/EventSource;->lastPlugged:I

    const/4 v4, 0x1

    if-gez v1, :cond_2c

    move v1, v4

    goto :goto_2d

    :cond_2c
    move v1, v3

    .line 315
    :goto_2d
    if-nez v1, :cond_37

    iget v5, p0, Ldev/android/dynamicisland/island/source/EventSource;->lastPlugged:I

    if-nez v5, :cond_37

    if-eqz v2, :cond_37

    move v5, v4

    goto :goto_38

    :cond_37
    move v5, v3

    .line 316
    :goto_38
    if-nez v1, :cond_42

    iget v1, p0, Ldev/android/dynamicisland/island/source/EventSource;->lastPlugged:I

    if-eqz v1, :cond_42

    if-nez v2, :cond_42

    move v1, v4

    goto :goto_43

    :cond_42
    move v1, v3

    .line 317
    :goto_43
    iput v2, p0, Ldev/android/dynamicisland/island/source/EventSource;->lastPlugged:I

    .line 319
    const-string v6, "event:charging"

    if-eqz v1, :cond_53

    .line 320
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/EventSource;->events:Ljava/util/Map;

    invoke-interface {v1, v6}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 321
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/EventSource;->onChange:Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 323
    :cond_53
    if-eqz v2, :cond_8f

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->eventCharging()Z

    move-result v1

    if-eqz v1, :cond_8f

    .line 324
    if-eqz v5, :cond_67

    .line 325
    invoke-direct {p0, v0, v2, p1}, Ldev/android/dynamicisland/island/source/EventSource;->chargingItem(IILandroid/content/Intent;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object p1

    const-wide/16 v5, 0xfa0

    invoke-direct {p0, p1, v5, v6}, Ldev/android/dynamicisland/island/source/EventSource;->show(Ldev/android/dynamicisland/island/model/IslandItem;J)V

    goto :goto_8f

    .line 326
    :cond_67
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/EventSource;->events:Ljava/util/Map;

    invoke-interface {v1, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8f

    .line 328
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/EventSource;->events:Ljava/util/Map;

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 329
    invoke-direct {p0, v0, v2, p1}, Ldev/android/dynamicisland/island/source/EventSource;->chargingItem(IILandroid/content/Intent;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object p1

    .line 330
    iget-wide v5, v1, Ldev/android/dynamicisland/island/model/IslandItem;->expiresAtUptime:J

    iput-wide v5, p1, Ldev/android/dynamicisland/island/model/IslandItem;->expiresAtUptime:J

    .line 331
    iget-wide v5, v1, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    iput-wide v5, p1, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    .line 332
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/EventSource;->events:Ljava/util/Map;

    iget-object v5, p1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v1, v5, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 333
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/EventSource;->onChange:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 336
    :cond_8f
    :goto_8f
    const/16 p1, 0xf

    if-nez v2, :cond_a0

    if-gt v0, p1, :cond_a0

    iget-boolean v1, p0, Ldev/android/dynamicisland/island/source/EventSource;->lowShown:Z

    if-nez v1, :cond_a0

    iget-boolean v1, p0, Ldev/android/dynamicisland/island/source/EventSource;->baseline:Z

    if-eqz v1, :cond_a0

    .line 337
    iput-boolean v4, p0, Ldev/android/dynamicisland/island/source/EventSource;->lowShown:Z

    goto :goto_c2

    .line 338
    :cond_a0
    if-nez v2, :cond_ba

    if-gt v0, p1, :cond_ba

    iget-boolean p1, p0, Ldev/android/dynamicisland/island/source/EventSource;->lowShown:Z

    if-nez p1, :cond_ba

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->eventCharging()Z

    move-result p1

    if-eqz p1, :cond_ba

    .line 339
    iput-boolean v4, p0, Ldev/android/dynamicisland/island/source/EventSource;->lowShown:Z

    .line 340
    invoke-direct {p0, v0}, Ldev/android/dynamicisland/island/source/EventSource;->lowBatteryItem(I)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object p1

    const-wide/16 v0, 0x1770

    invoke-direct {p0, p1, v0, v1}, Ldev/android/dynamicisland/island/source/EventSource;->show(Ldev/android/dynamicisland/island/model/IslandItem;J)V

    goto :goto_c2

    .line 341
    :cond_ba
    if-nez v2, :cond_c0

    const/16 p1, 0x14

    if-le v0, p1, :cond_c2

    .line 342
    :cond_c0
    iput-boolean v3, p0, Ldev/android/dynamicisland/island/source/EventSource;->lowShown:Z

    .line 344
    :cond_c2
    :goto_c2
    return-void
.end method

.method onBluetooth(Landroid/content/Intent;)V
    .registers 7

    .line 423
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->eventBluetooth()Z

    move-result v0

    if-nez v0, :cond_7

    .line 424
    return-void

    .line 426
    :cond_7
    const-string v0, "android.bluetooth.device.extra.DEVICE"

    const-class v1, Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothDevice;

    .line 427
    if-nez v0, :cond_14

    .line 428
    return-void

    .line 430
    :cond_14
    const-string v1, "android.bluetooth.device.action.ACL_CONNECTED"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    .line 431
    invoke-static {v0}, Ldev/android/dynamicisland/island/source/EventSource;->isAudio(Landroid/bluetooth/BluetoothDevice;)Z

    move-result p1

    if-nez p1, :cond_27

    .line 432
    return-void

    .line 434
    :cond_27
    invoke-static {v0}, Ldev/android/dynamicisland/island/source/EventSource;->batteryOf(Landroid/bluetooth/BluetoothDevice;)I

    move-result p1

    .line 435
    invoke-virtual {p0, v0, p1}, Ldev/android/dynamicisland/island/source/EventSource;->bluetoothItem(Landroid/bluetooth/BluetoothDevice;I)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object p1

    const-wide/16 v0, 0x1194

    invoke-direct {p0, p1, v0, v1}, Ldev/android/dynamicisland/island/source/EventSource;->show(Ldev/android/dynamicisland/island/model/IslandItem;J)V

    goto :goto_84

    .line 436
    :cond_35
    const-string v1, "android.bluetooth.device.action.BATTERY_LEVEL_CHANGED"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_84

    .line 437
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/EventSource;->events:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "event:bt:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 438
    if-eqz v1, :cond_85

    .line 439
    const-string v2, "android.bluetooth.device.extra.BATTERY_LEVEL"

    const/4 v3, -0x1

    invoke-virtual {p1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 440
    if-ltz p1, :cond_85

    .line 441
    invoke-virtual {p0, v0, p1}, Ldev/android/dynamicisland/island/source/EventSource;->bluetoothItem(Landroid/bluetooth/BluetoothDevice;I)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object p1

    .line 442
    iget-wide v2, v1, Ldev/android/dynamicisland/island/model/IslandItem;->expiresAtUptime:J

    iput-wide v2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->expiresAtUptime:J

    .line 443
    iget-wide v0, v1, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    iput-wide v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    .line 444
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/EventSource;->events:Ljava/util/Map;

    iget-object v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 445
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/EventSource;->onChange:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_85

    .line 436
    :cond_84
    :goto_84
    nop

    .line 449
    :cond_85
    :goto_85
    return-void
.end method

.method onRinger(Landroid/content/Intent;)V
    .registers 5

    .line 388
    const-string v0, "android.media.EXTRA_RINGER_MODE"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 389
    if-ltz p1, :cond_7e

    iget v0, p0, Ldev/android/dynamicisland/island/source/EventSource;->lastRinger:I

    if-ne p1, v0, :cond_e

    goto :goto_7e

    .line 392
    :cond_e
    iput p1, p0, Ldev/android/dynamicisland/island/source/EventSource;->lastRinger:I

    .line 393
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/source/EventSource;->baseline:Z

    if-nez v0, :cond_7d

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->eventRinger()Z

    move-result v0

    if-nez v0, :cond_1b

    goto :goto_7d

    .line 396
    :cond_1b
    const-string v0, "event:ringer"

    invoke-direct {p0, v0}, Ldev/android/dynamicisland/island/source/EventSource;->base(Ljava/lang/String;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v0

    .line 397
    const/16 v2, -0x60f6

    packed-switch p1, :pswitch_data_80

    .line 409
    const-string p1, "\uc18c\ub9ac"

    const-string v2, "Ring"

    invoke-direct {p0, p1, v2}, Ldev/android/dynamicisland/island/source/EventSource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    .line 410
    sget-object p1, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->BELL:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    invoke-static {p1}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->of(Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;)Ldev/android/dynamicisland/island/graphics/GlyphIcon;

    move-result-object p1

    iput-object p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    .line 411
    iput v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    goto :goto_65

    .line 404
    :pswitch_3b
    const-string p1, "\uc9c4\ub3d9"

    const-string v1, "Vibrate"

    invoke-direct {p0, p1, v1}, Ldev/android/dynamicisland/island/source/EventSource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    .line 405
    sget-object p1, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->VIBRATE:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    invoke-static {p1}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->of(Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;)Ldev/android/dynamicisland/island/graphics/GlyphIcon;

    move-result-object p1

    iput-object p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    .line 406
    iput v2, v0, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    .line 407
    goto :goto_65

    .line 399
    :pswitch_50
    const-string p1, "\ubb34\uc74c"

    const-string v1, "Silent"

    invoke-direct {p0, p1, v1}, Ldev/android/dynamicisland/island/source/EventSource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    .line 400
    sget-object p1, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->BELL_OFF:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    invoke-static {p1}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->of(Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;)Ldev/android/dynamicisland/island/graphics/GlyphIcon;

    move-result-object p1

    iput-object p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    .line 401
    iput v2, v0, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    .line 402
    nop

    .line 414
    :goto_65
    const-string p1, "\uc18c\ub9ac \ubaa8\ub4dc"

    const-string v1, "Sound mode"

    invoke-direct {p0, p1, v1}, Ldev/android/dynamicisland/island/source/EventSource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    .line 415
    sget-object p1, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->TEXT:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 416
    iget-object p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    iput-object p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    .line 417
    const-wide/16 v1, 0x9c4

    invoke-direct {p0, v0, v1, v2}, Ldev/android/dynamicisland/island/source/EventSource;->show(Ldev/android/dynamicisland/island/model/IslandItem;J)V

    .line 418
    return-void

    .line 394
    :cond_7d
    :goto_7d
    return-void

    .line 390
    :cond_7e
    :goto_7e
    return-void

    nop

    :pswitch_data_80
    .packed-switch 0x0
        :pswitch_50
        :pswitch_3b
    .end packed-switch
.end method

.method onToggle(Ljava/lang/String;Z)V
    .registers 10

    .line 207
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/EventSource;->toggleState:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    .line 208
    if-eqz v0, :cond_15

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-ne v1, p2, :cond_15

    .line 209
    return-void

    .line 211
    :cond_15
    if-nez v0, :cond_1a

    if-nez p2, :cond_1a

    .line 212
    return-void

    .line 214
    :cond_1a
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/source/EventSource;->baseline:Z

    if-eqz v0, :cond_1f

    .line 215
    return-void

    .line 217
    :cond_1f
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->eventToggles()Z

    move-result v0

    if-nez v0, :cond_26

    .line 218
    return-void

    .line 220
    :cond_26
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "event:toggle:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ldev/android/dynamicisland/island/source/EventSource;->base(Ljava/lang/String;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v0

    .line 225
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_142

    :cond_44
    goto :goto_81

    :sswitch_45
    const-string v1, "hotspot"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_44

    const/4 p1, 0x4

    goto :goto_82

    :sswitch_4f
    const-string v1, "powersave"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_44

    const/4 p1, 0x2

    goto :goto_82

    :sswitch_59
    const-string v1, "torch"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_44

    const/4 p1, 0x3

    goto :goto_82

    :sswitch_63
    const-string v1, "dnd"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_44

    const/4 p1, 0x0

    goto :goto_82

    :sswitch_6d
    const-string v1, "airplane"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_44

    const/4 p1, 0x1

    goto :goto_82

    :sswitch_77
    const-string v1, "rotate"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_44

    const/4 p1, 0x5

    goto :goto_82

    :goto_81
    const/4 p1, -0x1

    :goto_82
    const/16 v1, -0x29f6

    packed-switch p1, :pswitch_data_15c

    .line 263
    return-void

    .line 257
    :pswitch_88
    sget-object p1, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->ROTATE_LOCK:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    .line 258
    nop

    .line 259
    nop

    .line 260
    nop

    .line 261
    const-string v1, "\uc790\ub3d9 \ud68c\uc804"

    const-string v2, "Auto-rotate"

    const v3, -0xf57b01

    goto :goto_d6

    .line 251
    :pswitch_95
    sget-object p1, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->HOTSPOT:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    .line 252
    nop

    .line 253
    nop

    .line 254
    nop

    .line 255
    const-string v1, "\ud56b\uc2a4\ud31f"

    const-string v2, "Hotspot"

    const v3, -0xcf2ea8

    goto :goto_d6

    .line 245
    :pswitch_a2
    sget-object p1, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->TORCH:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    .line 246
    nop

    .line 247
    nop

    .line 248
    nop

    .line 249
    const-string v2, "\uc190\uc804\ub4f1"

    const-string v3, "Flashlight"

    move-object v6, v3

    move v3, v1

    move-object v1, v2

    move-object v2, v6

    goto :goto_d6

    .line 239
    :pswitch_b0
    sget-object p1, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->POWER_SAVE:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    .line 240
    nop

    .line 241
    nop

    .line 242
    nop

    .line 243
    const-string v2, "\uc808\uc804 \ubaa8\ub4dc"

    const-string v3, "Power saving"

    move-object v6, v3

    move v3, v1

    move-object v1, v2

    move-object v2, v6

    goto :goto_d6

    .line 233
    :pswitch_be
    sget-object p1, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->PLANE:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    .line 234
    nop

    .line 235
    nop

    .line 236
    nop

    .line 237
    const-string v1, "\ube44\ud589\uae30 \ubaa8\ub4dc"

    const-string v2, "Airplane mode"

    const/16 v3, -0x60f6

    goto :goto_d6

    .line 227
    :pswitch_ca
    sget-object p1, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->MOON:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    .line 228
    nop

    .line 229
    nop

    .line 230
    nop

    .line 231
    const-string v1, "\ubc29\ud574\uae08\uc9c0"

    const-string v2, "Do Not Disturb"

    const v3, -0x828501

    .line 265
    :goto_d6
    if-eqz p2, :cond_db

    const-string v4, " \ucf1c\uc9d0"

    goto :goto_dd

    :cond_db
    const-string v4, " \uaebc\uc9d0"

    :goto_dd
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz p2, :cond_f3

    const-string v4, " on"

    goto :goto_f5

    :cond_f3
    const-string v4, " off"

    :goto_f5
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Ldev/android/dynamicisland/island/source/EventSource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    .line 266
    invoke-static {p1}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->of(Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;)Ldev/android/dynamicisland/island/graphics/GlyphIcon;

    move-result-object p1

    iput-object p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    .line 267
    if-eqz p2, :cond_115

    goto :goto_118

    :cond_115
    const v3, -0x71716d

    :goto_118
    iput v3, v0, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    .line 268
    sget-object p1, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->TEXT:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 269
    if-eqz p2, :cond_123

    const-string p1, "\ucf1c\uc9d0"

    goto :goto_125

    :cond_123
    const-string p1, "\uaebc\uc9d0"

    :goto_125
    if-eqz p2, :cond_12a

    const-string p2, "On"

    goto :goto_12c

    :cond_12a
    const-string p2, "Off"

    :goto_12c
    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/island/source/EventSource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    .line 270
    const-string p1, "\uc124\uc815 \ubcc0\uacbd"

    const-string p2, "Setting changed"

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/island/source/EventSource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    .line 271
    const-wide/16 p1, 0x898

    invoke-direct {p0, v0, p1, p2}, Ldev/android/dynamicisland/island/source/EventSource;->show(Ldev/android/dynamicisland/island/model/IslandItem;J)V

    .line 272
    return-void

    :sswitch_data_142
    .sparse-switch
        -0x372522a5 -> :sswitch_77
        -0x285a60ae -> :sswitch_6d
        0x1851a -> :sswitch_63
        0x696d3fc -> :sswitch_59
        0x326e4002 -> :sswitch_4f
        0x418a9ecf -> :sswitch_45
    .end sparse-switch

    :pswitch_data_15c
    .packed-switch 0x0
        :pswitch_ca
        :pswitch_be
        :pswitch_b0
        :pswitch_a2
        :pswitch_95
        :pswitch_88
    .end packed-switch
.end method

.method onTorch(Ljava/lang/String;Z)V
    .registers 5

    .line 192
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/EventSource;->torchState:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    .line 193
    if-eqz p1, :cond_3f

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-ne p1, p2, :cond_15

    goto :goto_3f

    .line 196
    :cond_15
    nop

    .line 197
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/EventSource;->torchState:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 p2, 0x0

    :goto_21
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_33

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    .line 198
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    or-int/2addr p2, v0

    .line 199
    goto :goto_21

    .line 200
    :cond_33
    invoke-static {}, Ldev/android/dynamicisland/island/source/TorchSource;->handlesTorch()Z

    move-result p1

    if-nez p1, :cond_3e

    .line 201
    const-string p1, "torch"

    invoke-virtual {p0, p1, p2}, Ldev/android/dynamicisland/island/source/EventSource;->onToggle(Ljava/lang/String;Z)V

    .line 203
    :cond_3e
    return-void

    .line 194
    :cond_3f
    :goto_3f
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

    .line 509
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/EventSource;->events:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public start()V
    .registers 13

    .line 92
    new-instance v2, Landroid/content/IntentFilter;

    const-string v0, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v2, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    new-instance v5, Ldev/android/dynamicisland/island/source/EventSource$0;

    invoke-direct {v5, p0}, Ldev/android/dynamicisland/island/source/EventSource$0;-><init>(Ldev/android/dynamicisland/island/source/EventSource;)V

    const-string v1, "battery"

    const/4 v3, 0x0

    const/4 v4, 0x4

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Ldev/android/dynamicisland/island/source/EventSource;->register(Ljava/lang/String;Landroid/content/IntentFilter;Ljava/lang/String;ILdev/android/dynamicisland/island/source/EventSource$Handle;)V

    .line 93
    new-instance v8, Landroid/content/IntentFilter;

    const-string v0, "android.media.RINGER_MODE_CHANGED"

    invoke-direct {v8, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    new-instance v11, Ldev/android/dynamicisland/island/source/EventSource$5;

    invoke-direct {v11, p0}, Ldev/android/dynamicisland/island/source/EventSource$5;-><init>(Ldev/android/dynamicisland/island/source/EventSource;)V

    const-string v7, "ringer"

    const/4 v9, 0x0

    const/4 v10, 0x4

    move-object v6, p0

    invoke-direct/range {v6 .. v11}, Ldev/android/dynamicisland/island/source/EventSource;->register(Ljava/lang/String;Landroid/content/IntentFilter;Ljava/lang/String;ILdev/android/dynamicisland/island/source/EventSource$Handle;)V

    .line 94
    invoke-direct {p0}, Ldev/android/dynamicisland/island/source/EventSource;->startToggles()V

    .line 95
    new-instance v8, Landroid/content/IntentFilter;

    const-string v0, "android.bluetooth.device.action.ACL_CONNECTED"

    invoke-direct {v8, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 96
    const-string v0, "android.bluetooth.device.action.BATTERY_LEVEL_CHANGED"

    invoke-virtual {v8, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 98
    new-instance v11, Ldev/android/dynamicisland/island/source/EventSource$6;

    invoke-direct {v11, p0}, Ldev/android/dynamicisland/island/source/EventSource$6;-><init>(Ldev/android/dynamicisland/island/source/EventSource;)V

    const-string v7, "bluetooth"

    const-string v9, "android.permission.BLUETOOTH_CONNECT"

    const/4 v10, 0x2

    invoke-direct/range {v6 .. v11}, Ldev/android/dynamicisland/island/source/EventSource;->register(Ljava/lang/String;Landroid/content/IntentFilter;Ljava/lang/String;ILdev/android/dynamicisland/island/source/EventSource$Handle;)V

    .line 99
    return-void
.end method
