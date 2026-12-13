.class final Ldev/android/dynamicisland/island/window/FadeTiming;
.super Ljava/lang/Object;
.source "FadeTiming.java"


# static fields
.field private static final IN_CURVE:Landroid/view/animation/PathInterpolator;

.field private static final IN_DELAY_MS:J = 0x28L

.field private static final IN_DURATION_MS:J = 0xc8L

.field private static final OUT_CURVE:Landroid/view/animation/PathInterpolator;

.field private static final OUT_DURATION_MS:J = 0x82L


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 11
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3ecccccd    # 0.4f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Ldev/android/dynamicisland/island/window/FadeTiming;->OUT_CURVE:Landroid/view/animation/PathInterpolator;

    .line 12
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3e4ccccd    # 0.2f

    invoke-direct {v0, v2, v2, v1, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Ldev/android/dynamicisland/island/window/FadeTiming;->IN_CURVE:Landroid/view/animation/PathInterpolator;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    return-void
.end method

.method static animator(FFLandroid/animation/ValueAnimator$AnimatorUpdateListener;)Landroid/animation/ValueAnimator;
    .registers 7

    .line 19
    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_9

    move v0, v1

    goto :goto_a

    :cond_9
    move v0, v2

    .line 20
    :goto_a
    const/4 v3, 0x2

    new-array v3, v3, [F

    aput p0, v3, v2

    aput p1, v3, v1

    invoke-static {v3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p0

    .line 21
    if-eqz v0, :cond_1a

    const-wide/16 v1, 0x82

    goto :goto_1c

    :cond_1a
    const-wide/16 v1, 0xc8

    :goto_1c
    invoke-virtual {p0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 22
    if-eqz v0, :cond_24

    const-wide/16 v1, 0x0

    goto :goto_26

    :cond_24
    const-wide/16 v1, 0x28

    :goto_26
    invoke-virtual {p0, v1, v2}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    .line 23
    if-eqz v0, :cond_2e

    sget-object p1, Ldev/android/dynamicisland/island/window/FadeTiming;->OUT_CURVE:Landroid/view/animation/PathInterpolator;

    goto :goto_30

    :cond_2e
    sget-object p1, Ldev/android/dynamicisland/island/window/FadeTiming;->IN_CURVE:Landroid/view/animation/PathInterpolator;

    :goto_30
    invoke-virtual {p0, p1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 24
    invoke-virtual {p0, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 25
    return-object p0
.end method
