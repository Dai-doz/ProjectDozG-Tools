.class public final Ldev/android/dynamicisland/island/source/MediaSource;
.super Ljava/lang/Object;
.source "MediaSource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/island/source/MediaSource$Session;,
        Ldev/android/dynamicisland/island/source/MediaSource$Cover;
    }
.end annotation


# static fields
.field private static final ART_GRACE_MS:J = 0x5dcL

.field private static final MAX_CUSTOM_ACTIONS:I = 0x2

.field private static final MAX_RETIRED:I = 0x4


# instance fields
.field private final assets:Ldev/android/dynamicisland/island/source/AppAssets;

.field private final covers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldev/android/dynamicisland/island/source/MediaSource$Cover;",
            ">;"
        }
    .end annotation
.end field

.field private final ctx:Landroid/content/Context;

.field private final main:Landroid/os/Handler;

.field private nativeListening:Z

.field private final onChange:Ljava/lang/Runnable;

.field private output:Ldev/android/dynamicisland/island/source/OutputSource;

.field private final retired:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/media/session/MediaSession$Token;",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;"
        }
    .end annotation
.end field

.field private final sessions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/media/session/MediaSession$Token;",
            "Ldev/android/dynamicisland/island/source/MediaSource$Session;",
            ">;"
        }
    .end annotation
.end field

.field private final sessionsListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

.field private final tick:Ljava/lang/Runnable;


