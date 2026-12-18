.class public Lio/mesalabs/unica/settings/keybox/KeyboxSettingsFragment;
.super Lcom/android/settings/dashboard/DashboardFragment;
.source "KeyboxSettingsFragment.java"


# static fields
.field public static final SEARCH_INDEX_DATA_PROVIDER:Lcom/android/settings/search/BaseSearchIndexProvider;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 18
    new-instance v0, Lio/mesalabs/unica/settings/keybox/KeyboxSettingsFragment$1;

    .line 19
    const-string v1, "xml"

    const-string v2, "unica_keybox_settings"

    invoke-static {v1, v2}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-direct {v0, v1}, Lio/mesalabs/unica/settings/keybox/KeyboxSettingsFragment$1;-><init>(I)V

    sput-object v0, Lio/mesalabs/unica/settings/keybox/KeyboxSettingsFragment;->SEARCH_INDEX_DATA_PROVIDER:Lcom/android/settings/search/BaseSearchIndexProvider;

    .line 18
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Lcom/android/settings/dashboard/DashboardFragment;-><init>()V

    return-void
.end method

.method public static buildPreferenceControllers(Landroid/content/Context;Landroidx/fragment/app/Fragment;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroidx/fragment/app/Fragment;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/settingslib/core/AbstractPreferenceController;",
            ">;"
        }
    .end annotation

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 30
    new-instance v1, Lio/mesalabs/unica/settings/keybox/KeyboxLoadPreferenceController;

    const-string v2, "unica_keybox_load"

    invoke-direct {v1, p0, v2, p1}, Lio/mesalabs/unica/settings/keybox/KeyboxLoadPreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;Landroidx/fragment/app/Fragment;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 32
    return-object v0
.end method


# virtual methods
.method public createPreferenceControllers(Landroid/content/Context;)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/settingslib/core/AbstractPreferenceController;",
            ">;"
        }
    .end annotation

    .line 51
    invoke-static {p1, p0}, Lio/mesalabs/unica/settings/keybox/KeyboxSettingsFragment;->buildPreferenceControllers(Landroid/content/Context;Landroidx/fragment/app/Fragment;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public getLogTag()Ljava/lang/String;
    .registers 2

    .line 37
    const-string v0, "KeyboxSettingsFragment"

    return-object v0
.end method

.method public getMetricsCategory()I
    .registers 2

    .line 41
    const/16 v0, 0x2e8

    return v0
.end method

.method public getPreferenceScreenResId()I
    .registers 3

    .line 46
    const-string v0, "xml"

    const-string v1, "unica_keybox_settings"

    invoke-static {v0, v1}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 56
    invoke-super {p0, p1}, Lcom/android/settings/dashboard/DashboardFragment;->onCreate(Landroid/os/Bundle;)V

    .line 57
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/keybox/KeyboxSettingsFragment;->setAnimationAllowed(Z)V

    .line 58
    return-void
.end method
