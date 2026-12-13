.class public final Ldev/android/dynamicisland/island/source/RuleSource;
.super Ljava/lang/Object;
.source "RuleSource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/island/source/RuleSource$Hit;
    }
.end annotation


# static fields
.field private static final DEFAULT_ACCENT:I = -0xf57b01

.field private static final DEFAULT_FINAL_TTL_MIN:J = 0x3L

.field private static final DEFAULT_TTL_MIN:J = 0xb4L

.field private static final EXPIRY_SLACK_MS:J = 0x64L

.field private static final IGNORED:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final KEY_PREFIX:Ljava/lang/String; = "rule:"

.field private static final LIVEBRIDGE_PACKAGE:Ljava/lang/String; = "com.locnall.KimGiSa"

.field private static final MAX_ACTIONS:I = 0x3

.field private static final MAX_ITEMS:I = 0x3

.field private static final NOTIFY_INTERVAL_MS:J = 0x1f4L

.field private static final VOLATILE_RULES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final apps:Ldev/android/dynamicisland/island/source/AppLook;

.field clock:Ljava/util/function/LongSupplier;

.field private final endedAt:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final expiryTick:Ljava/lang/Runnable;

.field private volatile hiddenOriginals:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final hideOriginal:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final items:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;"
        }
    .end annotation
.end field

.field private lastNotify:J

.field private lastSnapshot:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/service/notification/StatusBarNotification;",
            ">;"
        }
    .end annotation
.end field

.field private final main:Landroid/os/Handler;

.field private final onChange:Ljava/lang/Runnable;

.field private onShownChanged:Ljava/lang/Runnable;

.field private final shownSince:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final tick:Ljava/lang/Runnable;


