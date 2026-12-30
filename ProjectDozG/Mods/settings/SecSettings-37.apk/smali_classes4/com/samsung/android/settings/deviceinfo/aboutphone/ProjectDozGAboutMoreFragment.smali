.class public Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutMoreFragment;
.super Lcom/android/settings/dashboard/DashboardFragment;
.source "ProjectDozGAboutMoreFragment.java"

# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/android/settings/dashboard/DashboardFragment;-><init>()V

    return-void
.end method

# virtual methods
.method public final getLogTag()Ljava/lang/String;
    .locals 1

    const-string p0, "ProjectDozGAboutMoreFragment"

    return-object p0
.end method

.method public final getMetricsCategory()I
    .locals 1

    const/16 p0, 0x28

    return p0
.end method

.method public final getPreferenceScreenResId()I
    .locals 1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutUtils;->resolveAboutMorePreferenceScreenResId(Landroid/content/Context;)I

    move-result v0

    return v0
.end method
