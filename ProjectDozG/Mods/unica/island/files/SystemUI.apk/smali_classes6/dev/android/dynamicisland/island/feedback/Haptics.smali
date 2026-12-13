.class public final Ldev/android/dynamicisland/island/feedback/Haptics;
.super Ljava/lang/Object;
.source "Haptics.java"


# static fields
.field private static final MIN_GAP_MS:J = 0x50L


# instance fields
.field private last:J

.field private final vibrator:Landroid/os/Vibrator;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    nop

    .line 21
    const/4 v0, 0x0

    :try_start_5
    const-class v1, Landroid/os/VibratorManager;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/VibratorManager;

    .line 22
    if-nez p1, :cond_10

    goto :goto_15

    :cond_10
    invoke-virtual {p1}, Landroid/os/VibratorManager;->getDefaultVibrator()Landroid/os/Vibrator;

    move-result-object p1
    :try_end_14
    .catchall {:try_start_5 .. :try_end_14} :catchall_16

    move-object v0, p1

    .line 25
    :goto_15
    goto :goto_17

    .line 23
    :catchall_16
    move-exception p1

    .line 26
    :goto_17
    iput-object v0, p0, Ldev/android/dynamicisland/island/feedback/Haptics;->vibrator:Landroid/os/Vibrator;

    .line 27
    return-void
.end method

.method public static perform(Landroid/view/View;I)V
    .registers 3

    .line 31
    if-eqz p0, :cond_b

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->haptics()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 32
    invoke-virtual {p0, p1}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 34
    :cond_b
    return-void
.end method

.method private play(I)V
    .registers 8

    .line 45
    iget-object v0, p0, Ldev/android/dynamicisland/island/feedback/Haptics;->vibrator:Landroid/os/Vibrator;

    if-eqz v0, :cond_28

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->haptics()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_28

    .line 48
    :cond_b
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 49
    iget-wide v2, p0, Ldev/android/dynamicisland/island/feedback/Haptics;->last:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x50

    cmp-long v2, v2, v4

    if-gez v2, :cond_1a

    .line 50
    return-void

    .line 52
    :cond_1a
    iput-wide v0, p0, Ldev/android/dynamicisland/island/feedback/Haptics;->last:J

    .line 54
    :try_start_1c
    iget-object v0, p0, Ldev/android/dynamicisland/island/feedback/Haptics;->vibrator:Landroid/os/Vibrator;

    invoke-static {p1}, Landroid/os/VibrationEffect;->createPredefined(I)Landroid/os/VibrationEffect;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V
    :try_end_25
    .catchall {:try_start_1c .. :try_end_25} :catchall_26

    .line 57
    goto :goto_27

    .line 55
    :catchall_26
    move-exception p1

    .line 58
    :goto_27
    return-void

    .line 46
    :cond_28
    :goto_28
    return-void
.end method


# virtual methods
.method public click()V
    .registers 2

    .line 41
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ldev/android/dynamicisland/island/feedback/Haptics;->play(I)V

    .line 42
    return-void
.end method

.method public tick()V
    .registers 2

    .line 37
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Ldev/android/dynamicisland/island/feedback/Haptics;->play(I)V

    .line 38
    return-void
.end method
