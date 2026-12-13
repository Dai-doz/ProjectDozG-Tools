.class public final Ldev/android/dynamicisland/island/view/card/RemoteBody;
.super Ldev/android/dynamicisland/island/view/card/CardBody;
.source "RemoteBody.java"


# static fields
.field private static final MAX_CONTENT_HEIGHT_DP:F = 300.0f

.field private static final MIN_CONTENT_HEIGHT_DP:F = 40.0f


# instance fields
.field public final pad:F

.field public final view:Landroid/view/View;


# direct methods
.method public constructor <init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;F)V
    .registers 8

    .line 22
    invoke-direct {p0, p1, p2, p3}, Ldev/android/dynamicisland/island/view/card/CardBody;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;F)V

    .line 23
    const/high16 v0, 0x41600000    # 14.0f

    invoke-virtual {p1, v0}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v0

    iput v0, p0, Ldev/android/dynamicisland/island/view/card/RemoteBody;->pad:F

    .line 24
    iget v0, p0, Ldev/android/dynamicisland/island/view/card/RemoteBody;->pad:F

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    sub-float/2addr p3, v0

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    const/4 v0, 0x1

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    .line 25
    invoke-virtual {p1, p2}, Ldev/android/dynamicisland/island/view/IslandView;->remoteViewFor(Ldev/android/dynamicisland/island/model/IslandItem;)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Ldev/android/dynamicisland/island/view/card/RemoteBody;->view:Landroid/view/View;

    .line 26
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/card/RemoteBody;->view:Landroid/view/View;

    .line 27
    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p3, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 28
    const/high16 v2, 0x43960000    # 300.0f

    invoke-virtual {p1, v2}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, -0x80000000

    invoke-static {v2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 26
    invoke-virtual {p2, v0, v2}, Landroid/view/View;->measure(II)V

    .line 29
    const/high16 p2, 0x42200000    # 40.0f

    invoke-virtual {p1, p2}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iget-object p2, p0, Ldev/android/dynamicisland/island/view/card/RemoteBody;->view:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 30
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/card/RemoteBody;->view:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    .line 31
    if-eqz p2, :cond_5f

    iget v0, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-ne v0, p3, :cond_5f

    iget p2, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq p2, p1, :cond_69

    .line 32
    :cond_5f
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/card/RemoteBody;->view:Landroid/view/View;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, p3, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 34
    :cond_69
    int-to-float p1, p1

    iget p2, p0, Ldev/android/dynamicisland/island/view/card/RemoteBody;->pad:F

    mul-float/2addr p2, v1

    add-float/2addr p1, p2

    iput p1, p0, Ldev/android/dynamicisland/island/view/card/RemoteBody;->h:F

    .line 35
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;FFFJ)V
    .registers 7

    .line 39
    return-void
.end method
