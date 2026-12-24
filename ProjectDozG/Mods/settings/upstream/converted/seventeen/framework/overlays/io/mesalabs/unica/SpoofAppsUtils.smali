.class public final Lio/mesalabs/unica/SpoofAppsUtils;
.super Ljava/lang/Object;
.source "SpoofAppsUtils.java"


# static fields
.field private static final DEFAULT_APPS:Ljava/lang/String; = "com.samsung.android.goodlock"

.field private static final DEFAULT_CODENAME:Ljava/lang/String; = "pa3q"

.field private static final DEFAULT_MODEL:Ljava/lang/String; = "SM-S938B"

.field private static final KEY_APPS:Ljava/lang/String; = "unica_spoof_apps"

.field private static final KEY_CODENAME:Ljava/lang/String; = "unica_spoof_codename"

.field private static final KEY_MODEL:Ljava/lang/String; = "unica_spoof_model"

.field private static volatile sCodename:Ljava/lang/String;

.field private static volatile sLoaded:Z

.field private static volatile sModel:Ljava/lang/String;

.field private static volatile sPackageName:Ljava/lang/String;

.field private static volatile sSelected:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "SM-S938B"

    sput-object v0, Lio/mesalabs/unica/SpoofAppsUtils;->sModel:Ljava/lang/String;

    const-string v0, "pa3q"

    sput-object v0, Lio/mesalabs/unica/SpoofAppsUtils;->sCodename:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static applyBuildSpoof()V
    .locals 2

    const-string v0, "MODEL"

    sget-object v1, Lio/mesalabs/unica/SpoofAppsUtils;->sModel:Ljava/lang/String;

    invoke-static {v0, v1}, Lio/mesalabs/unica/SpoofAppsUtils;->setBuildField(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "DEVICE"

    sget-object v1, Lio/mesalabs/unica/SpoofAppsUtils;->sCodename:Ljava/lang/String;

    invoke-static {v0, v1}, Lio/mesalabs/unica/SpoofAppsUtils;->setBuildField(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "PRODUCT"

    sget-object v1, Lio/mesalabs/unica/SpoofAppsUtils;->sCodename:Ljava/lang/String;

    invoke-static {v0, v1}, Lio/mesalabs/unica/SpoofAppsUtils;->setBuildField(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static ensureLoaded(Landroid/content/Context;)V
    .locals 8

    sget-boolean v0, Lio/mesalabs/unica/SpoofAppsUtils;->sLoaded:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    sget-object v0, Lio/mesalabs/unica/SpoofAppsUtils;->sPackageName:Ljava/lang/String;

    nop

    nop

    nop

    nop

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "SM-S938B"

    const-string v4, "pa3q"

    if-eqz p0, :cond_1e

    if-nez v0, :cond_19

    :try_start_15
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    :cond_19
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0
    :try_end_1d
    .catchall {:try_start_15 .. :try_end_1d} :catchall_8d

    goto :goto_38

    :cond_1e
    if-nez v0, :cond_26

    :try_start_20
    invoke-static {}, Landroid/app/ActivityThread;->currentPackageName()Ljava/lang/String;

    move-result-object v0
    :try_end_24
    .catchall {:try_start_20 .. :try_end_24} :catchall_25

    goto :goto_26

    :catchall_25
    move-exception p0

    :cond_26
    :goto_26
    :try_start_26
    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    move-result-object p0

    if-eqz p0, :cond_37

    if-nez v0, :cond_32

    invoke-virtual {p0}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v0

    :cond_32
    invoke-virtual {p0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    goto :goto_38

    :cond_37
    const/4 p0, 0x0

    :goto_38
    if-eqz v0, :cond_3c

    sput-object v0, Lio/mesalabs/unica/SpoofAppsUtils;->sPackageName:Ljava/lang/String;

    :cond_3c
    if-nez p0, :cond_3f

    return-void

    :cond_3f
    const-string v5, "unica_spoof_apps"

    invoke-static {p0, v5}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_49

    const-string v5, "com.samsung.android.goodlock"

    :cond_49
    const-string v6, "unica_spoof_model"

    invoke-static {p0, v6}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_56

    move-object v3, v6

    :cond_56
    const-string v6, "unica_spoof_codename"

    invoke-static {p0, v6}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_63

    move-object v4, p0

    :cond_63
    if-eqz v0, :cond_83

    const-string p0, ","

    invoke-virtual {v5, p0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v5, p0

    move v6, v1

    :goto_6d
    if-ge v6, v5, :cond_83

    aget-object v7, p0, v6

    if-eqz v7, :cond_80

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_80

    nop

    move p0, v2

    goto :goto_84

    :cond_80
    add-int/lit8 v6, v6, 0x1

    goto :goto_6d

    :cond_83
    move p0, v1

    :goto_84
    sput-object v3, Lio/mesalabs/unica/SpoofAppsUtils;->sModel:Ljava/lang/String;

    sput-object v4, Lio/mesalabs/unica/SpoofAppsUtils;->sCodename:Ljava/lang/String;

    sput-boolean p0, Lio/mesalabs/unica/SpoofAppsUtils;->sSelected:Z

    sput-boolean v2, Lio/mesalabs/unica/SpoofAppsUtils;->sLoaded:Z
    :try_end_8c
    .catchall {:try_start_26 .. :try_end_8c} :catchall_8d

    goto :goto_96

    :catchall_8d
    move-exception p0

    sput-object v3, Lio/mesalabs/unica/SpoofAppsUtils;->sModel:Ljava/lang/String;

    sput-object v4, Lio/mesalabs/unica/SpoofAppsUtils;->sCodename:Ljava/lang/String;

    sput-boolean v1, Lio/mesalabs/unica/SpoofAppsUtils;->sSelected:Z

    sput-boolean v2, Lio/mesalabs/unica/SpoofAppsUtils;->sLoaded:Z

    :goto_96
    return-void
.end method

.method public static init(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lio/mesalabs/unica/SpoofAppsUtils;->ensureLoaded(Landroid/content/Context;)V

    sget-boolean p0, Lio/mesalabs/unica/SpoofAppsUtils;->sSelected:Z

    if-nez p0, :cond_8

    return-void

    :cond_8
    invoke-static {}, Lio/mesalabs/unica/SpoofAppsUtils;->applyBuildSpoof()V

    return-void
.end method

.method public static onSystemPropertiesGet(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    :try_start_4
    invoke-static {v0}, Lio/mesalabs/unica/SpoofAppsUtils;->ensureLoaded(Landroid/content/Context;)V

    sget-boolean v1, Lio/mesalabs/unica/SpoofAppsUtils;->sSelected:Z

    if-nez v1, :cond_c

    return-object v0

    :cond_c
    sget-object v1, Lio/mesalabs/unica/SpoofAppsUtils;->sModel:Ljava/lang/String;

    sget-object v2, Lio/mesalabs/unica/SpoofAppsUtils;->sCodename:Ljava/lang/String;

    const-string v3, "ro.product.model"

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6d

    const-string v3, "ro.boot.em.model"

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6d

    const-string v3, "ro.product.system.model"

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6d

    const-string v3, "ro.product.vendor.model"

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6d

    const-string v3, "ro.product.odm.model"

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6d

    const-string v3, "ro.product.product.model"

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_41

    goto :goto_6d

    :cond_41
    const-string v3, "ro.product."

    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_63

    const-string v3, ".model"

    invoke-virtual {p0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_52

    return-object v1

    :cond_52
    const-string v1, ".device"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_62

    const-string v1, ".name"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_63

    :cond_62
    return-object v2

    :cond_63
    const-string v1, "ro.build.product"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_69
    .catchall {:try_start_4 .. :try_end_69} :catchall_6e

    if-eqz p0, :cond_6c

    return-object v2

    :cond_6c
    goto :goto_6f

    :cond_6d
    :goto_6d
    return-object v1

    :catchall_6e
    move-exception p0

    :goto_6f
    return-object v0
.end method

.method private static setBuildField(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    :try_start_7
    const-class v0, Landroid/os/Build;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_19
    .catchall {:try_start_7 .. :try_end_19} :catchall_1a

    goto :goto_1b

    :catchall_1a
    move-exception p0

    :goto_1b
    return-void
.end method
