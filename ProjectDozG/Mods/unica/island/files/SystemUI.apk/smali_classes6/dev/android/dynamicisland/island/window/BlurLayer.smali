.class public final Ldev/android/dynamicisland/island/window/BlurLayer;
.super Landroid/widget/FrameLayout;
.source "BlurLayer.java"

# interfaces
.implements Ldev/android/dynamicisland/island/view/BlurSink;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/island/window/BlurLayer$Slot;
    }
.end annotation


# static fields
.field private static final BLUR_RADIUS:I = 0x78

.field private static final BLUR_TINT:I = 0x14000000

.field private static final CORNER_EPSILON_DP:F = 8.0f

.field private static final MIN_SLOT_SIZE:F = 2.0f

.field private static final MISSED_FRAMES_BEFORE_HIDE:I = 0x1

.field private static final RELEASE_BLUR_LINGER_MS:J = 0x20L


# instance fields
.field private frame:I

.field private painter:Ldev/android/dynamicisland/island/view/CardPainter;

.field private final placed:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/window/BlurLayer$Slot;",
            ">;"
        }
    .end annotation
.end field

.field private final slots:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ldev/android/dynamicisland/island/window/BlurLayer$Slot;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$N-256Mb413rZeX3ghasSmPyPPGs(Ldev/android/dynamicisland/island/window/BlurLayer;Ldev/android/dynamicisland/island/window/BlurLayer$Slot;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/window/BlurLayer;->lambda$release$0(Ldev/android/dynamicisland/island/window/BlurLayer$Slot;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetpainter(Ldev/android/dynamicisland/island/window/BlurLayer;)Ldev/android/dynamicisland/island/view/CardPainter;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/island/window/BlurLayer;->painter:Ldev/android/dynamicisland/island/view/CardPainter;

    return-object p0
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 46
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 38
    new-instance p1, Ljava/util/IdentityHashMap;

    invoke-direct {p1}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/window/BlurLayer;->slots:Ljava/util/Map;

    .line 41
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/window/BlurLayer;->placed:Ljava/util/List;

    .line 47
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/window/BlurLayer;->setClipChildren(Z)V

    .line 48
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/window/BlurLayer;->setWillNotDraw(Z)V

    .line 49
    return-void
.end method

.method static isSupported()Z
    .registers 1

    .line 61
    invoke-static {}, Ldev/android/dynamicisland/island/window/SemBlur;->isSupported()Z

    move-result v0

    return v0
.end method

.method private keepPlacementOrder()V
    .registers 7

    .line 107
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/window/BlurLayer;->getChildCount()I

    move-result v0

    iget-object v1, p0, Ldev/android/dynamicisland/island/window/BlurLayer;->placed:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v0, v1

    .line 108
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ltz v0, :cond_11

    move v3, v1

    goto :goto_12

    :cond_11
    move v3, v2

    .line 109
    :goto_12
    move v4, v2

    :goto_13
    if-eqz v3, :cond_31

    iget-object v5, p0, Ldev/android/dynamicisland/island/window/BlurLayer;->placed:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_31

    .line 110
    add-int v3, v0, v4

    invoke-virtual {p0, v3}, Ldev/android/dynamicisland/island/window/BlurLayer;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    iget-object v5, p0, Ldev/android/dynamicisland/island/window/BlurLayer;->placed:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    if-ne v3, v5, :cond_2d

    move v3, v1

    goto :goto_2e

    :cond_2d
    move v3, v2

    .line 109
    :goto_2e
    add-int/lit8 v4, v4, 0x1

    goto :goto_13

    .line 112
    :cond_31
    if-nez v3, :cond_49

    .line 113
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/BlurLayer;->placed:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_39
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_49

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;

    .line 114
    invoke-virtual {v1}, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->bringToFront()V

    .line 115
    goto :goto_39

    .line 117
    :cond_49
    return-void
.end method

.method private synthetic lambda$release$0(Ldev/android/dynamicisland/island/window/BlurLayer$Slot;)V
    .registers 2

    .line 125
    invoke-virtual {p1}, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->removeBlur()V

    .line 126
    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/window/BlurLayer;->removeView(Landroid/view/View;)V

    .line 127
    return-void
.end method


# virtual methods
.method public available()Z
    .registers 2

    .line 66
    invoke-static {}, Ldev/android/dynamicisland/island/window/SemBlur;->isSupported()Z

    move-result v0

    return v0
.end method

.method public beginFrame()V
    .registers 2

    .line 76
    iget v0, p0, Ldev/android/dynamicisland/island/window/BlurLayer;->frame:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldev/android/dynamicisland/island/window/BlurLayer;->frame:I

    .line 77
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/BlurLayer;->placed:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 78
    return-void
.end method

.method public endFrame()V
    .registers 5

    .line 95
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/BlurLayer;->slots:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;

    .line 98
    iget v2, p0, Ldev/android/dynamicisland/island/window/BlurLayer;->frame:I

    iget v3, v1, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->placedInFrame:I

    sub-int/2addr v2, v3

    const/4 v3, 0x1

    if-le v2, v3, :cond_21

    .line 99
    invoke-virtual {v1}, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->hide()V

    .line 101
    :cond_21
    goto :goto_a

    .line 102
    :cond_22
    invoke-direct {p0}, Ldev/android/dynamicisland/island/window/BlurLayer;->keepPlacementOrder()V

    .line 103
    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 6

    .line 58
    return-void
.end method

.method public place(Ljava/lang/Object;Landroid/graphics/RectF;FF)V
    .registers 7

    .line 82
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/BlurLayer;->slots:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;

    .line 83
    if-nez v0, :cond_21

    .line 84
    new-instance v0, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;

    invoke-virtual {p0}, Ldev/android/dynamicisland/island/window/BlurLayer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;-><init>(Ldev/android/dynamicisland/island/window/BlurLayer;Landroid/content/Context;Ljava/lang/Object;)V

    .line 85
    iget-object v1, p0, Ldev/android/dynamicisland/island/window/BlurLayer;->slots:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, 0x0

    invoke-direct {p1, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, p1}, Ldev/android/dynamicisland/island/window/BlurLayer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 88
    :cond_21
    iget p1, p0, Ldev/android/dynamicisland/island/window/BlurLayer;->frame:I

    iput p1, v0, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->placedInFrame:I

    .line 89
    iget-object p1, p0, Ldev/android/dynamicisland/island/window/BlurLayer;->placed:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 90
    invoke-virtual {v0, p2, p3, p4}, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;->update(Landroid/graphics/RectF;FF)V

    .line 91
    return-void
.end method

.method public release(Ljava/lang/Object;)V
    .registers 5

    .line 121
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/BlurLayer;->slots:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldev/android/dynamicisland/island/window/BlurLayer$Slot;

    .line 122
    if-eqz p1, :cond_14

    .line 124
    new-instance v0, Ldev/android/dynamicisland/island/window/BlurLayer$0;

    invoke-direct {v0, p0, p1}, Ldev/android/dynamicisland/island/window/BlurLayer$0;-><init>(Ldev/android/dynamicisland/island/window/BlurLayer;Ldev/android/dynamicisland/island/window/BlurLayer$Slot;)V

    const-wide/16 v1, 0x20

    invoke-virtual {p0, v0, v1, v2}, Ldev/android/dynamicisland/island/window/BlurLayer;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 129
    :cond_14
    return-void
.end method

.method public setPainter(Ldev/android/dynamicisland/island/view/CardPainter;)V
    .registers 2

    .line 71
    iput-object p1, p0, Ldev/android/dynamicisland/island/window/BlurLayer;->painter:Ldev/android/dynamicisland/island/view/CardPainter;

    .line 72
    return-void
.end method
