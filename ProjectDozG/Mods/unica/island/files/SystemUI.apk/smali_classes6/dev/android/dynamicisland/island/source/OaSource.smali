.class public final Ldev/android/dynamicisland/island/source/OaSource;
.super Ljava/lang/Object;
.source "OaSource.java"


# static fields
.field private static final SPEAKER_REFRESH_DELAY_MS:J = 0x1f4L


# instance fields
.field public callController:Ljava/lang/Object;

.field private final calls:Ldev/android/dynamicisland/island/source/CallCardBuilder;

.field private final cards:Ldev/android/dynamicisland/island/source/OaCardBuilder;

.field private final main:Landroid/os/Handler;

.field public onChanged:Ljava/lang/Runnable;

.field private final progress:Ldev/android/dynamicisland/island/source/ProgressBinder;

.field private final reader:Ldev/android/dynamicisland/island/source/OaReader;


# direct methods
.method public static synthetic $r8$lambda$O4HqA8Nh_W3VCqKoluk6V_OTffU(Ldev/android/dynamicisland/island/source/OaSource;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/island/source/OaSource;->refreshSoon()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/ClassLoader;)V
    .registers 6

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/OaSource;->main:Landroid/os/Handler;

    .line 39
    new-instance v0, Ldev/android/dynamicisland/island/source/OaReader;

    invoke-direct {v0, p2}, Ldev/android/dynamicisland/island/source/OaReader;-><init>(Ljava/lang/ClassLoader;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/OaSource;->reader:Ldev/android/dynamicisland/island/source/OaReader;

    .line 40
    new-instance p2, Ldev/android/dynamicisland/island/source/IconLoader;

    invoke-direct {p2, p1}, Ldev/android/dynamicisland/island/source/IconLoader;-><init>(Landroid/content/Context;)V

    .line 41
    new-instance v0, Ldev/android/dynamicisland/island/source/ProgressBinder;

    invoke-direct {v0, p2}, Ldev/android/dynamicisland/island/source/ProgressBinder;-><init>(Ldev/android/dynamicisland/island/source/IconLoader;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/OaSource;->progress:Ldev/android/dynamicisland/island/source/ProgressBinder;

    .line 42
    new-instance v0, Ldev/android/dynamicisland/island/source/OaCardBuilder;

    new-instance v1, Ldev/android/dynamicisland/island/source/OaViews;

    invoke-direct {v1, p1}, Ldev/android/dynamicisland/island/source/OaViews;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Ldev/android/dynamicisland/island/source/OaSource;->progress:Ldev/android/dynamicisland/island/source/ProgressBinder;

    invoke-direct {v0, p2, v1, v2}, Ldev/android/dynamicisland/island/source/OaCardBuilder;-><init>(Ldev/android/dynamicisland/island/source/IconLoader;Ldev/android/dynamicisland/island/source/OaViews;Ldev/android/dynamicisland/island/source/ProgressBinder;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/OaSource;->cards:Ldev/android/dynamicisland/island/source/OaCardBuilder;

    .line 43
    new-instance v0, Ldev/android/dynamicisland/island/source/CallCardBuilder;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/OaSource;->reader:Ldev/android/dynamicisland/island/source/OaReader;

    new-instance v2, Ldev/android/dynamicisland/island/source/OaSource$0;

    invoke-direct {v2, p0}, Ldev/android/dynamicisland/island/source/OaSource$0;-><init>(Ldev/android/dynamicisland/island/source/OaSource;)V

    invoke-direct {v0, p1, p2, v1, v2}, Ldev/android/dynamicisland/island/source/CallCardBuilder;-><init>(Landroid/content/Context;Ldev/android/dynamicisland/island/source/IconLoader;Ldev/android/dynamicisland/island/source/OaReader;Ljava/lang/Runnable;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/OaSource;->calls:Ldev/android/dynamicisland/island/source/CallCardBuilder;

    .line 44
    return-void
.end method

.method private collectOne(Ljava/lang/Object;ILjava/util/List;Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;Ljava/util/Collection;)I
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "I",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .line 72
    if-nez p1, :cond_3

    .line 73
    return p2

    .line 76
    :cond_3
    :try_start_3
    new-instance v0, Ldev/android/dynamicisland/island/source/OaActivity;

    invoke-direct {v0, p1}, Ldev/android/dynamicisland/island/source/OaActivity;-><init>(Ljava/lang/Object;)V

    .line 77
    invoke-virtual {v0}, Ldev/android/dynamicisland/island/source/OaActivity;->isMedia()Z

    move-result p1

    if-nez p1, :cond_94

    iget-object p1, v0, Ldev/android/dynamicisland/island/source/OaActivity;->key:Ljava/lang/String;

    if-eqz p1, :cond_94

    iget-object p1, v0, Ldev/android/dynamicisland/island/source/OaActivity;->pkg:Ljava/lang/String;

    if-nez p1, :cond_18

    goto/16 :goto_94

    .line 80
    :cond_18
    invoke-virtual {v0}, Ldev/android/dynamicisland/island/source/OaActivity;->isGroupSummary()Z

    move-result p1

    if-nez p1, :cond_93

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/source/OaActivity;->isNowBarStyle()Z

    move-result p1

    if-nez p1, :cond_93

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/source/OaActivity;->isCallStyle()Z

    move-result p1

    if-nez p1, :cond_93

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/source/OaActivity;->isDemoted()Z

    move-result p1

    if-eqz p1, :cond_31

    goto :goto_93

    .line 83
    :cond_31
    invoke-virtual {v0}, Ldev/android/dynamicisland/island/source/OaActivity;->targetPackage()Ljava/lang/String;

    move-result-object p1

    .line 84
    if-eqz p1, :cond_39

    move-object v1, p1

    goto :goto_3b

    :cond_39
    iget-object v1, v0, Ldev/android/dynamicisland/island/source/OaActivity;->pkg:Ljava/lang/String;

    .line 85
    :goto_3b
    iget-object v2, v0, Ldev/android/dynamicisland/island/source/OaActivity;->pkg:Ljava/lang/String;

    invoke-interface {p7, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 86
    if-eqz p1, :cond_45

    .line 87
    invoke-interface {p7, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 89
    :cond_45
    invoke-interface {p5, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_92

    iget-object p1, v0, Ldev/android/dynamicisland/island/source/OaActivity;->pkg:Ljava/lang/String;

    invoke-interface {p5, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_54

    goto :goto_92

    .line 92
    :cond_54
    if-eqz p4, :cond_7d

    invoke-virtual {p4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_64

    iget-object p1, v0, Ldev/android/dynamicisland/island/source/OaActivity;->pkg:Ljava/lang/String;

    invoke-virtual {p4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7d

    .line 93
    :cond_64
    iget-object p1, v0, Ldev/android/dynamicisland/island/source/OaActivity;->key:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "oa:"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p6, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 94
    return p2

    .line 96
    :cond_7d
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/OaSource;->cards:Ldev/android/dynamicisland/island/source/OaCardBuilder;

    invoke-virtual {p1, v0}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->cardFor(Ldev/android/dynamicisland/island/source/OaActivity;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object p1

    .line 97
    const-wide p4, 0x7fffffffffffffffL

    int-to-long p6, p2

    sub-long/2addr p4, p6

    iput-wide p4, p1, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    .line 98
    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_8f
    .catchall {:try_start_3 .. :try_end_8f} :catchall_95

    .line 99
    add-int/lit8 p2, p2, 0x1

    return p2

    .line 90
    :cond_92
    :goto_92
    return p2

    .line 81
    :cond_93
    :goto_93
    return p2

    .line 78
    :cond_94
    :goto_94
    return p2

    .line 100
    :catchall_95
    move-exception p1

    .line 101
    const-string p3, "OA item failed"

    invoke-static {p3, p1}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 102
    add-int/lit8 p2, p2, 0x1

    return p2
.end method

.method static isDestructive(Ljava/lang/CharSequence;)Z
    .registers 1

    .line 146
    invoke-static {p0}, Ldev/android/dynamicisland/island/source/ActionWords;->isDestructive(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method static isMuteTitle(Ljava/lang/CharSequence;)Z
    .registers 1

    .line 154
    invoke-static {p0}, Ldev/android/dynamicisland/island/source/ActionWords;->isMute(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method static isSpeakerTitle(Ljava/lang/CharSequence;)Z
    .registers 1

    .line 150
    invoke-static {p0}, Ldev/android/dynamicisland/island/source/ActionWords;->isSpeaker(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method private refreshSoon()V
    .registers 5

    .line 139
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaSource;->onChanged:Ljava/lang/Runnable;

    if-eqz v0, :cond_d

    .line 140
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaSource;->main:Landroid/os/Handler;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/OaSource;->onChanged:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 142
    :cond_d
    return-void
.end method

.method private shadeCard(Ldev/android/dynamicisland/island/source/OaActivity;)Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 6

    .line 121
    invoke-virtual {p1}, Ldev/android/dynamicisland/island/source/OaActivity;->isMedia()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_44

    iget-object v0, p1, Ldev/android/dynamicisland/island/source/OaActivity;->pkg:Ljava/lang/String;

    if-eqz v0, :cond_44

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/source/OaActivity;->isNowBarStyle()Z

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_44

    .line 124
    :cond_12
    iget-object v0, p1, Ldev/android/dynamicisland/island/source/OaActivity;->notification:Landroid/app/Notification;

    .line 125
    if-eqz v0, :cond_2e

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/source/OaActivity;->isGroupSummary()Z

    move-result v2

    if-nez v2, :cond_2c

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/source/OaActivity;->isCallStyle()Z

    move-result v2

    if-nez v2, :cond_2c

    iget-object v2, v0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 126
    const-string v3, "android.mediaSession"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2e

    :cond_2c
    const/4 v2, 0x1

    goto :goto_2f

    :cond_2e
    const/4 v2, 0x0

    .line 127
    :goto_2f
    if-nez v2, :cond_43

    iget-object v2, p1, Ldev/android/dynamicisland/island/source/OaActivity;->pkg:Ljava/lang/String;

    invoke-static {v0, v2}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->kindOf(Landroid/app/Notification;Ljava/lang/String;)Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    move-result-object v0

    sget-object v2, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->CALL:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    if-ne v0, v2, :cond_3c

    goto :goto_43

    .line 130
    :cond_3c
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaSource;->cards:Ldev/android/dynamicisland/island/source/OaCardBuilder;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->cardFor(Ldev/android/dynamicisland/island/source/OaActivity;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object p1

    return-object p1

    .line 128
    :cond_43
    :goto_43
    return-object v1

    .line 122
    :cond_44
    :goto_44
    return-object v1
.end method


# virtual methods
.method bindProgressStyle(Ldev/android/dynamicisland/island/model/IslandItem;Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 5

    .line 135
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaSource;->progress:Ldev/android/dynamicisland/island/source/ProgressBinder;

    invoke-virtual {v0, p1, p2, p3}, Ldev/android/dynamicisland/island/source/ProgressBinder;->bindStyle(Ldev/android/dynamicisland/island/model/IslandItem;Landroid/os/Bundle;Ljava/lang/String;)V

    .line 136
    return-void
.end method

.method public collect(Ljava/util/List;Ljava/util/Set;Ljava/util/Collection;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 56
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaSource;->reader:Ldev/android/dynamicisland/island/source/OaReader;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/source/OaReader;->available()Z

    move-result v0

    if-nez v0, :cond_9

    .line 57
    return-void

    .line 59
    :cond_9
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/source/OaSource;->foregroundPackage()Ljava/lang/String;

    move-result-object v5

    .line 60
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaSource;->reader:Ldev/android/dynamicisland/island/source/OaReader;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/source/OaReader;->pipPackages()Ljava/util/Set;

    move-result-object v6

    .line 61
    nop

    .line 62
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaSource;->reader:Ldev/android/dynamicisland/island/source/OaReader;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/source/OaReader;->activities()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v3, v1

    :goto_20
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 63
    move-object v1, p0

    move-object v4, p1

    move-object v7, p2

    move-object v8, p3

    invoke-direct/range {v1 .. v8}, Ldev/android/dynamicisland/island/source/OaSource;->collectOne(Ljava/lang/Object;ILjava/util/List;Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;Ljava/util/Collection;)I

    move-result v3

    .line 64
    goto :goto_20

    .line 65
    :cond_33
    move-object v4, p1

    move-object v7, p2

    move-object v8, p3

    iget-object p1, p0, Ldev/android/dynamicisland/island/source/OaSource;->calls:Ldev/android/dynamicisland/island/source/CallCardBuilder;

    iget-object p2, p0, Ldev/android/dynamicisland/island/source/OaSource;->callController:Ljava/lang/Object;

    invoke-virtual {p1, p2, v4, v8, v7}, Ldev/android/dynamicisland/island/source/CallCardBuilder;->collect(Ljava/lang/Object;Ljava/util/List;Ljava/util/Collection;Ljava/util/Set;)V

    .line 66
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/OaSource;->cards:Ldev/android/dynamicisland/island/source/OaCardBuilder;

    invoke-virtual {p1, v4}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->pruneStopwatches(Ljava/util/List;)V

    .line 67
    return-void
.end method

.method public foregroundPackage()Ljava/lang/String;
    .registers 2

    .line 48
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaSource;->reader:Ldev/android/dynamicisland/island/source/OaReader;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/source/OaReader;->available()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaSource;->reader:Ldev/android/dynamicisland/island/source/OaReader;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/source/OaReader;->foregroundPackage()Ljava/lang/String;

    move-result-object v0

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    return-object v0
.end method

.method public itemForKey(Ljava/lang/String;)Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 4

    .line 108
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaSource;->reader:Ldev/android/dynamicisland/island/source/OaReader;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/source/OaReader;->available()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_27

    if-nez p1, :cond_c

    goto :goto_27

    .line 112
    :cond_c
    :try_start_c
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaSource;->reader:Ldev/android/dynamicisland/island/source/OaReader;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/source/OaReader;->findByNotificationKey(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 113
    if-nez p1, :cond_15

    :goto_14
    goto :goto_1f

    :cond_15
    new-instance v0, Ldev/android/dynamicisland/island/source/OaActivity;

    invoke-direct {v0, p1}, Ldev/android/dynamicisland/island/source/OaActivity;-><init>(Ljava/lang/Object;)V

    invoke-direct {p0, v0}, Ldev/android/dynamicisland/island/source/OaSource;->shadeCard(Ldev/android/dynamicisland/island/source/OaActivity;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v1
    :try_end_1e
    .catchall {:try_start_c .. :try_end_1e} :catchall_20

    goto :goto_14

    :goto_1f
    return-object v1

    .line 114
    :catchall_20
    move-exception p1

    .line 115
    const-string v0, "OA shade item failed"

    invoke-static {v0, p1}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 116
    return-object v1

    .line 109
    :cond_27
    :goto_27
    return-object v1
.end method
