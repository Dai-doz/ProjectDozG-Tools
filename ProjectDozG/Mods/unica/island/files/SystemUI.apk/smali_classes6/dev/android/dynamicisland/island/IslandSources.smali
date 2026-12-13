.class final Ldev/android/dynamicisland/island/IslandSources;
.super Ljava/lang/Object;
.source "IslandSources.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/island/IslandSources$Gathered;
    }
.end annotation


# static fields
.field private static final PREVIEW_RECHECK_MS:J = 0x9c4L


# instance fields
.field final calls:Ldev/android/dynamicisland/island/source/CallSource;

.field final cast:Ldev/android/dynamicisland/island/source/CastSource;

.field private final ctx:Landroid/content/Context;

.field final events:Ldev/android/dynamicisland/island/source/EventSource;

.field private final main:Landroid/os/Handler;

.field final media:Ldev/android/dynamicisland/island/source/MediaSource;

.field final oa:Ldev/android/dynamicisland/island/source/OaSource;

.field private final onChange:Ljava/lang/Runnable;

.field final peeks:Ldev/android/dynamicisland/island/source/PeekSource;

.field final privacy:Ldev/android/dynamicisland/island/source/PrivacySource;

.field final progress:Ldev/android/dynamicisland/island/source/ProgressSource;

.field final promoted:Ldev/android/dynamicisland/island/source/PromotedSource;

.field final recorder:Ldev/android/dynamicisland/island/source/RecorderNotificationSource;

.field final rules:Ldev/android/dynamicisland/island/source/RuleSource;

.field final torch:Ldev/android/dynamicisland/island/source/TorchSource;


