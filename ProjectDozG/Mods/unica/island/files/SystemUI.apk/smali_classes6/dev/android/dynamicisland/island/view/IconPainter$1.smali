.class synthetic Ldev/android/dynamicisland/island/view/IconPainter$1;
.super Ljava/lang/Object;
.source "IconPainter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/island/view/IconPainter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$dev$android$dynamicisland$island$model$IslandItem$Trailing:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 135
    invoke-static {}, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->values()[Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Ldev/android/dynamicisland/island/view/IconPainter$1;->$SwitchMap$dev$android$dynamicisland$island$model$IslandItem$Trailing:[I

    :try_start_9
    sget-object v0, Ldev/android/dynamicisland/island/view/IconPainter$1;->$SwitchMap$dev$android$dynamicisland$island$model$IslandItem$Trailing:[I

    sget-object v1, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->TEXT:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_14
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_14} :catch_15

    goto :goto_16

    :catch_15
    move-exception v0

    :goto_16
    :try_start_16
    sget-object v0, Ldev/android/dynamicisland/island/view/IconPainter$1;->$SwitchMap$dev$android$dynamicisland$island$model$IslandItem$Trailing:[I

    sget-object v1, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->CHRONOMETER:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_21
    .catch Ljava/lang/NoSuchFieldError; {:try_start_16 .. :try_end_21} :catch_22

    goto :goto_23

    :catch_22
    move-exception v0

    :goto_23
    :try_start_23
    sget-object v0, Ldev/android/dynamicisland/island/view/IconPainter$1;->$SwitchMap$dev$android$dynamicisland$island$model$IslandItem$Trailing:[I

    sget-object v1, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->PROGRESS_RING:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_23 .. :try_end_2e} :catch_2f

    goto :goto_30

    :catch_2f
    move-exception v0

    :goto_30
    :try_start_30
    sget-object v0, Ldev/android/dynamicisland/island/view/IconPainter$1;->$SwitchMap$dev$android$dynamicisland$island$model$IslandItem$Trailing:[I

    sget-object v1, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->WAVEFORM:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_30 .. :try_end_3b} :catch_3c

    goto :goto_3d

    :catch_3c
    move-exception v0

    :goto_3d
    return-void
.end method
