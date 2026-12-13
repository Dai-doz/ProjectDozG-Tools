.class public final synthetic Ldev/android/dynamicisland/island/window/ClockDateEraser$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/window/ClockDateEraser;"
    method = "onStep"
    proto = "(Landroid/animation/ValueAnimator;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/window/ClockDateEraser;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/window/ClockDateEraser;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser$0;->f$0:Ldev/android/dynamicisland/island/window/ClockDateEraser;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/ClockDateEraser$0;->f$0:Ldev/android/dynamicisland/island/window/ClockDateEraser;

    invoke-static {v0, p1}, Ldev/android/dynamicisland/island/window/ClockDateEraser;->$r8$lambda$bvnKCFqYBKQJCxbSjJX9NbNh78g(Ldev/android/dynamicisland/island/window/ClockDateEraser;Landroid/animation/ValueAnimator;)V

    return-void
.end method
