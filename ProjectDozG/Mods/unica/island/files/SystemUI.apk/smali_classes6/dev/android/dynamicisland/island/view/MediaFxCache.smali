.class final Ldev/android/dynamicisland/island/view/MediaFxCache;
.super Ljava/lang/Object;
.source "MediaFxCache.java"


# instance fields
.field private final byKey:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldev/android/dynamicisland/island/view/media/MediaFx;",
            ">;"
        }
    .end annotation
.end field

.field private final view:Ldev/android/dynamicisland/island/view/IslandView;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/view/IslandView;)V
    .registers 3

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/MediaFxCache;->byKey:Ljava/util/Map;

    .line 17
    iput-object p1, p0, Ldev/android/dynamicisland/island/view/MediaFxCache;->view:Ldev/android/dynamicisland/island/view/IslandView;

    .line 18
    return-void
.end method


# virtual methods
.method animating(Ldev/android/dynamicisland/island/model/IslandItem;)Z
    .registers 4

    .line 53
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/MediaFxCache;->byKey:Ljava/util/Map;

    iget-object p1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldev/android/dynamicisland/island/view/media/MediaFx;

    .line 54
    if-eqz p1, :cond_18

    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ldev/android/dynamicisland/island/view/media/MediaFx;->animating(J)Z

    move-result p1

    if-eqz p1, :cond_18

    const/4 p1, 0x1

    goto :goto_19

    :cond_18
    const/4 p1, 0x0

    :goto_19
    return p1
.end method

.method obtain(Ldev/android/dynamicisland/island/model/IslandItem;)Ldev/android/dynamicisland/island/view/media/MediaFx;
    .registers 5

    .line 22
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/MediaFxCache;->byKey:Ljava/util/Map;

    iget-object v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/android/dynamicisland/island/view/media/MediaFx;

    .line 23
    if-nez v0, :cond_1a

    .line 24
    new-instance v0, Ldev/android/dynamicisland/island/view/media/MediaFx;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/MediaFxCache;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-direct {v0, v1}, Ldev/android/dynamicisland/island/view/media/MediaFx;-><init>(Ldev/android/dynamicisland/island/view/IslandView;)V

    .line 25
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/MediaFxCache;->byKey:Ljava/util/Map;

    iget-object v2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    :cond_1a
    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Ldev/android/dynamicisland/island/view/media/MediaFx;->sync(Ldev/android/dynamicisland/island/model/IslandItem;J)V

    .line 28
    return-object v0
.end method

.method peek(Ldev/android/dynamicisland/island/model/IslandItem;)Ldev/android/dynamicisland/island/view/media/MediaFx;
    .registers 3

    .line 33
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/MediaFxCache;->byKey:Ljava/util/Map;

    iget-object p1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldev/android/dynamicisland/island/view/media/MediaFx;

    return-object p1
.end method

.method retainFor(Ljava/util/List;Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;)V"
        }
    .end annotation

    .line 38
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/MediaFxCache;->byKey:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 39
    return-void

    .line 41
    :cond_9
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 42
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_12
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 43
    iget-object v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 44
    goto :goto_12

    .line 45
    :cond_24
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_28
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 46
    iget-object p2, p2, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 47
    goto :goto_28

    .line 48
    :cond_3a
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/MediaFxCache;->byKey:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 49
    return-void
.end method
