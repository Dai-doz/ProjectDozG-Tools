.class Ldev/android/dynamicisland/island/SwitchGate$1;
.super Ljava/lang/Object;
.source "SwitchGate.java"

# interfaces
.implements Ldev/android/dynamicisland/island/SwitchGate$Switches;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/android/dynamicisland/island/SwitchGate;->apply(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bluetooth()Z
    .registers 2

    .line 52
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->eventBluetooth()Z

    move-result v0

    return v0
.end method

.method public charging()Z
    .registers 2

    .line 42
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->eventCharging()Z

    move-result v0

    return v0
.end method

.method public privacy()Z
    .registers 2

    .line 62
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->privacyIndicator()Z

    move-result v0

    return v0
.end method

.method public ringer()Z
    .registers 2

    .line 47
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->eventRinger()Z

    move-result v0

    return v0
.end method

.method public toggles()Z
    .registers 2

    .line 57
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->eventToggles()Z

    move-result v0

    return v0
.end method

.method public transfers()Z
    .registers 2

    .line 67
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->progressNotifications()Z

    move-result v0

    return v0
.end method
