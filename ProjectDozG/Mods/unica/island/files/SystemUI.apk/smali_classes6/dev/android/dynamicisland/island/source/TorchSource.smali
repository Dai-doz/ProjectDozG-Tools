.class public final Ldev/android/dynamicisland/island/source/TorchSource;
.super Ljava/lang/Object;
.source "TorchSource.java"


# static fields
.field private static final MAX_STEPS:I = 0xa

.field private static final STOCK_NOTIFICATION:Ljava/lang/String; = "|com.android.systemui|4660|Flashlight|"

.field private static final YELLOW:I = -0x29f6

.field private static volatile handlesTorch:Z


# instance fields
.field private cameraId:Ljava/lang/String;

.field private cameras:Landroid/hardware/camera2/CameraManager;

.field private final ctx:Landroid/content/Context;

.field private level:I

.field private final main:Landroid/os/Handler;

.field private maxLevel:I

.field private on:Z

.field private final onChange:Ljava/lang/Runnable;

.field public volatile onShownChanged:Ljava/lang/Runnable;

.field private onSince:J

.field private volatile samsungController:Ljava/lang/Object;


# direct methods
.method public static synthetic $r8$lambda$nVozD3Fe1zZe0Cdxogzr_-AhQK0(Ldev/android/dynamicisland/island/source/TorchSource;Ljava/lang/Float;)Ljava/lang/String;
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/source/TorchSource;->lambda$card$0(Ljava/lang/Float;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetcameraId(Ldev/android/dynamicisland/island/source/TorchSource;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->cameraId:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$monLevel(Ldev/android/dynamicisland/island/source/TorchSource;I)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/source/TorchSource;->onLevel(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monMode(Ldev/android/dynamicisland/island/source/TorchSource;Z)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/source/TorchSource;->onMode(Z)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .registers 5

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    const/4 v0, 0x1

    iput v0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->maxLevel:I

    .line 40
    iput v0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->level:I

    .line 46
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/TorchSource;->ctx:Landroid/content/Context;

    .line 47
    iput-object p2, p0, Ldev/android/dynamicisland/island/source/TorchSource;->main:Landroid/os/Handler;

    .line 48
    iput-object p3, p0, Ldev/android/dynamicisland/island/source/TorchSource;->onChange:Ljava/lang/Runnable;

    .line 49
    return-void
.end method

.method private findTorchCamera()V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 102
    nop

    .line 103
    nop

    .line 104
    nop

    .line 105
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->cameras:Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    move v6, v3

    move v5, v4

    :goto_f
    if-ge v4, v1, :cond_53

    aget-object v7, v0, v4

    .line 106
    iget-object v8, p0, Ldev/android/dynamicisland/island/source/TorchSource;->cameras:Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v8, v7}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v8

    .line 107
    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v10, Landroid/hardware/camera2/CameraCharacteristics;->FLASH_INFO_AVAILABLE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v8, v10}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_28

    .line 108
    goto :goto_50

    .line 110
    :cond_28
    sget-object v9, Landroid/hardware/camera2/CameraCharacteristics;->FLASH_INFO_STRENGTH_MAXIMUM_LEVEL:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v8, v9}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    .line 111
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    sget-object v11, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v8, v11}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v10, v8}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v8

    .line 112
    if-eqz v2, :cond_44

    if-eqz v8, :cond_50

    if-nez v5, :cond_50

    .line 113
    :cond_44
    nop

    .line 114
    if-nez v9, :cond_49

    move v6, v3

    goto :goto_4e

    :cond_49
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v2

    move v6, v2

    .line 115
    :goto_4e
    move-object v2, v7

    move v5, v8

    .line 105
    :cond_50
    :goto_50
    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    .line 118
    :cond_53
    iput-object v2, p0, Ldev/android/dynamicisland/island/source/TorchSource;->cameraId:Ljava/lang/String;

    .line 119
    iput v6, p0, Ldev/android/dynamicisland/island/source/TorchSource;->maxLevel:I

    .line 120
    return-void
.end method

.method public static handlesTorch()Z
    .registers 1

    .line 53
    sget-boolean v0, Ldev/android/dynamicisland/island/source/TorchSource;->handlesTorch:Z

    return v0
.end method

