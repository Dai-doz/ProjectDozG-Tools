.class Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment$2;
.super Ljava/lang/Object;
.source "EliteAppManagerFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment;->onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment;

.field final synthetic val$appContext:Landroid/content/Context;

.field final synthetic val$packageManager:Landroid/content/pm/PackageManager;

.field final synthetic val$packageName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment;Landroid/content/pm/PackageManager;Ljava/lang/String;Landroid/content/Context;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 96
    iput-object p2, p0, Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment$2;->val$packageManager:Landroid/content/pm/PackageManager;

    iput-object p3, p0, Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment$2;->val$packageName:Ljava/lang/String;

    iput-object p4, p0, Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment$2;->val$appContext:Landroid/content/Context;

    iput-object p1, p0, Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment$2;->this$0:Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .registers 6

    .line 100
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 102
    const/4 p2, 0x0

    if-eqz p1, :cond_11

    .line 103
    :try_start_9
    iget-object p1, p0, Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment$2;->val$packageManager:Landroid/content/pm/PackageManager;

    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment$2;->val$packageName:Ljava/lang/String;

    invoke-virtual {p1, v0, p2, p2}, Landroid/content/pm/PackageManager;->setApplicationEnabledSetting(Ljava/lang/String;II)V

    goto :goto_2e

    .line 106
    :cond_11
    iget-object p1, p0, Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment$2;->val$packageManager:Landroid/content/pm/PackageManager;

    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment$2;->val$packageName:Ljava/lang/String;

    const/4 v1, 0x3

    invoke-virtual {p1, v0, v1, p2}, Landroid/content/pm/PackageManager;->setApplicationEnabledSetting(Ljava/lang/String;II)V

    .line 108
    iget-object p1, p0, Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment$2;->val$appContext:Landroid/content/Context;

    const-string v0, "activity"

    .line 109
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/ActivityManager;

    .line 111
    if-eqz p1, :cond_2e

    .line 112
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment$2;->val$packageName:Ljava/lang/String;

    .line 113
    invoke-static {}, Landroid/os/UserHandle;->myUserId()I

    move-result v1

    .line 112
    invoke-virtual {p1, v0, v1}, Landroid/app/ActivityManager;->forceStopPackageAsUser(Ljava/lang/String;I)V
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_2e} :catch_30

    .line 116
    :cond_2e
    :goto_2e
    const/4 p1, 0x1

    return p1

    .line 117
    :catch_30
    move-exception p1

    .line 118
    const-string p1, "string"

    const-string v0, "unica_elite_apps_failed"

    invoke-static {p1, v0}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 120
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment$2;->val$appContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 121
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment$2;->val$appContext:Landroid/content/Context;

    iget-object v1, p0, Lio/mesalabs/unica/settings/extra/EliteAppManagerFragment$2;->val$packageName:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 122
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 123
    return p2
.end method
