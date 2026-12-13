.class final Ldev/android/dynamicisland/island/view/Scene;
.super Ljava/lang/Object;
.source "Scene.java"


# static fields
.field static final SHADE_PULLED_EPS:F = 0.001f


# instance fields
.field blur:Ldev/android/dynamicisland/island/view/BlurSink;

.field bubbleIn:Ldev/android/dynamicisland/island/view/Layer;

.field bubbleOut:Ldev/android/dynamicisland/island/view/Layer;

.field final cards:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/view/Card;",
            ">;"
        }
    .end annotation
.end field

.field held:Z

.field final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;"
        }
    .end annotation
.end field

.field keptWidth:F

.field mainIn:Ldev/android/dynamicisland/island/view/Layer;

.field mainOut:Ldev/android/dynamicisland/island/view/Layer;

.field final minimized:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;"
        }
    .end annotation
.end field

.field mode:Ldev/android/dynamicisland/island/view/Mode;

.field peekOpen:Z

.field primary:Ldev/android/dynamicisland/island/model/IslandItem;

.field secondary:Ldev/android/dynamicisland/island/model/IslandItem;

.field shade:F

.field final springs:Ldev/android/dynamicisland/island/view/Springs;

.field suppressed:Z

.field surfaceFade:Z


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/view/Springs;)V
    .registers 3

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    sget-object v0, Ldev/android/dynamicisland/island/view/Mode;->HIDDEN:Ldev/android/dynamicisland/island/view/Mode;

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    .line 16
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Scene;->items:Ljava/util/List;

    .line 18
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Scene;->minimized:Ljava/util/List;

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    .line 41
    iput-object p1, p0, Ldev/android/dynamicisland/island/view/Scene;->springs:Ldev/android/dynamicisland/island/view/Springs;

    .line 42
    return-void
.end method


# virtual methods
.method findCard(Ljava/lang/String;)Ldev/android/dynamicisland/island/view/Card;
    .registers 5

    .line 64
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/view/Card;

    .line 65
    iget-object v2, v1, Ldev/android/dynamicisland/island/view/Card;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v2, v2, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 66
    return-object v1

    .line 68
    :cond_1d
    goto :goto_6

    .line 69
    :cond_1e
    const/4 p1, 0x0

    return-object p1
.end method

.method frozenByShade()Z
    .registers 2

    .line 60
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/view/Scene;->surfaceFade:Z

    if-eqz v0, :cond_20

    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/Scene;->shadePulled()Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Scene;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->suppress:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/graphics/Spring;->isAtRest()Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Scene;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->visibility:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/graphics/Spring;->isAtRest()Z

    move-result v0

    if-eqz v0, :cond_20

    const/4 v0, 0x1

    goto :goto_21

    :cond_20
    const/4 v0, 0x0

    :goto_21
    return v0
.end method

.method pillWidthFor(Ldev/android/dynamicisland/island/view/Content;)F
    .registers 3

    .line 89
    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/Content;->desiredWidth()F

    move-result p1

    .line 90
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->keepPillWidth()Z

    move-result v0

    if-nez v0, :cond_e

    .line 91
    const/4 v0, 0x0

    iput v0, p0, Ldev/android/dynamicisland/island/view/Scene;->keptWidth:F

    .line 92
    return p1

    .line 94
    :cond_e
    iget v0, p0, Ldev/android/dynamicisland/island/view/Scene;->keptWidth:F

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Ldev/android/dynamicisland/island/view/Scene;->keptWidth:F

    .line 95
    iget p1, p0, Ldev/android/dynamicisland/island/view/Scene;->keptWidth:F

    return p1
.end method

.method shadeAlpha()F
    .registers 4

    .line 46
    iget v0, p0, Ldev/android/dynamicisland/island/view/Scene;->shade:F

    const v1, 0x3d4ccccd    # 0.05f

    sub-float/2addr v0, v1

    const v1, 0x3e99999a    # 0.3f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result v0

    .line 47
    mul-float v1, v0, v0

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v0, v2

    const/high16 v2, 0x40400000    # 3.0f

    sub-float/2addr v2, v0

    mul-float/2addr v1, v2

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, v1

    return v0
.end method

.method shadePulled()Z
    .registers 3

    .line 55
    iget v0, p0, Ldev/android/dynamicisland/island/view/Scene;->shade:F

    const v1, 0x3a83126f    # 0.001f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0
.end method

.method stackItems(I)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;"
        }
    .end annotation

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 75
    const/4 v1, 0x0

    :goto_6
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Scene;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v2, p1, :cond_22

    .line 76
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Scene;->items:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 75
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 78
    :cond_22
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Scene;->minimized:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_2a
    if-ltz v1, :cond_40

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v2, p1, :cond_40

    .line 79
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Scene;->minimized:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 78
    add-int/lit8 v1, v1, -0x1

    goto :goto_2a

    .line 81
    :cond_40
    return-object v0
.end method

.method visibleAlpha()F
    .registers 3

    .line 51
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Scene;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->visibility:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v0

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Scene;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Springs;->suppress:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v1

    mul-float/2addr v0, v1

    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/Scene;->shadeAlpha()F

    move-result v1

    mul-float/2addr v0, v1

    return v0
.end method
