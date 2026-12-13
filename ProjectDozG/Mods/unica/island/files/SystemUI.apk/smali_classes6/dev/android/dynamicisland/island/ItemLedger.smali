.class final Ldev/android/dynamicisland/island/ItemLedger;
.super Ljava/lang/Object;
.source "ItemLedger.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/island/ItemLedger$Arrangement;
    }
.end annotation


# static fields
.field private static final FLY_IN_DELAY_MS:J = 0x104L


# instance fields
.field private final boostedAt:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final bubble:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final deferredUntil:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private hiddenLastTime:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private pendingHint:I

.field private pinnedKey:Ljava/lang/String;

.field private final ring:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private shownKeys:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private shownOrder:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$zWOVo_-SVkILNXzfPQ3hUtAER58(Ldev/android/dynamicisland/island/ItemLedger;Ldev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/model/IslandItem;)I
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/island/ItemLedger;->byBoostThenRank(Ldev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/model/IslandItem;)I

    move-result p0

    return p0
.end method

.method constructor <init>()V
    .registers 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->hiddenLastTime:Ljava/util/Set;

    .line 44
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->shownKeys:Ljava/util/Set;

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->shownOrder:Ljava/util/List;

    .line 47
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->deferredUntil:Ljava/util/Map;

    .line 49
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->boostedAt:Ljava/util/Map;

    .line 51
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->bubble:Ljava/util/List;

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->ring:Ljava/util/List;

    .line 57
    const/4 v0, 0x0

    iput v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->pendingHint:I

    return-void
.end method

.method private byBoostThenRank(Ldev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/model/IslandItem;)I
    .registers 6

    .line 120
    iget-object v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->boostedAt:Ljava/util/Map;

    iget-object v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 121
    iget-object v1, p0, Ldev/android/dynamicisland/island/ItemLedger;->boostedAt:Ljava/util/Map;

    iget-object v2, p2, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 122
    if-nez v0, :cond_18

    if-eqz v1, :cond_33

    .line 123
    :cond_18
    if-nez v0, :cond_1c

    .line 124
    const/4 p1, 0x1

    return p1

    .line 126
    :cond_1c
    if-nez v1, :cond_20

    .line 127
    const/4 p1, -0x1

    return p1

    .line 129
    :cond_20
    invoke-virtual {v0, v1}, Ljava/lang/Long;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_33

    .line 130
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {p1, p2, v0, v1}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1

    .line 133
    :cond_33
    invoke-virtual {p1}, Ldev/android/dynamicisland/island/model/IslandItem;->priority()I

    move-result v0

    invoke-virtual {p2}, Ldev/android/dynamicisland/island/model/IslandItem;->priority()I

    move-result v1

    if-eq v0, v1, :cond_4a

    .line 134
    invoke-virtual {p2}, Ldev/android/dynamicisland/island/model/IslandItem;->priority()I

    move-result p2

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/model/IslandItem;->priority()I

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p1

    return p1

    .line 136
    :cond_4a
    iget-wide v0, p2, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    iget-wide p1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1
.end method

