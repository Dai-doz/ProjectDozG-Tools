.class public Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;
.super Lcom/android/settings/core/BasePreferenceController;
.source "ProjectDozGAboutBackgroundPreferenceController.java"


# instance fields
.field public final mContext:Landroid/content/Context;

.field public mFilePickerLauncher:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation
.end field

.field public mPreference:Landroidx/preference/SecPreference;

.field public mResetPreference:Landroidx/preference/SecPreference;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroidx/fragment/app/Fragment;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/BasePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 37
    iput-object p1, p0, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;->mContext:Landroid/content/Context;

    .line 38
    if-eqz p3, :cond_0

    .line 39
    new-instance p1, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;

    invoke-direct {p1}, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;-><init>()V

    new-instance p2, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController$1;

    invoke-direct {p2, p0}, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController$1;-><init>(Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;)V

    invoke-virtual {p3, p1, p2}, Landroidx/fragment/app/Fragment;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object p1

    iput-object p1, p0, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;->mFilePickerLauncher:Landroidx/activity/result/ActivityResultLauncher;

    .line 48
    :cond_0
    return-void
.end method

.method static synthetic access$000(Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;Landroidx/activity/result/ActivityResult;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;->handleResult(Landroidx/activity/result/ActivityResult;)V

    return-void
.end method

.method private handleResult(Landroidx/activity/result/ActivityResult;)V
    .locals 3

    .line 51
    if-eqz p1, :cond_6

    iget v0, p1, Landroidx/activity/result/ActivityResult;->mResultCode:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 54
    :cond_0
    iget-object p1, p1, Landroidx/activity/result/ActivityResult;->mData:Landroid/content/Intent;

    .line 55
    if-nez p1, :cond_1

    .line 56
    return-void

    .line 58
    :cond_1
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 59
    if-nez p1, :cond_2

    .line 60
    return-void

    .line 62
    :cond_2
    iget-object v0, p0, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBackgroundUtils;->importCustomBackground(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result p1

    const/4 v0, 0x0

    const-string v1, "string"

    if-nez p1, :cond_3

    .line 63
    iget-object p1, p0, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;->mContext:Landroid/content/Context;

    const-string v2, "unica_about_background_toast_error"

    invoke-static {v1, v2}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 64
    return-void

    .line 66
    :cond_3
    iget-object p1, p0, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;->mContext:Landroid/content/Context;

    const-string v2, "unica_about_background_toast_loaded"

    invoke-static {v1, v2}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 67
    iget-object p1, p0, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;->mResetPreference:Landroidx/preference/SecPreference;

    if-eqz p1, :cond_4

    .line 68
    iget-object p1, p0, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;->mResetPreference:Landroidx/preference/SecPreference;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/preference/SecPreference;->setVisible(Z)V

    .line 70
    :cond_4
    iget-object p1, p0, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;->mPreference:Landroidx/preference/SecPreference;

    if-eqz p1, :cond_5

    .line 71
    iget-object p1, p0, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;->mPreference:Landroidx/preference/SecPreference;

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;->getSummary()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/preference/SecPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 73
    :cond_5
    return-void

    .line 52
    :cond_6
    :goto_0
    return-void
.end method


# virtual methods
.method public displayPreference(Landroidx/preference/PreferenceScreen;)V
    .locals 1

    .line 77
    invoke-super {p0, p1}, Lcom/android/settings/core/BasePreferenceController;->displayPreference(Landroidx/preference/PreferenceScreen;)V

    .line 78
    if-eqz p1, :cond_0

    .line 79
    const-string v0, "unica_about_background"

    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/SecPreference;

    iput-object v0, p0, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;->mPreference:Landroidx/preference/SecPreference;

    .line 80
    const-string v0, "unica_about_background_reset"

    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/SecPreference;

    iput-object p1, p0, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;->mResetPreference:Landroidx/preference/SecPreference;

    .line 82
    :cond_0
    return-void
.end method

.method public getAvailabilityStatus()I
    .locals 1

    .line 86
    const/4 v0, 0x0

    return v0
.end method

.method public getBackgroundWorkerClass()Ljava/lang/Class;
    .locals 1

    .line 112
    const/4 v0, 0x0

    return-object v0
.end method

.method public getBackupKeys()Ljava/util/List;
    .locals 1

    .line 117
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method public getIntentFilter()Landroid/content/IntentFilter;
    .locals 1

    .line 122
    const/4 v0, 0x0

    return-object v0
.end method

.method public getLaunchIntent()Landroid/content/Intent;
    .locals 1

    .line 127
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSliceHighlightMenuRes()I
    .locals 1

    .line 132
    const/4 v0, 0x0

    return v0
.end method

.method public getStatusText()Ljava/lang/String;
    .locals 1

    .line 137
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSummary()Ljava/lang/CharSequence;
    .locals 3

    .line 91
    iget-object v0, p0, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBackgroundUtils;->hasCustomBackground(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 92
    const-string v0, "unica_about_background_summary_custom"

    goto :goto_0

    .line 93
    :cond_0
    const-string v0, "unica_about_background_summary"

    .line 94
    :goto_0
    iget-object v1, p0, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;->mContext:Landroid/content/Context;

    const-string v2, "string"

    invoke-static {v2, v0}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method public getValue()Lcom/samsung/android/settings/cube/ControlValue;
    .locals 1

    .line 142
    const/4 v0, 0x0

    return-object v0
.end method

.method public handlePreferenceTreeClick(Landroidx/preference/Preference;)Z
    .locals 2

    .line 99
    invoke-virtual {p1}, Landroidx/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;->getPreferenceKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 100
    return v0

    .line 102
    :cond_0
    iget-object p1, p0, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;->mFilePickerLauncher:Landroidx/activity/result/ActivityResultLauncher;

    if-nez p1, :cond_1

    .line 103
    return v0

    .line 105
    :cond_1
    iget-object p1, p0, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;->mContext:Landroid/content/Context;

    const-string v0, "image/*"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lio/mesalabs/unica/utils/Utils;->getFilePickerOpenIntent(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 106
    iget-object v0, p0, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;->mFilePickerLauncher:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {v0, p1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    .line 107
    const/4 p1, 0x1

    return p1
.end method

.method public hasAsyncUpdate()Z
    .locals 1

    .line 147
    const/4 v0, 0x0

    return v0
.end method

.method public ignoreUserInteraction()V
    .locals 0

    .line 152
    return-void
.end method

.method public isControllable()Z
    .locals 1

    .line 156
    const/4 v0, 0x0

    return v0
.end method

.method public isPublicSlice()Z
    .locals 1

    .line 161
    const/4 v0, 0x0

    return v0
.end method

.method public isSliceable()Z
    .locals 1

    .line 166
    const/4 v0, 0x0

    return v0
.end method

.method public needUserInteraction(Ljava/lang/Object;)Lcom/samsung/android/settings/cube/Controllable$ControllableType;
    .locals 0

    .line 171
    sget-object p1, Lcom/samsung/android/settings/cube/Controllable$ControllableType;->NO_INTERACTION:Lcom/samsung/android/settings/cube/Controllable$ControllableType;

    return-object p1
.end method

.method public runDefaultAction()Z
    .locals 1

    .line 176
    const/4 v0, 0x0

    return v0
.end method

.method public setValue(Lcom/samsung/android/settings/cube/ControlValue;)Lcom/samsung/android/settings/cube/ControlResult;
    .locals 0

    .line 181
    const/4 p1, 0x0

    return-object p1
.end method

.method public useDynamicSliceSummary()Z
    .locals 1

    .line 186
    const/4 v0, 0x0

    return v0
.end method
