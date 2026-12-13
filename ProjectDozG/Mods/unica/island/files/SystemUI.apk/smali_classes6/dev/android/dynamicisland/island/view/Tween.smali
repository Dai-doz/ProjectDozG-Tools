.class public final Ldev/android/dynamicisland/island/view/Tween;
.super Ljava/lang/Object;
.source "Tween.java"


# instance fields
.field private final duration:J

.field private from:F

.field private start:J

.field private to:F


# direct methods
.method public constructor <init>(FJ)V
    .registers 4

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput p1, p0, Ldev/android/dynamicisland/island/view/Tween;->to:F

    .line 12
    iput p1, p0, Ldev/android/dynamicisland/island/view/Tween;->from:F

    .line 13
    iput-wide p2, p0, Ldev/android/dynamicisland/island/view/Tween;->duration:J

    .line 14
    return-void
.end method


# virtual methods
.method public running(J)Z
    .registers 5

    .line 31
    iget-wide v0, p0, Ldev/android/dynamicisland/island/view/Tween;->start:J

    sub-long/2addr p1, v0

    iget-wide v0, p0, Ldev/android/dynamicisland/island/view/Tween;->duration:J

    cmp-long p1, p1, v0

    if-gez p1, :cond_b

    const/4 p1, 0x1

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    return p1
.end method

.method public set(FJ)V
    .registers 5

    .line 22
    iget v0, p0, Ldev/android/dynamicisland/island/view/Tween;->to:F

    cmpl-float v0, p1, v0

    if-nez v0, :cond_7

    .line 23
    return-void

    .line 25
    :cond_7
    invoke-virtual {p0, p2, p3}, Ldev/android/dynamicisland/island/view/Tween;->value(J)F

    move-result v0

    iput v0, p0, Ldev/android/dynamicisland/island/view/Tween;->from:F

    .line 26
    iput p1, p0, Ldev/android/dynamicisland/island/view/Tween;->to:F

    .line 27
    iput-wide p2, p0, Ldev/android/dynamicisland/island/view/Tween;->start:J

    .line 28
    return-void
.end method

.method public value(J)F
    .registers 7

    .line 17
    iget v0, p0, Ldev/android/dynamicisland/island/view/Tween;->from:F

    iget v1, p0, Ldev/android/dynamicisland/island/view/Tween;->to:F

    iget v2, p0, Ldev/android/dynamicisland/island/view/Tween;->from:F

    sub-float/2addr v1, v2

    iget-wide v2, p0, Ldev/android/dynamicisland/island/view/Tween;->start:J

    sub-long/2addr p1, v2

    long-to-float p1, p1

    iget-wide v2, p0, Ldev/android/dynamicisland/island/view/Tween;->duration:J

    long-to-float p2, v2

    div-float/2addr p1, p2

    invoke-static {p1}, Ldev/android/dynamicisland/island/view/IslandView;->easeInOut(F)F

    move-result p1

    mul-float/2addr v1, p1

    add-float/2addr v0, v1

    return v0
.end method
