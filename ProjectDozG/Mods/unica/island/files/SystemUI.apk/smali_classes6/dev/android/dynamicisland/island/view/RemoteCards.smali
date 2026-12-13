.class final Ldev/android/dynamicisland/island/view/RemoteCards;
.super Ljava/lang/Object;
.source "RemoteCards.java"


# instance fields
.field private dark:Landroid/content/Context;

.field private final inflated:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private layer:Landroid/view/ViewGroup;

.field private final scene:Ldev/android/dynamicisland/island/view/Scene;

.field private final shapes:Ldev/android/dynamicisland/island/view/Shapes;

.field private final slot:Landroid/graphics/RectF;

.field private final sources:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/widget/RemoteViews;",
            ">;"
        }
    .end annotation
.end field

.field private final view:Ldev/android/dynamicisland/island/view/IslandView;

.field private final visible:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/view/Shapes;Ldev/android/dynamicisland/island/view/Scene;)V
    .registers 5

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->slot:Landroid/graphics/RectF;

    .line 30
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->visible:Ljava/util/Set;

    .line 31
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->inflated:Ljava/util/Map;

    .line 32
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->sources:Ljava/util/Map;

    .line 37
    iput-object p1, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->view:Ldev/android/dynamicisland/island/view/IslandView;

    .line 38
    iput-object p2, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    .line 39
    iput-object p3, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->scene:Ldev/android/dynamicisland/island/view/Scene;

    .line 40
    return-void
.end method