.method public static isStockNotification(Ljava/lang/String;)Z
    .registers 2

    .line 58
    if-eqz p0, :cond_c

    const-string v0, "|com.android.systemui|4660|Flashlight|"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method private synthetic lambda$card$0(Ljava/lang/Float;)Ljava/lang/String;
    .registers 3

    .line 174
    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/source/TorchSource;->levelFor(F)I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float/2addr p1, v0

    iget v0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->maxLevel:I

    int-to-float v0, v0

    div-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "%"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private levelFor(F)I
    .registers 3

    .line 190
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget v0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->maxLevel:I

    add-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    return p1
.end method

.method private onLevel(I)V
    .registers 3

    .line 143
    iget v0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->maxLevel:I

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 144
    iget v0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->level:I

    if-eq p1, v0, :cond_1a

    .line 145
    iput p1, p0, Ldev/android/dynamicisland/island/source/TorchSource;->level:I

    .line 146
    iget-boolean p1, p0, Ldev/android/dynamicisland/island/source/TorchSource;->on:Z

    if-eqz p1, :cond_1a

    .line 147
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/TorchSource;->onChange:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 150
    :cond_1a
    return-void
.end method

.method private onMode(Z)V
    .registers 4

    .line 123
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->on:Z

    if-ne p1, v0, :cond_5

    .line 124
    return-void

    .line 126
    :cond_5
    iput-boolean p1, p0, Ldev/android/dynamicisland/island/source/TorchSource;->on:Z

    .line 127
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->onShownChanged:Ljava/lang/Runnable;

    .line 128
    if-eqz v0, :cond_e

    .line 129
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 131
    :cond_e
    if-eqz p1, :cond_31

    .line 132
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->onSince:J

    .line 134
    :try_start_16
    iget p1, p0, Ldev/android/dynamicisland/island/source/TorchSource;->maxLevel:I

    iget-object v0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->cameras:Landroid/hardware/camera2/CameraManager;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/TorchSource;->cameraId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CameraManager;->getTorchStrengthLevel(Ljava/lang/String;)I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Ldev/android/dynamicisland/island/source/TorchSource;->level:I
    :try_end_2b
    .catchall {:try_start_16 .. :try_end_2b} :catchall_2c

    .line 137
    goto :goto_31

    .line 135
    :catchall_2c
    move-exception p1

    .line 136
    iget p1, p0, Ldev/android/dynamicisland/island/source/TorchSource;->maxLevel:I

    iput p1, p0, Ldev/android/dynamicisland/island/source/TorchSource;->level:I

    .line 139
    :cond_31
    :goto_31
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/TorchSource;->onChange:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 140
    return-void
.end method