# direct methods
.method public static synthetic $r8$lambda$M0LwlsinErKDYC8KRVSJmsaVuWA(Ldev/android/dynamicisland/island/source/RuleSource;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/island/source/RuleSource;->lambda$new$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$uUuiqd2MKxmnrgG5L85P82iVnuM(Ldev/android/dynamicisland/island/source/RuleSource;Landroid/os/Handler;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/source/RuleSource;->lambda$new$3(Landroid/os/Handler;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetonChange(Ldev/android/dynamicisland/island/source/RuleSource;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/island/source/RuleSource;->onChange:Ljava/lang/Runnable;

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 55
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "vpn"

    const-string v2, "relay"

    const-string v3, "navigation"

    const-string v4, "external_device"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Ldev/android/dynamicisland/island/source/RuleSource;->VOLATILE_RULES:Ljava/util/Set;

    .line 56
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "com.android.systemui"

    const-string v2, "dev.android.dynamicisland"

    const-string v3, "android"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Ldev/android/dynamicisland/island/source/RuleSource;->IGNORED:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .registers 5

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/RuleSource;->hideOriginal:Ljava/util/Set;

    .line 53
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/RuleSource;->hiddenOriginals:Ljava/util/Set;

    .line 54
    new-instance v0, Ldev/android/dynamicisland/island/source/RuleSource$0;

    invoke-direct {v0}, Ldev/android/dynamicisland/island/source/RuleSource$0;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/RuleSource;->onShownChanged:Ljava/lang/Runnable;

    .line 62
    new-instance v0, Ldev/android/dynamicisland/island/source/RuleSource$1;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/island/source/RuleSource$1;-><init>(Ldev/android/dynamicisland/island/source/RuleSource;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/RuleSource;->tick:Ljava/lang/Runnable;

    .line 68
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/RuleSource;->items:Ljava/util/Map;

    .line 75
    new-instance v0, Ldev/android/dynamicisland/island/source/RuleSource$2;

    invoke-direct {v0}, Ldev/android/dynamicisland/island/source/RuleSource$2;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/RuleSource;->clock:Ljava/util/function/LongSupplier;

    .line 77
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/RuleSource;->shownSince:Ljava/util/Map;

    .line 79
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/RuleSource;->endedAt:Ljava/util/Map;

    .line 82
    new-instance v0, Ldev/android/dynamicisland/island/source/AppLook;

    invoke-direct {v0, p1}, Ldev/android/dynamicisland/island/source/AppLook;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/RuleSource;->apps:Ldev/android/dynamicisland/island/source/AppLook;

    .line 83
    iput-object p2, p0, Ldev/android/dynamicisland/island/source/RuleSource;->main:Landroid/os/Handler;

    .line 84
    iput-object p3, p0, Ldev/android/dynamicisland/island/source/RuleSource;->onChange:Ljava/lang/Runnable;

    .line 85
    new-instance p1, Ldev/android/dynamicisland/island/source/RuleSource$3;

    invoke-direct {p1, p3}, Ldev/android/dynamicisland/island/source/RuleSource$3;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Ldev/android/dynamicisland/island/source/RuleSource;->expiryTick:Ljava/lang/Runnable;

    .line 86
    new-instance p1, Ldev/android/dynamicisland/island/source/RuleSource$4;

    invoke-direct {p1, p0, p2}, Ldev/android/dynamicisland/island/source/RuleSource$4;-><init>(Ldev/android/dynamicisland/island/source/RuleSource;Landroid/os/Handler;)V

    invoke-static {p1}, Ldev/android/dynamicisland/settings/ModuleSettings;->setOnRulesChanged(Ljava/lang/Runnable;)V

    .line 91
    return-void
.end method

.method private static accentOf(Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;Landroid/app/Notification;)I
    .registers 3

    .line 494
    iget-object v0, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->options:Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;

    iget v0, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->accent:I

    if-eqz v0, :cond_b

    .line 495
    iget-object p0, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->options:Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;

    iget p0, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->accent:I

    return p0

    .line 497
    :cond_b
    iget-object p0, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->id:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_94

    :cond_14
    goto :goto_65

    :sswitch_15
    const-string v0, "navigation"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x2

    goto :goto_66

    :sswitch_1f
    const-string v0, "external_device"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x3

    goto :goto_66

    :sswitch_29
    const-string v0, "taxi"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x1

    goto :goto_66

    :sswitch_33
    const-string v0, "food"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x0

    goto :goto_66

    :sswitch_3d
    const-string v0, "vpn"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x4

    goto :goto_66

    :sswitch_47
    const-string v0, "battery"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x7

    goto :goto_66

    :sswitch_51
    const-string v0, "wearable"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x6

    goto :goto_66

    :sswitch_5b
    const-string v0, "parcel"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x5

    goto :goto_66

    :goto_65
    const/4 p0, -0x1

    :goto_66
    const v0, -0xf57b01

    packed-switch p0, :pswitch_data_b6

    .line 515
    iget p0, p1, Landroid/app/Notification;->color:I

    if-eqz p0, :cond_92

    iget p0, p1, Landroid/app/Notification;->color:I

    invoke-static {p0}, Ldev/android/dynamicisland/island/graphics/Colors;->readableOnBlack(I)I

    move-result v0

    goto :goto_92

    .line 513
    :pswitch_77
    const p0, -0xbac6

    return p0

    .line 511
    :pswitch_7b
    const p0, -0x9b2d01

    return p0

    .line 509
    :pswitch_7f
    const p0, -0x376aa6

    return p0

    .line 507
    :pswitch_83
    const p0, -0x40a50e

    return p0

    .line 505
    :pswitch_87
    const p0, -0xcf2ea8

    return p0

    .line 503
    :pswitch_8b
    return v0

    .line 501
    :pswitch_8c
    const/16 p0, -0x3400

    return p0

    .line 499
    :pswitch_8f
    const/16 p0, -0x6b00

    return p0

    .line 515
    :cond_92
    :goto_92
    return v0

    nop

    :sswitch_data_94
    .sparse-switch
        -0x3b54fff7 -> :sswitch_5b
        -0x2b84a2a7 -> :sswitch_51
        -0x13be51f3 -> :sswitch_47
        0x1c8f4 -> :sswitch_3d
        0x300c5e -> :sswitch_33
        0x36361e -> :sswitch_29
        0x82aed4a -> :sswitch_1f
        0x6f060a14 -> :sswitch_15
    .end sparse-switch

    :pswitch_data_b6
    .packed-switch 0x0
        :pswitch_8f
        :pswitch_8c
        :pswitch_8b
        :pswitch_87
        :pswitch_83
        :pswitch_7f
        :pswitch_7b
        :pswitch_77
    .end packed-switch
.end method

.method private admit(Ldev/android/dynamicisland/island/model/IslandItem;JLjava/util/Set;)Z
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            "J",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 134
    iget-object v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    iget v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->stage:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "#"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 135
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/RuleSource;->shownSince:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 136
    const/4 v2, 0x0

    if-nez v1, :cond_54

    .line 137
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/RuleSource;->endedAt:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 138
    if-eqz v1, :cond_4b

    iget-wide v3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-lez v3, :cond_4a

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    iget v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->cooldownMinutes:I

    int-to-long v5, v1

    const-wide/32 v7, 0xea60

    mul-long/2addr v5, v7

    add-long/2addr v3, v5

    cmp-long v1, p2, v3

    if-gez v1, :cond_4b

    .line 139
    :cond_4a
    return v2

    .line 141
    :cond_4b
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 142
    iget-object v3, p0, Ldev/android/dynamicisland/island/source/RuleSource;->shownSince:Ljava/util/Map;

    invoke-interface {v3, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 144
    :cond_54
    invoke-interface {p4, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 145
    iget-wide v3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->expiresAtWall:J

    iget-wide v5, p1, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    sub-long/2addr v3, v5

    .line 146
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    add-long/2addr v5, v3

    iput-wide v5, p1, Ldev/android/dynamicisland/island/model/IslandItem;->expiresAtWall:J

    .line 147
    iget-wide v3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->expiresAtWall:J

    cmp-long p2, v3, p2

    if-gtz p2, :cond_7d

    .line 149
    iget-object p2, p0, Ldev/android/dynamicisland/island/source/RuleSource;->endedAt:Ljava/util/Map;

    iget-wide v3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->expiresAtWall:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 150
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/RuleSource;->shownSince:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    invoke-interface {p4, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 152
    return v2

    .line 154
    :cond_7d
    const/4 p1, 0x1

    return p1
.end method

.method private static better(Ldev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/model/IslandItem;)Z
    .registers 7

    .line 371
    iget-object v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    iget-object v1, p0, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    const/16 v2, 0x3a

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 372
    sget-object v1, Ldev/android/dynamicisland/island/source/RuleSource;->VOLATILE_RULES:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_24

    .line 373
    iget-wide v3, p0, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    iget-wide p0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    cmp-long p0, v3, p0

    if-ltz p0, :cond_22

    goto :goto_23

    :cond_22
    move v2, v1

    :goto_23
    return v2

    .line 375
    :cond_24
    iget v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->stage:I

    iget v3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->stage:I

    if-gt v0, v3, :cond_3a

    iget v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->stage:I

    iget v3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->stage:I

    if-ne v0, v3, :cond_39

    iget-wide v3, p0, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    iget-wide p0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    cmp-long p0, v3, p0

    if-ltz p0, :cond_39

    goto :goto_3a

    :cond_39
    move v2, v1

    :cond_3a
    :goto_3a
    return v2
.end method

.method private card(Landroid/service/notification/StatusBarNotification;Landroid/app/Notification;Ldev/android/dynamicisland/island/source/RuleSource$Hit;Ldev/android/dynamicisland/island/rules/RuleDictionary;Ljava/util/Locale;)Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 13

    .line 303
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 304
    iget-object v1, p3, Ldev/android/dynamicisland/island/source/RuleSource$Hit;->rule:Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;

    .line 305
    iget-object v2, p2, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v3, "android.title"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-static {v2}, Ldev/android/dynamicisland/island/source/RuleSource;->clean(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 306
    iget-object v3, p2, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v4, "android.text"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3}, Ldev/android/dynamicisland/island/source/RuleSource;->clean(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 307
    iget-object v4, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->id:Ljava/lang/String;

    iget v5, p3, Ldev/android/dynamicisland/island/source/RuleSource$Hit;->stage:I

    invoke-virtual {p4, v4, v5, p5}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->statusText(Ljava/lang/String;ILjava/util/Locale;)Ljava/lang/String;

    move-result-object p4

    .line 308
    new-instance p5, Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v4, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->id:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "rule:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p5, v4}, Ldev/android/dynamicisland/island/model/IslandItem;-><init>(Ljava/lang/String;)V

    .line 309
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p5, Ldev/android/dynamicisland/island/model/IslandItem;->sourceKey:Ljava/lang/String;

    .line 310
    iget-object v4, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->id:Ljava/lang/String;

    const-string v5, "navigation"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5d

    sget-object v4, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->NAVIGATION:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    goto :goto_5f

    :cond_5d
    sget-object v4, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->TASK:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    :goto_5f
    iput-object v4, p5, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    .line 311
    iput-object v0, p5, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    .line 312
    iget-object v4, p0, Ldev/android/dynamicisland/island/source/RuleSource;->apps:Ldev/android/dynamicisland/island/source/AppLook;

    invoke-virtual {v4, v0}, Ldev/android/dynamicisland/island/source/AppLook;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p5, Ldev/android/dynamicisland/island/model/IslandItem;->appName:Ljava/lang/CharSequence;

    .line 313
    iget-object v4, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->id:Ljava/lang/String;

    const-string v5, "external_device"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_78

    iget-object v2, p3, Ldev/android/dynamicisland/island/source/RuleSource$Hit;->subject:Ljava/lang/String;

    goto :goto_7d

    :cond_78
    if-eqz v2, :cond_7b

    goto :goto_7d

    :cond_7b
    iget-object v2, p5, Ldev/android/dynamicisland/island/model/IslandItem;->appName:Ljava/lang/CharSequence;

    :goto_7d
    iput-object v2, p5, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    .line 314
    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->id:Ljava/lang/String;

    const-string v4, "vpn"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8c

    iget-object v3, p3, Ldev/android/dynamicisland/island/source/RuleSource$Hit;->subject:Ljava/lang/String;

    goto :goto_90

    :cond_8c
    if-eqz v3, :cond_8f

    goto :goto_90

    :cond_8f
    move-object v3, p4

    :goto_90
    iput-object v3, p5, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    .line 315
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v2

    iput-wide v2, p5, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    .line 316
    iget-object v2, p2, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    iput-object v2, p5, Ldev/android/dynamicisland/island/model/IslandItem;->contentIntent:Landroid/app/PendingIntent;

    .line 317
    invoke-static {v1, p2}, Ldev/android/dynamicisland/island/source/RuleSource;->accentOf(Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;Landroid/app/Notification;)I

    move-result v2

    iput v2, p5, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    .line 318
    iget v2, p3, Ldev/android/dynamicisland/island/source/RuleSource$Hit;->percent:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_ae

    .line 319
    iget v2, p3, Ldev/android/dynamicisland/island/source/RuleSource$Hit;->percent:F

    iput v2, p5, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    goto :goto_c7

    .line 320
    :cond_ae
    invoke-virtual {v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->showsProgress()Z

    move-result v2

    if-eqz v2, :cond_c7

    .line 321
    iget v2, p3, Ldev/android/dynamicisland/island/source/RuleSource$Hit;->stage:I

    int-to-float v2, v2

    iget v4, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->maxStage:I

    int-to-float v4, v4

    div-float/2addr v2, v4

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iput v2, p5, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    .line 323
    :cond_c7
    :goto_c7
    iget v2, p3, Ldev/android/dynamicisland/island/source/RuleSource$Hit;->stage:I

    iput v2, p5, Ldev/android/dynamicisland/island/model/IslandItem;->stage:I

    .line 324
    iget v2, p3, Ldev/android/dynamicisland/island/source/RuleSource$Hit;->stage:I

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v4

    invoke-static {v1, v2, v4, v5}, Ldev/android/dynamicisland/island/source/RuleSource;->expiry(Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;IJ)J

    move-result-wide v4

    iput-wide v4, p5, Ldev/android/dynamicisland/island/model/IslandItem;->expiresAtWall:J

    .line 325
    iget p1, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->cooldownMinutes:I

    iput p1, p5, Ldev/android/dynamicisland/island/model/IslandItem;->cooldownMinutes:I

    .line 326
    iget p1, p3, Ldev/android/dynamicisland/island/source/RuleSource$Hit;->percent:F

    cmpl-float p1, p1, v3

    if-ltz p1, :cond_104

    .line 327
    sget-object p1, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->TEXT:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object p1, p5, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 328
    iget p1, p3, Ldev/android/dynamicisland/island/source/RuleSource$Hit;->percent:F

    const/high16 p3, 0x42c80000    # 100.0f

    mul-float/2addr p1, p3

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "%"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p5, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    goto :goto_11c

    .line 329
    :cond_104
    iget-object p1, p3, Ldev/android/dynamicisland/island/source/RuleSource$Hit;->distance:Ljava/lang/String;

    if-nez p1, :cond_110

    if-eqz p4, :cond_10b

    goto :goto_110

    .line 333
    :cond_10b
    sget-object p1, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->PROGRESS_RING:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object p1, p5, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    goto :goto_11c

    .line 330
    :cond_110
    :goto_110
    sget-object p1, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->TEXT:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object p1, p5, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 331
    iget-object p1, p3, Ldev/android/dynamicisland/island/source/RuleSource$Hit;->distance:Ljava/lang/String;

    if-eqz p1, :cond_11a

    iget-object p4, p3, Ldev/android/dynamicisland/island/source/RuleSource$Hit;->distance:Ljava/lang/String;

    :cond_11a
    iput-object p4, p5, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    .line 335
    :goto_11c
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/RuleSource;->apps:Ldev/android/dynamicisland/island/source/AppLook;

    invoke-virtual {p1, v0}, Ldev/android/dynamicisland/island/source/AppLook;->icon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 336
    iput-object p1, p5, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    .line 337
    const/4 p3, 0x1

    iput-boolean p3, p5, Ldev/android/dynamicisland/island/model/IslandItem;->iconIsImage:Z

    .line 338
    iput-object p1, p5, Ldev/android/dynamicisland/island/model/IslandItem;->cardImage:Landroid/graphics/drawable/Drawable;

    .line 339
    iput-boolean p3, p5, Ldev/android/dynamicisland/island/model/IslandItem;->cardImageIsImage:Z

    .line 340
    iput p3, p5, Ldev/android/dynamicisland/island/model/IslandItem;->actionType:I

    .line 341
    invoke-virtual {v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->hidesOriginal()Z

    move-result p1

    .line 344
    iget-object p3, p0, Ldev/android/dynamicisland/island/source/RuleSource;->hideOriginal:Ljava/util/Set;

    .line 341
    if-eqz p1, :cond_13b

    .line 342
    iget-object p1, p5, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {p3, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_140

    .line 344
    :cond_13b
    iget-object p1, p5, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {p3, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 346
    :goto_140
    iget-object p1, p2, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;

    if-eqz p1, :cond_176

    .line 347
    iget-object p1, p2, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;

    array-length p2, p1

    const/4 p3, 0x0

    :goto_148
    if-ge p3, p2, :cond_176

    aget-object p4, p1, p3

    .line 348
    iget-object v0, p4, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_173

    iget-object v0, p4, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    if-eqz v0, :cond_173

    iget-object v0, p5, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_173

    .line 349
    iget-object v0, p5, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    new-instance v1, Ldev/android/dynamicisland/island/model/IslandItem$Action;

    iget-object v2, p4, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    iget-object v4, p4, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    iget-object p4, p4, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    invoke-static {p4}, Ldev/android/dynamicisland/island/source/OaSource;->isDestructive(Ljava/lang/CharSequence;)Z

    move-result v6

    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v1 .. v6}, Ldev/android/dynamicisland/island/model/IslandItem$Action;-><init>(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Landroid/app/PendingIntent;Ljava/lang/Runnable;Z)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 347
    :cond_173
    add-int/lit8 p3, p3, 0x1

    goto :goto_148

    .line 353
    :cond_176
    return-object p5
.end method

.method private static clean(Ljava/lang/CharSequence;)Ljava/lang/String;
    .registers 4

    .line 486
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 487
    return-object v0

    .line 489
    :cond_4
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "\\s+"

    const-string v2, " "

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 490
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1b

    goto :goto_1c

    :cond_1b
    move-object v0, p0

    :goto_1c
    return-object v0
.end method

.method private static deviceName(Ljava/lang/String;Ldev/android/dynamicisland/island/rules/RuleDictionary;)Ljava/lang/String;
    .registers 6

    .line 445
    iget-object v0, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->externalDeviceNamePatterns:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_55

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/rules/Rx;

    .line 446
    invoke-virtual {v1, p0}, Ldev/android/dynamicisland/island/rules/Rx;->find(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 447
    if-eqz v1, :cond_6

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->groupCount()I

    move-result v2

    const/4 v3, 0x1

    if-lt v2, v3, :cond_6

    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_26

    .line 448
    goto :goto_6

    .line 450
    :cond_26
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\\s+"

    const-string v3, " "

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "^[\"\'\u00ab\u00bb.,:;]+|[\"\'\u00ab\u00bb.,:;]+$"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 451
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x2

    if-lt v2, v3, :cond_54

    iget-object v2, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->externalDeviceGenericNames:Ljava/util/Set;

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_54

    .line 452
    return-object v1

    .line 454
    :cond_54
    goto :goto_6

    .line 455
    :cond_55
    const/4 p0, 0x0

    return-object p0
.end method

.method private static expiry(Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;IJ)J
    .registers 6

    .line 359
    iget v0, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->maxStage:I

    if-lt p1, v0, :cond_1a

    .line 360
    iget p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->finalTtlMinutes:I

    if-eqz p1, :cond_c

    iget p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->finalTtlMinutes:I

    int-to-long v0, p1

    goto :goto_e

    :cond_c
    const-wide/16 v0, 0x3

    .line 361
    :goto_e
    iget p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->ttlMinutes:I

    if-eqz p1, :cond_25

    .line 362
    iget p0, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->ttlMinutes:I

    int-to-long p0, p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    goto :goto_25

    .line 365
    :cond_1a
    iget p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->ttlMinutes:I

    if-eqz p1, :cond_22

    iget p0, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->ttlMinutes:I

    int-to-long p0, p0

    goto :goto_24

    :cond_22
    const-wide/16 p0, 0xb4

    :goto_24
    move-wide v0, p0

    .line 367
    :cond_25
    :goto_25
    const-wide/32 p0, 0xea60

    mul-long/2addr v0, p0

    add-long/2addr p2, v0

    return-wide p2
.end method

.method private static firstMatch(Ldev/android/dynamicisland/island/rules/Rx;Ljava/lang/String;I)Ljava/lang/String;
    .registers 4

    .line 478
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 479
    return-object v0

    .line 481
    :cond_4
    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/rules/Rx;->find(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 482
    if-nez p0, :cond_b

    goto :goto_13

    :cond_b
    invoke-virtual {p0, p2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_13
    return-object v0
.end method

.method private static hasOwnProgress(Landroid/os/Bundle;)Z
    .registers 3

    .line 413
    const-string v0, "android.progressMax"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-gtz v0, :cond_11

    const-string v0, "android.progressIndeterminate"

    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_12

    :cond_11
    const/4 v1, 0x1

    :cond_12
    return v1
.end method

.method public static hits(Ljava/lang/String;Ljava/lang/String;Ldev/android/dynamicisland/island/rules/RuleDictionary;)Ljava/util/List;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ldev/android/dynamicisland/island/rules/RuleDictionary;",
            ")",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/source/RuleSource$Hit;",
            ">;"
        }
    .end annotation

    .line 253
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 254
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 255
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_97

    invoke-static {v1, p2}, Ldev/android/dynamicisland/island/source/RuleSource;->isRedacted(Ljava/lang/String;Ldev/android/dynamicisland/island/rules/RuleDictionary;)Z

    move-result v2

    if-nez v2, :cond_97

    iget-object v2, p2, Ldev/android/dynamicisland/island/rules/RuleDictionary;->blockedSourcePackages:Ljava/util/Set;

    invoke-interface {v2, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    goto/16 :goto_97

    .line 258
    :cond_21
    iget-object v2, p2, Ldev/android/dynamicisland/island/rules/RuleDictionary;->smartRules:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_27
    :goto_27
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_96

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;

    .line 259
    invoke-virtual {v5, p0, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->isRelevant(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_27

    invoke-virtual {v5, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->isExcluded(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_41

    .line 260
    goto :goto_27

    .line 262
    :cond_41
    invoke-virtual {v5, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->read(Ljava/lang/String;)Ldev/android/dynamicisland/island/rules/RuleDictionary$Reading;

    move-result-object v3

    .line 263
    if-nez v3, :cond_48

    .line 264
    goto :goto_27

    .line 266
    :cond_48
    nop

    .line 267
    nop

    .line 268
    iget-object v4, v5, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->id:Ljava/lang/String;

    const-string v6, "external_device"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v6, 0x0

    if-eqz v4, :cond_5f

    .line 269
    invoke-static {p1, p2}, Ldev/android/dynamicisland/island/source/RuleSource;->deviceName(Ljava/lang/String;Ldev/android/dynamicisland/island/rules/RuleDictionary;)Ljava/lang/String;

    move-result-object v4

    .line 270
    if-nez v4, :cond_5c

    .line 271
    goto :goto_27

    .line 270
    :cond_5c
    move-object v8, v4

    move-object v9, v6

    goto :goto_89

    .line 273
    :cond_5f
    iget-object v4, v5, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->id:Ljava/lang/String;

    const-string v7, "vpn"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_73

    .line 274
    invoke-static {p1, p2}, Ldev/android/dynamicisland/island/source/RuleSource;->speeds(Ljava/lang/String;Ldev/android/dynamicisland/island/rules/RuleDictionary;)Ljava/lang/String;

    move-result-object v4

    .line 275
    if-nez v4, :cond_70

    .line 276
    goto :goto_27

    .line 275
    :cond_70
    move-object v8, v4

    move-object v9, v6

    goto :goto_89

    .line 278
    :cond_73
    iget-object v4, v5, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->id:Ljava/lang/String;

    const-string v7, "navigation"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_87

    .line 279
    iget-object v4, p2, Ldev/android/dynamicisland/island/rules/RuleDictionary;->navigationDistancePattern:Ldev/android/dynamicisland/island/rules/Rx;

    const/4 v7, 0x0

    invoke-static {v4, v1, v7}, Ldev/android/dynamicisland/island/source/RuleSource;->firstMatch(Ldev/android/dynamicisland/island/rules/Rx;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    move-object v9, v4

    move-object v8, v6

    goto :goto_89

    .line 278
    :cond_87
    move-object v8, v6

    move-object v9, v8

    .line 281
    :goto_89
    new-instance v4, Ldev/android/dynamicisland/island/source/RuleSource$Hit;

    iget v6, v3, Ldev/android/dynamicisland/island/rules/RuleDictionary$Reading;->stage:I

    iget v7, v3, Ldev/android/dynamicisland/island/rules/RuleDictionary$Reading;->percent:F

    invoke-direct/range {v4 .. v9}, Ldev/android/dynamicisland/island/source/RuleSource$Hit;-><init>(Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;IFLjava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 282
    goto :goto_27

    .line 283
    :cond_96
    return-object v0

    .line 256
    :cond_97
    :goto_97
    return-object v0
.end method

.method private static isMailOrSocial(Landroid/app/Notification;)Z
    .registers 3

    .line 418
    iget-object v0, p0, Landroid/app/Notification;->category:Ljava/lang/String;

    .line 419
    const-string v1, "email"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    const-string v1, "social"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    .line 420
    const-string v1, "promo"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2d

    iget-object p0, p0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 421
    const-string v0, "android.template"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "android.app.Notification$MessagingStyle"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2b

    goto :goto_2d

    :cond_2b
    const/4 p0, 0x0

    goto :goto_2e

    :cond_2d
    :goto_2d
    const/4 p0, 0x1

    .line 419
    :goto_2e
    return p0
.end method

.method private static isMediaOrCall(Landroid/app/Notification;)Z
    .registers 4

    .line 425
    iget-object v0, p0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v1, "android.template"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 426
    const/4 v1, 0x1

    if-eqz v0, :cond_2c

    const-string v2, "$MediaStyle"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2b

    const-string v2, "$DecoratedMediaCustomViewStyle"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2b

    .line 427
    const-string v2, "$CallStyle"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2b

    const-string v2, "$ProgressStyle"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 428
    :cond_2b
    return v1

    .line 430
    :cond_2c
    iget-object v0, p0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v2, "android.mediaSession"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4d

    const-string v0, "call"

    iget-object v2, p0, Landroid/app/Notification;->category:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4d

    iget-object p0, p0, Landroid/app/Notification;->category:Ljava/lang/String;

    .line 431
    const-string v0, "transport"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4b

    goto :goto_4d

    :cond_4b
    const/4 v1, 0x0

    goto :goto_4e

    :cond_4d
    :goto_4d
    nop

    .line 430
    :goto_4e
    return v1
.end method

.method private static isRedacted(Ljava/lang/String;Ldev/android/dynamicisland/island/rules/RuleDictionary;)Z
    .registers 3

    .line 436
    iget-object p1, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->privacyRedactionPlaceholders:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 437
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 438
    const/4 p0, 0x1

    return p0

    .line 440
    :cond_1a
    goto :goto_6

    .line 441
    :cond_1b
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$new$0()V
    .registers 0

    .line 54
    return-void
.end method

.method static synthetic lambda$new$1(Ljava/lang/Runnable;)V
    .registers 1

    .line 85
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private synthetic lambda$new$2()V
    .registers 2

    .line 87
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/RuleSource;->lastSnapshot:Ljava/util/List;

    if-eqz v0, :cond_9

    .line 88
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/RuleSource;->lastSnapshot:Ljava/util/List;

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/island/source/RuleSource;->update(Ljava/util/List;)V

    .line 90
    :cond_9
    return-void
.end method

.method private synthetic lambda$new$3(Landroid/os/Handler;)V
    .registers 3

    .line 86
    new-instance v0, Ldev/android/dynamicisland/island/source/RuleSource$5;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/island/source/RuleSource$5;-><init>(Ldev/android/dynamicisland/island/source/RuleSource;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private notifyChanged()V
    .registers 7

    .line 398
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 399
    iget-wide v2, p0, Ldev/android/dynamicisland/island/source/RuleSource;->lastNotify:J

    const-wide/16 v4, 0x1f4

    add-long/2addr v2, v4

    sub-long/2addr v2, v0

    .line 400
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-gtz v4, :cond_18

    .line 401
    iput-wide v0, p0, Ldev/android/dynamicisland/island/source/RuleSource;->lastNotify:J

    .line 402
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/RuleSource;->onChange:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_29

    .line 404
    :cond_18
    iget-object v4, p0, Ldev/android/dynamicisland/island/source/RuleSource;->main:Landroid/os/Handler;

    iget-object v5, p0, Ldev/android/dynamicisland/island/source/RuleSource;->tick:Ljava/lang/Runnable;

    invoke-virtual {v4, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 405
    add-long/2addr v0, v2

    iput-wide v0, p0, Ldev/android/dynamicisland/island/source/RuleSource;->lastNotify:J

    .line 406
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/RuleSource;->main:Landroid/os/Handler;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/RuleSource;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 408
    :goto_29
    return-void
.end method

.method private publishHidden(Ljava/util/Set;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 296
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/RuleSource;->hiddenOriginals:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 297
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/RuleSource;->hiddenOriginals:Ljava/util/Set;

    .line 298
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/RuleSource;->onShownChanged:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 300
    :cond_f
    return-void
.end method

.method private retire(Ljava/util/Set;J)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;J)V"
        }
    .end annotation

    .line 159
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/RuleSource;->shownSince:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    .line 160
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 161
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_32

    .line 162
    iget-object v2, p0, Ldev/android/dynamicisland/island/source/RuleSource;->endedAt:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 165
    :cond_32
    goto :goto_a

    .line 166
    :cond_33
    return-void
.end method

.method private sameCards(Ljava/util/Map;)Z
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;)Z"
        }
    .end annotation

    .line 379
    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v0

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/RuleSource;->items:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_1d

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v0

    const/4 v1, 0x3

    if-le v0, v1, :cond_1c

    iget-object v0, p0, Ldev/android/dynamicisland/island/source/RuleSource;->items:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-eq v0, v1, :cond_1d

    .line 380
    :cond_1c
    return v2

    .line 382
    :cond_1d
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/RuleSource;->items:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_27
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 383
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 384
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 385
    if-eqz v3, :cond_b4

    iget v4, v3, Ldev/android/dynamicisland/island/model/IslandItem;->stage:I

    iget v5, v1, Ldev/android/dynamicisland/island/model/IslandItem;->stage:I

    if-ne v4, v5, :cond_b4

    iget-object v4, v3, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b4

    iget-object v4, v3, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    .line 386
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b4

    iget-object v4, v3, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    .line 387
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b4

    iget v4, v3, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    iget v5, v1, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    if-ne v4, v5, :cond_b4

    iget v4, v3, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    iget v5, v1, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    .line 388
    invoke-static {v4, v5}, Ljava/lang/Float;->compare(FF)I

    move-result v4

    if-nez v4, :cond_b4

    iget-wide v4, v3, Ldev/android/dynamicisland/island/model/IslandItem;->expiresAtWall:J

    iget-wide v6, v1, Ldev/android/dynamicisland/island/model/IslandItem;->expiresAtWall:J

    cmp-long v4, v4, v6

    if-nez v4, :cond_b4

    iget-object v4, v3, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iget-object v5, v1, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    if-ne v4, v5, :cond_b4

    iget-wide v4, v3, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    iget-wide v6, v1, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    cmp-long v4, v4, v6

    if-nez v4, :cond_b4

    iget-object v3, v3, Ldev/android/dynamicisland/island/model/IslandItem;->contentIntent:Landroid/app/PendingIntent;

    iget-object v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->contentIntent:Landroid/app/PendingIntent;

    .line 390
    invoke-static {v3, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b2

    goto :goto_b4

    .line 393
    :cond_b2
    goto/16 :goto_27

    .line 391
    :cond_b4
    :goto_b4
    return v2

    .line 394
    :cond_b5
    const/4 p1, 0x1

    return p1
.end method

.method private static speeds(Ljava/lang/String;Ldev/android/dynamicisland/island/rules/RuleDictionary;)Ljava/lang/String;
    .registers 7

    .line 460
    iget-object v0, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->vpnSpeedPattern:Ldev/android/dynamicisland/island/rules/Rx;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 461
    return-object v1

    .line 463
    :cond_6
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 464
    iget-object v2, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->vpnSpeedPattern:Ldev/android/dynamicisland/island/rules/Rx;

    invoke-virtual {v2, p0}, Ldev/android/dynamicisland/island/rules/Rx;->find(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 465
    nop

    .line 466
    :goto_12
    if-eqz v2, :cond_3c

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x2

    if-ge v3, v4, :cond_3c

    .line 467
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 468
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->end()I

    move-result v2

    .line 469
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-lt v2, v3, :cond_31

    .line 470
    goto :goto_3c

    .line 472
    :cond_31
    iget-object v3, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->vpnSpeedPattern:Ldev/android/dynamicisland/island/rules/Rx;

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ldev/android/dynamicisland/island/rules/Rx;->find(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    goto :goto_12

    .line 474
    :cond_3c
    :goto_3c
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_43

    goto :goto_49

    :cond_43
    const-string p0, " \u00b7 "

    invoke-static {p0, v0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    :goto_49
    return-object v1
.end method


# virtual methods
.method build(Landroid/service/notification/StatusBarNotification;Ldev/android/dynamicisland/island/rules/RuleDictionary;Ljava/util/Locale;)Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 10

    .line 215
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v2

    .line 216
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 217
    const/4 v1, 0x0

    if-eqz v2, :cond_6a

    iget-object v3, v2, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    if-eqz v3, :cond_6a

    iget-object v3, p2, Ldev/android/dynamicisland/island/rules/RuleDictionary;->smartRules:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_6a

    sget-object v3, Ldev/android/dynamicisland/island/source/RuleSource;->IGNORED:Ljava/util/Set;

    invoke-interface {v3, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6a

    const-string v3, "com.locnall.KimGiSa"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_28

    goto :goto_6a

    .line 220
    :cond_28
    iget v3, v2, Landroid/app/Notification;->flags:I

    and-int/lit16 v3, v3, 0x200

    if-nez v3, :cond_69

    iget-object v3, v2, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    invoke-static {v3}, Ldev/android/dynamicisland/island/source/RuleSource;->hasOwnProgress(Landroid/os/Bundle;)Z

    move-result v3

    if-nez v3, :cond_69

    invoke-static {v2}, Ldev/android/dynamicisland/island/source/RuleSource;->isMediaOrCall(Landroid/app/Notification;)Z

    move-result v3

    if-nez v3, :cond_69

    invoke-static {v2}, Ldev/android/dynamicisland/island/source/RuleSource;->isMailOrSocial(Landroid/app/Notification;)Z

    move-result v3

    if-eqz v3, :cond_43

    goto :goto_69

    .line 223
    :cond_43
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2}, Ldev/android/dynamicisland/island/detect/NotificationText;->joined(Landroid/app/Notification;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, p2}, Ldev/android/dynamicisland/island/source/RuleSource;->hits(Ljava/lang/String;Ljava/lang/String;Ldev/android/dynamicisland/island/rules/RuleDictionary;)Ljava/util/List;

    move-result-object v0

    .line 224
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_58

    goto :goto_68

    :cond_58
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ldev/android/dynamicisland/island/source/RuleSource$Hit;

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Ldev/android/dynamicisland/island/source/RuleSource;->card(Landroid/service/notification/StatusBarNotification;Landroid/app/Notification;Ldev/android/dynamicisland/island/source/RuleSource$Hit;Ldev/android/dynamicisland/island/rules/RuleDictionary;Ljava/util/Locale;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v1

    :goto_68
    return-object v1

    .line 221
    :cond_69
    :goto_69
    return-object v1

    .line 218
    :cond_6a
    :goto_6a
    return-object v1
.end method

.method public collect(Ljava/util/List;Ljava/lang/String;)V
    .registers 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 170
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/RuleSource;->items:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 171
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    invoke-direct {p0, v0}, Ldev/android/dynamicisland/island/source/RuleSource;->publishHidden(Ljava/util/Set;)V

    .line 172
    return-void

    .line 174
    :cond_10
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 175
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 176
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 177
    iget-object v4, v3, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    const-string v5, "oa:"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3e

    .line 178
    iget-object v3, v3, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    const/4 v4, 0x3

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 180
    :cond_3e
    goto :goto_1e

    .line 181
    :cond_3f
    iget-object v2, p0, Ldev/android/dynamicisland/island/source/RuleSource;->clock:Ljava/util/function/LongSupplier;

    invoke-interface {v2}, Ljava/util/function/LongSupplier;->getAsLong()J

    move-result-wide v2

    .line 182
    nop

    .line 183
    iget-object v4, p0, Ldev/android/dynamicisland/island/source/RuleSource;->items:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const-wide v5, 0x7fffffffffffffffL

    move-wide v7, v5

    :goto_56
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_aa

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 184
    iget-wide v10, v9, Ldev/android/dynamicisland/island/model/IslandItem;->expiresAtWall:J

    const-wide/16 v12, 0x0

    cmp-long v10, v10, v12

    if-eqz v10, :cond_71

    iget-wide v10, v9, Ldev/android/dynamicisland/island/model/IslandItem;->expiresAtWall:J

    cmp-long v10, v10, v2

    if-gtz v10, :cond_71

    .line 185
    goto :goto_56

    .line 187
    :cond_71
    iget-wide v10, v9, Ldev/android/dynamicisland/island/model/IslandItem;->expiresAtWall:J

    cmp-long v10, v10, v12

    if-eqz v10, :cond_7d

    .line 188
    iget-wide v10, v9, Ldev/android/dynamicisland/island/model/IslandItem;->expiresAtWall:J

    invoke-static {v7, v8, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    .line 190
    :cond_7d
    iget-object v10, v9, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    if-eqz v10, :cond_8c

    iget-object v10, v9, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    move-object/from16 v11, p2

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8e

    .line 191
    goto :goto_56

    .line 190
    :cond_8c
    move-object/from16 v11, p2

    .line 193
    :cond_8e
    iget-object v10, v9, Ldev/android/dynamicisland/island/model/IslandItem;->sourceKey:Ljava/lang/String;

    invoke-interface {v1, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_97

    .line 194
    goto :goto_56

    .line 196
    :cond_97
    invoke-interface {p1, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 197
    iget-object v12, p0, Ldev/android/dynamicisland/island/source/RuleSource;->hideOriginal:Ljava/util/Set;

    iget-object v13, v9, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v12, v13}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_a9

    .line 198
    iget-object v9, v9, Ldev/android/dynamicisland/island/model/IslandItem;->sourceKey:Ljava/lang/String;

    invoke-interface {v0, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 200
    :cond_a9
    goto :goto_56

    .line 201
    :cond_aa
    invoke-direct {p0, v0}, Ldev/android/dynamicisland/island/source/RuleSource;->publishHidden(Ljava/util/Set;)V

    .line 202
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/RuleSource;->main:Landroid/os/Handler;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/RuleSource;->expiryTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 203
    cmp-long v0, v7, v5

    if-eqz v0, :cond_c3

    .line 204
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/RuleSource;->main:Landroid/os/Handler;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/RuleSource;->expiryTick:Ljava/lang/Runnable;

    sub-long/2addr v7, v2

    const-wide/16 v2, 0x64

    add-long/2addr v7, v2

    invoke-virtual {v0, v1, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 206
    :cond_c3
    return-void
.end method

.method public isShownOnIsland(Ljava/lang/String;)Z
    .registers 3

    .line 288
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/RuleSource;->hiddenOriginals:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public setOnShownChanged(Ljava/lang/Runnable;)V
    .registers 2

    .line 292
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/RuleSource;->onShownChanged:Ljava/lang/Runnable;

    .line 293
    return-void
.end method

.method snapshot()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;"
        }
    .end annotation

    .line 521
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/RuleSource;->items:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public update(Ljava/util/List;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/service/notification/StatusBarNotification;",
            ">;)V"
        }
    .end annotation

    .line 95
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/RuleSource;->lastSnapshot:Ljava/util/List;

    .line 96
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 97
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->smartRules()Z

    move-result v1

    if-eqz v1, :cond_69

    .line 98
    invoke-static {}, Ldev/android/dynamicisland/island/rules/RuleStore;->current()Ldev/android/dynamicisland/island/rules/RuleDictionary;

    move-result-object v1

    .line 99
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    .line 100
    iget-object v3, p0, Ldev/android/dynamicisland/island/source/RuleSource;->clock:Ljava/util/function/LongSupplier;

    invoke-interface {v3}, Ljava/util/function/LongSupplier;->getAsLong()J

    move-result-wide v3

    .line 101
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 102
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_24
    :goto_24
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_66

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/service/notification/StatusBarNotification;

    .line 103
    invoke-virtual {p0, v6, v1, v2}, Ldev/android/dynamicisland/island/source/RuleSource;->build(Landroid/service/notification/StatusBarNotification;Ldev/android/dynamicisland/island/rules/RuleDictionary;Ljava/util/Locale;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v6

    .line 104
    if-eqz v6, :cond_24

    iget-wide v7, v6, Ldev/android/dynamicisland/island/model/IslandItem;->expiresAtWall:J

    const-wide/16 v9, 0x0

    cmp-long v7, v7, v9

    if-eqz v7, :cond_45

    iget-wide v7, v6, Ldev/android/dynamicisland/island/model/IslandItem;->expiresAtWall:J

    cmp-long v7, v7, v3

    if-gtz v7, :cond_45

    .line 105
    goto :goto_24

    .line 107
    :cond_45
    iget v7, v6, Ldev/android/dynamicisland/island/model/IslandItem;->cooldownMinutes:I

    if-lez v7, :cond_50

    invoke-direct {p0, v6, v3, v4, v5}, Ldev/android/dynamicisland/island/source/RuleSource;->admit(Ldev/android/dynamicisland/island/model/IslandItem;JLjava/util/Set;)Z

    move-result v7

    if-nez v7, :cond_50

    .line 108
    goto :goto_24

    .line 110
    :cond_50
    iget-object v7, v6, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 111
    if-eqz v7, :cond_60

    invoke-static {v6, v7}, Ldev/android/dynamicisland/island/source/RuleSource;->better(Ldev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/model/IslandItem;)Z

    move-result v7

    if-eqz v7, :cond_65

    .line 112
    :cond_60
    iget-object v7, v6, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v0, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    :cond_65
    goto :goto_24

    .line 115
    :cond_66
    invoke-direct {p0, v5, v3, v4}, Ldev/android/dynamicisland/island/source/RuleSource;->retire(Ljava/util/Set;J)V

    .line 117
    :cond_69
    invoke-direct {p0, v0}, Ldev/android/dynamicisland/island/source/RuleSource;->sameCards(Ljava/util/Map;)Z

    move-result p1

    if-eqz p1, :cond_70

    .line 118
    return-void

    .line 120
    :cond_70
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/RuleSource;->items:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 121
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_7d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 122
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/RuleSource;->items:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    const/4 v2, 0x3

    if-ge v1, v2, :cond_99

    .line 123
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/RuleSource;->items:Ljava/util/Map;

    iget-object v2, v0, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    :cond_99
    goto :goto_7d

    .line 126
    :cond_9a
    invoke-direct {p0}, Ldev/android/dynamicisland/island/source/RuleSource;->notifyChanged()V

    .line 127
    return-void
.end method
