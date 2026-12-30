.class public Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundResetPreferenceController;
.super Lcom/android/settings/core/BasePreferenceController;
.source "ProjectDozGAboutBackgroundResetPreferenceController.java"


# instance fields
.field public mPickerPreference:Landroidx/preference/SecPreference;

.field public mResetPreference:Landroidx/preference/SecPreference;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/BasePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 29
    return-void
.end method


# virtual methods
.method public displayPreference(Landroidx/preference/PreferenceScreen;)V
    .locals 1

    .line 33
    invoke-super {p0, p1}, Lcom/android/settings/core/BasePreferenceController;->displayPreference(Landroidx/preference/PreferenceScreen;)V

    .line 34
    if-eqz p1, :cond_0

    .line 35
    const-string v0, "unica_about_background"

    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/SecPreference;

    iput-object v0, p0, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundResetPreferenceController;->mPickerPreference:Landroidx/preference/SecPreference;

    .line 36
    const-string v0, "unica_about_background_reset"

    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/SecPreference;

    iput-object p1, p0, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundResetPreferenceController;->mResetPreference:Landroidx/preference/SecPreference;

    .line 38
    :cond_0
    return-void
.end method

.method public getAvailabilityStatus()I
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/android/settingslib/core/AbstractPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBackgroundUtils;->hasCustomBackground(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    return v0
.end method

.method public getBackgroundWorkerClass()Ljava/lang/Class;
    .locals 1

    .line 63
    const/4 v0, 0x0

    return-object v0
.end method

.method public getBackupKeys()Ljava/util/List;
    .locals 1

    .line 68
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method public getIntentFilter()Landroid/content/IntentFilter;
    .locals 1

    .line 73
    const/4 v0, 0x0

    return-object v0
.end method

.method public getLaunchIntent()Landroid/content/Intent;
    .locals 1

    .line 78
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSliceHighlightMenuRes()I
    .locals 1

    .line 83
    const/4 v0, 0x0

    return v0
.end method

.method public getStatusText()Ljava/lang/String;
    .locals 1

    .line 88
    const/4 v0, 0x0

    return-object v0
.end method

.method public getValue()Lcom/samsung/android/settings/cube/ControlValue;
    .locals 1

    .line 93
    const/4 v0, 0x0

    return-object v0
.end method

.method public handlePreferenceTreeClick(Landroidx/preference/Preference;)Z
    .locals 3

    .line 47
    invoke-virtual {p1}, Landroidx/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundResetPreferenceController;->getPreferenceKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 48
    return v0

    .line 50
    :cond_0
    iget-object p1, p0, Lcom/android/settingslib/core/AbstractPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBackgroundUtils;->clearCustomBackground(Landroid/content/Context;)Z

    .line 51
    iget-object p1, p0, Lcom/android/settingslib/core/AbstractPreferenceController;->mContext:Landroid/content/Context;

    const-string v1, "unica_about_background_toast_cleared"

    const-string v2, "string"

    invoke-static {v2, v1}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 52
    iget-object p1, p0, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundResetPreferenceController;->mResetPreference:Landroidx/preference/SecPreference;

    if-eqz p1, :cond_1

    .line 53
    iget-object p1, p0, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundResetPreferenceController;->mResetPreference:Landroidx/preference/SecPreference;

    invoke-virtual {p1, v0}, Landroidx/preference/SecPreference;->setVisible(Z)V

    .line 55
    :cond_1
    iget-object p1, p0, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundResetPreferenceController;->mPickerPreference:Landroidx/preference/SecPreference;

    if-eqz p1, :cond_2

    .line 56
    iget-object p1, p0, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundResetPreferenceController;->mPickerPreference:Landroidx/preference/SecPreference;

    iget-object v0, p0, Lcom/android/settingslib/core/AbstractPreferenceController;->mContext:Landroid/content/Context;

    const-string v1, "unica_about_background_summary"

    invoke-static {v2, v1}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/preference/SecPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 58
    :cond_2
    const/4 p1, 0x1

    return p1
.end method

.method public hasAsyncUpdate()Z
    .locals 1

    .line 98
    const/4 v0, 0x0

    return v0
.end method

.method public ignoreUserInteraction()V
    .locals 0

    .line 103
    return-void
.end method

.method public isControllable()Z
    .locals 1

    .line 107
    const/4 v0, 0x0

    return v0
.end method

.method public isPublicSlice()Z
    .locals 1

    .line 112
    const/4 v0, 0x0

    return v0
.end method

.method public isSliceable()Z
    .locals 1

    .line 117
    const/4 v0, 0x0

    return v0
.end method

.method public needUserInteraction(Ljava/lang/Object;)Lcom/samsung/android/settings/cube/Controllable$ControllableType;
    .locals 0

    .line 122
    sget-object p1, Lcom/samsung/android/settings/cube/Controllable$ControllableType;->NO_INTERACTION:Lcom/samsung/android/settings/cube/Controllable$ControllableType;

    return-object p1
.end method

.method public runDefaultAction()Z
    .locals 1

    .line 127
    const/4 v0, 0x0

    return v0
.end method

.method public setValue(Lcom/samsung/android/settings/cube/ControlValue;)Lcom/samsung/android/settings/cube/ControlResult;
    .locals 0

    .line 132
    const/4 p1, 0x0

    return-object p1
.end method

.method public useDynamicSliceSummary()Z
    .locals 1

    .line 137
    const/4 v0, 0x0

    return v0
.end method
