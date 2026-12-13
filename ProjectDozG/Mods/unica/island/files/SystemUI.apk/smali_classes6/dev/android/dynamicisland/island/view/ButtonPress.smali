.class final Ldev/android/dynamicisland/island/view/ButtonPress;
.super Ljava/lang/Object;
.source "ButtonPress.java"


# static fields
.field private static final DOWN_MS:J = 0x6eL

.field private static final UP_MS:J = 0x17cL

.field private static final WOBBLE_CYCLES:F = 1.6f


# instance fields
.field private amountAtRelease:F

.field private downAt:J

.field private held:Z

.field private itemKey:Ljava/lang/String;

.field private final pressed:Landroid/graphics/RectF;

.field private upAt:J


# direct methods
.method constructor <init>()V
    .registers 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/ButtonPress;->pressed:Landroid/graphics/RectF;

    return-void
.end method

.method private amount(J)F
    .registers 8

    .line 58
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/view/ButtonPress;->held:Z

    if-eqz v0, :cond_10

    .line 59
    iget-wide v0, p0, Ldev/android/dynamicisland/island/view/ButtonPress;->downAt:J

    sub-long/2addr p1, v0

    long-to-float p1, p1

    const/high16 p2, 0x42dc0000    # 110.0f

    div-float/2addr p1, p2

    invoke-static {p1}, Ldev/android/dynamicisland/island/graphics/Easing;->easeOutCubic(F)F

    move-result p1

    return p1

    .line 61
    :cond_10
    iget-wide v0, p0, Ldev/android/dynamicisland/island/view/ButtonPress;->upAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-nez v0, :cond_1a

    .line 62
    return v1

    .line 64
    :cond_1a
    iget-wide v2, p0, Ldev/android/dynamicisland/island/view/ButtonPress;->upAt:J

    sub-long/2addr p1, v2

    long-to-float p1, p1

    const/high16 p2, 0x43be0000    # 380.0f

    div-float/2addr p1, p2

    .line 65
    const/high16 p2, 0x3f800000    # 1.0f

    cmpl-float v0, p1, p2

    if-ltz v0, :cond_28

    .line 66
    return v1

    .line 68
    :cond_28
    iget v0, p0, Ldev/android/dynamicisland/island/view/ButtonPress;->amountAtRelease:F

    float-to-double v1, p1

    const-wide v3, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v1, v3

    const-wide v3, 0x3ff99999a0000000L    # 1.600000023841858

    mul-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    sub-float/2addr p2, p1

    float-to-double p1, p2

    mul-double/2addr v1, p1

    mul-double/2addr v1, p1

    double-to-float p1, v1

    mul-float/2addr v0, p1

    return v0
.end method


# virtual methods
.method animating()Z
    .registers 5

    .line 46
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/view/ButtonPress;->held:Z

    if-nez v0, :cond_1c

    iget-wide v0, p0, Ldev/android/dynamicisland/island/view/ButtonPress;->upAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1a

    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v0

    iget-wide v2, p0, Ldev/android/dynamicisland/island/view/ButtonPress;->upAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x17c

    cmp-long v0, v0, v2

    if-gez v0, :cond_1a

    goto :goto_1c

    :cond_1a
    const/4 v0, 0x0

    goto :goto_1d

    :cond_1c
    :goto_1c
    const/4 v0, 0x1

    :goto_1d
    return v0
.end method

.method of(Ldev/android/dynamicisland/island/view/card/Btn;Ldev/android/dynamicisland/island/model/IslandItem;)F
    .registers 7

    .line 51
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/view/ButtonPress;->held:Z

    if-nez v0, :cond_c

    iget-wide v0, p0, Ldev/android/dynamicisland/island/view/ButtonPress;->upAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_44

    :cond_c
    iget-object p2, p2, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/ButtonPress;->itemKey:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_44

    iget-object p2, p1, Ldev/android/dynamicisland/island/view/card/Btn;->r:Landroid/graphics/RectF;

    .line 52
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result p2

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/ButtonPress;->pressed:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    sub-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float p2, p2, v0

    if-gtz p2, :cond_44

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/card/Btn;->r:Landroid/graphics/RectF;

    .line 53
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result p1

    iget-object p2, p0, Ldev/android/dynamicisland/island/view/ButtonPress;->pressed:Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result p2

    sub-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_44

    const/4 p1, 0x1

    goto :goto_45

    :cond_44
    const/4 p1, 0x0

    .line 54
    :goto_45
    if-eqz p1, :cond_50

    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide p1

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/island/view/ButtonPress;->amount(J)F

    move-result p1

    goto :goto_51

    :cond_50
    const/4 p1, 0x0

    :goto_51
    return p1
.end method

.method press(Ldev/android/dynamicisland/island/view/card/Btn;Ldev/android/dynamicisland/island/model/IslandItem;)V
    .registers 4

    .line 28
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/ButtonPress;->pressed:Landroid/graphics/RectF;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/card/Btn;->r:Landroid/graphics/RectF;

    invoke-virtual {v0, p1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 29
    iget-object p1, p2, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    iput-object p1, p0, Ldev/android/dynamicisland/island/view/ButtonPress;->itemKey:Ljava/lang/String;

    .line 30
    const/4 p1, 0x1

    iput-boolean p1, p0, Ldev/android/dynamicisland/island/view/ButtonPress;->held:Z

    .line 31
    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide p1

    iput-wide p1, p0, Ldev/android/dynamicisland/island/view/ButtonPress;->downAt:J

    .line 32
    const-wide/16 p1, 0x0

    iput-wide p1, p0, Ldev/android/dynamicisland/island/view/ButtonPress;->upAt:J

    .line 33
    return-void
.end method

.method release()V
    .registers 4

    .line 36
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/view/ButtonPress;->held:Z

    if-nez v0, :cond_5

    .line 37
    return-void

    .line 39
    :cond_5
    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v0

    .line 40
    const/4 v2, 0x0

    iput-boolean v2, p0, Ldev/android/dynamicisland/island/view/ButtonPress;->held:Z

    .line 41
    invoke-direct {p0, v0, v1}, Ldev/android/dynamicisland/island/view/ButtonPress;->amount(J)F

    move-result v2

    iput v2, p0, Ldev/android/dynamicisland/island/view/ButtonPress;->amountAtRelease:F

    .line 42
    iput-wide v0, p0, Ldev/android/dynamicisland/island/view/ButtonPress;->upAt:J

    .line 43
    return-void
.end method