# direct methods
.method public static synthetic $r8$lambda$DLTYdpyn0V_IOIobAo9ptuWGwAI(Ldev/android/dynamicisland/island/source/MediaSource;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/island/source/MediaSource;->lambda$start$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$qSr__7dDsRMHDHxMc9fANZCB08Y(Ldev/android/dynamicisland/island/source/MediaSource;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/source/MediaSource;->lambda$resolveArt$2(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetassets(Ldev/android/dynamicisland/island/source/MediaSource;)Ldev/android/dynamicisland/island/source/AppAssets;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->assets:Ldev/android/dynamicisland/island/source/AppAssets;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetcovers(Ldev/android/dynamicisland/island/source/MediaSource;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->covers:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetctx(Ldev/android/dynamicisland/island/source/MediaSource;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmain(Ldev/android/dynamicisland/island/source/MediaSource;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetonChange(Ldev/android/dynamicisland/island/source/MediaSource;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->onChange:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetoutput(Ldev/android/dynamicisland/island/source/MediaSource;)Ldev/android/dynamicisland/island/source/OutputSource;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->output:Ldev/android/dynamicisland/island/source/OutputSource;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetretired(Ldev/android/dynamicisland/island/source/MediaSource;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->retired:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsessions(Ldev/android/dynamicisland/island/source/MediaSource;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->sessions:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mforgetGonePlayers(Ldev/android/dynamicisland/island/source/MediaSource;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/island/source/MediaSource;->forgetGonePlayers()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .registers 5

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    new-instance v0, Ldev/android/dynamicisland/island/source/MediaSource$1;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/island/source/MediaSource$1;-><init>(Ldev/android/dynamicisland/island/source/MediaSource;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->tick:Ljava/lang/Runnable;

    .line 49
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->sessions:Ljava/util/Map;

    .line 54
    new-instance v0, Ldev/android/dynamicisland/island/source/MediaSource$2;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/island/source/MediaSource$2;-><init>(Ldev/android/dynamicisland/island/source/MediaSource;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->retired:Ljava/util/Map;

    .line 60
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->covers:Ljava/util/Map;

    .line 61
    new-instance v0, Ldev/android/dynamicisland/island/source/MediaSource$5;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/island/source/MediaSource$5;-><init>(Ldev/android/dynamicisland/island/source/MediaSource;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->sessionsListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 65
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/MediaSource;->ctx:Landroid/content/Context;

    .line 66
    iput-object p2, p0, Ldev/android/dynamicisland/island/source/MediaSource;->main:Landroid/os/Handler;

    .line 67
    iput-object p3, p0, Ldev/android/dynamicisland/island/source/MediaSource;->onChange:Ljava/lang/Runnable;

    .line 68
    new-instance p2, Ldev/android/dynamicisland/island/source/AppAssets;

    invoke-direct {p2, p1}, Ldev/android/dynamicisland/island/source/AppAssets;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Ldev/android/dynamicisland/island/source/MediaSource;->assets:Ldev/android/dynamicisland/island/source/AppAssets;

    .line 69
    return-void
.end method

.method private forgetGonePlayers()V
    .registers 4

    .line 113
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 114
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/MediaSource;->sessions:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_25

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/android/dynamicisland/island/source/MediaSource$Session;

    .line 115
    iget-object v2, v2, Ldev/android/dynamicisland/island/source/MediaSource$Session;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 116
    goto :goto_f

    .line 117
    :cond_25
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/MediaSource;->covers:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 118
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/MediaSource;->assets:Ldev/android/dynamicisland/island/source/AppAssets;

    invoke-virtual {v1, v0}, Ldev/android/dynamicisland/island/source/AppAssets;->retainActionIconsOf(Ljava/util/Set;)V

    .line 119
    return-void
.end method

.method static synthetic lambda$resolveArt$1(Ljava/lang/String;)Ldev/android/dynamicisland/island/source/MediaSource$Cover;
    .registers 2

    .line 178
    new-instance p0, Ldev/android/dynamicisland/island/source/MediaSource$Cover;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ldev/android/dynamicisland/island/source/MediaSource$Cover;-><init>(Ldev/android/dynamicisland/island/source/MediaSource-IA;)V

    return-object p0
.end method

.method private synthetic lambda$resolveArt$2(Ljava/lang/String;)V
    .registers 2

    .line 206
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/source/MediaSource;->rebuildCards(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$start$0()V
    .registers 4

    .line 76
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->sessions:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/source/MediaSource$Session;

    .line 77
    const/4 v2, 0x0

    iput-object v2, v1, Ldev/android/dynamicisland/island/source/MediaSource$Session;->card:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 78
    goto :goto_a

    .line 79
    :cond_1a
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->onChange:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 80
    return-void
.end method

.method private static looksIdentical(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Z
    .registers 5

    .line 222
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-ne v1, v2, :cond_1c

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-ne v1, v2, :cond_1c

    invoke-virtual {p0, p1}, Landroid/graphics/Bitmap;->sameAs(Landroid/graphics/Bitmap;)Z

    move-result p0
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_1d

    if-eqz p0, :cond_1c

    const/4 v0, 0x1

    :cond_1c
    return v0

    .line 223
    :catchall_1d
    move-exception p0

    .line 224
    return v0
.end method

.method private pickSession(J)Ldev/android/dynamicisland/island/source/MediaSource$Session;
    .registers 11

    .line 146
    nop

    .line 147
    nop

    .line 148
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->sessions:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move-object v2, v1

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_53

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/android/dynamicisland/island/source/MediaSource$Session;

    .line 149
    invoke-virtual {v3}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->hasContent()Z

    move-result v4

    if-nez v4, :cond_21

    .line 150
    goto :goto_e

    .line 152
    :cond_21
    invoke-virtual {v3}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->isPlaying()Z

    move-result v4

    if-eqz v4, :cond_33

    .line 153
    if-eqz v1, :cond_31

    iget-wide v4, v3, Ldev/android/dynamicisland/island/source/MediaSource$Session;->lastActive:J

    iget-wide v6, v1, Ldev/android/dynamicisland/island/source/MediaSource$Session;->lastActive:J

    cmp-long v4, v4, v6

    if-lez v4, :cond_52

    .line 154
    :cond_31
    move-object v1, v3

    goto :goto_52

    .line 156
    :cond_33
    iget-wide v4, v3, Ldev/android/dynamicisland/island/source/MediaSource$Session;->lastActive:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-lez v4, :cond_52

    iget-wide v4, v3, Ldev/android/dynamicisland/island/source/MediaSource$Session;->lastActive:J

    sub-long v4, p1, v4

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->pausedTimeoutMs()J

    move-result-wide v6

    cmp-long v4, v4, v6

    if-gez v4, :cond_52

    if-eqz v2, :cond_51

    iget-wide v4, v3, Ldev/android/dynamicisland/island/source/MediaSource$Session;->lastActive:J

    iget-wide v6, v2, Ldev/android/dynamicisland/island/source/MediaSource$Session;->lastActive:J

    cmp-long v4, v4, v6

    if-lez v4, :cond_52

    .line 158
    :cond_51
    move-object v2, v3

    .line 160
    :cond_52
    :goto_52
    goto :goto_e

    .line 161
    :cond_53
    if-eqz v1, :cond_56

    goto :goto_57

    :cond_56
    move-object v1, v2

    :goto_57
    return-object v1
.end method

.method private rebuildCards(Ljava/lang/String;)V
    .registers 5

    .line 212
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->sessions:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/source/MediaSource$Session;

    .line 213
    iget-object v2, v1, Ldev/android/dynamicisland/island/source/MediaSource$Session;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    .line 214
    const/4 v2, 0x0

    iput-object v2, v1, Ldev/android/dynamicisland/island/source/MediaSource$Session;->card:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 216
    :cond_25
    goto :goto_a

    .line 217
    :cond_26
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/MediaSource;->onChange:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 218
    return-void
.end method

.method static vibrant(Landroid/graphics/Bitmap;)I
    .registers 1

    .line 238
    invoke-static {p0}, Ldev/android/dynamicisland/island/source/CoverAccent;->of(Landroid/graphics/Bitmap;)I

    move-result p0

    return p0
.end method


# virtual methods
.method public appIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 3

    .line 233
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->assets:Ldev/android/dynamicisland/island/source/AppAssets;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/source/AppAssets;->icon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public appLabel(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 229
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->assets:Ldev/android/dynamicisland/island/source/AppAssets;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/source/AppAssets;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public collect(Ljava/util/List;Ljava/lang/String;Ljava/util/Set;Ljava/util/Collection;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 123
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 124
    invoke-direct {p0, v0, v1}, Ldev/android/dynamicisland/island/source/MediaSource;->pickSession(J)Ldev/android/dynamicisland/island/source/MediaSource$Session;

    move-result-object v2

    .line 125
    if-nez v2, :cond_b

    .line 126
    return-void

    .line 128
    :cond_b
    invoke-virtual {v2}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->isPlaying()Z

    move-result v3

    if-nez v3, :cond_2e

    .line 130
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->pausedTimeoutMs()J

    move-result-wide v3

    iget-wide v5, v2, Ldev/android/dynamicisland/island/source/MediaSource$Session;->lastActive:J

    sub-long/2addr v0, v5

    sub-long/2addr v3, v0

    .line 131
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->main:Landroid/os/Handler;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/MediaSource;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 132
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->main:Landroid/os/Handler;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/MediaSource;->tick:Ljava/lang/Runnable;

    const-wide/16 v5, 0x32

    add-long/2addr v3, v5

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    invoke-virtual {v0, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 134
    :cond_2e
    iget-object v0, v2, Ldev/android/dynamicisland/island/source/MediaSource$Session;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 135
    invoke-interface {p4, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 136
    invoke-virtual {v2}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->card()Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object p4

    .line 137
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_47

    .line 138
    iget-object p1, p4, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {p3, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_4a

    .line 140
    :cond_47
    invoke-interface {p1, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 142
    :goto_4a
    return-void
.end method

.method public itemForSession(Landroid/media/session/MediaSession$Token;)Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 3

    .line 166
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->sessions:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/android/dynamicisland/island/source/MediaSource$Session;

    .line 167
    if-eqz v0, :cond_17

    .line 168
    invoke-virtual {v0}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->hasContent()Z

    move-result p1

    if-eqz p1, :cond_15

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->card()Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object p1

    goto :goto_16

    :cond_15
    const/4 p1, 0x0

    :goto_16
    return-object p1

    .line 170
    :cond_17
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->retired:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldev/android/dynamicisland/island/model/IslandItem;

    return-object p1
.end method

.method public nativePause()V
    .registers 3

    .line 473
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->ctx:Landroid/content/Context;

    const-class v1, Landroid/media/session/MediaSessionManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/MediaSource;->sessionsListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSessionManager;->removeOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;)V

    .line 474
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->sessions:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/source/MediaSource$Session;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->release()V

    goto :goto_19

    .line 475
    :cond_29
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->sessions:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->nativeListening:Z

    .line 476
    return-void
.end method

.method public nativeResume()V
    .registers 1

    .line 477
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/source/MediaSource;->start()V

    return-void
.end method

.method public resolveArt(Ljava/lang/String;Landroid/graphics/Bitmap;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 9

    .line 178
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->covers:Ljava/util/Map;

    new-instance v1, Ldev/android/dynamicisland/island/source/MediaSource$3;

    invoke-direct {v1}, Ldev/android/dynamicisland/island/source/MediaSource$3;-><init>()V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/android/dynamicisland/island/source/MediaSource$Cover;

    .line 179
    const/4 v1, 0x0

    if-eqz p2, :cond_33

    .line 180
    iget-object p1, v0, Ldev/android/dynamicisland/island/source/MediaSource$Cover;->art:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_22

    iget-object p1, v0, Ldev/android/dynamicisland/island/source/MediaSource$Cover;->art:Landroid/graphics/Bitmap;

    if-eq p1, p2, :cond_22

    iget-object p1, v0, Ldev/android/dynamicisland/island/source/MediaSource$Cover;->art:Landroid/graphics/Bitmap;

    invoke-static {p1, p2}, Ldev/android/dynamicisland/island/source/MediaSource;->looksIdentical(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Z

    move-result p1

    if-eqz p1, :cond_22

    .line 181
    iget-object p2, v0, Ldev/android/dynamicisland/island/source/MediaSource$Cover;->art:Landroid/graphics/Bitmap;

    .line 183
    :cond_22
    iget-object p1, v0, Ldev/android/dynamicisland/island/source/MediaSource$Cover;->art:Landroid/graphics/Bitmap;

    if-eq p2, p1, :cond_2e

    .line 184
    iput-object p2, v0, Ldev/android/dynamicisland/island/source/MediaSource$Cover;->art:Landroid/graphics/Bitmap;

    .line 185
    invoke-static {p2}, Ldev/android/dynamicisland/island/source/CoverAccent;->of(Landroid/graphics/Bitmap;)I

    move-result p1

    iput p1, v0, Ldev/android/dynamicisland/island/source/MediaSource$Cover;->accent:I

    .line 187
    :cond_2e
    iput-object p3, v0, Ldev/android/dynamicisland/island/source/MediaSource$Cover;->track:Ljava/lang/String;

    .line 188
    iput-object v1, v0, Ldev/android/dynamicisland/island/source/MediaSource$Cover;->pendingTrack:Ljava/lang/String;

    .line 189
    return-object p2

    .line 191
    :cond_33
    iget-object p2, v0, Ldev/android/dynamicisland/island/source/MediaSource$Cover;->art:Landroid/graphics/Bitmap;

    if-nez p2, :cond_38

    .line 192
    return-object v1

    .line 194
    :cond_38
    iget-object p2, v0, Ldev/android/dynamicisland/island/source/MediaSource$Cover;->track:Ljava/lang/String;

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_43

    .line 195
    iget-object p1, v0, Ldev/android/dynamicisland/island/source/MediaSource$Cover;->art:Landroid/graphics/Bitmap;

    return-object p1

    .line 197
    :cond_43
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 198
    iget-object p2, v0, Ldev/android/dynamicisland/island/source/MediaSource$Cover;->pendingTrack:Ljava/lang/String;

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_53

    .line 199
    iput-object p3, v0, Ldev/android/dynamicisland/island/source/MediaSource$Cover;->pendingTrack:Ljava/lang/String;

    .line 200
    iput-wide v2, v0, Ldev/android/dynamicisland/island/source/MediaSource$Cover;->pendingSince:J

    .line 202
    :cond_53
    iget-wide p2, v0, Ldev/android/dynamicisland/island/source/MediaSource$Cover;->pendingSince:J

    sub-long/2addr v2, p2

    const-wide/16 p2, 0x5dc

    sub-long/2addr p2, v2

    .line 203
    const-wide/16 v2, 0x0

    cmp-long v2, p2, v2

    if-gtz v2, :cond_60

    .line 204
    return-object v1

    .line 206
    :cond_60
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/MediaSource;->main:Landroid/os/Handler;

    new-instance v2, Ldev/android/dynamicisland/island/source/MediaSource$4;

    invoke-direct {v2, p0, p1}, Ldev/android/dynamicisland/island/source/MediaSource$4;-><init>(Ldev/android/dynamicisland/island/source/MediaSource;Ljava/lang/String;)V

    const-wide/16 v3, 0x14

    add-long/2addr p2, v3

    invoke-virtual {v1, v2, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 207
    iget-object p1, v0, Ldev/android/dynamicisland/island/source/MediaSource$Cover;->art:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method public start()V
    .registers 5

    .line 73
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->nativeListening:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->nativeListening:Z

    .line 74
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->output:Ldev/android/dynamicisland/island/source/OutputSource;

    if-nez v0, :cond_21

    .line 75
    new-instance v0, Ldev/android/dynamicisland/island/source/OutputSource;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/MediaSource;->ctx:Landroid/content/Context;

    iget-object v2, p0, Ldev/android/dynamicisland/island/source/MediaSource;->main:Landroid/os/Handler;

    new-instance v3, Ldev/android/dynamicisland/island/source/MediaSource$0;

    invoke-direct {v3, p0}, Ldev/android/dynamicisland/island/source/MediaSource$0;-><init>(Ldev/android/dynamicisland/island/source/MediaSource;)V

    invoke-direct {v0, v1, v2, v3}, Ldev/android/dynamicisland/island/source/OutputSource;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->output:Ldev/android/dynamicisland/island/source/OutputSource;

    .line 81
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->output:Ldev/android/dynamicisland/island/source/OutputSource;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/source/OutputSource;->start()V

    .line 84
    :cond_21
    :try_start_21
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource;->ctx:Landroid/content/Context;

    const-class v1, Landroid/media/session/MediaSessionManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    .line 85
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/MediaSource;->sessionsListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    iget-object v2, p0, Ldev/android/dynamicisland/island/source/MediaSource;->main:Landroid/os/Handler;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;Landroid/os/Handler;)V

    .line 86
    invoke-virtual {v0, v3}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/island/source/MediaSource;->sync(Ljava/util/List;)V
    :try_end_3a
    .catchall {:try_start_21 .. :try_end_3a} :catchall_3b

    .line 89
    goto :goto_41

    .line 87
    :catchall_3b
    move-exception v0

    .line 88
    const-string v1, "media sessions unavailable"

    invoke-static {v1, v0}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 90
    :goto_41
    return-void
.end method

.method public sync(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/session/MediaController;",
            ">;)V"
        }
    .end annotation

    .line 94
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 95
    if-eqz p1, :cond_33

    .line 96
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/MediaController;

    .line 97
    iget-object v2, p0, Ldev/android/dynamicisland/island/source/MediaSource;->sessions:Ljava/util/Map;

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/android/dynamicisland/island/source/MediaSource$Session;

    .line 98
    invoke-virtual {v1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v3

    if-eqz v2, :cond_2a

    goto :goto_2f

    :cond_2a
    new-instance v2, Ldev/android/dynamicisland/island/source/MediaSource$Session;

    invoke-direct {v2, p0, v1}, Ldev/android/dynamicisland/island/source/MediaSource$Session;-><init>(Ldev/android/dynamicisland/island/source/MediaSource;Landroid/media/session/MediaController;)V

    :goto_2f
    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    goto :goto_b

    .line 101
    :cond_33
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/MediaSource;->sessions:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_53

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 102
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/source/MediaSource$Session;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->retire()V

    .line 103
    goto :goto_3d

    .line 104
    :cond_53
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/MediaSource;->retired:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 105
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/MediaSource;->sessions:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 106
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/MediaSource;->sessions:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 107
    invoke-direct {p0}, Ldev/android/dynamicisland/island/source/MediaSource;->forgetGonePlayers()V

    .line 108
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/MediaSource;->onChange:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 109
    return-void
.end method
