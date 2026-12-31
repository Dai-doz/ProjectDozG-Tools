.class public final Lcom/projectdozg/unlock/UnlockItemState;
.super Ljava/lang/Object;
.source "UnlockItemState.java"


# instance fields
.field public ax:F

.field public ay:F

.field public c:F

.field public delayNs:J

.field public dock:Z

.field public dy:F

.field public k:F

.field public om:F

.field public tNs:J

.field public ts:F

.field public v:F

.field public view:Landroid/view/View;

.field public x:F


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 2

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/projectdozg/unlock/UnlockItemState;->view:Landroid/view/View;

    .line 23
    return-void
.end method


# virtual methods
.method public apply(Landroid/graphics/Matrix;FF)V
    .registers 10

    .line 26
    iget-object v0, p0, Lcom/projectdozg/unlock/UnlockItemState;->view:Landroid/view/View;

    .line 27
    if-nez v0, :cond_5

    .line 28
    return-void

    .line 30
    :cond_5
    iget v1, p0, Lcom/projectdozg/unlock/UnlockItemState;->x:F

    .line 31
    iget-boolean v2, p0, Lcom/projectdozg/unlock/UnlockItemState;->dock:Z

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    if-eqz v2, :cond_1a

    .line 32
    sub-float p2, v4, v1

    iget v2, p0, Lcom/projectdozg/unlock/UnlockItemState;->dy:F

    mul-float/2addr p2, v2

    invoke-virtual {p1, v3, p2}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 33
    invoke-virtual {v0, p1}, Landroid/view/View;->setAnimationMatrix(Landroid/graphics/Matrix;)V

    goto :goto_29

    .line 35
    :cond_1a
    sub-float v2, v4, v1

    .line 36
    sub-float/2addr p2, v4

    mul-float/2addr p2, v2

    add-float/2addr p2, v4

    .line 37
    iget v2, p0, Lcom/projectdozg/unlock/UnlockItemState;->ax:F

    iget v5, p0, Lcom/projectdozg/unlock/UnlockItemState;->ay:F

    invoke-virtual {p1, p2, p2, v2, v5}, Landroid/graphics/Matrix;->setScale(FFFF)V

    .line 38
    invoke-virtual {v0, p1}, Landroid/view/View;->setAnimationMatrix(Landroid/graphics/Matrix;)V

    .line 40
    :goto_29
    mul-float/2addr p3, v1

    .line 41
    cmpg-float p1, p3, v3

    if-gez p1, :cond_2f

    .line 42
    goto :goto_36

    .line 43
    :cond_2f
    cmpl-float p1, p3, v4

    if-lez p1, :cond_35

    .line 44
    move v3, v4

    goto :goto_36

    .line 43
    :cond_35
    move v3, p3

    .line 46
    :goto_36
    invoke-virtual {v0, v3}, Landroid/view/View;->setTransitionAlpha(F)V

    .line 47
    return-void
.end method

.method public restore()V
    .registers 3

    .line 50
    iget-object v0, p0, Lcom/projectdozg/unlock/UnlockItemState;->view:Landroid/view/View;

    .line 51
    if-nez v0, :cond_5

    .line 52
    return-void

    .line 55
    :cond_5
    const/4 v1, 0x0

    :try_start_6
    invoke-virtual {v0, v1}, Landroid/view/View;->setAnimationMatrix(Landroid/graphics/Matrix;)V

    .line 56
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setTransitionAlpha(F)V
    :try_end_e
    .catchall {:try_start_6 .. :try_end_e} :catchall_f

    .line 58
    goto :goto_10

    .line 57
    :catchall_f
    move-exception v0

    .line 59
    :goto_10
    return-void
.end method
