.class Ldev/android/dynamicisland/island/window/IconAlphaFade$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "IconAlphaFade.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/android/dynamicisland/island/window/IconAlphaFade;->animateTo(F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/android/dynamicisland/island/window/IconAlphaFade;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/window/IconAlphaFade;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 35
    iput-object p1, p0, Ldev/android/dynamicisland/island/window/IconAlphaFade$1;->this$0:Ldev/android/dynamicisland/island/window/IconAlphaFade;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    .line 39
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IconAlphaFade$1;->this$0:Ldev/android/dynamicisland/island/window/IconAlphaFade;

    invoke-static {v0}, Ldev/android/dynamicisland/island/window/IconAlphaFade;->-$$Nest$fgetrunning(Ldev/android/dynamicisland/island/window/IconAlphaFade;)Landroid/animation/ValueAnimator;

    move-result-object v0

    if-ne v0, p1, :cond_e

    .line 40
    iget-object p1, p0, Ldev/android/dynamicisland/island/window/IconAlphaFade$1;->this$0:Ldev/android/dynamicisland/island/window/IconAlphaFade;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ldev/android/dynamicisland/island/window/IconAlphaFade;->-$$Nest$fputrunning(Ldev/android/dynamicisland/island/window/IconAlphaFade;Landroid/animation/ValueAnimator;)V

    .line 42
    :cond_e
    return-void
.end method
