.class public Lio/mesalabs/unica/settings/extra/WifiPingStabilizerPreferenceController;
.super Lcom/android/settings/core/TogglePreferenceController;
.source "WifiPingStabilizerPreferenceController.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 10
    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/TogglePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 11
    return-void
.end method

.method private getWifiManager()Landroid/net/wifi/WifiManager;
    .registers 3

    .line 37
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/WifiPingStabilizerPreferenceController;->mContext:Landroid/content/Context;

    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    return-object v0
.end method


# virtual methods
.method public getAvailabilityStatus()I
    .registers 2

    .line 15
    const/4 v0, 0x0

    return v0
.end method

.method public isChecked()Z
    .registers 3

    .line 20
    invoke-direct {p0}, Lio/mesalabs/unica/settings/extra/WifiPingStabilizerPreferenceController;->getWifiManager()Landroid/net/wifi/WifiManager;

    move-result-object v0

    .line 21
    if-eqz v0, :cond_14

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->isScanThrottleEnabled()Z

    move-result v1

    if-eqz v1, :cond_14

    .line 22
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->isScanAlwaysAvailable()Z

    move-result v0

    if-nez v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    .line 21
    :goto_15
    return v0
.end method

.method public setChecked(Z)Z
    .registers 4

    .line 27
    invoke-direct {p0}, Lio/mesalabs/unica/settings/extra/WifiPingStabilizerPreferenceController;->getWifiManager()Landroid/net/wifi/WifiManager;

    move-result-object v0

    .line 28
    if-nez v0, :cond_8

    .line 29
    const/4 p1, 0x0

    return p1

    .line 31
    :cond_8
    xor-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager;->setScanAlwaysAvailable(Z)V

    .line 32
    invoke-virtual {v0, p1}, Landroid/net/wifi/WifiManager;->setScanThrottleEnabled(Z)V

    .line 33
    const/4 p1, 0x1

    return p1
.end method
