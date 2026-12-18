.class public Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;
.super Lcom/android/settings/core/BasePreferenceController;
.source "RamMonitorPreferenceController.java"

# interfaces
.implements Landroidx/lifecycle/LifecycleObserver;
.implements Lcom/android/settingslib/core/lifecycle/events/OnStart;
.implements Lcom/android/settingslib/core/lifecycle/events/OnStop;
.implements Ljava/lang/Runnable;


# static fields
.field private static final UPDATE_INTERVAL_MS:J = 0x7d0L


# instance fields
.field private final mHandler:Landroid/os/Handler;

.field private mPreference:Landroidx/preference/Preference;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 31
    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/BasePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 32
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mHandler:Landroid/os/Handler;

    .line 33
    return-void
.end method


# virtual methods
.method public displayPreference(Landroidx/preference/PreferenceScreen;)V
    .registers 3

    .line 37
    invoke-super {p0, p1}, Lcom/android/settings/core/BasePreferenceController;->displayPreference(Landroidx/preference/PreferenceScreen;)V

    .line 38
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->getPreferenceKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    iput-object p1, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mPreference:Landroidx/preference/Preference;

    .line 39
    return-void
.end method

.method public getAvailabilityStatus()I
    .registers 2

    .line 43
    const/4 v0, 0x0

    return v0
.end method

.method public getLaunchIntent()Landroid/content/Intent;
    .registers 2

    .line 48
    const/4 v0, 0x0

    return-object v0
.end method

.method public getStatusText()Ljava/lang/String;
    .registers 2

    .line 53
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSummary()Ljava/lang/CharSequence;
    .registers 7

    .line 58
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mContext:Landroid/content/Context;

    .line 59
    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 60
    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 61
    if-eqz v0, :cond_14

    .line 62
    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 64
    :cond_14
    iget-wide v2, v1, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    .line 65
    iget-wide v0, v1, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    .line 66
    sub-long v0, v2, v0

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 67
    cmp-long v4, v2, v4

    if-lez v4, :cond_2a

    const-wide/16 v4, 0x64

    mul-long/2addr v4, v0

    div-long/2addr v4, v2

    long-to-int v4, v4

    goto :goto_2b

    :cond_2a
    const/4 v4, 0x0

    .line 68
    :goto_2b
    iget-object v5, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v5, v0, v1}, Landroid/text/format/Formatter;->formatShortFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v0

    .line 69
    iget-object v1, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v1, v2, v3}, Landroid/text/format/Formatter;->formatShortFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v1

    .line 70
    const-string v2, "string"

    const-string v3, "unica_ram_monitor_summary"

    invoke-static {v2, v3}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 71
    iget-object v3, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v0, v1, v4}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v2, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getValue()Lcom/samsung/android/settings/cube/ControlValue;
    .registers 2

    .line 76
    const/4 v0, 0x0

    return-object v0
.end method

.method public isControllable()Z
    .registers 2

    .line 81
    const/4 v0, 0x0

    return v0
.end method

.method public needUserInteraction(Ljava/lang/Object;)Lcom/samsung/android/settings/cube/Controllable$ControllableType;
    .registers 2

    .line 86
    sget-object p1, Lcom/samsung/android/settings/cube/Controllable$ControllableType;->NO_INTERACTION:Lcom/samsung/android/settings/cube/Controllable$ControllableType;

    return-object p1
.end method

.method public onStart()V
    .registers 2

    .line 91
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 92
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->run()V

    .line 93
    return-void
.end method

.method public onStop()V
    .registers 2

    .line 97
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 98
    return-void
.end method

.method public run()V
    .registers 4

    .line 102
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mPreference:Landroidx/preference/Preference;

    .line 103
    if-eqz v0, :cond_b

    .line 104
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->getSummary()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 106
    :cond_b
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/RamMonitorPreferenceController;->mHandler:Landroid/os/Handler;

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 107
    return-void
.end method

.method public runDefaultAction()Z
    .registers 2

    .line 111
    const/4 v0, 0x0

    return v0
.end method

.method public setValue(Lcom/samsung/android/settings/cube/ControlValue;)Lcom/samsung/android/settings/cube/ControlResult;
    .registers 2

    .line 116
    const/4 p1, 0x0

    return-object p1
.end method
