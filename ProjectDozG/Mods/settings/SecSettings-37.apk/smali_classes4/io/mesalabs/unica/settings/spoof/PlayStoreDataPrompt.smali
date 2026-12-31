.class public final Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt;
.super Ljava/lang/Object;
.source "PlayStoreDataPrompt.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt$Clear;,
        Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt$Options;,
        Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt$Result;
    }
.end annotation


# direct methods
.method public static keyboxSnapshot(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "unica_keybox_data"

    invoke-static {p0, v0}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static onKeyboxChanged(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    invoke-static {p0}, Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt;->keyboxSnapshot(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-static {}, Lio/mesalabs/unica/settings/keybox/KeyboxUtils;->isKeyboxSpoofEnabled()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {p0}, Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt;->show(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public static onKeyboxToggled(Landroid/content/Context;Z)V
    .locals 1

    invoke-static {}, Lio/mesalabs/unica/settings/keybox/KeyboxUtils;->isKeyboxSpoofEnabled()Z

    move-result v0

    if-eq v0, p1, :cond_0

    invoke-static {p0}, Lio/mesalabs/unica/settings/keybox/KeyboxUtils;->hasKeyboxData(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {p0}, Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt;->show(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public static onPifChanged(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt;->pifSnapshot()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-static {p0}, Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt;->onPifUpdated(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public static onPifToggled(Landroid/content/Context;Z)V
    .locals 1

    invoke-static {}, Lio/mesalabs/unica/settings/pif/PIFUtils;->isPIFEnabled()Z

    move-result v0

    if-eq v0, p1, :cond_0

    invoke-static {p0}, Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt;->show(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public static onPifUpdated(Landroid/content/Context;)V
    .locals 1

    invoke-static {}, Lio/mesalabs/unica/settings/pif/PIFUtils;->isPIFEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt;->show(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public static pifSnapshot()Ljava/lang/String;
    .locals 7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v1, 0xf

    new-array v1, v1, [Ljava/lang/String;

    const/16 v2, 0x0

    const-string v3, "persist.sys.pif.fingerprint"

    aput-object v3, v1, v2

    const/16 v2, 0x1

    const-string v3, "persist.sys.pif.security_patch"

    aput-object v3, v1, v2

    const/16 v2, 0x2

    const-string v3, "persist.sys.pif.version"

    aput-object v3, v1, v2

    const/16 v2, 0x3

    const-string v3, "persist.sys.pif.product"

    aput-object v3, v1, v2

    const/16 v2, 0x4

    const-string v3, "persist.sys.pif.device"

    aput-object v3, v1, v2

    const/16 v2, 0x5

    const-string v3, "persist.sys.pif.manufacturer"

    aput-object v3, v1, v2

    const/16 v2, 0x6

    const-string v3, "persist.sys.pif.brand"

    aput-object v3, v1, v2

    const/16 v2, 0x7

    const-string v3, "persist.sys.pif.model"

    aput-object v3, v1, v2

    const/16 v2, 0x8

    const-string v3, "persist.sys.pif.release"

    aput-object v3, v1, v2

    const/16 v2, 0x9

    const-string v3, "persist.sys.pif.incremental"

    aput-object v3, v1, v2

    const/16 v2, 0xa

    const-string v3, "persist.sys.pif.id"

    aput-object v3, v1, v2

    const/16 v2, 0xb

    const-string v3, "persist.sys.pif.first_api_level"

    aput-object v3, v1, v2

    const/16 v2, 0xc

    const-string v3, "persist.sys.pif.spoof_gms"

    aput-object v3, v1, v2

    const/16 v2, 0xd

    const-string v3, "persist.sys.pif.spoof_vending"

    aput-object v3, v1, v2

    const/16 v2, 0xe

    const-string v3, "persist.sys.pif.spoof_patch"

    aput-object v3, v1, v2

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    const-string v5, ""

    invoke-static {v4, v5}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "persist.sys.pif.spoof_"

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v4, "false"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string v5, "true"

    goto :goto_1

    :cond_0
    const-string v5, "false"

    :cond_1
    :goto_1
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static show(Landroid/content/Context;)V
    .locals 4

    :goto_0
    instance-of v0, p0, Landroid/app/Activity;

    if-nez v0, :cond_1

    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-nez v0, :cond_0

    return-void

    :cond_0
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    :cond_1
    check-cast p0, Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_2

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "com.android.vending"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    iget-boolean v0, v0, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-eqz v0, :cond_2

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "string"

    const-string v1, "unica_play_clear_title"

    invoke-static {v2, v1}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    const-string v2, "string"

    const-string v1, "unica_play_clear_message"

    invoke-static {v2, v1}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    new-instance v2, Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt$Clear;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt$Clear;-><init>(Landroid/content/Context;)V

    const v1, 0x104000a

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_2
    :catch_0
    return-void
.end method

.method public static showOptions(Landroid/app/AlertDialog$Builder;)V
    .locals 3

    new-instance v0, Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt$Options;

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {}, Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt;->pifSnapshot()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt$Options;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
