.class public Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;
.super Lcom/android/settings/core/BasePreferenceController;
.source "CpuGpuTemperaturePreferenceController.java"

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

    .line 34
    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/BasePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 35
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->mHandler:Landroid/os/Handler;

    .line 36
    return-void
.end method

.method private formatTemperature(F)Ljava/lang/String;
    .registers 4

    .line 115
    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_18

    .line 116
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "%.1f\u00b0C"

    invoke-static {v0, v1, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 118
    :cond_18
    const-string p1, "N/A"

    return-object p1
.end method

.method private readTemperature(II)F
    .registers 6

    .line 123
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->mContext:Landroid/content/Context;

    const-string v2, "hardware_properties"

    .line 124
    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/HardwarePropertiesManager;

    .line 125
    if-eqz v1, :cond_20

    .line 126
    invoke-virtual {v1, p1, p2}, Landroid/os/HardwarePropertiesManager;->getDeviceTemperatures(II)[F

    move-result-object p2

    .line 127
    if-eqz p2, :cond_20

    array-length v1, p2

    if-lez v1, :cond_20

    const/4 v1, 0x0

    aget v2, p2, v1

    cmpl-float v2, v2, v0

    if-lez v2, :cond_20

    .line 128
    aget p1, p2, v1
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1f} :catch_21

    return p1

    .line 132
    :cond_20
    goto :goto_22

    .line 131
    :catch_21
    move-exception p2

    .line 133
    :goto_22
    if-nez p1, :cond_27

    .line 134
    const-string p1, "/sys/class/thermal/thermal_zone0/temp"

    goto :goto_29

    .line 135
    :cond_27
    const-string p1, "/sys/class/thermal/thermal_zone1/temp"

    :goto_29
    nop

    .line 136
    :try_start_2a
    new-instance p2, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/FileReader;

    invoke-direct {v1, p1}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {p2, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_34} :catch_56

    .line 137
    :try_start_34
    invoke-virtual {p2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1
    :try_end_40
    .catchall {:try_start_34 .. :try_end_40} :catchall_4c

    .line 138
    const/high16 v1, 0x447a0000    # 1000.0f

    cmpl-float v2, p1, v1

    if-ltz v2, :cond_47

    .line 139
    div-float/2addr p1, v1

    .line 141
    :cond_47
    nop

    .line 142
    :try_start_48
    invoke-virtual {p2}, Ljava/io/BufferedReader;->close()V
    :try_end_4b
    .catch Ljava/lang/Exception; {:try_start_48 .. :try_end_4b} :catch_56

    .line 141
    return p1

    .line 136
    :catchall_4c
    move-exception p1

    :try_start_4d
    invoke-virtual {p2}, Ljava/io/BufferedReader;->close()V
    :try_end_50
    .catchall {:try_start_4d .. :try_end_50} :catchall_51

    goto :goto_55

    :catchall_51
    move-exception p2

    :try_start_52
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_55
    throw p1
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_52 .. :try_end_56} :catch_56

    .line 142
    :catch_56
    move-exception p1

    .line 143
    return v0
.end method


# virtual methods
.method public displayPreference(Landroidx/preference/PreferenceScreen;)V
    .registers 3

    .line 40
    invoke-super {p0, p1}, Lcom/android/settings/core/BasePreferenceController;->displayPreference(Landroidx/preference/PreferenceScreen;)V

    .line 41
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->getPreferenceKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    iput-object p1, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->mPreference:Landroidx/preference/Preference;

    .line 42
    return-void
.end method

.method public getAvailabilityStatus()I
    .registers 2

    .line 46
    const/4 v0, 0x0

    return v0
.end method

.method public getLaunchIntent()Landroid/content/Intent;
    .registers 2

    .line 51
    const/4 v0, 0x0

    return-object v0
.end method

.method public getStatusText()Ljava/lang/String;
    .registers 2

    .line 56
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSummary()Ljava/lang/CharSequence;
    .registers 5

    .line 61
    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->readTemperature(II)F

    move-result v1

    .line 63
    const/4 v2, 0x1

    invoke-direct {p0, v2, v0}, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->readTemperature(II)F

    move-result v0

    .line 65
    const-string v2, "string"

    const-string v3, "unica_cpu_gpu_temp_summary"

    invoke-static {v2, v3}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 66
    iget-object v3, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->mContext:Landroid/content/Context;

    invoke-direct {p0, v1}, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->formatTemperature(F)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0}, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->formatTemperature(F)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v2, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getValue()Lcom/samsung/android/settings/cube/ControlValue;
    .registers 2

    .line 71
    const/4 v0, 0x0

    return-object v0
.end method

.method public isControllable()Z
    .registers 2

    .line 76
    const/4 v0, 0x0

    return v0
.end method

.method public needUserInteraction(Ljava/lang/Object;)Lcom/samsung/android/settings/cube/Controllable$ControllableType;
    .registers 2

    .line 81
    sget-object p1, Lcom/samsung/android/settings/cube/Controllable$ControllableType;->NO_INTERACTION:Lcom/samsung/android/settings/cube/Controllable$ControllableType;

    return-object p1
.end method

.method public onStart()V
    .registers 2

    .line 86
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 87
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->run()V

    .line 88
    return-void
.end method

.method public onStop()V
    .registers 2

    .line 92
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 93
    return-void
.end method

.method public run()V
    .registers 4

    .line 97
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->mPreference:Landroidx/preference/Preference;

    .line 98
    if-eqz v0, :cond_b

    .line 99
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->getSummary()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 101
    :cond_b
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/CpuGpuTemperaturePreferenceController;->mHandler:Landroid/os/Handler;

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 102
    return-void
.end method

.method public runDefaultAction()Z
    .registers 2

    .line 106
    const/4 v0, 0x0

    return v0
.end method

.method public setValue(Lcom/samsung/android/settings/cube/ControlValue;)Lcom/samsung/android/settings/cube/ControlResult;
    .registers 2

    .line 111
    const/4 p1, 0x0

    return-object p1
.end method