.method private t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 222
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v0

    .line 223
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
.method card()Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 9

    .line 162
    new-instance v0, Ldev/android/dynamicisland/island/model/IslandItem;

    const-string v1, "torch:brightness"

    invoke-direct {v0, v1}, Ldev/android/dynamicisland/island/model/IslandItem;-><init>(Ljava/lang/String;)V

    .line 163
    sget-object v1, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->EVENT:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    iput-object v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    .line 164
    const/4 v1, 0x0

    iput-boolean v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->iconIsImage:Z

    .line 165
    iput v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->pillColor:I

    .line 166
    const-string v2, "\uc190\uc804\ub4f1"

    const-string v3, "Flashlight"

    invoke-direct {p0, v2, v3}, Ldev/android/dynamicisland/island/source/TorchSource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    .line 167
    sget-object v2, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->TORCH:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    invoke-static {v2}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->of(Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;)Ldev/android/dynamicisland/island/graphics/GlyphIcon;

    move-result-object v2

    iput-object v2, v0, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    .line 168
    const/16 v2, -0x29f6

    iput v2, v0, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    .line 169
    sget-object v2, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->TEXT:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object v2, v0, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 170
    iget v2, p0, Ldev/android/dynamicisland/island/source/TorchSource;->level:I

    int-to-float v2, v2

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float/2addr v2, v3

    iget v3, p0, Ldev/android/dynamicisland/island/source/TorchSource;->maxLevel:I

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "%"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    .line 171
    iget v2, p0, Ldev/android/dynamicisland/island/source/TorchSource;->level:I

    add-int/lit8 v2, v2, -0x1

    int-to-float v2, v2

    iget v3, p0, Ldev/android/dynamicisland/island/source/TorchSource;->maxLevel:I

    add-int/lit8 v3, v3, -0x1

    int-to-float v3, v3

    div-float/2addr v2, v3

    iput v2, v0, Ldev/android/dynamicisland/island/model/IslandItem;->sliderValue:F

    .line 172
    iget v2, p0, Ldev/android/dynamicisland/island/source/TorchSource;->maxLevel:I

    const/16 v3, 0xa

    if-gt v2, v3, :cond_62

    iget v1, p0, Ldev/android/dynamicisland/island/source/TorchSource;->maxLevel:I

    :cond_62
    iput v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->sliderSteps:I

    .line 173
    new-instance v1, Ldev/android/dynamicisland/island/source/TorchSource$0;

    invoke-direct {v1, p0}, Ldev/android/dynamicisland/island/source/TorchSource$0;-><init>(Ldev/android/dynamicisland/island/source/TorchSource;)V

    iput-object v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->sliderChange:Ljava/util/function/Consumer;

    .line 174
    new-instance v1, Ldev/android/dynamicisland/island/source/TorchSource$2;

    invoke-direct {v1, p0}, Ldev/android/dynamicisland/island/source/TorchSource$2;-><init>(Ldev/android/dynamicisland/island/source/TorchSource;)V

    iput-object v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->sliderTrailing:Ljava/util/function/Function;

    .line 175
    iget-object v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    new-instance v2, Ldev/android/dynamicisland/island/model/IslandItem$Action;

    const-string v3, "\ub044\uae30"

    const-string v4, "Turn off"

    invoke-direct {p0, v3, v4}, Ldev/android/dynamicisland/island/source/TorchSource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ldev/android/dynamicisland/island/source/TorchSource$3;

    invoke-direct {v6, p0}, Ldev/android/dynamicisland/island/source/TorchSource$3;-><init>(Ldev/android/dynamicisland/island/source/TorchSource;)V

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v7}, Ldev/android/dynamicisland/island/model/IslandItem$Action;-><init>(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Landroid/app/PendingIntent;Ljava/lang/Runnable;Z)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 176
    iget-wide v1, p0, Ldev/android/dynamicisland/island/source/TorchSource;->onSince:J

    iput-wide v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    .line 177
    return-object v0
.end method

.method public collect(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;)V"
        }
    .end annotation

    .line 154
    sget-boolean v0, Ldev/android/dynamicisland/island/source/TorchSource;->handlesTorch:Z

    if-eqz v0, :cond_17

    iget-boolean v0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->on:Z

    if-eqz v0, :cond_17

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->eventToggles()Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_17

    .line 157
    :cond_f
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/source/TorchSource;->card()Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 158
    return-void

    .line 155
    :cond_17
    :goto_17
    return-void
.end method

.method configure(Ljava/lang/String;IIZ)V
    .registers 5

    .line 182
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/TorchSource;->cameraId:Ljava/lang/String;

    .line 183
    iput p2, p0, Ldev/android/dynamicisland/island/source/TorchSource;->maxLevel:I

    .line 184
    iput p3, p0, Ldev/android/dynamicisland/island/source/TorchSource;->level:I

    .line 185
    iput-boolean p4, p0, Ldev/android/dynamicisland/island/source/TorchSource;->on:Z

    .line 186
    const/4 p1, 0x1

    sput-boolean p1, Ldev/android/dynamicisland/island/source/TorchSource;->handlesTorch:Z

    .line 187
    return-void
.end method

