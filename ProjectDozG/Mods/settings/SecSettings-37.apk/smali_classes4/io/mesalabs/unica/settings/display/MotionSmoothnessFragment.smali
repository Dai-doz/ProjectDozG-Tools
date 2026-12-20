.class public Lio/mesalabs/unica/settings/display/MotionSmoothnessFragment;
.super Lcom/android/settings/SettingsPreferenceFragment;
.source "MotionSmoothnessFragment.java"

# interfaces
.implements Lcom/samsung/android/settings/widget/SecRadioButtonPreference$OnClickListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/android/settings/SettingsPreferenceFragment;-><init>()V

    return-void
.end method

.method private applySelection(F)V
    .locals 4

    const/4 v0, 0x0
    const/high16 v2, 0x42400000    # 48.0f
    cmpl-float v3, p1, v2
    if-nez v3, :cond_48_done
    const/4 v0, 0x1
    :cond_48_done
    const-string v1, "unica_motion_smoothness_48"
    invoke-direct {p0, v1, v0}, Lio/mesalabs/unica/settings/display/MotionSmoothnessFragment;->updatePreference(Ljava/lang/String;Z)V

    const/4 v0, 0x0
    const/high16 v2, 0x42700000    # 60.0f
    cmpl-float v3, p1, v2
    if-nez v3, :cond_60_done
    const/4 v0, 0x1
    :cond_60_done
    const-string v1, "unica_motion_smoothness_60"
    invoke-direct {p0, v1, v0}, Lio/mesalabs/unica/settings/display/MotionSmoothnessFragment;->updatePreference(Ljava/lang/String;Z)V

    const/4 v0, 0x0
    const/high16 v2, 0x42960000    # 75.0f
    cmpl-float v3, p1, v2
    if-nez v3, :cond_75_done
    const/4 v0, 0x1
    :cond_75_done
    const-string v1, "unica_motion_smoothness_75"
    invoke-direct {p0, v1, v0}, Lio/mesalabs/unica/settings/display/MotionSmoothnessFragment;->updatePreference(Ljava/lang/String;Z)V

    const/4 v0, 0x0
    const/high16 v2, 0x42b40000    # 90.0f
    cmpl-float v3, p1, v2
    if-nez v3, :cond_90_done
    const/4 v0, 0x1
    :cond_90_done
    const-string v1, "unica_motion_smoothness_90"
    invoke-direct {p0, v1, v0}, Lio/mesalabs/unica/settings/display/MotionSmoothnessFragment;->updatePreference(Ljava/lang/String;Z)V

    return-void
.end method

.method private getDefaultRefreshRate()F
    .locals 2

    :try_start_0
    invoke-static {}, Lcom/samsung/android/feature/SemFloatingFeature;->getInstance()Lcom/samsung/android/feature/SemFloatingFeature;
    move-result-object v0

    const-string v1, "SEC_FLOATING_FEATURE_LCD_CONFIG_HFR_DEFAULT_REFRESH_RATE"
    invoke-virtual {v0, v1}, Lcom/samsung/android/feature/SemFloatingFeature;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F
    move-result v0

    const/4 v1, 0x0
    cmpl-float v1, v0, v1
    if-lez v1, :cond_default
    return v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_default
    const/high16 v0, 0x42700000    # 60.0f
    return v0

    :catch_0
    move-exception v0
    const/high16 v0, 0x42700000    # 60.0f
    return v0
.end method

.method private refreshUI()V
    .locals 4

    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0

    const-string v1, "min_refresh_rate"
    const/4 v2, 0x0
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F
    move-result v0

    const/4 v1, 0x0
    cmpg-float v3, v0, v1
    if-gtz v3, :cond_peak

    goto :goto_ready

    :cond_peak
    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0

    const-string v1, "peak_refresh_rate"
    const/4 v2, 0x0
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F
    move-result v0

    const/4 v1, 0x0
    cmpg-float v3, v0, v1
    if-lez v3, :cond_default

    goto :goto_ready

    :cond_default
    invoke-direct {p0}, Lio/mesalabs/unica/settings/display/MotionSmoothnessFragment;->getDefaultRefreshRate()F
    move-result v0

    :goto_ready
    invoke-direct {p0, v0}, Lio/mesalabs/unica/settings/display/MotionSmoothnessFragment;->applySelection(F)V

    return-void
.end method

