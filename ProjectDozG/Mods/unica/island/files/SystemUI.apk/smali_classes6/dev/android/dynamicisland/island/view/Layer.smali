.class public final Ldev/android/dynamicisland/island/view/Layer;
.super Ljava/lang/Object;
.source "Layer.java"


# static fields
.field private static final ELAPSED_FINISHED:J = 0x1fffffffffffffffL

.field private static final IN_DURATION_MS:F = 260.0f

.field private static final IN_SCALE_FROM:F = 0.8f

.field private static final OUT_DURATION_MS:F = 110.0f

.field private static final SCALE_RANGE:F = 0.12f

.field private static final SETTLE_MS:J = 0x140L


# instance fields
.field final content:Ldev/android/dynamicisland/island/view/Content;

.field final delay:J

.field final fromAlpha:F

.field final outgoing:Z

.field slideDir:I

.field final start:J


# direct methods
.method private constructor <init>(Ldev/android/dynamicisland/island/view/Content;JJZF)V
    .registers 8

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Ldev/android/dynamicisland/island/view/Layer;->content:Ldev/android/dynamicisland/island/view/Content;

    .line 33
    iput-wide p2, p0, Ldev/android/dynamicisland/island/view/Layer;->start:J

    .line 34
    iput-wide p4, p0, Ldev/android/dynamicisland/island/view/Layer;->delay:J

    .line 35
    iput-boolean p6, p0, Ldev/android/dynamicisland/island/view/Layer;->outgoing:Z

    .line 36
    iput p7, p0, Ldev/android/dynamicisland/island/view/Layer;->fromAlpha:F

    .line 37
    return-void
.end method

.method static incoming(Ldev/android/dynamicisland/island/view/Content;JJ)Ldev/android/dynamicisland/island/view/Layer;
    .registers 13

    .line 40
    new-instance v0, Ldev/android/dynamicisland/island/view/Layer;

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    move-object v1, p0

    move-wide v2, p1

    move-wide v4, p3

    invoke-direct/range {v0 .. v7}, Ldev/android/dynamicisland/island/view/Layer;-><init>(Ldev/android/dynamicisland/island/view/Content;JJZF)V

    return-object v0
.end method

.method static shown(Ldev/android/dynamicisland/island/view/Content;)Ldev/android/dynamicisland/island/view/Layer;
    .registers 9

    .line 45
    new-instance v0, Ldev/android/dynamicisland/island/view/Layer;

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v7}, Ldev/android/dynamicisland/island/view/Layer;-><init>(Ldev/android/dynamicisland/island/view/Content;JJZF)V

    return-object v0
.end method

.method static shownLike(Ldev/android/dynamicisland/island/view/Content;Ldev/android/dynamicisland/island/view/Layer;)Ldev/android/dynamicisland/island/view/Layer;
    .registers 10

    .line 50
    new-instance v0, Ldev/android/dynamicisland/island/view/Layer;

    iget-wide v2, p1, Ldev/android/dynamicisland/island/view/Layer;->start:J

    iget-wide v4, p1, Ldev/android/dynamicisland/island/view/Layer;->delay:J

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    move-object v1, p0

    invoke-direct/range {v0 .. v7}, Ldev/android/dynamicisland/island/view/Layer;-><init>(Ldev/android/dynamicisland/island/view/Content;JJZF)V

    .line 51
    iget p0, p1, Ldev/android/dynamicisland/island/view/Layer;->slideDir:I

    iput p0, v0, Ldev/android/dynamicisland/island/view/Layer;->slideDir:I

    .line 52
    return-object v0
.end method


# virtual methods
.method alpha(J)F
    .registers 4

    .line 80
    invoke-virtual {p0, p1, p2}, Ldev/android/dynamicisland/island/view/Layer;->progress(J)F

    move-result p1

    .line 81
    iget-boolean p2, p0, Ldev/android/dynamicisland/island/view/Layer;->outgoing:Z

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p2, :cond_f

    iget p2, p0, Ldev/android/dynamicisland/island/view/Layer;->fromAlpha:F

    sub-float/2addr v0, p1

    mul-float/2addr p2, v0

    goto :goto_14

    :cond_f
    sub-float p1, v0, p1

    mul-float/2addr p1, p1

    sub-float p2, v0, p1

    :goto_14
    return p2
.end method

.method elapsedIn(J)J
    .registers 5

    .line 73
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/view/Layer;->outgoing:Z

    if-eqz v0, :cond_a

    .line 74
    const-wide p1, 0x1fffffffffffffffL

    return-wide p1

    .line 76
    :cond_a
    iget-wide v0, p0, Ldev/android/dynamicisland/island/view/Layer;->start:J

    sub-long/2addr p1, v0

    iget-wide v0, p0, Ldev/android/dynamicisland/island/view/Layer;->delay:J

    sub-long/2addr p1, v0

    return-wide p1
.end method