.method private rotateToPinned(Ljava/util/List;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;)",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;"
        }
    .end annotation

    .line 144
    iget-object v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->pinnedKey:Ljava/lang/String;

    if-nez v0, :cond_5

    .line 145
    return-object p1

    .line 147
    :cond_5
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 148
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_20

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 149
    iget-object v3, v2, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 150
    goto :goto_e

    .line 151
    :cond_20
    iget-object v1, p0, Ldev/android/dynamicisland/island/ItemLedger;->ring:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_76

    iget-object v1, p0, Ldev/android/dynamicisland/island/ItemLedger;->pinnedKey:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_35

    goto :goto_76

    .line 156
    :cond_35
    iget-object p1, p0, Ldev/android/dynamicisland/island/ItemLedger;->ring:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->retainAll(Ljava/util/Collection;)Z

    .line 157
    iget-object p1, p0, Ldev/android/dynamicisland/island/ItemLedger;->ring:Ljava/util/List;

    iget-object v1, p0, Ldev/android/dynamicisland/island/ItemLedger;->pinnedKey:Ljava/lang/String;

    invoke-interface {p1, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    .line 158
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Ldev/android/dynamicisland/island/ItemLedger;->ring:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 159
    const/4 v2, 0x0

    :goto_52
    iget-object v3, p0, Ldev/android/dynamicisland/island/ItemLedger;->ring:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_75

    .line 160
    iget-object v3, p0, Ldev/android/dynamicisland/island/ItemLedger;->ring:Ljava/util/List;

    add-int v4, p1, v2

    iget-object v5, p0, Ldev/android/dynamicisland/island/ItemLedger;->ring:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    rem-int/2addr v4, v5

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 159
    add-int/lit8 v2, v2, 0x1

    goto :goto_52

    .line 162
    :cond_75
    return-object v1

    .line 152
    :cond_76
    :goto_76
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->pinnedKey:Ljava/lang/String;

    .line 153
    iget-object v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->ring:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 154
    return-object p1
.end method


# virtual methods
.method arrange(Ljava/util/List;Ljava/util/Set;J)Ldev/android/dynamicisland/island/ItemLedger$Arrangement;
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;J)",
            "Ldev/android/dynamicisland/island/ItemLedger$Arrangement;"
        }
    .end annotation

    .line 60
    move-object/from16 v0, p2

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 61
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 62
    iget-object v3, v3, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 63
    goto :goto_b

    .line 64
    :cond_1d
    iget-object v2, p0, Ldev/android/dynamicisland/island/ItemLedger;->deferredUntil:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 65
    iget-object v2, p0, Ldev/android/dynamicisland/island/ItemLedger;->boostedAt:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 66
    iget-object v2, p0, Ldev/android/dynamicisland/island/ItemLedger;->bubble:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->retainAll(Ljava/util/Collection;)Z

    .line 68
    nop

    .line 69
    nop

    .line 70
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 71
    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 72
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    const-wide v5, 0x7fffffffffffffffL

    move-wide v12, v5

    move v5, v4

    :goto_50
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_ce

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 73
    iget-object v8, p0, Ldev/android/dynamicisland/island/ItemLedger;->hiddenLastTime:Ljava/util/Set;

    iget-object v9, v6, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v8, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_95

    iget-object v8, p0, Ldev/android/dynamicisland/island/ItemLedger;->shownKeys:Ljava/util/Set;

    iget-object v9, v6, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v8, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_95

    .line 75
    iget-object v8, p0, Ldev/android/dynamicisland/island/ItemLedger;->deferredUntil:Ljava/util/Map;

    iget-object v9, v6, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    const-wide/16 v10, 0x104

    add-long v10, p3, v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v8, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    iget-object v8, p0, Ldev/android/dynamicisland/island/ItemLedger;->boostedAt:Ljava/util/Map;

    iget-object v9, v6, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-static/range {p3 .. p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v8, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    iget-object v8, p0, Ldev/android/dynamicisland/island/ItemLedger;->bubble:Ljava/util/List;

    iget-object v9, v6, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v8, v9}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 78
    const/4 v8, 0x0

    iput-object v8, p0, Ldev/android/dynamicisland/island/ItemLedger;->pinnedKey:Ljava/lang/String;

    .line 80
    :cond_95
    iget-object v8, p0, Ldev/android/dynamicisland/island/ItemLedger;->deferredUntil:Ljava/util/Map;

    iget-object v9, v6, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Long;

    .line 81
    if-eqz v8, :cond_ba

    .line 82
    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    cmp-long v9, v9, p3

    if-lez v9, :cond_b2

    .line 83
    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    invoke-static {v12, v13, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v12

    .line 84
    goto :goto_50

    .line 86
    :cond_b2
    iget-object v5, p0, Ldev/android/dynamicisland/island/ItemLedger;->deferredUntil:Ljava/util/Map;

    iget-object v8, v6, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v5, v8}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    move v5, v7

    .line 89
    :cond_ba
    iget-object v7, p0, Ldev/android/dynamicisland/island/ItemLedger;->bubble:Ljava/util/List;

    iget-object v8, v6, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v7, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_ca

    .line 90
    iget-object v7, v6, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v1, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    goto :goto_50

    .line 93
    :cond_ca
    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 94
    goto :goto_50

    .line 95
    :cond_ce
    iput-object v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->hiddenLastTime:Ljava/util/Set;

    .line 96
    new-instance v0, Ldev/android/dynamicisland/island/ItemLedger$0;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/island/ItemLedger$0;-><init>(Ldev/android/dynamicisland/island/ItemLedger;)V

    invoke-interface {v2, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 97
    invoke-direct {p0, v2}, Ldev/android/dynamicisland/island/ItemLedger;->rotateToPinned(Ljava/util/List;)Ljava/util/List;

    move-result-object v8

    .line 99
    iget-object v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->shownKeys:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    .line 100
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    iput-object v2, p0, Ldev/android/dynamicisland/island/ItemLedger;->shownKeys:Ljava/util/Set;

    .line 101
    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v2, p0, Ldev/android/dynamicisland/island/ItemLedger;->shownOrder:Ljava/util/List;

    .line 102
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_f8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_113

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 103
    iget-object v6, p0, Ldev/android/dynamicisland/island/ItemLedger;->shownKeys:Ljava/util/Set;

    iget-object v9, v3, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v6, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 104
    iget-object v6, p0, Ldev/android/dynamicisland/island/ItemLedger;->shownOrder:Ljava/util/List;

    iget-object v3, v3, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 105
    goto :goto_f8

    .line 106
    :cond_113
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 107
    iget-object v2, p0, Ldev/android/dynamicisland/island/ItemLedger;->bubble:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_11e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_136

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 108
    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 109
    if-eqz v3, :cond_135

    .line 110
    invoke-interface {v9, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 112
    :cond_135
    goto :goto_11e

    .line 113
    :cond_136
    iget v10, p0, Ldev/android/dynamicisland/island/ItemLedger;->pendingHint:I

    .line 114
    iput v4, p0, Ldev/android/dynamicisland/island/ItemLedger;->pendingHint:I

    .line 115
    move v1, v7

    new-instance v7, Ldev/android/dynamicisland/island/ItemLedger$Arrangement;

    if-eqz v5, :cond_143

    if-nez v0, :cond_143

    move v11, v1

    goto :goto_144

    :cond_143
    move v11, v4

    :goto_144
    invoke-direct/range {v7 .. v13}, Ldev/android/dynamicisland/island/ItemLedger$Arrangement;-><init>(Ljava/util/List;Ljava/util/List;IZJ)V

    return-object v7
.end method

.method cycle(I)Z
    .registers 6

    .line 167
    iget-object v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->shownOrder:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-ge v0, v2, :cond_b

    .line 168
    return v1

    .line 170
    :cond_b
    iget-object v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->pinnedKey:Ljava/lang/String;

    if-nez v0, :cond_1b

    .line 171
    iget-object v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->ring:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 172
    iget-object v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->ring:Ljava/util/List;

    iget-object v3, p0, Ldev/android/dynamicisland/island/ItemLedger;->shownOrder:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 174
    :cond_1b
    iget-object v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->ring:Ljava/util/List;

    iget-object v3, p0, Ldev/android/dynamicisland/island/ItemLedger;->shownOrder:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 175
    iget-object v1, p0, Ldev/android/dynamicisland/island/ItemLedger;->ring:Ljava/util/List;

    add-int/2addr v0, p1

    iget-object v3, p0, Ldev/android/dynamicisland/island/ItemLedger;->ring:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->floorMod(II)I

    move-result v0

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->pinnedKey:Ljava/lang/String;

    .line 176
    const/4 v0, 0x1

    if-lez p1, :cond_40

    move v2, v0

    :cond_40
    iput v2, p0, Ldev/android/dynamicisland/island/ItemLedger;->pendingHint:I

    .line 177
    return v0
.end method

.method hasMinimized()Z
    .registers 2

    .line 202
    iget-object v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->bubble:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method minimize(Ldev/android/dynamicisland/island/model/IslandItem;)Z
    .registers 4

    .line 182
    if-eqz p1, :cond_1f

    iget-object v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->bubble:Ljava/util/List;

    iget-object v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_1f

    .line 185
    :cond_d
    iget-object v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->bubble:Ljava/util/List;

    iget-object v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 186
    iget-object v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->boostedAt:Ljava/util/Map;

    iget-object p1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    const/4 p1, 0x1

    iput p1, p0, Ldev/android/dynamicisland/island/ItemLedger;->pendingHint:I

    .line 188
    return p1

    .line 183
    :cond_1f
    :goto_1f
    const/4 p1, 0x0

    return p1
.end method

.method restore()Z
    .registers 7

    .line 193
    iget-object v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->bubble:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 194
    const/4 v0, 0x0

    return v0

    .line 196
    :cond_a
    iget-object v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->boostedAt:Ljava/util/Map;

    iget-object v1, p0, Ldev/android/dynamicisland/island/ItemLedger;->bubble:Ljava/util/List;

    iget-object v2, p0, Ldev/android/dynamicisland/island/ItemLedger;->bubble:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    invoke-interface {v1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 197
    const/4 v0, 0x2

    iput v0, p0, Ldev/android/dynamicisland/island/ItemLedger;->pendingHint:I

    .line 198
    return v3
.end method
