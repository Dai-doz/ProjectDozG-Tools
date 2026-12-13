.class final Ldev/android/dynamicisland/island/window/ClockDateEraser;
.super Landroid/graphics/drawable/Drawable;
.source "ClockDateEraser.java"


# instance fields
.field private final clock:Landroid/widget/TextView;

.field private final eraser:Landroid/graphics/Paint;

.field private installed:Z

.field private running:Landroid/animation/ValueAnimator;

.field private splitX:F

.field private target:F

.field private visibility:F


# direct methods
.method public static synthetic $r8$lambda$bvnKCFqYBKQJCxbSjJX9NbNh78g(Ldev/android/dynamicisland/island/window/ClockDateEraser;Landroid/animation/ValueAnimator;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/window/ClockDateEraser;->onStep(Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method constructor <init>(Landroid/widget/TextView;)V
    .registers 4

    .line 30
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 21
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->eraser:Landroid/graphics/Paint;

    .line 25
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->visibility:F

    .line 26
    iput v0, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->target:F

    .line 31
    iput-object p1, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->clock:Landroid/widget/TextView;

    .line 32
    iget-object p1, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->eraser:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->DST_OUT:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 33
    return-void
.end method

.method private install()V
    .registers 4

    .line 78
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->installed:Z

    if-nez v0, :cond_13

    .line 79
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->installed:Z

    .line 80
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->clock:Landroid/widget/TextView;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 81
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->clock:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 83
    :cond_13
    return-void
.end method

.method private onStep(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 70
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->visibility:F

    .line 71
    iget-object p1, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->clock:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->invalidate()V

    .line 72
    iget p1, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->visibility:F

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float p1, p1, v0

    if-nez p1, :cond_22

    iget p1, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->target:F

    cmpl-float p1, p1, v0

    if-nez p1, :cond_22

    .line 73
    invoke-direct {p0}, Ldev/android/dynamicisland/island/window/ClockDateEraser;->uninstall()V

    .line 75
    :cond_22
    return-void
.end method

.method private uninstall()V
    .registers 4

    .line 86
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->installed:Z

    if-eqz v0, :cond_1a

    .line 87
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->installed:Z

    .line 88
    iget-object v1, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->clock:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/4 v2, 0x0

    if-ne v1, p0, :cond_15

    .line 89
    iget-object v1, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->clock:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 91
    :cond_15
    iget-object v1, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->clock:Landroid/widget/TextView;

    invoke-virtual {v1, v0, v2}, Landroid/widget/TextView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 93
    :cond_1a
    return-void
.end method


# virtual methods
.method animateTo(F)V
    .registers 4

    .line 44
    iget v0, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->target:F

    cmpl-float v0, p1, v0

    if-nez v0, :cond_7

    .line 45
    return-void

    .line 47
    :cond_7
    iput p1, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->target:F

    .line 48
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->running:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_12

    .line 49
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->running:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 51
    :cond_12
    iget v0, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->visibility:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_19

    .line 52
    return-void

    .line 54
    :cond_19
    invoke-direct {p0}, Ldev/android/dynamicisland/island/window/ClockDateEraser;->install()V

    .line 55
    iget v0, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->visibility:F

    new-instance v1, Ldev/android/dynamicisland/island/window/ClockDateEraser$0;

    invoke-direct {v1, p0}, Ldev/android/dynamicisland/island/window/ClockDateEraser$0;-><init>(Ldev/android/dynamicisland/island/window/ClockDateEraser;)V

    invoke-static {v0, p1, v1}, Ldev/android/dynamicisland/island/window/FadeTiming;->animator(FFLandroid/animation/ValueAnimator$AnimatorUpdateListener;)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->running:Landroid/animation/ValueAnimator;

    .line 56
    iget-object p1, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->running:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 57
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 10

    .line 97
    iget v0, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->visibility:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_9

    .line 98
    return-void

    .line 100
    :cond_9
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->eraser:Landroid/graphics/Paint;

    iget v2, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->visibility:F

    sub-float/2addr v1, v2

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 101
    iget v3, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->splitX:F

    iget-object v0, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->clock:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getWidth()I

    move-result v0

    int-to-float v5, v0

    iget-object v0, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->clock:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getHeight()I

    move-result v0

    int-to-float v6, v0

    iget-object v7, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->eraser:Landroid/graphics/Paint;

    const/4 v4, 0x0

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 102
    return-void
.end method

.method public getOpacity()I
    .registers 2

    .line 116
    const/4 v0, -0x3

    return v0
.end method

.method isHiding()Z
    .registers 3

    .line 40
    iget v0, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->target:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method reset()V
    .registers 2

    .line 61
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->running:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_9

    .line 62
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->running:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 64
    :cond_9
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->visibility:F

    .line 65
    iput v0, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->target:F

    .line 66
    invoke-direct {p0}, Ldev/android/dynamicisland/island/window/ClockDateEraser;->uninstall()V

    .line 67
    return-void
.end method

.method public setAlpha(I)V
    .registers 2

    .line 107
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2

    .line 112
    return-void
.end method

.method setSplit(F)V
    .registers 2

    .line 36
    iput p1, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser;->splitX:F

    .line 37
    return-void
.end method
