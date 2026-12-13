.class final Ldev/android/dynamicisland/island/window/BlurLayer$Slot;
.super Landroid/view/View;
.source "BlurLayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/island/window/BlurLayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Slot"
.end annotation


# instance fields
.field private blurApplied:Z

.field private blurCorner:F

.field private lastCorner:F

.field private final owner:Ljava/lang/Object;

.field placedInFrame:I

.field final synthetic this$0:Ldev/android/dynamicisland/island/window/BlurLayer;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/window/BlurLayer;Landroid/content/Context;Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 141
    iput-object p1, p0, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->this$0:Ldev/android/dynamicisland/island/window/BlurLayer;

    .line 142
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 134
    const/4 p1, -0x1

    iput p1, p0, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->placedInFrame:I

    .line 139
    const/high16 p1, -0x40800000    # -1.0f

    iput p1, p0, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->lastCorner:F

    .line 143
    iput-object p3, p0, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->owner:Ljava/lang/Object;

    .line 144
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->setWillNotDraw(Z)V

    .line 145
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->setVisibility(I)V

    .line 146
    return-void
.end method

.method private refreshBlur(F)V
    .registers 7

    .line 165
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 166
    iget v1, p0, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->lastCorner:F

    sub-float v1, p1, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x3e800000    # 0.25f

    mul-float/2addr v2, v0

    cmpg-float v1, v1, v2

    const/4 v2, 0x1

    if-gez v1, :cond_1c

    move v1, v2

    goto :goto_1d

    :cond_1c
    const/4 v1, 0x0

    .line 167
    :goto_1d
    iput p1, p0, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->lastCorner:F

    .line 168
    iget-boolean v3, p0, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->blurApplied:Z

    if-eqz v3, :cond_3c

    .line 169
    iget v3, p0, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->blurCorner:F

    sub-float v3, p1, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    .line 172
    const/high16 v4, 0x41000000    # 8.0f

    mul-float/2addr v4, v0

    cmpg-float v4, v3, v4

    if-gez v4, :cond_3c

    if-eqz v1, :cond_3b

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    cmpg-float v0, v3, v0

    if-gez v0, :cond_3c

    .line 173
    :cond_3b
    return-void

    .line 177
    :cond_3c
    const/16 v0, 0x78

    const/high16 v1, 0x14000000

    :try_start_40
    invoke-static {p0, v0, p1, v1}, Ldev/android/dynamicisland/island/window/SemBlur;->apply(Landroid/view/View;IFI)V

    .line 178
    iput-boolean v2, p0, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->blurApplied:Z

    .line 179
    iput p1, p0, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->blurCorner:F
    :try_end_47
    .catchall {:try_start_40 .. :try_end_47} :catchall_48

    .line 183
    goto :goto_51

    .line 180
    :catchall_48
    move-exception p1

    .line 181
    const-string v0, "blur update failed"

    invoke-static {v0, p1}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 182
    invoke-static {}, Ldev/android/dynamicisland/island/window/SemBlur;->giveUp()V

    .line 184
    :goto_51
    return-void
.end method


# virtual methods
.method hide()V
    .registers 3

    .line 187
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_b

    .line 188
    invoke-virtual {p0, v1}, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->setVisibility(I)V

    .line 190
    :cond_b
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 6

    .line 200
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->this$0:Ldev/android/dynamicisland/island/window/BlurLayer;

    invoke-static {v0}, Ldev/android/dynamicisland/island/window/BlurLayer;->-$$Nest$fgetpainter(Ldev/android/dynamicisland/island/window/BlurLayer;)Ldev/android/dynamicisland/island/view/CardPainter;

    move-result-object v0

    if-eqz v0, :cond_1d

    .line 201
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->this$0:Ldev/android/dynamicisland/island/window/BlurLayer;

    invoke-static {v0}, Ldev/android/dynamicisland/island/window/BlurLayer;->-$$Nest$fgetpainter(Ldev/android/dynamicisland/island/window/BlurLayer;)Ldev/android/dynamicisland/island/view/CardPainter;

    move-result-object v0

    iget-object v1, p0, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->owner:Ljava/lang/Object;

    invoke-virtual {p0}, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->getLeft()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->getTop()I

    move-result v3

    int-to-float v3, v3

    invoke-interface {v0, v1, p1, v2, v3}, Ldev/android/dynamicisland/island/view/CardPainter;->paintCard(Ljava/lang/Object;Landroid/graphics/Canvas;FF)V

    .line 203
    :cond_1d
    return-void
.end method

.method removeBlur()V
    .registers 2

    .line 193
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->blurApplied:Z

    if-eqz v0, :cond_d

    invoke-static {}, Ldev/android/dynamicisland/island/window/SemBlur;->isSupported()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 194
    invoke-static {p0}, Ldev/android/dynamicisland/island/window/SemBlur;->clear(Landroid/view/View;)V

    .line 196
    :cond_d
    return-void
.end method

.method update(Landroid/graphics/RectF;FF)V
    .registers 7

    .line 149
    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_48

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_13

    goto :goto_48

    .line 153
    :cond_13
    iget v0, p1, Landroid/graphics/RectF;->left:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget v1, p1, Landroid/graphics/RectF;->top:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget v2, p1, Landroid/graphics/RectF;->right:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p0, v0, v1, v2, p1}, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->setLeftTopRightBottom(IIII)V

    .line 154
    invoke-virtual {p0, p3}, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->setAlpha(F)V

    .line 155
    invoke-static {}, Ldev/android/dynamicisland/island/window/SemBlur;->isSupported()Z

    move-result p1

    if-eqz p1, :cond_3a

    .line 156
    invoke-direct {p0, p2}, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->refreshBlur(F)V

    .line 158
    :cond_3a
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_44

    .line 159
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->setVisibility(I)V

    .line 161
    :cond_44
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->invalidate()V

    .line 162
    return-void

    .line 150
    :cond_48
    :goto_48
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->hide()V

    .line 151
    return-void
.end method
