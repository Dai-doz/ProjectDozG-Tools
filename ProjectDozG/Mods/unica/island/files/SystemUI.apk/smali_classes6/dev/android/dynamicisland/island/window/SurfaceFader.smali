.class final Ldev/android/dynamicisland/island/window/SurfaceFader;
.super Ljava/lang/Object;
.source "SurfaceFader.java"


# instance fields
.field private alpha:F

.field private failed:Z

.field private pivotX:F

.field private pivotY:F

.field private scale:F

.field private final transaction:Landroid/view/SurfaceControl$Transaction;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v0}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->transaction:Landroid/view/SurfaceControl$Transaction;

    .line 15
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->alpha:F

    .line 16
    iput v0, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->scale:F

    return-void
.end method


# virtual methods
.method apply(Landroid/view/View;)V
    .registers 7

    .line 45
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->failed:Z

    if-eqz v0, :cond_5

    .line 46
    return-void

    .line 49
    :cond_5
    :try_start_5
    invoke-virtual {p1}, Landroid/view/View;->getRootSurfaceControl()Landroid/view/AttachedSurfaceControl;

    move-result-object p1

    .line 50
    if-nez p1, :cond_d

    const/4 p1, 0x0

    goto :goto_16

    :cond_d
    const-string v0, "getSurfaceControl"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1, v0, v1}, Ldev/android/dynamicisland/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 51
    :goto_16
    instance-of v0, p1, Landroid/view/SurfaceControl;

    if-eqz v0, :cond_4e

    move-object v0, p1

    check-cast v0, Landroid/view/SurfaceControl;

    invoke-virtual {v0}, Landroid/view/SurfaceControl;->isValid()Z

    move-result v0

    if-eqz v0, :cond_4e

    .line 52
    check-cast p1, Landroid/view/SurfaceControl;

    .line 53
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->transaction:Landroid/view/SurfaceControl$Transaction;

    iget v1, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->alpha:F

    invoke-virtual {v0, p1, v1}, Landroid/view/SurfaceControl$Transaction;->setAlpha(Landroid/view/SurfaceControl;F)Landroid/view/SurfaceControl$Transaction;

    .line 54
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->transaction:Landroid/view/SurfaceControl$Transaction;

    iget v1, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->scale:F

    iget v2, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->scale:F

    invoke-virtual {v0, p1, v1, v2}, Landroid/view/SurfaceControl$Transaction;->setScale(Landroid/view/SurfaceControl;FF)Landroid/view/SurfaceControl$Transaction;

    .line 56
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->transaction:Landroid/view/SurfaceControl$Transaction;

    iget v1, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->pivotX:F

    iget v2, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->scale:F

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v2, v3, v2

    mul-float/2addr v1, v2

    iget v2, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->pivotY:F

    iget v4, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->scale:F

    sub-float/2addr v3, v4

    mul-float/2addr v2, v3

    invoke-virtual {v0, p1, v1, v2}, Landroid/view/SurfaceControl$Transaction;->setPosition(Landroid/view/SurfaceControl;FF)Landroid/view/SurfaceControl$Transaction;

    .line 57
    iget-object p1, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->transaction:Landroid/view/SurfaceControl$Transaction;

    invoke-virtual {p1}, Landroid/view/SurfaceControl$Transaction;->apply()V
    :try_end_4e
    .catchall {:try_start_5 .. :try_end_4e} :catchall_4f

    .line 62
    :cond_4e
    goto :goto_58

    .line 59
    :catchall_4f
    move-exception p1

    .line 60
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->failed:Z

    .line 61
    const-string v0, "surface fade failed"

    invoke-static {v0, p1}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 63
    :goto_58
    return-void
.end method

.method hasFailed()Z
    .registers 2

    .line 23
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->failed:Z

    return v0
.end method

.method isNeutral()Z
    .registers 3

    .line 28
    iget v0, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->alpha:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_10

    iget v0, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->scale:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method set(FFFF)Z
    .registers 6

    .line 33
    iget v0, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->alpha:F

    cmpl-float v0, p1, v0

    if-nez v0, :cond_1a

    iget v0, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->scale:F

    cmpl-float v0, p2, v0

    if-nez v0, :cond_1a

    iget v0, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->pivotX:F

    cmpl-float v0, p3, v0

    if-nez v0, :cond_1a

    iget v0, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->pivotY:F

    cmpl-float v0, p4, v0

    if-nez v0, :cond_1a

    .line 34
    const/4 p1, 0x0

    return p1

    .line 36
    :cond_1a
    iput p1, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->alpha:F

    .line 37
    iput p2, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->scale:F

    .line 38
    iput p3, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->pivotX:F

    .line 39
    iput p4, p0, Ldev/android/dynamicisland/island/window/SurfaceFader;->pivotY:F

    .line 40
    const/4 p1, 0x1

    return p1
.end method
