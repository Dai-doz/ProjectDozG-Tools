.class public final Ldev/android/dynamicisland/island/source/PrivacySource;
.super Ljava/lang/Object;
.source "PrivacySource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/island/source/PrivacySource$Use;
    }
.end annotation


# static fields
.field private static final BLUE:I = -0xf57b01

.field private static final FIRST_APP_UID:I = 0x2710

.field private static final GRACE_MS:J = 0x5dcL

.field private static final GREEN:I = -0xcf2ea8

.field private static final IGNORED:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final NOTED_HOLD_MS:J = 0x1388L

.field private static final ORANGE:I = -0x60f6


# instance fields
.field private cached:Ldev/android/dynamicisland/island/model/IslandItem;

.field private cachedSignature:Ljava/lang/String;

.field private final ctx:Landroid/content/Context;

.field private final labels:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final main:Landroid/os/Handler;

.field private final onChange:Ljava/lang/Runnable;

.field private final tick:Ljava/lang/Runnable;

.field private final uses:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldev/android/dynamicisland/island/source/PrivacySource$Use;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$NpNbZZ7zZTomNbDO46t58CPshXY(Ldev/android/dynamicisland/island/source/PrivacySource;Ljava/lang/String;ILjava/lang/String;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/android/dynamicisland/island/source/PrivacySource;->lambda$start$0(Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$SDc96BwH61a4u2wmXc8oeRloC4E(Ldev/android/dynamicisland/island/source/PrivacySource;Ljava/lang/String;ILjava/lang/String;Z)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Ldev/android/dynamicisland/island/source/PrivacySource;->onOp(Ljava/lang/String;ILjava/lang/String;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$dTgyflTE8OXBwOzuyAJJGDhu9Ls(Ldev/android/dynamicisland/island/source/PrivacySource;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/android/dynamicisland/island/source/PrivacySource;->lambda$start$1(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetonChange(Ldev/android/dynamicisland/island/source/PrivacySource;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->onChange:Ljava/lang/Runnable;

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 13

    .line 41
    new-instance v0, Ljava/util/HashSet;

    const-string v11, "com.samsung.android.app.telephonyui"

    const-string v12, "dev.android.dynamicisland"

    const-string v1, "android"

    const-string v2, "com.android.systemui"

    const-string v3, "com.android.phone"

    const-string v4, "com.android.server.telecom"

    const-string v5, "com.samsung.android.incallui"

    const-string v6, "com.samsung.android.dialer"

    const-string v7, "com.google.android.dialer"

    const-string v8, "com.android.dialer"

    const-string v9, "com.android.incallui"

    const-string v10, "com.samsung.android.bixby.service"

    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Ldev/android/dynamicisland/island/source/PrivacySource;->IGNORED:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .registers 5

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    new-instance v0, Ldev/android/dynamicisland/island/source/PrivacySource$1;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/island/source/PrivacySource$1;-><init>(Ldev/android/dynamicisland/island/source/PrivacySource;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->tick:Ljava/lang/Runnable;

    .line 72
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->uses:Ljava/util/Map;

    .line 73
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->labels:Ljava/util/Map;

    .line 75
    const-string v0, ""

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->cachedSignature:Ljava/lang/String;

    .line 78
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->ctx:Landroid/content/Context;

    .line 79
    iput-object p2, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->main:Landroid/os/Handler;

    .line 80
    iput-object p3, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->onChange:Ljava/lang/Runnable;

    .line 81
    return-void
.end method

.method private item(ZZZLjava/util/List;)Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZZ",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ldev/android/dynamicisland/island/model/IslandItem;"
        }
    .end annotation

    .line 221
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 222
    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 223
    const/16 v2, 0x7c

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 224
    goto :goto_15

    .line 225
    :cond_2b
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 226
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->cached:Ldev/android/dynamicisland/island/model/IslandItem;

    if-eqz v0, :cond_3e

    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->cachedSignature:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 227
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->cached:Ldev/android/dynamicisland/island/model/IslandItem;

    return-object p1

    .line 229
    :cond_3e
    new-instance v0, Ldev/android/dynamicisland/island/model/IslandItem;

    const-string v1, "event:privacy"

    invoke-direct {v0, v1}, Ldev/android/dynamicisland/island/model/IslandItem;-><init>(Ljava/lang/String;)V

    .line 230
    sget-object v1, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->EVENT:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    iput-object v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    .line 231
    const/4 v1, 0x0

    iput-boolean v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->iconIsImage:Z

    .line 232
    const/4 v2, 0x0

    iput-object v2, v0, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    .line 233
    if-eqz p1, :cond_5e

    if-eqz p2, :cond_5e

    .line 234
    const-string v2, "\uce74\uba54\ub77c\u00b7\ub9c8\uc774\ud06c \uc0ac\uc6a9 \uc911"

    const-string v3, "Camera & microphone in use"

    invoke-direct {p0, v2, v3}, Ldev/android/dynamicisland/island/source/PrivacySource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    goto :goto_82

    .line 235
    :cond_5e
    if-eqz p1, :cond_6b

    .line 236
    const-string v2, "\uce74\uba54\ub77c \uc0ac\uc6a9 \uc911"

    const-string v3, "Camera in use"

    invoke-direct {p0, v2, v3}, Ldev/android/dynamicisland/island/source/PrivacySource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    goto :goto_82

    .line 237
    :cond_6b
    if-eqz p2, :cond_78

    .line 238
    const-string v2, "\ub9c8\uc774\ud06c \uc0ac\uc6a9 \uc911"

    const-string v3, "Microphone in use"

    invoke-direct {p0, v2, v3}, Ldev/android/dynamicisland/island/source/PrivacySource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    goto :goto_82

    .line 240
    :cond_78
    const-string v2, "\uc704\uce58 \uc0ac\uc6a9 \uc911"

    const-string v3, "Location in use"

    invoke-direct {p0, v2, v3}, Ldev/android/dynamicisland/island/source/PrivacySource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    .line 242
    :goto_82
    if-eqz p1, :cond_87

    sget-object v2, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->CAMERA:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    goto :goto_8e

    :cond_87
    if-eqz p2, :cond_8c

    sget-object v2, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->MIC:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    goto :goto_8e

    :cond_8c
    sget-object v2, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->LOCATION:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    :goto_8e
    invoke-static {v2}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->of(Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;)Ldev/android/dynamicisland/island/graphics/GlyphIcon;

    move-result-object v2

    iput-object v2, v0, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    .line 243
    if-eqz p1, :cond_9a

    const p1, -0xcf2ea8

    goto :goto_a2

    :cond_9a
    if-eqz p2, :cond_9f

    const/16 p1, -0x60f6

    goto :goto_a2

    :cond_9f
    const p1, -0xf57b01

    :goto_a2
    iput p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    .line 245
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 246
    move p2, v1

    :goto_aa
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x2

    if-ge p2, v2, :cond_ca

    if-ge p2, v3, :cond_ca

    .line 247
    if-lez p2, :cond_ba

    .line 248
    const-string v2, ", "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 250
    :cond_ba
    invoke-interface {p4, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-direct {p0, v2}, Ldev/android/dynamicisland/island/source/PrivacySource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 246
    add-int/lit8 p2, p2, 0x1

    goto :goto_aa

    .line 252
    :cond_ca
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p2

    if-le p2, v3, :cond_10d

    .line 253
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p2

    sub-int/2addr p2, v3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " \uc678 "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, "\uac1c"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " +"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, p2, v2}, Ldev/android/dynamicisland/island/source/PrivacySource;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 255
    :cond_10d
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    .line 256
    sget-object p1, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->TEXT:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 257
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_129

    invoke-interface {p4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/source/PrivacySource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_131

    :cond_129
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    :goto_131
    iput-object p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    .line 258
    invoke-interface {p4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/source/PrivacySource;->settingsIntent(Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object p1

    iput-object p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->contentIntent:Landroid/app/PendingIntent;

    .line 259
    iput-object v0, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->cached:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 260
    iput-object p3, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->cachedSignature:Ljava/lang/String;

    .line 261
    return-object v0
.end method

.method private label(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 275
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->labels:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 276
    if-eqz v0, :cond_b

    .line 277
    return-object v0

    .line 279
    :cond_b
    nop

    .line 281
    :try_start_c
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 282
    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_20

    .line 285
    goto :goto_22

    .line 283
    :catchall_20
    move-exception v0

    move-object v0, p1

    .line 286
    :goto_22
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->labels:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 287
    return-object v0
.end method

.method private synthetic lambda$start$0(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4

    .line 106
    :try_start_0
    invoke-virtual {p0, p1, p2, p3}, Ldev/android/dynamicisland/island/source/PrivacySource;->noted(Ljava/lang/String;ILjava/lang/String;)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 109
    goto :goto_a

    .line 107
    :catchall_4
    move-exception p1

    .line 108
    const-string p2, "PrivacySource.noted"

    invoke-static {p2, p1}, Ldev/android/dynamicisland/xposed/XLog;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 110
    :goto_a
    return-void
.end method

.method private synthetic lambda$start$1(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 99
    const-string p1, "onOpNoted"

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_40

    if-eqz p3, :cond_40

    array-length p1, p3

    const/4 p2, 0x6

    if-lt p1, p2, :cond_40

    const/4 p1, 0x5

    aget-object p2, p3, p1

    instance-of p2, p2, Ljava/lang/Integer;

    if-eqz p2, :cond_40

    aget-object p1, p3, p1

    check-cast p1, Ljava/lang/Integer;

    .line 100
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-nez p1, :cond_40

    .line 101
    const/4 p1, 0x0

    aget-object p1, p3, p1

    check-cast p1, Ljava/lang/String;

    .line 102
    const/4 p2, 0x1

    aget-object p2, p3, p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 103
    const/4 v0, 0x2

    aget-object p3, p3, v0

    check-cast p3, Ljava/lang/String;

    .line 104
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->main:Landroid/os/Handler;

    new-instance v1, Ldev/android/dynamicisland/island/source/PrivacySource$3;

    invoke-direct {v1, p0, p1, p2, p3}, Ldev/android/dynamicisland/island/source/PrivacySource$3;-><init>(Ldev/android/dynamicisland/island/source/PrivacySource;Ljava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 112
    :cond_40
    const/4 p1, 0x0

    return-object p1
.end method

.method private onOp(Ljava/lang/String;ILjava/lang/String;Z)V
    .registers 5

    .line 124
    :try_start_0
    invoke-virtual {p0, p1, p2, p3, p4}, Ldev/android/dynamicisland/island/source/PrivacySource;->record(Ljava/lang/String;ILjava/lang/String;Z)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 127
    goto :goto_a

    .line 125
    :catchall_4
    move-exception p1

    .line 126
    const-string p2, "PrivacySource.onOp"

    invoke-static {p2, p1}, Ldev/android/dynamicisland/xposed/XLog;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 128
    :goto_a
    return-void
.end method

.method private settingsIntent(Ljava/lang/String;)Landroid/app/PendingIntent;
    .registers 6

    .line 266
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 267
    const/high16 p1, 0x10000000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    .line 268
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->ctx:Landroid/content/Context;

    const/4 v1, 0x0

    const/high16 v2, 0xc000000

    invoke-static {v0, v1, p1, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1
    :try_end_2d
    .catchall {:try_start_0 .. :try_end_2d} :catchall_2e

    return-object p1

    .line 269
    :catchall_2e
    move-exception p1

    .line 270
    const/4 p1, 0x0

    return-object p1
.end method

.method private t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 292
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v0

    .line 293
    const-string v1, "ko"

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    goto :goto_21

    :cond_20
    move-object p1, p2

    :goto_21
    return-object p1
.end method


# virtual methods
.method public collect(Ljava/util/List;Ljava/lang/String;)V
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 172
    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/android/dynamicisland/island/source/PrivacySource;->uses:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_f5

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->privacyIndicator()Z

    move-result v1

    if-nez v1, :cond_12

    goto/16 :goto_f5

    .line 175
    :cond_12
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 176
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->privacyLocation()Z

    move-result v3

    .line 177
    nop

    .line 178
    nop

    .line 179
    nop

    .line 180
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 181
    nop

    .line 182
    iget-object v5, v0, Ldev/android/dynamicisland/island/source/PrivacySource;->uses:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const-wide v9, 0x7fffffffffffffffL

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_35
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_bc

    .line 183
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ldev/android/dynamicisland/island/source/PrivacySource$Use;

    .line 184
    iget-boolean v15, v14, Ldev/android/dynamicisland/island/source/PrivacySource$Use;->noted:Z

    if-eqz v15, :cond_48

    const-wide/16 v15, 0x1388

    goto :goto_4a

    :cond_48
    const-wide/16 v15, 0x5dc

    .line 185
    :goto_4a
    const-wide v17, 0x7fffffffffffffffL

    iget-boolean v6, v14, Ldev/android/dynamicisland/island/source/PrivacySource$Use;->active:Z

    if-nez v6, :cond_5e

    iget-wide v7, v14, Ldev/android/dynamicisland/island/source/PrivacySource$Use;->lastActive:J

    sub-long v7, v1, v7

    cmp-long v7, v7, v15

    if-gez v7, :cond_5c

    goto :goto_5e

    :cond_5c
    const/4 v7, 0x0

    goto :goto_5f

    :cond_5e
    :goto_5e
    const/4 v7, 0x1

    .line 186
    :goto_5f
    if-nez v7, :cond_65

    .line 187
    invoke-interface {v5}, Ljava/util/Iterator;->remove()V

    .line 188
    goto :goto_35

    .line 190
    :cond_65
    iget-boolean v7, v14, Ldev/android/dynamicisland/island/source/PrivacySource$Use;->active:Z

    if-nez v7, :cond_70

    .line 191
    iget-wide v7, v14, Ldev/android/dynamicisland/island/source/PrivacySource$Use;->lastActive:J

    add-long/2addr v7, v15

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    .line 193
    :cond_70
    const-string v7, "android:fine_location"

    iget-object v8, v14, Ldev/android/dynamicisland/island/source/PrivacySource$Use;->op:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_87

    iget-object v7, v14, Ldev/android/dynamicisland/island/source/PrivacySource$Use;->op:Ljava/lang/String;

    .line 194
    const-string v8, "android:monitor_location_high_power"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_85

    goto :goto_87

    :cond_85
    const/4 v7, 0x0

    goto :goto_88

    :cond_87
    :goto_87
    const/4 v7, 0x1

    .line 195
    :goto_88
    if-eqz v7, :cond_8f

    if-nez v3, :cond_8f

    .line 196
    move-object/from16 v15, p2

    goto :goto_35

    .line 199
    :cond_8f
    iget-object v8, v14, Ldev/android/dynamicisland/island/source/PrivacySource$Use;->pkg:Ljava/lang/String;

    move-object/from16 v15, p2

    invoke-virtual {v8, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_9a

    .line 200
    goto :goto_35

    .line 202
    :cond_9a
    const-string v8, "android:camera"

    iget-object v6, v14, Ldev/android/dynamicisland/island/source/PrivacySource$Use;->op:Ljava/lang/String;

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v11, v6

    .line 203
    const-string v6, "android:record_audio"

    iget-object v8, v14, Ldev/android/dynamicisland/island/source/PrivacySource$Use;->op:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v12, v6

    .line 204
    or-int/2addr v13, v7

    .line 205
    iget-object v6, v14, Ldev/android/dynamicisland/island/source/PrivacySource$Use;->pkg:Ljava/lang/String;

    invoke-interface {v4, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_ba

    .line 206
    iget-object v6, v14, Ldev/android/dynamicisland/island/source/PrivacySource$Use;->pkg:Ljava/lang/String;

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 208
    :cond_ba
    goto/16 :goto_35

    .line 209
    :cond_bc
    const-wide v17, 0x7fffffffffffffffL

    cmp-long v3, v9, v17

    if-eqz v3, :cond_dd

    .line 210
    iget-object v3, v0, Ldev/android/dynamicisland/island/source/PrivacySource;->main:Landroid/os/Handler;

    iget-object v5, v0, Ldev/android/dynamicisland/island/source/PrivacySource;->tick:Ljava/lang/Runnable;

    invoke-virtual {v3, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 211
    iget-object v3, v0, Ldev/android/dynamicisland/island/source/PrivacySource;->main:Landroid/os/Handler;

    iget-object v5, v0, Ldev/android/dynamicisland/island/source/PrivacySource;->tick:Ljava/lang/Runnable;

    sub-long/2addr v9, v1

    const-wide/16 v1, 0x14

    add-long/2addr v9, v1

    const-wide/16 v1, 0x10

    invoke-static {v1, v2, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    invoke-virtual {v3, v5, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 213
    :cond_dd
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_f4

    if-nez v11, :cond_ea

    if-nez v12, :cond_ea

    if-nez v13, :cond_ea

    goto :goto_f4

    .line 216
    :cond_ea
    invoke-direct {v0, v11, v12, v13, v4}, Ldev/android/dynamicisland/island/source/PrivacySource;->item(ZZZLjava/util/List;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v0

    move-object/from16 v1, p1

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 217
    return-void

    .line 214
    :cond_f4
    :goto_f4
    return-void

    .line 173
    :cond_f5
    :goto_f5
    return-void
.end method

.method noted(Ljava/lang/String;ILjava/lang/String;)V
    .registers 7

    .line 132
    if-eqz p3, :cond_60

    const/16 v0, 0x2710

    if-lt p2, v0, :cond_60

    sget-object p2, Ldev/android/dynamicisland/island/source/PrivacySource;->IGNORED:Ljava/util/Set;

    invoke-interface {p2, p3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_f

    goto :goto_60

    .line 135
    :cond_f
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "|"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 136
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->uses:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/android/dynamicisland/island/source/PrivacySource$Use;

    .line 137
    const/4 v1, 0x1

    if-nez v0, :cond_33

    move v2, v1

    goto :goto_34

    :cond_33
    const/4 v2, 0x0

    .line 138
    :goto_34
    if-eqz v2, :cond_40

    .line 139
    new-instance v0, Ldev/android/dynamicisland/island/source/PrivacySource$Use;

    invoke-direct {v0, p1, p3}, Ldev/android/dynamicisland/island/source/PrivacySource$Use;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->uses:Ljava/util/Map;

    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    :cond_40
    iput-boolean v1, v0, Ldev/android/dynamicisland/island/source/PrivacySource$Use;->noted:Z

    .line 143
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, v0, Ldev/android/dynamicisland/island/source/PrivacySource$Use;->lastActive:J

    .line 144
    if-eqz v2, :cond_4f

    .line 145
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->onChange:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 147
    :cond_4f
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->main:Landroid/os/Handler;

    iget-object p2, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->tick:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 148
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->main:Landroid/os/Handler;

    iget-object p2, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->tick:Ljava/lang/Runnable;

    const-wide/16 v0, 0x13ba

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 149
    return-void

    .line 133
    :cond_60
    :goto_60
    return-void
.end method

.method record(Ljava/lang/String;ILjava/lang/String;Z)V
    .registers 6

    .line 153
    if-eqz p3, :cond_4b

    const/16 v0, 0x2710

    if-lt p2, v0, :cond_4b

    sget-object p2, Ldev/android/dynamicisland/island/source/PrivacySource;->IGNORED:Ljava/util/Set;

    invoke-interface {p2, p3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_f

    goto :goto_4b

    .line 156
    :cond_f
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "|"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 157
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->uses:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/android/dynamicisland/island/source/PrivacySource$Use;

    .line 158
    if-nez v0, :cond_3d

    .line 159
    if-nez p4, :cond_33

    .line 160
    return-void

    .line 162
    :cond_33
    new-instance v0, Ldev/android/dynamicisland/island/source/PrivacySource$Use;

    invoke-direct {v0, p1, p3}, Ldev/android/dynamicisland/island/source/PrivacySource$Use;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 163
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->uses:Ljava/util/Map;

    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 165
    :cond_3d
    iput-boolean p4, v0, Ldev/android/dynamicisland/island/source/PrivacySource$Use;->active:Z

    .line 166
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, v0, Ldev/android/dynamicisland/island/source/PrivacySource$Use;->lastActive:J

    .line 167
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->onChange:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 168
    return-void

    .line 154
    :cond_4b
    :goto_4b
    return-void
.end method

.method public start()V
    .registers 10

    .line 85
    const-string v0, "android:fine_location"

    :try_start_2
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->ctx:Landroid/content/Context;

    const-class v2, Landroid/app/AppOpsManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AppOpsManager;

    .line 86
    const-string v2, "android:camera"

    const-string v3, "android:record_audio"

    const-string v4, "android:monitor_location_high_power"

    filled-new-array {v2, v3, v0, v4}, [Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->ctx:Landroid/content/Context;

    .line 89
    invoke-virtual {v3}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    new-instance v4, Ldev/android/dynamicisland/island/source/PrivacySource$0;

    invoke-direct {v4, p0}, Ldev/android/dynamicisland/island/source/PrivacySource$0;-><init>(Ldev/android/dynamicisland/island/source/PrivacySource;)V

    .line 86
    invoke-virtual {v1, v2, v3, v4}, Landroid/app/AppOpsManager;->startWatchingActive([Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/app/AppOpsManager$OnOpActiveChangedListener;)V
    :try_end_24
    .catchall {:try_start_2 .. :try_end_24} :catchall_25

    .line 92
    goto :goto_2b

    .line 90
    :catchall_25
    move-exception v1

    .line 91
    const-string v2, "privacy indicator unavailable"

    invoke-static {v2, v1}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 96
    :goto_2b
    :try_start_2b
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/PrivacySource;->ctx:Landroid/content/Context;

    const-class v2, Landroid/app/AppOpsManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AppOpsManager;

    .line 97
    const-string v2, "android.app.AppOpsManager$OnOpNotedListener"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 98
    new-instance v3, Ldev/android/dynamicisland/island/source/PrivacySource$2;

    invoke-direct {v3, p0}, Ldev/android/dynamicisland/island/source/PrivacySource$2;-><init>(Ldev/android/dynamicisland/island/source/PrivacySource;)V

    invoke-static {v2, v3}, Ldev/android/dynamicisland/xposed/Refl;->proxy(Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v3

    .line 114
    const-class v4, Landroid/app/AppOpsManager;

    const-string v5, "startWatchingNoted"

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Class;

    const-class v7, [Ljava/lang/String;

    const/4 v8, 0x0

    aput-object v7, v6, v8

    const/4 v7, 0x1

    aput-object v2, v6, v7

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0, v3}, [Ljava/lang/Object;

    move-result-object v0

    .line 115
    invoke-virtual {v2, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_62
    .catchall {:try_start_2b .. :try_end_62} :catchall_63

    .line 118
    goto :goto_69

    .line 116
    :catchall_63
    move-exception v0

    .line 117
    const-string v1, "location access watch unavailable"

    invoke-static {v1, v0}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 119
    :goto_69
    return-void
.end method
