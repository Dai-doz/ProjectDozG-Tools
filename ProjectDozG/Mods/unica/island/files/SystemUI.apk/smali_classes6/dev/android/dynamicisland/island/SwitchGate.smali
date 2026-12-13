.class final Ldev/android/dynamicisland/island/SwitchGate;
.super Ljava/lang/Object;
.source "SwitchGate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/island/SwitchGate$Switches;
    }
.end annotation


# static fields
.field private static final BATTERY_APPS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 17
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "com.sec.android.sdhms"

    const-string v2, "com.samsung.android.sm.devicesecurity"

    const-string v3, "com.samsung.android.lool"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Ldev/android/dynamicisland/island/SwitchGate;->BATTERY_APPS:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    return-void
.end method

.method static apply(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;)V"
        }
    .end annotation

    .line 39
    new-instance v0, Ldev/android/dynamicisland/island/SwitchGate$1;

    invoke-direct {v0}, Ldev/android/dynamicisland/island/SwitchGate$1;-><init>()V

    invoke-static {p0, v0}, Ldev/android/dynamicisland/island/SwitchGate;->apply(Ljava/util/List;Ldev/android/dynamicisland/island/SwitchGate$Switches;)V

    .line 70
    return-void
.end method

.method static apply(Ljava/util/List;Ldev/android/dynamicisland/island/SwitchGate$Switches;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;",
            "Ldev/android/dynamicisland/island/SwitchGate$Switches;",
            ")V"
        }
    .end annotation

    .line 73
    new-instance v0, Ldev/android/dynamicisland/island/SwitchGate$0;

    invoke-direct {v0, p1}, Ldev/android/dynamicisland/island/SwitchGate$0;-><init>(Ldev/android/dynamicisland/island/SwitchGate$Switches;)V

    invoke-interface {p0, v0}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 74
    return-void
.end method

.method private static blocked(Ldev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/SwitchGate$Switches;)Z
    .registers 5

    .line 77
    iget-object v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    .line 78
    const-string v1, "event:charging"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_76

    const-string v1, "event:lowbattery"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_14

    goto :goto_76

    .line 81
    :cond_14
    const-string v1, "event:ringer"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_22

    .line 82
    invoke-interface {p1}, Ldev/android/dynamicisland/island/SwitchGate$Switches;->ringer()Z

    move-result p0

    xor-int/2addr p0, v2

    return p0

    .line 84
    :cond_22
    const-string v1, "event:bt:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_30

    .line 85
    invoke-interface {p1}, Ldev/android/dynamicisland/island/SwitchGate$Switches;->bluetooth()Z

    move-result p0

    xor-int/2addr p0, v2

    return p0

    .line 87
    :cond_30
    const-string v1, "event:toggle:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3e

    .line 88
    invoke-interface {p1}, Ldev/android/dynamicisland/island/SwitchGate$Switches;->toggles()Z

    move-result p0

    xor-int/2addr p0, v2

    return p0

    .line 90
    :cond_3e
    const-string v1, "event:privacy"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4c

    .line 91
    invoke-interface {p1}, Ldev/android/dynamicisland/island/SwitchGate$Switches;->privacy()Z

    move-result p0

    xor-int/2addr p0, v2

    return p0

    .line 93
    :cond_4c
    iget-boolean v1, p0, Ldev/android/dynamicisland/island/model/IslandItem;->transfer:Z

    if-nez v1, :cond_70

    const-string v1, "task:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_59

    goto :goto_70

    .line 97
    :cond_59
    invoke-interface {p1}, Ldev/android/dynamicisland/island/SwitchGate$Switches;->charging()Z

    move-result p1

    if-nez p1, :cond_6e

    iget-object p1, p0, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    if-eqz p1, :cond_6e

    sget-object p1, Ldev/android/dynamicisland/island/SwitchGate;->BATTERY_APPS:Ljava/util/Set;

    iget-object p0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    invoke-interface {p1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6e

    goto :goto_6f

    :cond_6e
    const/4 v2, 0x0

    :goto_6f
    return v2

    .line 94
    :cond_70
    :goto_70
    invoke-interface {p1}, Ldev/android/dynamicisland/island/SwitchGate$Switches;->transfers()Z

    move-result p0

    xor-int/2addr p0, v2

    return p0

    .line 79
    :cond_76
    :goto_76
    invoke-interface {p1}, Ldev/android/dynamicisland/island/SwitchGate$Switches;->charging()Z

    move-result p0

    xor-int/2addr p0, v2

    return p0
.end method

.method static synthetic lambda$apply$0(Ldev/android/dynamicisland/island/SwitchGate$Switches;Ldev/android/dynamicisland/island/model/IslandItem;)Z
    .registers 2

    .line 73
    invoke-static {p1, p0}, Ldev/android/dynamicisland/island/SwitchGate;->blocked(Ldev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/SwitchGate$Switches;)Z

    move-result p0

    return p0
.end method
