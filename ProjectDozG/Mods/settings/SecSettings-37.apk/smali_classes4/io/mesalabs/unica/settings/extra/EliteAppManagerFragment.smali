.class public Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment;
.super Lcom/android/settings/dashboard/DashboardFragment;
.source "EliteAppManagerFragment.java"


# static fields
.field public static final SEARCH_INDEX_DATA_PROVIDER:Lcom/android/settings/search/BaseSearchIndexProvider;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 26
    new-instance v0, Lcom/android/settings/search/BaseSearchIndexProvider;

    .line 27
    const-string v1, "xml"

    const-string v2, "unica_elite_apps"

    invoke-static {v1, v2}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-direct {v0, v1}, Lcom/android/settings/search/BaseSearchIndexProvider;-><init>(I)V

    sput-object v0, Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment;->SEARCH_INDEX_DATA_PROVIDER:Lcom/android/settings/search/BaseSearchIndexProvider;

    .line 26
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Lcom/android/settings/dashboard/DashboardFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public getLogTag()Ljava/lang/String;
    .registers 2

    .line 31
    const-string v0, "EliteAppManagerFragment"

    return-object v0
.end method

.method public getMetricsCategory()I
    .registers 2

    .line 35
    const/16 v0, 0x2e8

    return v0
.end method

.method public getPreferenceScreenResId()I
    .registers 3

    .line 40
    const-string v0, "xml"

    const-string v1, "unica_elite_apps"

    invoke-static {v0, v1}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 45
    invoke-super {p0, p1}, Lcom/android/settings/dashboard/DashboardFragment;->onCreate(Landroid/os/Bundle;)V

    .line 46
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment;->setAnimationAllowed(Z)V

    .line 47
    return-void
.end method

.method public onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 11

    .line 51
    invoke-super {p0, p1, p2}, Lcom/android/settings/dashboard/DashboardFragment;->onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V

    .line 52
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment;->getPreferenceScreen()Landroidx/preference/PreferenceScreen;

    move-result-object p1

    .line 53
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    .line 54
    if-eqz p1, :cond_a0

    if-nez p2, :cond_11

    goto/16 :goto_a0

    .line 57
    :cond_11
    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 58
    const/16 v1, 0x200

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v1

    .line 60
    new-instance v2, Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment$1;

    invoke-direct {v2, p0, v0}, Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment$1;-><init>(Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment;Landroid/content/pm/PackageManager;)V

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 67
    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 68
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2b
    :goto_2b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ApplicationInfo;

    .line 69
    iget-object v4, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 70
    if-eqz v4, :cond_2b

    const-string v5, "com.android.settings"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2b

    .line 71
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4a

    .line 72
    goto :goto_2b

    .line 74
    :cond_4a
    nop

    .line 75
    new-instance v5, Landroidx/preference/SecSwitchPreference;

    invoke-direct {v5, p2}, Landroidx/preference/SecSwitchPreference;-><init>(Landroid/content/Context;)V

    .line 76
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "unica_elite_app_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroidx/preference/SecSwitchPreference;->setKey(Ljava/lang/String;)V

    .line 77
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroidx/preference/SecSwitchPreference;->setPersistent(Z)V

    .line 78
    invoke-virtual {v3, v0}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroidx/preference/SecSwitchPreference;->setTitle(Ljava/lang/CharSequence;)V

    .line 79
    invoke-virtual {v5, v4}, Landroidx/preference/SecSwitchPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 81
    :try_start_78
    invoke-virtual {v3, v0}, Landroid/content/pm/ApplicationInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 82
    if-eqz v3, :cond_81

    .line 83
    invoke-virtual {v5, v3}, Landroidx/preference/SecSwitchPreference;->setIcon(Landroid/graphics/drawable/Drawable;)V
    :try_end_81
    .catch Ljava/lang/Exception; {:try_start_78 .. :try_end_81} :catch_82

    .line 86
    :cond_81
    goto :goto_83

    .line 85
    :catch_82
    move-exception v3

    .line 87
    :goto_83
    nop

    .line 89
    :try_start_84
    invoke-virtual {v0, v4}, Landroid/content/pm/PackageManager;->getApplicationEnabledSetting(Ljava/lang/String;)I

    move-result v3
    :try_end_88
    .catch Ljava/lang/Exception; {:try_start_84 .. :try_end_88} :catch_8f

    .line 90
    const/4 v7, 0x1

    if-eqz v3, :cond_8d

    if-ne v3, v7, :cond_8e

    :cond_8d
    move v6, v7

    .line 93
    :cond_8e
    goto :goto_90

    .line 92
    :catch_8f
    move-exception v3

    .line 94
    :goto_90
    invoke-virtual {v5, v6}, Landroidx/preference/SecSwitchPreference;->setChecked(Z)V

    .line 95
    new-instance v3, Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment$2;

    invoke-direct {v3, p0, v0, v4, p2}, Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment$2;-><init>(Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment;Landroid/content/pm/PackageManager;Ljava/lang/String;Landroid/content/Context;)V

    invoke-virtual {v5, v3}, Landroidx/preference/SecSwitchPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 127
    invoke-virtual {p1, v5}, Landroidx/preference/PreferenceScreen;->addPreference(Landroidx/preference/Preference;)Z

    .line 128
    goto :goto_2b

    .line 129
    :cond_9f
    return-void

    .line 55
    :cond_a0
    :goto_a0
    return-void
.end method
