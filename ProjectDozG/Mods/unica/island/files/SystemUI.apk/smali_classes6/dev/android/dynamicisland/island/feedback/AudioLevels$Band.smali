.class final Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;
.super Ljava/lang/Object;
.source "AudioLevels.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/island/feedback/AudioLevels;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Band"
.end annotation


# instance fields
.field private floor:F

.field private mean:F

.field private peak:F

.field private peakFlux:F


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 178
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldev/android/dynamicisland/island/feedback/AudioLevels-IA;)V
    .registers 2

    invoke-direct {p0}, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;-><init>()V

    return-void
.end method


# virtual methods
.method prime(F)V
    .registers 3

    .line 186
    iput p1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->floor:F

    .line 187
    iput p1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->mean:F

    .line 188
    const/high16 v0, 0x41400000    # 12.0f

    add-float/2addr p1, v0

    iput p1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->peak:F

    .line 189
    const/high16 p1, 0x40a00000    # 5.0f

    iput p1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->peakFlux:F

    .line 190
    return-void
.end method

.method update(FFF)F
    .registers 8

    .line 195
    iget v0, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->floor:F

    iget v1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->floor:F

    cmpg-float v1, p1, v1

    if-gez v1, :cond_c

    const v1, 0x3e4ccccd    # 0.2f

    goto :goto_f

    :cond_c
    const v1, 0x3b449ba6    # 0.003f

    :goto_f
    iget v2, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->floor:F

    sub-float v2, p1, v2

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->floor:F

    .line 196
    iget v0, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->floor:F

    iget v1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->peak:F

    iget v2, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->floor:F

    sub-float/2addr v1, v2

    mul-float/2addr v1, p2

    add-float/2addr v0, v1

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->peak:F

    .line 197
    iget v0, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->peak:F

    iget v1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->floor:F

    const/high16 v2, 0x41400000    # 12.0f

    add-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->peak:F

    .line 198
    iget v0, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->floor:F

    sub-float v0, p1, v0

    iget v1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->peak:F

    iget v2, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->floor:F

    sub-float/2addr v1, v2

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/android/dynamicisland/island/feedback/AudioLevels;->-$$Nest$smclamp01(F)F

    move-result v0

    .line 200
    iget v1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->mean:F

    sub-float v1, p1, v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 201
    iget v2, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->mean:F

    iget v3, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->mean:F

    sub-float/2addr p1, v3

    mul-float/2addr p1, p3

    add-float/2addr v2, p1

    iput v2, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->mean:F

    .line 202
    iget p1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->peakFlux:F

    mul-float/2addr p1, p2

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->peakFlux:F

    .line 203
    iget p1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->peakFlux:F

    const/high16 p2, 0x40a00000    # 5.0f

    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->peakFlux:F

    .line 204
    iget p1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$Band;->peakFlux:F

    div-float/2addr v1, p1

    invoke-static {v1}, Ldev/android/dynamicisland/island/feedback/AudioLevels;->-$$Nest$smclamp01(F)F

    move-result p1

    .line 206
    const p2, 0x3e99999a    # 0.3f

    mul-float/2addr p2, v0

    const p3, 0x3f4ccccd    # 0.8f

    mul-float/2addr p1, p3

    const p3, 0x3f19999a    # 0.6f

    mul-float/2addr v0, p3

    const p3, 0x3ecccccd    # 0.4f

    add-float/2addr v0, p3

    mul-float/2addr p1, v0

    add-float/2addr p2, p1

    invoke-static {p2}, Ldev/android/dynamicisland/island/feedback/AudioLevels;->-$$Nest$smclamp01(F)F

    move-result p1

    .line 207
    float-to-double p1, p1

    const-wide/high16 v0, 0x3ff8000000000000L    # 1.5

    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p1

    double-to-float p1, p1

    return p1
.end method