# direct methods
.method public static synthetic $r8$lambda$5XN0IDD4-u8gE2wxKvSsRkT7UE0(Ldev/android/dynamicisland/island/IslandSources;Ljava/util/List;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/IslandSources;->lambda$gather$11(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$EAhRmgrWnw75hHA1kubcRYTyWWo(Ldev/android/dynamicisland/island/IslandSources;Ljava/util/List;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/island/IslandSources;->lambda$gather$13(Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$SNbbyZTld2aQT5l_aNZXR9dPKr0(Ldev/android/dynamicisland/island/IslandSources;Ljava/util/List;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/island/IslandSources;->lambda$gather$16(Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$UQ7Qj3lkYwihv555mt6G7LeMt_A(Ldev/android/dynamicisland/island/IslandSources;Ljava/util/List;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/IslandSources;->lambda$gather$17(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_jPjx83CQcwkn2-DcJIQgDbyQmo(Ldev/android/dynamicisland/island/IslandSources;Ljava/util/List;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/island/IslandSources;->lambda$gather$14(Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bBhE_6MJepuHZF6GlQyYFKwHf04(Ldev/android/dynamicisland/island/IslandSources;Ljava/util/List;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/island/IslandSources;->lambda$gather$12(Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jo6j2FnHEye6KzdFbFfOPXPNjlQ(Ldev/android/dynamicisland/island/IslandSources;Ljava/util/List;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/IslandSources;->lambda$gather$9(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mH4DG4SvY6PtQniGlTBx7Hq7XkU(Ldev/android/dynamicisland/island/IslandSources;Ljava/util/List;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/IslandSources;->lambda$gather$8(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$onExtNiFwG394_hWlVI5msq4AAU(Ldev/android/dynamicisland/island/IslandSources;Ljava/util/List;Ljava/lang/String;Ldev/android/dynamicisland/island/IslandSources$Gathered;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/android/dynamicisland/island/IslandSources;->lambda$gather$7(Ljava/util/List;Ljava/lang/String;Ldev/android/dynamicisland/island/IslandSources$Gathered;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vkpwa6TWGweB03U71ZCGWZ8fCt4(Ldev/android/dynamicisland/island/IslandSources;Ljava/util/List;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/IslandSources;->lambda$gather$10(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vlQ9m30lo225sU4r7J_pu0MLWNg(Ldev/android/dynamicisland/island/IslandSources;Ljava/util/List;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/island/IslandSources;->lambda$gather$15(Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/lang/ClassLoader;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .registers 6

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandSources;->ctx:Landroid/content/Context;

    .line 62
    iput-object p3, p0, Ldev/android/dynamicisland/island/IslandSources;->main:Landroid/os/Handler;

    .line 63
    iput-object p4, p0, Ldev/android/dynamicisland/island/IslandSources;->onChange:Ljava/lang/Runnable;

    .line 64
    new-instance v0, Ldev/android/dynamicisland/island/source/OaSource;

    invoke-direct {v0, p1, p2}, Ldev/android/dynamicisland/island/source/OaSource;-><init>(Landroid/content/Context;Ljava/lang/ClassLoader;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/IslandSources;->oa:Ldev/android/dynamicisland/island/source/OaSource;

    .line 65
    new-instance p2, Ldev/android/dynamicisland/island/source/MediaSource;

    invoke-direct {p2, p1, p3, p4}, Ldev/android/dynamicisland/island/source/MediaSource;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;)V

    iput-object p2, p0, Ldev/android/dynamicisland/island/IslandSources;->media:Ldev/android/dynamicisland/island/source/MediaSource;

    .line 66
    new-instance p2, Ldev/android/dynamicisland/island/source/CastSource;

    invoke-direct {p2, p1}, Ldev/android/dynamicisland/island/source/CastSource;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Ldev/android/dynamicisland/island/IslandSources;->cast:Ldev/android/dynamicisland/island/source/CastSource;

    .line 67
    new-instance p2, Ldev/android/dynamicisland/island/source/EventSource;

    invoke-direct {p2, p1, p3, p4}, Ldev/android/dynamicisland/island/source/EventSource;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;)V

    iput-object p2, p0, Ldev/android/dynamicisland/island/IslandSources;->events:Ldev/android/dynamicisland/island/source/EventSource;

    .line 68
    new-instance p2, Ldev/android/dynamicisland/island/source/TorchSource;

    invoke-direct {p2, p1, p3, p4}, Ldev/android/dynamicisland/island/source/TorchSource;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;)V

    iput-object p2, p0, Ldev/android/dynamicisland/island/IslandSources;->torch:Ldev/android/dynamicisland/island/source/TorchSource;

    .line 69
    new-instance p2, Ldev/android/dynamicisland/island/source/PrivacySource;

    invoke-direct {p2, p1, p3, p4}, Ldev/android/dynamicisland/island/source/PrivacySource;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;)V

    iput-object p2, p0, Ldev/android/dynamicisland/island/IslandSources;->privacy:Ldev/android/dynamicisland/island/source/PrivacySource;

    .line 70
    new-instance p2, Ldev/android/dynamicisland/island/source/ProgressSource;

    invoke-direct {p2, p1, p3, p4}, Ldev/android/dynamicisland/island/source/ProgressSource;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;)V

    iput-object p2, p0, Ldev/android/dynamicisland/island/IslandSources;->progress:Ldev/android/dynamicisland/island/source/ProgressSource;

    .line 71
    new-instance p2, Ldev/android/dynamicisland/island/source/PromotedSource;

    invoke-direct {p2, p1, p3, p4}, Ldev/android/dynamicisland/island/source/PromotedSource;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;)V

    iput-object p2, p0, Ldev/android/dynamicisland/island/IslandSources;->promoted:Ldev/android/dynamicisland/island/source/PromotedSource;

    .line 72
    new-instance p2, Ldev/android/dynamicisland/island/source/RecorderNotificationSource;

    invoke-direct {p2, p1, p4}, Ldev/android/dynamicisland/island/source/RecorderNotificationSource;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    iput-object p2, p0, Ldev/android/dynamicisland/island/IslandSources;->recorder:Ldev/android/dynamicisland/island/source/RecorderNotificationSource;

    .line 73
    iget-object p2, p0, Ldev/android/dynamicisland/island/IslandSources;->recorder:Ldev/android/dynamicisland/island/source/RecorderNotificationSource;

    new-instance v0, Ldev/android/dynamicisland/island/IslandSources$1;

    invoke-direct {v0, p3}, Ldev/android/dynamicisland/island/IslandSources$1;-><init>(Landroid/os/Handler;)V

    invoke-virtual {p2, v0}, Ldev/android/dynamicisland/island/source/RecorderNotificationSource;->setOnShownChanged(Ljava/lang/Runnable;)V

    .line 74
    iget-object p2, p0, Ldev/android/dynamicisland/island/IslandSources;->promoted:Ldev/android/dynamicisland/island/source/PromotedSource;

    new-instance v0, Ldev/android/dynamicisland/island/IslandSources$2;

    invoke-direct {v0, p3}, Ldev/android/dynamicisland/island/IslandSources$2;-><init>(Landroid/os/Handler;)V

    invoke-virtual {p2, v0}, Ldev/android/dynamicisland/island/source/PromotedSource;->setOnShownChanged(Ljava/lang/Runnable;)V

    .line 75
    new-instance p2, Ldev/android/dynamicisland/island/source/RuleSource;

    invoke-direct {p2, p1, p3, p4}, Ldev/android/dynamicisland/island/source/RuleSource;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;)V

    iput-object p2, p0, Ldev/android/dynamicisland/island/IslandSources;->rules:Ldev/android/dynamicisland/island/source/RuleSource;

    .line 76
    iget-object p2, p0, Ldev/android/dynamicisland/island/IslandSources;->progress:Ldev/android/dynamicisland/island/source/ProgressSource;

    new-instance v0, Ldev/android/dynamicisland/island/IslandSources$3;

    invoke-direct {v0, p3}, Ldev/android/dynamicisland/island/IslandSources$3;-><init>(Landroid/os/Handler;)V

    invoke-virtual {p2, v0}, Ldev/android/dynamicisland/island/source/ProgressSource;->setOnShownChanged(Ljava/lang/Runnable;)V

    .line 77
    iget-object p2, p0, Ldev/android/dynamicisland/island/IslandSources;->rules:Ldev/android/dynamicisland/island/source/RuleSource;

    new-instance v0, Ldev/android/dynamicisland/island/IslandSources$4;

    invoke-direct {v0, p3}, Ldev/android/dynamicisland/island/IslandSources$4;-><init>(Landroid/os/Handler;)V

    invoke-virtual {p2, v0}, Ldev/android/dynamicisland/island/source/RuleSource;->setOnShownChanged(Ljava/lang/Runnable;)V

    .line 78
    iget-object p2, p0, Ldev/android/dynamicisland/island/IslandSources;->cast:Ldev/android/dynamicisland/island/source/CastSource;

    new-instance v0, Ldev/android/dynamicisland/island/IslandSources$5;

    invoke-direct {v0, p3}, Ldev/android/dynamicisland/island/IslandSources$5;-><init>(Landroid/os/Handler;)V

    iput-object v0, p2, Ldev/android/dynamicisland/island/source/CastSource;->onRecordersChanged:Ljava/lang/Runnable;

    .line 79
    iget-object p2, p0, Ldev/android/dynamicisland/island/IslandSources;->torch:Ldev/android/dynamicisland/island/source/TorchSource;

    new-instance v0, Ldev/android/dynamicisland/island/IslandSources$6;

    invoke-direct {v0, p3}, Ldev/android/dynamicisland/island/IslandSources$6;-><init>(Landroid/os/Handler;)V

    iput-object v0, p2, Ldev/android/dynamicisland/island/source/TorchSource;->onShownChanged:Ljava/lang/Runnable;

    .line 80
    new-instance p2, Ldev/android/dynamicisland/island/source/CallSource;

    invoke-direct {p2, p1, p3, p4}, Ldev/android/dynamicisland/island/source/CallSource;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;)V

    iput-object p2, p0, Ldev/android/dynamicisland/island/IslandSources;->calls:Ldev/android/dynamicisland/island/source/CallSource;

    .line 81
    new-instance p2, Ldev/android/dynamicisland/island/source/PeekSource;

    invoke-direct {p2, p1, p3, p4}, Ldev/android/dynamicisland/island/source/PeekSource;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;)V

    iput-object p2, p0, Ldev/android/dynamicisland/island/IslandSources;->peeks:Ldev/android/dynamicisland/island/source/PeekSource;

    .line 82
    return-void
.end method

.method private static guarded(Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 4

    .line 161
    :try_start_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 164
    goto :goto_1b

    .line 162
    :catchall_4
    move-exception p1

    .line 163
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "collect "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Ldev/android/dynamicisland/xposed/XLog;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 165
    :goto_1b
    return-void
.end method

.method private synthetic lambda$gather$10(Ljava/util/List;)V
    .registers 3

    .line 119
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandSources;->events:Ldev/android/dynamicisland/island/source/EventSource;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/source/EventSource;->collect(Ljava/util/List;)V

    return-void
.end method

.method private synthetic lambda$gather$11(Ljava/util/List;)V
    .registers 3

    .line 120
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandSources;->torch:Ldev/android/dynamicisland/island/source/TorchSource;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/source/TorchSource;->collect(Ljava/util/List;)V

    return-void
.end method

.method private synthetic lambda$gather$12(Ljava/util/List;Ljava/lang/String;)V
    .registers 4

    .line 126
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandSources;->privacy:Ldev/android/dynamicisland/island/source/PrivacySource;

    invoke-virtual {v0, p1, p2}, Ldev/android/dynamicisland/island/source/PrivacySource;->collect(Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$gather$13(Ljava/util/List;Ljava/lang/String;)V
    .registers 4

    .line 127
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandSources;->promoted:Ldev/android/dynamicisland/island/source/PromotedSource;

    invoke-virtual {v0, p1, p2}, Ldev/android/dynamicisland/island/source/PromotedSource;->collect(Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$gather$14(Ljava/util/List;Ljava/lang/String;)V
    .registers 4

    .line 128
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandSources;->progress:Ldev/android/dynamicisland/island/source/ProgressSource;

    invoke-virtual {v0, p1, p2}, Ldev/android/dynamicisland/island/source/ProgressSource;->collect(Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$gather$15(Ljava/util/List;Ljava/lang/String;)V
    .registers 4

    .line 129
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandSources;->rules:Ldev/android/dynamicisland/island/source/RuleSource;

    invoke-virtual {v0, p1, p2}, Ldev/android/dynamicisland/island/source/RuleSource;->collect(Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$gather$16(Ljava/util/List;Ljava/lang/String;)V
    .registers 4

    .line 130
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandSources;->calls:Ldev/android/dynamicisland/island/source/CallSource;

    invoke-virtual {v0, p1, p2}, Ldev/android/dynamicisland/island/source/CallSource;->collect(Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$gather$17(Ljava/util/List;)V
    .registers 3

    .line 131
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandSources;->peeks:Ldev/android/dynamicisland/island/source/PeekSource;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/source/PeekSource;->collect(Ljava/util/List;)V

    return-void
.end method

.method static synthetic lambda$gather$18(Ldev/android/dynamicisland/island/model/IslandItem;)Z
    .registers 2

    .line 134
    iget-object v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-static {v0}, Ldev/android/dynamicisland/island/source/TorchSource;->isStockNotification(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_13

    iget-object p0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->sourceKey:Ljava/lang/String;

    invoke-static {p0}, Ldev/android/dynamicisland/island/source/TorchSource;->isStockNotification(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 p0, 0x1

    :goto_14
    return p0
.end method

.method static synthetic lambda$gather$6(Ldev/android/dynamicisland/island/model/IslandItem;)Z
    .registers 1

    .line 113
    iget-boolean p0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->transfer:Z

    return p0
.end method

.method private synthetic lambda$gather$7(Ljava/util/List;Ljava/lang/String;Ldev/android/dynamicisland/island/IslandSources$Gathered;)V
    .registers 6

    .line 116
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandSources;->media:Ldev/android/dynamicisland/island/source/MediaSource;

    iget-object v1, p3, Ldev/android/dynamicisland/island/IslandSources$Gathered;->hiddenByForeground:Ljava/util/Set;

    iget-object p3, p3, Ldev/android/dynamicisland/island/IslandSources$Gathered;->packages:Ljava/util/Set;

    invoke-virtual {v0, p1, p2, v1, p3}, Ldev/android/dynamicisland/island/source/MediaSource;->collect(Ljava/util/List;Ljava/lang/String;Ljava/util/Set;Ljava/util/Collection;)V

    return-void
.end method

.method private synthetic lambda$gather$8(Ljava/util/List;)V
    .registers 3

    .line 117
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandSources;->cast:Ldev/android/dynamicisland/island/source/CastSource;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/source/CastSource;->collect(Ljava/util/List;)V

    return-void
.end method

.method private synthetic lambda$gather$9(Ljava/util/List;)V
    .registers 3

    .line 118
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandSources;->recorder:Ldev/android/dynamicisland/island/source/RecorderNotificationSource;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/source/RecorderNotificationSource;->collect(Ljava/util/List;)V

    return-void
.end method

.method static synthetic lambda$new$0(Landroid/os/Handler;)V
    .registers 2

    .line 73
    new-instance v0, Ldev/android/dynamicisland/island/IslandSources$0;

    invoke-direct {v0}, Ldev/android/dynamicisland/island/IslandSources$0;-><init>()V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$new$1(Landroid/os/Handler;)V
    .registers 2

    .line 74
    new-instance v0, Ldev/android/dynamicisland/island/IslandSources$0;

    invoke-direct {v0}, Ldev/android/dynamicisland/island/IslandSources$0;-><init>()V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$new$2(Landroid/os/Handler;)V
    .registers 2

    .line 76
    new-instance v0, Ldev/android/dynamicisland/island/IslandSources$0;

    invoke-direct {v0}, Ldev/android/dynamicisland/island/IslandSources$0;-><init>()V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$new$3(Landroid/os/Handler;)V
    .registers 2

    .line 77
    new-instance v0, Ldev/android/dynamicisland/island/IslandSources$0;

    invoke-direct {v0}, Ldev/android/dynamicisland/island/IslandSources$0;-><init>()V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$new$4(Landroid/os/Handler;)V
    .registers 2

    .line 78
    new-instance v0, Ldev/android/dynamicisland/island/IslandSources$0;

    invoke-direct {v0}, Ldev/android/dynamicisland/island/IslandSources$0;-><init>()V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$new$5(Landroid/os/Handler;)V
    .registers 2

    .line 79
    new-instance v0, Ldev/android/dynamicisland/island/IslandSources$0;

    invoke-direct {v0}, Ldev/android/dynamicisland/island/IslandSources$0;-><init>()V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private placementSample()Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 5

    .line 143
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandSources;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v2, "ko"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 144
    new-instance v2, Ldev/android/dynamicisland/island/model/IslandItem;

    const-string v3, "preview:position"

    invoke-direct {v2, v3}, Ldev/android/dynamicisland/island/model/IslandItem;-><init>(Ljava/lang/String;)V

    .line 145
    sget-object v3, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->EVENT:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    iput-object v3, v2, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    .line 146
    iput-boolean v1, v2, Ldev/android/dynamicisland/island/model/IslandItem;->iconIsImage:Z

    .line 147
    if-eqz v0, :cond_2f

    const-string v1, "\uc544\uc77c\ub79c\ub4dc \uc704\uce58"

    goto :goto_31

    :cond_2f
    const-string v1, "Island position"

    :goto_31
    iput-object v1, v2, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    .line 148
    if-eqz v0, :cond_38

    const-string v1, "\uc2ac\ub77c\uc774\ub354\ub85c \uc62e\uaca8 \ubcf4\uc138\uc694"

    goto :goto_3a

    :cond_38
    const-string v1, "Move it with the sliders"

    :goto_3a
    iput-object v1, v2, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    .line 149
    sget-object v1, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->HOTSPOT:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    invoke-static {v1}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->of(Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;)Ldev/android/dynamicisland/island/graphics/GlyphIcon;

    move-result-object v1

    iput-object v1, v2, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    .line 150
    const v1, -0xc16e01

    iput v1, v2, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    .line 151
    sget-object v1, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->TEXT:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object v1, v2, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 152
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->previewSampleLong()Z

    move-result v1

    if-eqz v1, :cond_5b

    .line 153
    if-eqz v0, :cond_58

    const-string v0, "\ubbf8\ub9ac\ubcf4\uae30 \u00b7 \uc54c\ub9bc \uae00\uc774 \uae38\uba74 \uc774\ub9cc\ud07c\uae4c\uc9c0 \ub113\uc5b4\uc9d1\ub2c8\ub2e4"

    goto :goto_62

    :cond_58
    const-string v0, "Preview \u00b7 a long text stretches the pill this far"

    goto :goto_62

    .line 154
    :cond_5b
    if-eqz v0, :cond_60

    const-string v0, "\ubbf8\ub9ac\ubcf4\uae30"

    goto :goto_62

    :cond_60
    const-string v0, "Preview"

    :goto_62
    iput-object v0, v2, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    .line 155
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, v2, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    .line 156
    return-object v2
.end method


# virtual methods
.method foregroundPackage()Ljava/lang/String;
    .registers 2

    .line 99
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandSources;->oa:Ldev/android/dynamicisland/island/source/OaSource;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/source/OaSource;->foregroundPackage()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method gather()Ldev/android/dynamicisland/island/IslandSources$Gathered;
    .registers 8

    .line 103
    new-instance v0, Ldev/android/dynamicisland/island/IslandSources$Gathered;

    invoke-direct {v0}, Ldev/android/dynamicisland/island/IslandSources$Gathered;-><init>()V

    .line 104
    iget-object v1, v0, Ldev/android/dynamicisland/island/IslandSources$Gathered;->items:Ljava/util/List;

    .line 105
    nop

    .line 107
    :try_start_8
    iget-object v2, p0, Ldev/android/dynamicisland/island/IslandSources;->oa:Ldev/android/dynamicisland/island/source/OaSource;

    iget-object v3, v0, Ldev/android/dynamicisland/island/IslandSources$Gathered;->hiddenByForeground:Ljava/util/Set;

    iget-object v4, v0, Ldev/android/dynamicisland/island/IslandSources$Gathered;->packages:Ljava/util/Set;

    invoke-virtual {v2, v1, v3, v4}, Ldev/android/dynamicisland/island/source/OaSource;->collect(Ljava/util/List;Ljava/util/Set;Ljava/util/Collection;)V

    .line 108
    iget-object v2, p0, Ldev/android/dynamicisland/island/IslandSources;->oa:Ldev/android/dynamicisland/island/source/OaSource;

    invoke-virtual {v2}, Ldev/android/dynamicisland/island/source/OaSource;->foregroundPackage()Ljava/lang/String;

    move-result-object v2
    :try_end_17
    .catchall {:try_start_8 .. :try_end_17} :catchall_18

    .line 111
    goto :goto_1f

    .line 109
    :catchall_18
    move-exception v2

    .line 110
    const-string v3, "collect live notifications"

    invoke-static {v3, v2}, Ldev/android/dynamicisland/xposed/XLog;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v2, 0x0

    .line 112
    :goto_1f
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->progressNotifications()Z

    move-result v3

    if-nez v3, :cond_2d

    .line 113
    new-instance v3, Ldev/android/dynamicisland/island/IslandSources$7;

    invoke-direct {v3}, Ldev/android/dynamicisland/island/IslandSources$7;-><init>()V

    invoke-interface {v1, v3}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 115
    :cond_2d
    nop

    .line 116
    new-instance v3, Ldev/android/dynamicisland/island/IslandSources$12;

    invoke-direct {v3, p0, v1, v2, v0}, Ldev/android/dynamicisland/island/IslandSources$12;-><init>(Ldev/android/dynamicisland/island/IslandSources;Ljava/util/List;Ljava/lang/String;Ldev/android/dynamicisland/island/IslandSources$Gathered;)V

    const-string v4, "media"

    invoke-static {v4, v3}, Ldev/android/dynamicisland/island/IslandSources;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 117
    new-instance v3, Ldev/android/dynamicisland/island/IslandSources$13;

    invoke-direct {v3, p0, v1}, Ldev/android/dynamicisland/island/IslandSources$13;-><init>(Ldev/android/dynamicisland/island/IslandSources;Ljava/util/List;)V

    const-string v4, "cast"

    invoke-static {v4, v3}, Ldev/android/dynamicisland/island/IslandSources;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 118
    new-instance v3, Ldev/android/dynamicisland/island/IslandSources$14;

    invoke-direct {v3, p0, v1}, Ldev/android/dynamicisland/island/IslandSources$14;-><init>(Ldev/android/dynamicisland/island/IslandSources;Ljava/util/List;)V

    const-string v4, "recorder notification"

    invoke-static {v4, v3}, Ldev/android/dynamicisland/island/IslandSources;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 119
    new-instance v3, Ldev/android/dynamicisland/island/IslandSources$15;

    invoke-direct {v3, p0, v1}, Ldev/android/dynamicisland/island/IslandSources$15;-><init>(Ldev/android/dynamicisland/island/IslandSources;Ljava/util/List;)V

    const-string v4, "events"

    invoke-static {v4, v3}, Ldev/android/dynamicisland/island/IslandSources;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 120
    new-instance v3, Ldev/android/dynamicisland/island/IslandSources$16;

    invoke-direct {v3, p0, v1}, Ldev/android/dynamicisland/island/IslandSources$16;-><init>(Ldev/android/dynamicisland/island/IslandSources;Ljava/util/List;)V

    const-string v4, "torch"

    invoke-static {v4, v3}, Ldev/android/dynamicisland/island/IslandSources;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 121
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->placementPreviewActive()Z

    move-result v3

    if-eqz v3, :cond_7d

    .line 122
    invoke-direct {p0}, Ldev/android/dynamicisland/island/IslandSources;->placementSample()Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 123
    iget-object v3, p0, Ldev/android/dynamicisland/island/IslandSources;->main:Landroid/os/Handler;

    iget-object v4, p0, Ldev/android/dynamicisland/island/IslandSources;->onChange:Ljava/lang/Runnable;

    invoke-virtual {v3, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 124
    iget-object v3, p0, Ldev/android/dynamicisland/island/IslandSources;->main:Landroid/os/Handler;

    iget-object v4, p0, Ldev/android/dynamicisland/island/IslandSources;->onChange:Ljava/lang/Runnable;

    const-wide/16 v5, 0x9c4

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 126
    :cond_7d
    new-instance v3, Ldev/android/dynamicisland/island/IslandSources$17;

    invoke-direct {v3, p0, v1, v2}, Ldev/android/dynamicisland/island/IslandSources$17;-><init>(Ldev/android/dynamicisland/island/IslandSources;Ljava/util/List;Ljava/lang/String;)V

    const-string v4, "privacy"

    invoke-static {v4, v3}, Ldev/android/dynamicisland/island/IslandSources;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 127
    new-instance v3, Ldev/android/dynamicisland/island/IslandSources$18;

    invoke-direct {v3, p0, v1, v2}, Ldev/android/dynamicisland/island/IslandSources$18;-><init>(Ldev/android/dynamicisland/island/IslandSources;Ljava/util/List;Ljava/lang/String;)V

    const-string v4, "live notifications"

    invoke-static {v4, v3}, Ldev/android/dynamicisland/island/IslandSources;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 128
    new-instance v3, Ldev/android/dynamicisland/island/IslandSources$19;

    invoke-direct {v3, p0, v1, v2}, Ldev/android/dynamicisland/island/IslandSources$19;-><init>(Ldev/android/dynamicisland/island/IslandSources;Ljava/util/List;Ljava/lang/String;)V

    const-string v4, "progress"

    invoke-static {v4, v3}, Ldev/android/dynamicisland/island/IslandSources;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 129
    new-instance v3, Ldev/android/dynamicisland/island/IslandSources$20;

    invoke-direct {v3, p0, v1, v2}, Ldev/android/dynamicisland/island/IslandSources$20;-><init>(Ldev/android/dynamicisland/island/IslandSources;Ljava/util/List;Ljava/lang/String;)V

    const-string v4, "rules"

    invoke-static {v4, v3}, Ldev/android/dynamicisland/island/IslandSources;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 130
    new-instance v3, Ldev/android/dynamicisland/island/IslandSources$8;

    invoke-direct {v3, p0, v1, v2}, Ldev/android/dynamicisland/island/IslandSources$8;-><init>(Ldev/android/dynamicisland/island/IslandSources;Ljava/util/List;Ljava/lang/String;)V

    const-string v2, "calls"

    invoke-static {v2, v3}, Ldev/android/dynamicisland/island/IslandSources;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 131
    new-instance v2, Ldev/android/dynamicisland/island/IslandSources$9;

    invoke-direct {v2, p0, v1}, Ldev/android/dynamicisland/island/IslandSources$9;-><init>(Ldev/android/dynamicisland/island/IslandSources;Ljava/util/List;)V

    const-string v3, "peeks"

    invoke-static {v3, v2}, Ldev/android/dynamicisland/island/IslandSources;->guarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 132
    iget-object v2, p0, Ldev/android/dynamicisland/island/IslandSources;->torch:Ldev/android/dynamicisland/island/source/TorchSource;

    invoke-virtual {v2}, Ldev/android/dynamicisland/island/source/TorchSource;->replacesStockNotification()Z

    move-result v2

    if-eqz v2, :cond_c9

    .line 134
    new-instance v2, Ldev/android/dynamicisland/island/IslandSources$10;

    invoke-direct {v2}, Ldev/android/dynamicisland/island/IslandSources$10;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 136
    :cond_c9
    invoke-static {v1}, Ldev/android/dynamicisland/island/SwitchGate;->apply(Ljava/util/List;)V

    .line 137
    new-instance v2, Ldev/android/dynamicisland/island/IslandSources$11;

    invoke-direct {v2}, Ldev/android/dynamicisland/island/IslandSources$11;-><init>()V

    invoke-static {v1, v2}, Ldev/android/dynamicisland/island/ItemDedupe;->apply(Ljava/util/List;Ljava/util/function/Function;)V

    .line 138
    return-object v0
.end method

.method start(Ljava/lang/Runnable;)V
    .registers 4

    .line 86
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandSources;->media:Ldev/android/dynamicisland/island/source/MediaSource;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/source/MediaSource;->start()V

    .line 88
    :try_start_5
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandSources;->events:Ldev/android/dynamicisland/island/source/EventSource;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/source/EventSource;->start()V

    .line 89
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandSources;->torch:Ldev/android/dynamicisland/island/source/TorchSource;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/source/TorchSource;->start()V

    .line 90
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandSources;->privacy:Ldev/android/dynamicisland/island/source/PrivacySource;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/source/PrivacySource;->start()V
    :try_end_14
    .catchall {:try_start_5 .. :try_end_14} :catchall_15

    .line 93
    goto :goto_1b

    .line 91
    :catchall_15
    move-exception v0

    .line 92
    const-string v1, "event islands failed to start"

    invoke-static {v1, v0}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 94
    :goto_1b
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandSources;->oa:Ldev/android/dynamicisland/island/source/OaSource;

    iput-object p1, v0, Ldev/android/dynamicisland/island/source/OaSource;->onChanged:Ljava/lang/Runnable;

    .line 95
    return-void
.end method