.method private setupPreference(Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getPreferenceScreen()Landroidx/preference/PreferenceScreen;
    move-result-object v0
    if-nez v0, :cond_0
    return-void
    :cond_0
    invoke-virtual {v0, p1}, Landroidx/preference/PreferenceGroup;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;
    move-result-object v0
    if-nez v0, :cond_1
    return-void
    :cond_1
    check-cast v0, Lcom/samsung/android/settings/widget/SecRadioButtonPreference;
    iput-object p0, v0, Lcom/samsung/android/settings/widget/SecRadioButtonPreference;->mListener:Lcom/samsung/android/settings/widget/SecRadioButtonPreference$OnClickListener;

    return-void
.end method

.method private updatePreference(Ljava/lang/String;Z)V
    .locals 2

    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getPreferenceScreen()Landroidx/preference/PreferenceScreen;
    move-result-object v0
    if-nez v0, :cond_0
    return-void
    :cond_0
    invoke-virtual {v0, p1}, Landroidx/preference/PreferenceGroup;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;
    move-result-object v0
    if-nez v0, :cond_1
    return-void
    :cond_1
    check-cast v0, Lcom/samsung/android/settings/widget/SecRadioButtonPreference;
    invoke-virtual {v0, p2}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    return-void
.end method


# virtual methods
.method public getMetricsCategory()I
    .locals 1

    const/16 p0, 0x2e8

    return p0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    invoke-super {p0, p1}, Lcom/android/settings/SettingsPreferenceFragment;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "xml"
    const-string v1, "unica_motion_smoothness"
    invoke-static {v0, v1}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual {p0, v1}, Lcom/android/settings/SettingsPreferenceFragment;->addPreferencesFromResource(I)V

    return-void
.end method

.method public onRadioButtonClicked(Lcom/samsung/android/settings/widget/SecRadioButtonPreference;)V
    .locals 5

    invoke-virtual {p1}, Landroidx/preference/Preference;->getKey()Ljava/lang/String;
    move-result-object p1
    if-nez p1, :cond_key
    return-void
    :cond_key

    const/high16 v0, 0x42700000    # 60.0f

    const-string v1, "unica_motion_smoothness_48"
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :cond_60
    const/high16 v0, 0x42400000    # 48.0f
    goto :goto_write

    :cond_60
    const-string v1, "unica_motion_smoothness_60"
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :goto_write

    :cond_75
    const-string v1, "unica_motion_smoothness_75"
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :cond_90
    const/high16 v0, 0x42960000    # 75.0f
    goto :goto_write

    :cond_90
    const-string v1, "unica_motion_smoothness_90"
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :goto_write
    const/high16 v0, 0x42b40000    # 90.0f

    :goto_write
    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const-string v2, "min_refresh_rate"
    invoke-static {v1, v2, v0}, Landroid/provider/Settings$System;->putFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)Z
    const-string v2, "peak_refresh_rate"
    invoke-static {v1, v2, v0}, Landroid/provider/Settings$System;->putFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)Z
    invoke-direct {p0, v0}, Lio/mesalabs/unica/settings/display/MotionSmoothnessFragment;->applySelection(F)V

    return-void
.end method

.method public onResume()V
    .locals 1

    invoke-super {p0}, Lcom/android/settings/SettingsPreferenceFragment;->onResume()V

    const-string v0, "unica_motion_smoothness_48"
    invoke-direct {p0, v0}, Lio/mesalabs/unica/settings/display/MotionSmoothnessFragment;->setupPreference(Ljava/lang/String;)V
    const-string v0, "unica_motion_smoothness_60"
    invoke-direct {p0, v0}, Lio/mesalabs/unica/settings/display/MotionSmoothnessFragment;->setupPreference(Ljava/lang/String;)V
    const-string v0, "unica_motion_smoothness_75"
    invoke-direct {p0, v0}, Lio/mesalabs/unica/settings/display/MotionSmoothnessFragment;->setupPreference(Ljava/lang/String;)V
    const-string v0, "unica_motion_smoothness_90"
    invoke-direct {p0, v0}, Lio/mesalabs/unica/settings/display/MotionSmoothnessFragment;->setupPreference(Ljava/lang/String;)V

    invoke-direct {p0}, Lio/mesalabs/unica/settings/display/MotionSmoothnessFragment;->refreshUI()V

    return-void
.end method
