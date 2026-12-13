.class final Ldev/android/dynamicisland/island/window/IconAlphaFade;
.super Ljava/lang/Object;
.source "IconAlphaFade.java"


# instance fields
.field private running:Landroid/animation/ValueAnimator;

.field private target:F

.field private final view:Landroid/view/View;


# direct methods
.method public static synthetic $r8$lambda$LFw2mp5wlGYpLzbRSAq0J57_ln8(Ldev/android/dynamicisland/island/window/IconAlphaFade;Landroid/animation/ValueAnimator;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/window/IconAlphaFade;->lambda$animateTo$0(Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetrunning(Ldev/android/dynamicisland/island/window/IconAlphaFade;)Landroid/animation/ValueAnimator;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/island/window/IconAlphaFade;->running:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputrunning(Ldev/android/dynamicisland/island/window/IconAlphaFade;Landroid/animation/ValueAnimator;)V
    .registers 2

    iput-object p1, p0, Ldev/android/dynamicisland/island/window/IconAlphaFade;->running:Landroid/animation/ValueAnimator;

    return-void
.end method

.method constructor <init>(Landroid/view/View;)V
    .registers 3

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldev/android/dynamicisland/island/window/IconAlphaFade;->target:F

    .line 15
    iput-object p1, p0, Ldev/android/dynamicisland/island/window/IconAlphaFade;->view:Landroid/view/View;

    .line 16
    return-void
.end method

.method private synthetic lambda$animateTo$0(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 34
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IconAlphaFade;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setTransitionAlpha(F)V

    return-void
.end method


# virtual methods
.method animateTo(F)V
    .registers 4

    .line 24
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IconAlphaFade;->running:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_10

    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IconAlphaFade;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTransitionAlpha()F

    move-result v0

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    .line 25
    :goto_11
    iget v1, p0, Ldev/android/dynamicisland/island/window/IconAlphaFade;->target:F

    cmpl-float v1, p1, v1

    if-nez v1, :cond_1a

    if-nez v0, :cond_1a

    .line 26
    return-void

    .line 28
    :cond_1a
    iput p1, p0, Ldev/android/dynamicisland/island/window/IconAlphaFade;->target:F

    .line 29
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/window/IconAlphaFade;->cancel()V

    .line 30
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IconAlphaFade;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTransitionAlpha()F

    move-result v0

    .line 31
    cmpl-float v1, v0, p1

    if-nez v1, :cond_2a

    .line 32
    return-void

    .line 34
    :cond_2a
    new-instance v1, Ldev/android/dynamicisland/island/window/IconAlphaFade$0;

    invoke-direct {v1, p0}, Ldev/android/dynamicisland/island/window/IconAlphaFade$0;-><init>(Ldev/android/dynamicisland/island/window/IconAlphaFade;)V

    invoke-static {v0, p1, v1}, Ldev/android/dynamicisland/island/window/FadeTiming;->animator(FFLandroid/animation/ValueAnimator$AnimatorUpdateListener;)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 35
    new-instance v0, Ldev/android/dynamicisland/island/window/IconAlphaFade$1;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/island/window/IconAlphaFade$1;-><init>(Ldev/android/dynamicisland/island/window/IconAlphaFade;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 44
    iput-object p1, p0, Ldev/android/dynamicisland/island/window/IconAlphaFade;->running:Landroid/animation/ValueAnimator;

    .line 45
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 46
    return-void
.end method

.method cancel()V
    .registers 2

    .line 49
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IconAlphaFade;->running:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_c

    .line 50
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IconAlphaFade;->running:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 51
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/android/dynamicisland/island/window/IconAlphaFade;->running:Landroid/animation/ValueAnimator;

    .line 53
    :cond_c
    return-void
.end method

.method isHiding()Z
    .registers 3

    .line 19
    iget v0, p0, Ldev/android/dynamicisland/island/window/IconAlphaFade;->target:F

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
