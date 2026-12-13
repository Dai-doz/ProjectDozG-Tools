.class public final Ldev/android/dynamicisland/island/feedback/AudioLevels;
.super Ljava/lang/Object;
.source "AudioLevels.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;
    }
.end annotation


# static fields
.field public static final BANDS:I = 0x5

.field private static final EDGES_HZ:[F

.field private static final LIVE_WINDOW_MS:J = 0x1f4L

.field private static final MEAN_TIME_S:F = 0.25f

.field private static final MIN_FLUX_DB:F = 5.0f

.field private static final MIN_SPAN_DB:F = 12.0f

.field private static final PEAK_HALF_LIFE_S:F = 7.0f

.field private static final RETRY_MS:J = 0x7530L

.field private static final SILENCE_DB:F = 8.0f


# instance fields
.field private final bands:[Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;

.field private final bg:Landroid/os/Handler;

.field private failedAt:J

.field private volatile lastData:J

.field private lastFft:J

.field private final levels:[F

.field private primed:Z

.field private viz:Landroid/media/audiofx/Visualizer;

.field private wanted:Z


# direct methods
.method public static synthetic $r8$lambda$AG50UGVxUE0RHsGMviPKwul1UJ4(Ldev/android/dynamicisland/island/feedback/AudioLevels;Z)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/feedback/AudioLevels;->lambda$setActive$0(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monFft(Ldev/android/dynamicisland/island/feedback/AudioLevels;[BI)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/island/feedback/AudioLevels;->onFft([BI)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smclamp01(F)F
    .registers 1

    invoke-static {p0}, Ldev/android/dynamicisland/island/feedback/AudioLevels;->clamp01(F)F

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 23
    const/4 v0, 0x6

    new-array v0, v0, [F

    fill-array-data v0, :array_a

    sput-object v0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->EDGES_HZ:[F

    return-void

    nop

    :array_a
    .array-data 4
        0x42480000    # 50.0f
        0x43200000    # 160.0f
        0x43e10000    # 450.0f
        0x44960000    # 1200.0f
        0x45480000    # 3200.0f
        0x460ca000    # 9000.0f
    .end array-data
.end method

.method public constructor <init>()V
    .registers 6

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    const/4 v0, 0x5

    new-array v1, v0, [Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;

    iput-object v1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->bands:[Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;

    .line 40
    new-array v1, v0, [F

    iput-object v1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->levels:[F

    .line 50
    new-instance v1, Landroid/os/HandlerThread;

    const-string v2, "DynamicIslandAudio"

    invoke-direct {v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 51
    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 52
    new-instance v2, Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v2, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->bg:Landroid/os/Handler;

    .line 53
    const/4 v1, 0x0

    :goto_22
    if-ge v1, v0, :cond_31

    .line 54
    iget-object v2, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->bands:[Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;

    new-instance v3, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;-><init>(Ldev/android/dynamicisland/island/feedback/AudioLevels-IA;)V

    aput-object v3, v2, v1

    .line 53
    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    .line 56
    :cond_31
    return-void
.end method

.method private applyActive(Z)V
    .registers 3

    .line 80
    nop

    .line 84
    iget-object v0, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->viz:Landroid/media/audiofx/Visualizer;

    .line 80
    if-eqz p1, :cond_b

    .line 81
    if-nez v0, :cond_10

    .line 82
    invoke-direct {p0}, Ldev/android/dynamicisland/island/feedback/AudioLevels;->start()V

    goto :goto_10

    .line 84
    :cond_b
    if-eqz v0, :cond_10

    .line 85
    invoke-direct {p0}, Ldev/android/dynamicisland/island/feedback/AudioLevels;->stop()V

    .line 87
    :cond_10
    :goto_10
    return-void
.end method

.method private static bandDb([BII)F
    .registers 8

    .line 164
    array-length v0, p0

    div-int/lit8 v0, v0, 0x2

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .line 165
    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 166
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 167
    nop

    .line 168
    const/4 v0, 0x0

    move v2, p1

    :goto_14
    if-gt v2, p2, :cond_26

    .line 169
    mul-int/lit8 v3, v2, 0x2

    aget-byte v4, p0, v3

    int-to-float v4, v4

    .line 170
    add-int/2addr v3, v1

    aget-byte v3, p0, v3

    int-to-float v3, v3

    .line 171
    mul-float/2addr v4, v4

    mul-float/2addr v3, v3

    add-float/2addr v4, v3

    add-float/2addr v0, v4

    .line 168
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 173
    :cond_26
    sub-int/2addr p2, p1

    add-int/2addr p2, v1

    int-to-float p0, p2

    div-float/2addr v0, p0

    float-to-double p0, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    double-to-float p0, p0

    .line 174
    float-to-double p0, p0

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    add-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->log10(D)D

    move-result-wide p0

    const-wide/high16 v0, 0x4034000000000000L    # 20.0

    mul-double/2addr p0, v0

    double-to-float p0, p0

    return p0
.end method

.method private static clamp01(F)F
    .registers 2

    .line 212
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method private synthetic lambda$setActive$0(Z)V
    .registers 2

    .line 65
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/feedback/AudioLevels;->applyActive(Z)V

    return-void
.end method

.method private onFft([BI)V
    .registers 15

    .line 136
    array-length v0, p1

    .line 137
    const/16 v1, 0x8

    if-lt v0, v1, :cond_87

    if-gtz p2, :cond_9

    goto/16 :goto_87

    .line 140
    :cond_9
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 141
    iget-wide v3, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->lastFft:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    const/high16 v4, 0x447a0000    # 1000.0f

    if-nez v3, :cond_1b

    const v3, 0x3d072b02    # 0.033f

    goto :goto_28

    :cond_1b
    iget-wide v5, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->lastFft:J

    sub-long v5, v1, v5

    long-to-float v3, v5

    div-float/2addr v3, v4

    const v5, 0x3e4ccccd    # 0.2f

    invoke-static {v5, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 142
    :goto_28
    iput-wide v1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->lastFft:J

    .line 143
    const/high16 v5, 0x40e00000    # 7.0f

    div-float v5, v3, v5

    float-to-double v5, v5

    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    double-to-float v5, v5

    .line 144
    const/high16 v6, 0x3e800000    # 0.25f

    div-float/2addr v3, v6

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 145
    int-to-float p2, p2

    div-float/2addr p2, v4

    int-to-float v0, v0

    div-float/2addr p2, v0

    .line 146
    nop

    .line 147
    const/4 v0, 0x0

    const/4 v4, 0x1

    move v6, v0

    move v7, v4

    :goto_48
    const/4 v8, 0x5

    if-ge v6, v8, :cond_80

    .line 148
    sget-object v8, Ldev/android/dynamicisland/island/feedback/AudioLevels;->EDGES_HZ:[F

    aget v8, v8, v6

    div-float/2addr v8, p2

    float-to-int v8, v8

    sget-object v9, Ldev/android/dynamicisland/island/feedback/AudioLevels;->EDGES_HZ:[F

    add-int/lit8 v10, v6, 0x1

    aget v9, v9, v10

    div-float/2addr v9, p2

    float-to-int v9, v9

    invoke-static {p1, v8, v9}, Ldev/android/dynamicisland/island/feedback/AudioLevels;->bandDb([BII)F

    move-result v8

    .line 149
    const/high16 v9, 0x41000000    # 8.0f

    cmpg-float v9, v8, v9

    if-gtz v9, :cond_65

    move v9, v4

    goto :goto_66

    :cond_65
    move v9, v0

    :goto_66
    and-int/2addr v7, v9

    .line 150
    iget-boolean v9, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->primed:Z

    if-nez v9, :cond_72

    .line 151
    iget-object v9, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->bands:[Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;

    aget-object v9, v9, v6

    invoke-virtual {v9, v8}, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->prime(F)V

    .line 153
    :cond_72
    iget-object v9, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->levels:[F

    iget-object v11, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->bands:[Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;

    aget-object v11, v11, v6

    invoke-virtual {v11, v8, v5, v3}, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->update(FFF)F

    move-result v8

    aput v8, v9, v6

    .line 147
    move v6, v10

    goto :goto_48

    .line 155
    :cond_80
    iput-boolean v4, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->primed:Z

    .line 156
    if-nez v7, :cond_86

    .line 157
    iput-wide v1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->lastData:J

    .line 159
    :cond_86
    return-void

    .line 138
    :cond_87
    :goto_87
    return-void
.end method

.method private start()V
    .registers 9

    .line 90
    iget-wide v0, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->failedAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_15

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v4, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->failedAt:J

    sub-long/2addr v0, v4

    const-wide/16 v4, 0x7530

    cmp-long v0, v0, v4

    if-ltz v0, :cond_76

    .line 92
    :cond_15
    :try_start_15
    new-instance v0, Landroid/media/audiofx/Visualizer;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/media/audiofx/Visualizer;-><init>(I)V

    .line 93
    invoke-virtual {v0, v1}, Landroid/media/audiofx/Visualizer;->setEnabled(Z)I

    .line 94
    invoke-static {}, Landroid/media/audiofx/Visualizer;->getCaptureSizeRange()[I

    move-result-object v4

    .line 95
    aget v5, v4, v1

    const/4 v6, 0x1

    aget v4, v4, v6

    const/16 v7, 0x400

    invoke-static {v7, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/media/audiofx/Visualizer;->setCaptureSize(I)I

    .line 96
    invoke-virtual {v0, v1}, Landroid/media/audiofx/Visualizer;->setScalingMode(I)I

    .line 97
    invoke-static {}, Landroid/media/audiofx/Visualizer;->getMaxCaptureRate()I

    move-result v4

    const/16 v5, 0x7530

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 98
    new-instance v5, Ldev/android/dynamicisland/island/feedback/AudioLevels$1;

    invoke-direct {v5, p0}, Ldev/android/dynamicisland/island/feedback/AudioLevels$1;-><init>(Ldev/android/dynamicisland/island/feedback/AudioLevels;)V

    invoke-virtual {v0, v5, v4, v1, v6}, Landroid/media/audiofx/Visualizer;->setDataCaptureListener(Landroid/media/audiofx/Visualizer$OnDataCaptureListener;IZZ)I

    .line 108
    invoke-virtual {v0, v6}, Landroid/media/audiofx/Visualizer;->setEnabled(Z)I

    .line 109
    iput-object v0, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->viz:Landroid/media/audiofx/Visualizer;

    .line 110
    iput-wide v2, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->failedAt:J

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "visualizer started, rate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/android/dynamicisland/xposed/XLog;->d(Ljava/lang/String;)V
    :try_end_66
    .catchall {:try_start_15 .. :try_end_66} :catchall_67

    .line 116
    goto :goto_76

    .line 112
    :catchall_67
    move-exception v0

    .line 113
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->failedAt:J

    .line 114
    const/4 v1, 0x0

    iput-object v1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->viz:Landroid/media/audiofx/Visualizer;

    .line 115
    const-string v1, "visualizer unavailable"

    invoke-static {v1, v0}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 118
    :cond_76
    :goto_76
    return-void
.end method

.method private stop()V
    .registers 5

    .line 122
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->viz:Landroid/media/audiofx/Visualizer;

    invoke-virtual {v1, v0}, Landroid/media/audiofx/Visualizer;->setEnabled(Z)I

    .line 123
    iget-object v1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->viz:Landroid/media/audiofx/Visualizer;

    invoke-virtual {v1}, Landroid/media/audiofx/Visualizer;->release()V
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_c

    .line 126
    goto :goto_d

    .line 124
    :catchall_c
    move-exception v1

    .line 127
    :goto_d
    const/4 v1, 0x0

    iput-object v1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->viz:Landroid/media/audiofx/Visualizer;

    .line 128
    move v1, v0

    :goto_11
    const/4 v2, 0x5

    if-ge v1, v2, :cond_1c

    .line 129
    iget-object v2, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->levels:[F

    const/4 v3, 0x0

    aput v3, v2, v1

    .line 128
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 131
    :cond_1c
    iput-boolean v0, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->primed:Z

    .line 132
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->lastFft:J

    .line 133
    return-void
.end method


# virtual methods
.method public isLive()Z
    .registers 5

    .line 70
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->wanted:Z

    if-eqz v0, :cond_13

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->lastData:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1f4

    cmp-long v0, v0, v2

    if-gez v0, :cond_13

    const/4 v0, 0x1

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    return v0
.end method

.method public level(I)F
    .registers 3

    .line 75
    iget-object v0, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->levels:[F

    aget p1, v0, p1

    return p1
.end method

.method public setActive(Z)V
    .registers 4

    .line 60
    if-eqz p1, :cond_a

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->visualizer()Z

    move-result p1

    if-eqz p1, :cond_a

    const/4 p1, 0x1

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    .line 61
    :goto_b
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->wanted:Z

    if-ne p1, v0, :cond_10

    .line 62
    return-void

    .line 64
    :cond_10
    iput-boolean p1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->wanted:Z

    .line 65
    iget-object v0, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels;->bg:Landroid/os/Handler;

    new-instance v1, Ldev/android/dynamicisland/island/feedback/AudioLevels$0;

    invoke-direct {v1, p0, p1}, Ldev/android/dynamicisland/island/feedback/AudioLevels$0;-><init>(Ldev/android/dynamicisland/island/feedback/AudioLevels;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 66
    return-void
.end method