.method public replacesStockNotification()Z
    .registers 2

    .line 63
    sget-boolean v0, Ldev/android/dynamicisland/island/source/TorchSource;->handlesTorch:Z

    if-eqz v0, :cond_10

    iget-boolean v0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->on:Z

    if-eqz v0, :cond_10

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->eventToggles()Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method setFraction(F)V
    .registers 6

    .line 195
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/source/TorchSource;->levelFor(F)I

    move-result p1

    .line 196
    iget v0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->level:I

    if-ne p1, v0, :cond_d

    iget-boolean v0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->on:Z

    if-eqz v0, :cond_d

    .line 197
    return-void

    .line 200
    :cond_d
    :try_start_d
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->samsungController:Ljava/lang/Object;

    .line 201
    if-eqz v0, :cond_32

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v2, "isTorchStrengthControllable"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v0, v2, v3}, Ldev/android/dynamicisland/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_32

    .line 202
    const-string v1, "setFlashlightLevel"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v1, v2}, Ldev/android/dynamicisland/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_39

    .line 204
    :cond_32
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->cameras:Landroid/hardware/camera2/CameraManager;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/TorchSource;->cameraId:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Landroid/hardware/camera2/CameraManager;->turnOnTorchWithStrengthLevel(Ljava/lang/String;I)V

    .line 206
    :goto_39
    iput p1, p0, Ldev/android/dynamicisland/island/source/TorchSource;->level:I

    .line 207
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/TorchSource;->onChange:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_40
    .catchall {:try_start_d .. :try_end_40} :catchall_41

    .line 210
    goto :goto_47

    .line 208
    :catchall_41
    move-exception p1

    .line 209
    const-string v0, "flashlight level not set"

    invoke-static {v0, p1}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 211
    :goto_47
    return-void
.end method

.method public setSamsungController(Ljava/lang/Object;)V
    .registers 2

    .line 67
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/TorchSource;->samsungController:Ljava/lang/Object;

    .line 68
    return-void
.end method

.method public start()V
    .registers 5

    .line 71
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->ctx:Landroid/content/Context;

    const-class v1, Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CameraManager;

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->cameras:Landroid/hardware/camera2/CameraManager;

    .line 73
    :try_start_c
    invoke-direct {p0}, Ldev/android/dynamicisland/island/source/TorchSource;->findTorchCamera()V
    :try_end_f
    .catchall {:try_start_c .. :try_end_f} :catchall_7d

    .line 77
    nop

    .line 78
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->cameraId:Ljava/lang/String;

    if-eqz v0, :cond_52

    iget v0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->maxLevel:I

    const/4 v1, 0x2

    if-ge v0, v1, :cond_1a

    goto :goto_52

    .line 82
    :cond_1a
    const/4 v0, 0x1

    sput-boolean v0, Ldev/android/dynamicisland/island/source/TorchSource;->handlesTorch:Z

    .line 83
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->cameraId:Ljava/lang/String;

    iget v1, p0, Ldev/android/dynamicisland/island/source/TorchSource;->maxLevel:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "flashlight brightness: camera "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " levels "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/android/dynamicisland/xposed/XLog;->i(Ljava/lang/String;)V

    .line 84
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->cameras:Landroid/hardware/camera2/CameraManager;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/TorchSource;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    new-instance v2, Ldev/android/dynamicisland/island/source/TorchSource$1;

    invoke-direct {v2, p0}, Ldev/android/dynamicisland/island/source/TorchSource$1;-><init>(Ldev/android/dynamicisland/island/source/TorchSource;)V

    invoke-virtual {v0, v1, v2}, Landroid/hardware/camera2/CameraManager;->registerTorchCallback(Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraManager$TorchCallback;)V

    .line 99
    return-void

    .line 79
    :cond_52
    :goto_52
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->cameraId:Ljava/lang/String;

    iget v1, p0, Ldev/android/dynamicisland/island/source/TorchSource;->maxLevel:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "flashlight brightness: not controllable (camera="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " levels="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/android/dynamicisland/xposed/XLog;->i(Ljava/lang/String;)V

    .line 80
    return-void

    .line 74
    :catchall_7d
    move-exception v0

    .line 75
    const-string v1, "flashlight camera not found"

    invoke-static {v1, v0}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 76
    return-void
.end method

.method turnOff()V
    .registers 4

    .line 215
    :try_start_0
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/TorchSource;->cameras:Landroid/hardware/camera2/CameraManager;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/TorchSource;->cameraId:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/hardware/camera2/CameraManager;->setTorchMode(Ljava/lang/String;Z)V
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    .line 218
    goto :goto_f

    .line 216
    :catchall_9
    move-exception v0

    .line 217
    const-string v1, "flashlight not turned off"

    invoke-static {v1, v0}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 219
    :goto_f
    return-void
.end method
