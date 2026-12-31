.class public final Lio/mesalabs/unica/settings/pif/PIFActions;
.super Ljava/lang/Object;
.source "PIFActions.java"


# static fields
.field private static final DEVICES:[[Ljava/lang/String;

.field private static final PREFIX:Ljava/lang/String; = "persist.sys.pif."

.field private static final PROPS:[Ljava/lang/String;

.field private static final TOGGLES:[Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEVICES()[[Ljava/lang/String;
    .registers 1

    sget-object v0, Lio/mesalabs/unica/settings/pif/PIFActions;->DEVICES:[[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetPROPS()[Ljava/lang/String;
    .registers 1

    sget-object v0, Lio/mesalabs/unica/settings/pif/PIFActions;->PROPS:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetTOGGLES()[Ljava/lang/String;
    .registers 1

    sget-object v0, Lio/mesalabs/unica/settings/pif/PIFActions;->TOGGLES:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smfetch(Landroid/content/Context;[Ljava/lang/String;)V
    .registers 2

    invoke-static {p0, p1}, Lio/mesalabs/unica/settings/pif/PIFActions;->fetch(Landroid/content/Context;[Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smfetchCanary([Ljava/lang/String;)Z
    .registers 1

    invoke-static {p0}, Lio/mesalabs/unica/settings/pif/PIFActions;->fetchCanary([Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smkillGms(Landroid/content/Context;)V
    .registers 1

    invoke-static {p0}, Lio/mesalabs/unica/settings/pif/PIFActions;->killGms(Landroid/content/Context;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smset(Ljava/lang/String;Ljava/lang/String;)V
    .registers 2

    invoke-static {p0, p1}, Lio/mesalabs/unica/settings/pif/PIFActions;->set(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smtoast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2

    invoke-static {p0, p1}, Lio/mesalabs/unica/settings/pif/PIFActions;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 11

    .line 27
    const/16 v0, 0xc

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "fingerprint"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "security_patch"

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string v1, "version"

    const/4 v4, 0x2

    aput-object v1, v0, v4

    const-string v1, "product"

    const/4 v5, 0x3

    aput-object v1, v0, v5

    const-string v1, "device"

    const/4 v6, 0x4

    aput-object v1, v0, v6

    const-string v1, "manufacturer"

    const/4 v7, 0x5

    aput-object v1, v0, v7

    const-string v1, "brand"

    const/4 v8, 0x6

    aput-object v1, v0, v8

    const-string v1, "model"

    const/4 v9, 0x7

    aput-object v1, v0, v9

    const/16 v1, 0x8

    const-string v10, "release"

    aput-object v10, v0, v1

    const/16 v1, 0x9

    const-string v10, "incremental"

    aput-object v10, v0, v1

    const/16 v1, 0xa

    const-string v10, "id"

    aput-object v10, v0, v1

    const/16 v1, 0xb

    const-string v10, "first_api_level"

    aput-object v10, v0, v1

    sput-object v0, Lio/mesalabs/unica/settings/pif/PIFActions;->PROPS:[Ljava/lang/String;

    .line 30
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "spoof_gms"

    aput-object v1, v0, v2

    const-string v1, "spoof_vending"

    aput-object v1, v0, v3

    const-string v1, "spoof_patch"

    aput-object v1, v0, v4

    sput-object v0, Lio/mesalabs/unica/settings/pif/PIFActions;->TOGGLES:[Ljava/lang/String;

    .line 32
    new-array v0, v9, [[Ljava/lang/String;

    new-array v1, v5, [Ljava/lang/String;

    const-string v9, "bluejay"

    aput-object v9, v1, v2

    const-string v9, "Pixel 6a"

    aput-object v9, v1, v3

    const-string v9, "32"

    aput-object v9, v1, v4

    aput-object v1, v0, v2

    new-array v1, v5, [Ljava/lang/String;

    const-string v9, "panther"

    aput-object v9, v1, v2

    const-string v9, "Pixel 7"

    aput-object v9, v1, v3

    const-string v9, "33"

    aput-object v9, v1, v4

    aput-object v1, v0, v3

    new-array v1, v5, [Ljava/lang/String;

    const-string v10, "cheetah"

    aput-object v10, v1, v2

    const-string v10, "Pixel 7 Pro"

    aput-object v10, v1, v3

    aput-object v9, v1, v4

    aput-object v1, v0, v4

    new-array v1, v5, [Ljava/lang/String;

    const-string v10, "lynx"

    aput-object v10, v1, v2

    const-string v10, "Pixel 7a"

    aput-object v10, v1, v3

    aput-object v9, v1, v4

    aput-object v1, v0, v5

    new-array v1, v5, [Ljava/lang/String;

    const-string v10, "tangorpro"

    aput-object v10, v1, v2

    const-string v10, "Pixel Tablet"

    aput-object v10, v1, v3

    aput-object v9, v1, v4

    aput-object v1, v0, v6

    new-array v1, v5, [Ljava/lang/String;

    const-string v6, "felix"

    aput-object v6, v1, v2

    const-string v6, "Pixel Fold"

    aput-object v6, v1, v3

    aput-object v9, v1, v4

    aput-object v1, v0, v7

    new-array v1, v5, [Ljava/lang/String;

    const-string v5, "shiba"

    aput-object v5, v1, v2

    const-string v2, "Pixel 8"

    aput-object v2, v1, v3

    const-string v2, "34"

    aput-object v2, v1, v4

    aput-object v1, v0, v8

    sput-object v0, Lio/mesalabs/unica/settings/pif/PIFActions;->DEVICES:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 309
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 310
    return-void
.end method

.method private static append(Ljava/lang/StringBuilder;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 72
    invoke-static {p1, p2}, Lio/mesalabs/unica/settings/pif/PIFActions;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ":\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\n\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    return-void
.end method

.method private static chooseDevice(Landroid/content/Context;)V
    .registers 6

    .line 140
    sget-object v0, Lio/mesalabs/unica/settings/pif/PIFActions;->DEVICES:[[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Ljava/lang/CharSequence;

    .line 141
    const/4 v1, 0x0

    :goto_6
    sget-object v2, Lio/mesalabs/unica/settings/pif/PIFActions;->DEVICES:[[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_3b

    .line 142
    sget-object v2, Lio/mesalabs/unica/settings/pif/PIFActions;->DEVICES:[[Ljava/lang/String;

    aget-object v2, v2, v1

    const/4 v3, 0x1

    aget-object v2, v2, v3

    sget-object v3, Lio/mesalabs/unica/settings/pif/PIFActions;->DEVICES:[[Ljava/lang/String;

    aget-object v3, v3, v1

    const/4 v4, 0x2

    aget-object v3, v3, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " (API "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 141
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 144
    :cond_3b
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 145
    const-string v2, "unica_pif_fetch_title"

    invoke-static {p0, v2}, Lio/mesalabs/unica/settings/pif/PIFActions;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lio/mesalabs/unica/settings/pif/PIFActions$3;

    invoke-direct {v2, p0}, Lio/mesalabs/unica/settings/pif/PIFActions$3;-><init>(Landroid/content/Context;)V

    .line 146
    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 152
    const/high16 v0, 0x1040000

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 153
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 154
    return-void
.end method

.method private static confirmReset(Landroid/content/Context;)V
    .registers 4

    .line 91
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 92
    const-string v1, "unica_pif_reset_title"

    invoke-static {p0, v1}, Lio/mesalabs/unica/settings/pif/PIFActions;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 93
    const-string v1, "unica_pif_reset_message"

    invoke-static {p0, v1}, Lio/mesalabs/unica/settings/pif/PIFActions;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 94
    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lio/mesalabs/unica/settings/pif/PIFActions$1;

    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/pif/PIFActions$1;-><init>(Landroid/content/Context;)V

    .line 95
    const p0, 0x104000a

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 105
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 106
    return-void
.end method

.method private static download(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 249
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 250
    const/16 v0, 0x2710

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 251
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 252
    if-eqz p1, :cond_1a

    .line 253
    const-string v0, "Referer"

    invoke-virtual {p0, v0, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 255
    :cond_1a
    nop

    .line 257
    :try_start_1b
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1
    :try_end_1f
    .catchall {:try_start_1b .. :try_end_1f} :catchall_44

    .line 258
    :try_start_1f
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 259
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 260
    :goto_28
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_33

    .line 261
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_28

    .line 263
    :cond_33
    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_39
    .catchall {:try_start_1f .. :try_end_39} :catchall_42

    .line 265
    if-eqz p1, :cond_3e

    .line 266
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 268
    :cond_3e
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 263
    return-object v0

    .line 265
    :catchall_42
    move-exception v0

    goto :goto_46

    :catchall_44
    move-exception v0

    const/4 p1, 0x0

    :goto_46
    if-eqz p1, :cond_4b

    .line 266
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 268
    :cond_4b
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 269
    throw v0
.end method

.method private static fetch(Landroid/content/Context;[Ljava/lang/String;)V
    .registers 5

    .line 157
    const-string v0, "unica_pif_toast_checking"

    invoke-static {p0, v0}, Lio/mesalabs/unica/settings/pif/PIFActions;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 158
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 159
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lio/mesalabs/unica/settings/pif/PIFActions$4;

    invoke-direct {v2, p1, v0, p0}, Lio/mesalabs/unica/settings/pif/PIFActions$4;-><init>([Ljava/lang/String;Landroid/os/Handler;Landroid/content/Context;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 180
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 181
    return-void
.end method

.method private static fetchCanary([Ljava/lang/String;)Z
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 184
    const/4 v0, 0x0

    aget-object v1, p0, v0

    .line 185
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_beta"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 186
    const-string v3, "https://flash.android.com/"

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lio/mesalabs/unica/settings/pif/PIFActions;->download(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 187
    const-string v5, "data-client-config=[^;]*;([^&;]+)&"

    invoke-static {v5}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 188
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_11f

    .line 191
    nop

    .line 192
    const/4 v5, 0x1

    invoke-virtual {v3, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "https://content-flashstation-pa.googleapis.com/v1/builds?product="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "&key="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 191
    const-string v6, "https://flash.android.com"

    invoke-static {v3, v6}, Lio/mesalabs/unica/settings/pif/PIFActions;->download(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 193
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v6, v4}, Lio/mesalabs/unica/settings/pif/PIFActions;->findCanary(Ljava/lang/Object;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v3

    .line 194
    if-eqz v3, :cond_117

    .line 197
    nop

    .line 198
    const-string v4, "releaseCandidateName"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "buildId"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "google/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, ":CANARY/"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ":user/release-keys"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 200
    const-string v6, "PIF_FINGERPRINT"

    const-string v7, "fingerprint"

    invoke-static {v7, v6}, Lio/mesalabs/unica/settings/pif/PIFActions;->value(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const/4 v8, 0x2

    const-string v9, "first_api_level"

    if-eqz v6, :cond_c3

    aget-object v6, p0, v8

    .line 201
    const-string v10, "PIF_DEVICE_INITIAL_SDK_INT"

    invoke-static {v9, v10}, Lio/mesalabs/unica/settings/pif/PIFActions;->value(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c3

    .line 202
    return v0

    .line 204
    :cond_c3
    const-string v0, "previewMetadata"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v3, "id"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/mesalabs/unica/settings/pif/PIFActions;->securityPatch(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 205
    const-string v3, "product"

    invoke-static {v3, v2}, Lio/mesalabs/unica/settings/pif/PIFActions;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    const-string v2, "device"

    invoke-static {v2, v1}, Lio/mesalabs/unica/settings/pif/PIFActions;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    const-string v1, "manufacturer"

    const-string v2, "Google"

    invoke-static {v1, v2}, Lio/mesalabs/unica/settings/pif/PIFActions;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 208
    const-string v1, "brand"

    const-string v2, "google"

    invoke-static {v1, v2}, Lio/mesalabs/unica/settings/pif/PIFActions;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 209
    const-string v1, "model"

    aget-object v2, p0, v5

    invoke-static {v1, v2}, Lio/mesalabs/unica/settings/pif/PIFActions;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    aget-object p0, p0, v8

    invoke-static {v9, p0}, Lio/mesalabs/unica/settings/pif/PIFActions;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    const-string p0, "security_patch"

    invoke-static {p0, v0}, Lio/mesalabs/unica/settings/pif/PIFActions;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 212
    new-instance p0, Ljava/text/SimpleDateFormat;

    const-string v0, "yyyyMMdd"

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {p0, v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {p0, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "version"

    invoke-static {v0, p0}, Lio/mesalabs/unica/settings/pif/PIFActions;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    invoke-static {v7, v4}, Lio/mesalabs/unica/settings/pif/PIFActions;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 214
    return v5

    .line 195
    :cond_117
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "No canary build"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 189
    :cond_11f
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "No API key"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static findCanary(Ljava/lang/Object;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 218
    instance-of v0, p0, Lorg/json/JSONArray;

    if-eqz v0, :cond_18

    .line 219
    check-cast p0, Lorg/json/JSONArray;

    .line 220
    const/4 v0, 0x0

    :goto_7
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_5e

    .line 221
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, p1}, Lio/mesalabs/unica/settings/pif/PIFActions;->findCanary(Ljava/lang/Object;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    .line 220
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 223
    :cond_18
    instance-of v0, p0, Lorg/json/JSONObject;

    if-eqz v0, :cond_5e

    .line 224
    check-cast p0, Lorg/json/JSONObject;

    .line 225
    const-string v0, "previewMetadata"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 226
    if-eqz v0, :cond_45

    const-string v1, "canary"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_45

    const-string v0, "buildId"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_45

    if-eqz p1, :cond_44

    .line 227
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    cmp-long v0, v1, v3

    if-lez v0, :cond_45

    .line 228
    :cond_44
    return-object p0

    .line 230
    :cond_45
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    :goto_49
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5f

    .line 231
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, p1}, Lio/mesalabs/unica/settings/pif/PIFActions;->findCanary(Ljava/lang/Object;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    goto :goto_49

    .line 223
    :cond_5e
    nop

    .line 234
    :cond_5f
    return-object p1
.end method

.method private static get(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 282
    :try_start_0
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "get"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 283
    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "persist.sys.pif."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_32} :catch_33

    .line 282
    return-object p0

    .line 284
    :catch_33
    move-exception p0

    .line 285
    const-string p0, ""

    return-object p0
.end method

.method private static id(Landroid/content/Context;Ljava/lang/String;)I
    .registers 4

    .line 273
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static killGms(Landroid/content/Context;)V
    .registers 11

    .line 299
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    .line 300
    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "com.google.android.gms"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "com.android.vending"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    move v2, v3

    :goto_16
    if-ge v2, v0, :cond_4c

    aget-object v5, v1, v2

    .line 302
    :try_start_1a
    const-class v6, Landroid/app/ActivityManager;

    const-string v7, "forceStopPackage"

    new-array v8, v4, [Ljava/lang/Class;

    const-class v9, Ljava/lang/String;

    aput-object v9, v8, v3

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, p0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_2f} :catch_30

    .line 305
    goto :goto_49

    .line 303
    :catch_30
    move-exception v6

    .line 304
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Failed to stop "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v7, "PIFActions"

    invoke-static {v7, v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 300
    :goto_49
    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    .line 307
    :cond_4c
    return-void
.end method

.method public static onClick(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3

    .line 42
    const-string v0, "unica_pif_values"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 43
    invoke-static {p0}, Lio/mesalabs/unica/settings/pif/PIFActions;->showValues(Landroid/content/Context;)V

    goto :goto_2f

    .line 44
    :cond_c
    const-string v0, "unica_pif_reset"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 45
    invoke-static {p0}, Lio/mesalabs/unica/settings/pif/PIFActions;->confirmReset(Landroid/content/Context;)V

    goto :goto_2f

    .line 46
    :cond_18
    const-string v0, "unica_pif_fetch"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 47
    invoke-static {p0}, Lio/mesalabs/unica/settings/pif/PIFActions;->chooseDevice(Landroid/content/Context;)V

    goto :goto_2f

    .line 48
    :cond_24
    const-string v0, "unica_pif_options"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_31

    .line 49
    invoke-static {p0}, Lio/mesalabs/unica/settings/pif/PIFActions;->showOptions(Landroid/content/Context;)V

    .line 53
    :goto_2f
    const/4 p0, 0x1

    return p0

    .line 51
    :cond_31
    const/4 p0, 0x0

    return p0
.end method

.method private static securityPatch(Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 238
    const-string v0, "(\\d{4})(\\d{2})"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 239
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_78

    .line 242
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 243
    const-string v1, "https://source.android.com/docs/security/bulletin/pixel"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lio/mesalabs/unica/settings/pif/PIFActions;->download(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 244
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "<td>("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "-\\d{2})</td>"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 245
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_64

    invoke-virtual {v1, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_77

    :cond_64
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "-05"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_77
    return-object p0

    .line 240
    :cond_78
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown canary id "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static set(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 291
    :try_start_0
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "set"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x1

    aput-object v3, v2, v4

    .line 292
    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "persist.sys.pif."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_34} :catch_35

    .line 295
    goto :goto_4e

    .line 293
    :catch_35
    move-exception p1

    .line 294
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failed to set "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "PIFActions"

    invoke-static {v0, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 296
    :goto_4e
    return-void
.end method

.method private static showOptions(Landroid/content/Context;)V
    .registers 7

    .line 109
    sget-object v0, Lio/mesalabs/unica/settings/pif/PIFActions;->TOGGLES:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Ljava/lang/CharSequence;

    .line 110
    sget-object v1, Lio/mesalabs/unica/settings/pif/PIFActions;->TOGGLES:[Ljava/lang/String;

    array-length v1, v1

    new-array v1, v1, [Z

    .line 111
    const/4 v2, 0x0

    :goto_b
    sget-object v3, Lio/mesalabs/unica/settings/pif/PIFActions;->TOGGLES:[Ljava/lang/String;

    array-length v3, v3

    if-ge v2, v3, :cond_46

    .line 112
    sget-object v3, Lio/mesalabs/unica/settings/pif/PIFActions;->TOGGLES:[Ljava/lang/String;

    aget-object v3, v3, v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "unica_pif_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lio/mesalabs/unica/settings/pif/PIFActions;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    .line 113
    sget-object v3, Lio/mesalabs/unica/settings/pif/PIFActions;->TOGGLES:[Ljava/lang/String;

    aget-object v3, v3, v2

    invoke-static {v3}, Lio/mesalabs/unica/settings/pif/PIFActions;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "false"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    aput-boolean v3, v1, v2

    .line 111
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 115
    :cond_46
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 116
    const-string v3, "unica_pif_options_title"

    invoke-static {p0, v3}, Lio/mesalabs/unica/settings/pif/PIFActions;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lio/mesalabs/unica/settings/pif/PIFActions$2;

    invoke-direct {v3, p0}, Lio/mesalabs/unica/settings/pif/PIFActions$2;-><init>(Landroid/content/Context;)V

    .line 117
    invoke-virtual {v2, v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 124
    const v0, 0x104000a

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 125
    invoke-static {p0}, Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt;->showOptions(Landroid/app/AlertDialog$Builder;)V

    .line 126
    return-void
.end method

.method private static showValues(Landroid/content/Context;)V
    .registers 5

    .line 57
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 58
    const-string v1, "PIF_FINGERPRINT"

    const-string v2, "fingerprint"

    invoke-static {v2, v1}, Lio/mesalabs/unica/settings/pif/PIFActions;->value(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "unica_pif_value_fingerprint"

    invoke-static {v0, p0, v3, v1}, Lio/mesalabs/unica/settings/pif/PIFActions;->append(Ljava/lang/StringBuilder;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    const-string v1, "security_patch"

    const-string v3, "PIF_SECURITY_PATCH"

    invoke-static {v1, v3}, Lio/mesalabs/unica/settings/pif/PIFActions;->value(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "unica_pif_value_patch"

    invoke-static {v0, p0, v3, v1}, Lio/mesalabs/unica/settings/pif/PIFActions;->append(Ljava/lang/StringBuilder;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    const-string v1, "version"

    const-string v3, "PIF_VERSION"

    invoke-static {v1, v3}, Lio/mesalabs/unica/settings/pif/PIFActions;->value(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "unica_pif_value_version"

    invoke-static {v0, p0, v3, v1}, Lio/mesalabs/unica/settings/pif/PIFActions;->append(Ljava/lang/StringBuilder;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    invoke-static {v2}, Lio/mesalabs/unica/settings/pif/PIFActions;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_39

    .line 62
    const-string v1, "unica_pif_source_rom"

    goto :goto_3b

    :cond_39
    const-string v1, "unica_pif_source_custom"

    .line 63
    :goto_3b
    invoke-static {p0, v1}, Lio/mesalabs/unica/settings/pif/PIFActions;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "unica_pif_value_source"

    invoke-static {v0, p0, v2, v1}, Lio/mesalabs/unica/settings/pif/PIFActions;->append(Ljava/lang/StringBuilder;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 65
    const-string v2, "unica_pif_values_title"

    invoke-static {p0, v2}, Lio/mesalabs/unica/settings/pif/PIFActions;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 66
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 67
    const v0, 0x104000a

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 68
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 69
    return-void
.end method

.method private static toast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 277
    invoke-static {p0, p1}, Lio/mesalabs/unica/settings/pif/PIFActions;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 278
    return-void
.end method

.method public static update(Landroid/content/Context;)V
    .registers 10

    .line 129
    const-string v0, "product"

    invoke-static {v0}, Lio/mesalabs/unica/settings/pif/PIFActions;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 130
    sget-object v1, Lio/mesalabs/unica/settings/pif/PIFActions;->DEVICES:[[Ljava/lang/String;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    .line 131
    sget-object v2, Lio/mesalabs/unica/settings/pif/PIFActions;->DEVICES:[[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_10
    if-ge v5, v3, :cond_33

    aget-object v6, v2, v5

    .line 132
    aget-object v7, v6, v4

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "_beta"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_30

    .line 133
    move-object v1, v6

    .line 131
    :cond_30
    add-int/lit8 v5, v5, 0x1

    goto :goto_10

    .line 136
    :cond_33
    invoke-static {p0, v1}, Lio/mesalabs/unica/settings/pif/PIFActions;->fetch(Landroid/content/Context;[Ljava/lang/String;)V

    .line 137
    return-void
.end method

.method private static value(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 76
    invoke-static {p0}, Lio/mesalabs/unica/settings/pif/PIFActions;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 77
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_b

    .line 78
    return-object p0

    .line 81
    :cond_b
    :try_start_b
    const-string p0, "io.mesalabs.unica.PlayIntegrityHooks"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    .line 82
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    .line 83
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 84
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_22} :catch_23

    return-object p0

    .line 85
    :catch_23
    move-exception p0

    .line 86
    const-string p0, "?"

    return-object p0
.end method