.method private inflationContext()Landroid/content/Context;
    .registers 4

    .line 87
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->dark:Landroid/content/Context;

    if-nez v0, :cond_2f

    .line 88
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/IslandView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 90
    :try_start_a
    new-instance v1, Landroid/content/res/Configuration;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 91
    iget v2, v1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v2, v2, -0x31

    or-int/lit8 v2, v2, 0x20

    iput v2, v1, Landroid/content/res/Configuration;->uiMode:I

    .line 92
    invoke-virtual {v0, v1}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object v0
    :try_end_23
    .catchall {:try_start_a .. :try_end_23} :catchall_24

    .line 95
    goto :goto_25

    .line 93
    :catchall_24
    move-exception v1

    .line 96
    :goto_25
    new-instance v1, Landroid/view/ContextThemeWrapper;

    const v2, 0x1030128

    invoke-direct {v1, v0, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    iput-object v1, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->dark:Landroid/content/Context;

    .line 98
    :cond_2f
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->dark:Landroid/content/Context;

    return-object v0
.end method


# virtual methods
.method available()Z
    .registers 2

    .line 47
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->layer:Landroid/view/ViewGroup;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method setLayer(Landroid/view/ViewGroup;)V
    .registers 2

    .line 43
    iput-object p1, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->layer:Landroid/view/ViewGroup;

    .line 44
    return-void
.end method

.method sync()V
    .registers 10

    .line 103
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->layer:Landroid/view/ViewGroup;

    if-eqz v0, :cond_12c

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->inflated:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    goto/16 :goto_12c

    .line 106
    :cond_e
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->visible:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 107
    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v0

    .line 108
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->scene:Ldev/android/dynamicisland/island/view/Scene;

    invoke-virtual {v2}, Ldev/android/dynamicisland/island/view/Scene;->visibleAlpha()F

    move-result v2

    .line 109
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v3, v3, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_25
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/android/dynamicisland/island/view/Card;

    .line 110
    iget-object v5, v4, Ldev/android/dynamicisland/island/view/Card;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    instance-of v5, v5, Ldev/android/dynamicisland/island/view/card/RemoteBody;

    if-nez v5, :cond_38

    .line 111
    goto :goto_25

    .line 113
    :cond_38
    iget-object v5, v4, Ldev/android/dynamicisland/island/view/Card;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    check-cast v5, Ldev/android/dynamicisland/island/view/card/RemoteBody;

    .line 114
    iget-object v6, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    iget-object v7, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->slot:Landroid/graphics/RectF;

    invoke-virtual {v6, v4, v7}, Ldev/android/dynamicisland/island/view/Shapes;->card(Ldev/android/dynamicisland/island/view/Card;Landroid/graphics/RectF;)V

    .line 115
    iget-object v6, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    invoke-virtual {v6, v4}, Ldev/android/dynamicisland/island/view/Shapes;->expansion(Ldev/android/dynamicisland/island/view/Card;)F

    move-result v6

    invoke-static {v4, v0, v1, v6}, Ldev/android/dynamicisland/island/view/StackPainter;->contentAlpha(Ldev/android/dynamicisland/island/view/Card;JF)F

    move-result v6

    mul-float/2addr v6, v2

    .line 116
    const v7, 0x3c23d70a    # 0.01f

    cmpl-float v7, v6, v7

    if-lez v7, :cond_89

    .line 117
    iget-object v7, v5, Ldev/android/dynamicisland/island/view/card/RemoteBody;->view:Landroid/view/View;

    iget-object v8, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    invoke-virtual {v8, v4}, Ldev/android/dynamicisland/island/view/Shapes;->contentLeft(Ldev/android/dynamicisland/island/view/Card;)F

    move-result v4

    iget v8, v5, Ldev/android/dynamicisland/island/view/card/RemoteBody;->pad:F

    add-float/2addr v4, v8

    invoke-virtual {v7, v4}, Landroid/view/View;->setTranslationX(F)V

    .line 118
    iget-object v4, v5, Ldev/android/dynamicisland/island/view/card/RemoteBody;->view:Landroid/view/View;

    iget-object v7, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->slot:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    iget v8, v5, Ldev/android/dynamicisland/island/view/card/RemoteBody;->pad:F

    add-float/2addr v7, v8

    invoke-virtual {v4, v7}, Landroid/view/View;->setTranslationY(F)V

    .line 119
    iget-object v4, v5, Ldev/android/dynamicisland/island/view/card/RemoteBody;->view:Landroid/view/View;

    invoke-virtual {v4, v6}, Landroid/view/View;->setAlpha(F)V

    .line 120
    iget-object v4, v5, Ldev/android/dynamicisland/island/view/card/RemoteBody;->view:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-eqz v4, :cond_82

    .line 121
    iget-object v4, v5, Ldev/android/dynamicisland/island/view/card/RemoteBody;->view:Landroid/view/View;

    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Landroid/view/View;->setVisibility(I)V

    .line 123
    :cond_82
    iget-object v4, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->visible:Ljava/util/Set;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/card/RemoteBody;->view:Landroid/view/View;

    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 125
    :cond_89
    goto :goto_25

    .line 126
    :cond_8a
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 127
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Scene;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_97
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 128
    iget-object v2, v2, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 129
    goto :goto_97

    .line 130
    :cond_a9
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Scene;->minimized:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 131
    iget-object v2, v2, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 132
    goto :goto_b1

    .line 133
    :cond_c3
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_cb
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_df

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/android/dynamicisland/island/view/Card;

    .line 134
    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Card;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v2, v2, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 135
    goto :goto_cb

    .line 136
    :cond_df
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->inflated:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_e9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_12b

    .line 137
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 138
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 139
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_117

    .line 140
    iget-object v4, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->layer:Landroid/view/ViewGroup;

    invoke-virtual {v4, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 141
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->sources:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_12a

    .line 143
    :cond_117
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->visible:Ljava/util/Set;

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12a

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v2

    const/16 v4, 0x8

    if-eq v2, v4, :cond_12a

    .line 144
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    .line 146
    :cond_12a
    :goto_12a
    goto :goto_e9

    .line 147
    :cond_12b
    return-void

    .line 104
    :cond_12c
    :goto_12c
    return-void
.end method

.method viewFor(Ldev/android/dynamicisland/island/model/IslandItem;)Landroid/view/View;
    .registers 6

    .line 52
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->inflated:Ljava/util/Map;

    iget-object v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 53
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->sources:Ljava/util/Map;

    iget-object v2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/RemoteViews;

    .line 54
    if-eqz v0, :cond_1b

    iget-object v2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->remoteView:Landroid/widget/RemoteViews;

    if-ne v1, v2, :cond_1b

    .line 55
    return-object v0

    .line 57
    :cond_1b
    if-eqz v0, :cond_42

    if-eqz v1, :cond_42

    invoke-virtual {v1}, Landroid/widget/RemoteViews;->getLayoutId()I

    move-result v1

    iget-object v2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->remoteView:Landroid/widget/RemoteViews;

    invoke-virtual {v2}, Landroid/widget/RemoteViews;->getLayoutId()I

    move-result v2

    if-ne v1, v2, :cond_42

    .line 59
    :try_start_2b
    iget-object v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->remoteView:Landroid/widget/RemoteViews;

    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/RemoteCards;->inflationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/widget/RemoteViews;->reapply(Landroid/content/Context;Landroid/view/View;)V

    .line 60
    invoke-static {v0}, Ldev/android/dynamicisland/xposed/hooks/DarkRemote;->lighten(Landroid/view/View;)V

    .line 61
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->sources:Ljava/util/Map;

    iget-object v2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    iget-object v3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->remoteView:Landroid/widget/RemoteViews;

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_40
    .catchall {:try_start_2b .. :try_end_40} :catchall_41

    .line 62
    return-object v0

    .line 63
    :catchall_41
    move-exception v1

    .line 67
    :cond_42
    if-eqz v0, :cond_49

    .line 68
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->layer:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 70
    :cond_49
    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/RemoteCards;->inflationContext()Landroid/content/Context;

    move-result-object v0

    .line 71
    iget-object v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->remoteView:Landroid/widget/RemoteViews;

    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/RemoteViews;->apply(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 73
    invoke-static {v0}, Ldev/android/dynamicisland/xposed/hooks/DarkRemote;->lighten(Landroid/view/View;)V

    .line 74
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 75
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->layer:Landroid/view/ViewGroup;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, 0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 76
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->inflated:Ljava/util/Map;

    iget-object v2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/RemoteCards;->sources:Ljava/util/Map;

    iget-object v2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    iget-object p1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->remoteView:Landroid/widget/RemoteViews;

    invoke-interface {v1, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    return-object v0
.end method