.method finished(J)Z
    .registers 4

    .line 107
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/view/Layer;->outgoing:Z

    if-eqz v0, :cond_10

    invoke-virtual {p0, p1, p2}, Ldev/android/dynamicisland/island/view/Layer;->progress(J)F

    move-result p1

    const/high16 p2, 0x3f800000    # 1.0f

    cmpl-float p1, p1, p2

    if-ltz p1, :cond_10

    const/4 p1, 0x1

    goto :goto_11

    :cond_10
    const/4 p1, 0x0

    :goto_11
    return p1
.end method

.method offset(J)F
    .registers 4

    .line 95
    iget v0, p0, Ldev/android/dynamicisland/island/view/Layer;->slideDir:I

    if-nez v0, :cond_6

    .line 96
    const/4 p1, 0x0

    return p1

    .line 98
    :cond_6
    invoke-virtual {p0, p1, p2}, Ldev/android/dynamicisland/island/view/Layer;->progress(J)F

    move-result p1

    .line 99
    iget-boolean p2, p0, Ldev/android/dynamicisland/island/view/Layer;->outgoing:Z

    .line 103
    iget v0, p0, Ldev/android/dynamicisland/island/view/Layer;->slideDir:I

    .line 99
    if-eqz p2, :cond_13

    .line 100
    int-to-float p2, v0

    mul-float/2addr p2, p1

    return p2

    .line 102
    :cond_13
    const/high16 p2, 0x3f800000    # 1.0f

    sub-float p1, p2, p1

    mul-float/2addr p1, p1

    sub-float p1, p2, p1

    .line 103
    int-to-float v0, v0

    sub-float/2addr p2, p1

    mul-float/2addr v0, p2

    return v0
.end method

.method progress(J)F
    .registers 6

    .line 69
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/view/Layer;->outgoing:Z

    iget-wide v1, p0, Ldev/android/dynamicisland/island/view/Layer;->start:J

    sub-long/2addr p1, v1

    if-eqz v0, :cond_b

    long-to-float p1, p1

    const/high16 p2, 0x42dc0000    # 110.0f

    goto :goto_11

    :cond_b
    iget-wide v0, p0, Ldev/android/dynamicisland/island/view/Layer;->delay:J

    sub-long/2addr p1, v0

    long-to-float p1, p1

    const/high16 p2, 0x43820000    # 260.0f

    :goto_11
    div-float/2addr p1, p2

    invoke-static {p1}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result p1

    return p1
.end method

.method scale(J)F
    .registers 3

    .line 85
    invoke-virtual {p0, p1, p2}, Ldev/android/dynamicisland/island/view/Layer;->progress(J)F

    move-result p1

    .line 86
    iget-boolean p2, p0, Ldev/android/dynamicisland/island/view/Layer;->outgoing:Z

    if-eqz p2, :cond_10

    .line 87
    const p2, 0x3df5c28f    # 0.12f

    mul-float/2addr p1, p2

    const/high16 p2, 0x3f800000    # 1.0f

    sub-float/2addr p2, p1

    return p2

    .line 90
    :cond_10
    const p2, 0x3e4ccccc    # 0.19999999f

    invoke-static {p1}, Ldev/android/dynamicisland/island/graphics/Easing;->easeOutBack(F)F

    move-result p1

    mul-float/2addr p1, p2

    const p2, 0x3f4ccccd    # 0.8f

    add-float/2addr p1, p2

    return p1
.end method

.method settled(J)Z
    .registers 5

    .line 111
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/view/Layer;->outgoing:Z

    if-nez v0, :cond_12

    iget-wide v0, p0, Ldev/android/dynamicisland/island/view/Layer;->start:J

    sub-long/2addr p1, v0

    iget-wide v0, p0, Ldev/android/dynamicisland/island/view/Layer;->delay:J

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x140

    cmp-long p1, p1, v0

    if-lez p1, :cond_12

    const/4 p1, 0x1

    goto :goto_13

    :cond_12
    const/4 p1, 0x0

    :goto_13
    return p1
.end method

.method slide(I)Ldev/android/dynamicisland/island/view/Layer;
    .registers 2

    .line 56
    iput p1, p0, Ldev/android/dynamicisland/island/view/Layer;->slideDir:I

    .line 57
    return-object p0
.end method

.method toOutgoing(JI)Ldev/android/dynamicisland/island/view/Layer;
    .registers 12

    .line 62
    new-instance v0, Ldev/android/dynamicisland/island/view/Layer;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Layer;->content:Ldev/android/dynamicisland/island/view/Content;

    const/4 v6, 0x1

    invoke-virtual {p0, p1, p2}, Ldev/android/dynamicisland/island/view/Layer;->alpha(J)F

    move-result v7

    const-wide/16 v4, 0x0

    move-wide v2, p1

    invoke-direct/range {v0 .. v7}, Ldev/android/dynamicisland/island/view/Layer;-><init>(Ldev/android/dynamicisland/island/view/Content;JJZF)V

    .line 63
    iput p3, v0, Ldev/android/dynamicisland/island/view/Layer;->slideDir:I

    .line 64
    return-object v0
.end method
