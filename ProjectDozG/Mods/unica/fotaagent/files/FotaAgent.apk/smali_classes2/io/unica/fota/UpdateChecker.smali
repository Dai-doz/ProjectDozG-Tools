.class public final Lio/unica/fota/UpdateChecker;
.super Ljava/lang/Object;
.source "UpdateChecker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/unica/fota/UpdateChecker$CheckFailed;
    }
.end annotation


# static fields
.field private static final DAY_MS:J = 0x5265c00L

.field private static final MAX_MANIFEST_BYTES:I = 0x100000

.field private static final STR_FOTA_LATEST_VERSION:I = 0x7f13006e

.field private static final TAG:Ljava/lang/String; = "UnicaFota"

.field private static final TIMEOUT_MS:I = 0x7530


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static fetch(Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 94
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 96
    const/16 v1, 0x7530

    :try_start_d
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 97
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 98
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 99
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 100
    const-string v2, "Cache-Control"

    const-string v3, "no-cache"

    invoke-virtual {v0, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    .line 102
    const/16 v3, 0xc8

    if-ne v2, v3, :cond_6c

    .line 105
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0
    :try_end_2e
    .catchall {:try_start_d .. :try_end_2e} :catchall_8f

    .line 106
    :try_start_2e
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 107
    const/16 v3, 0x2000

    new-array v3, v3, [B

    .line 109
    :goto_37
    invoke-virtual {p0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_51

    .line 110
    invoke-virtual {v2, v3, v1, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 111
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4

    const/high16 v5, 0x100000

    if-gt v4, v5, :cond_49

    goto :goto_37

    .line 112
    :cond_49
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "manifest too large"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 115
    :cond_51
    const-string v1, "UTF-8"

    invoke-virtual {v2, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_57
    .catchall {:try_start_2e .. :try_end_57} :catchall_60

    .line 116
    if-eqz p0, :cond_5c

    :try_start_59
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5c
    .catchall {:try_start_59 .. :try_end_5c} :catchall_8f

    .line 118
    :cond_5c
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 115
    return-object v1

    .line 105
    :catchall_60
    move-exception v1

    if-eqz p0, :cond_6b

    :try_start_63
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_66
    .catchall {:try_start_63 .. :try_end_66} :catchall_67

    goto :goto_6b

    :catchall_67
    move-exception p0

    :try_start_68
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6b
    :goto_6b
    throw v1

    .line 103
    :cond_6c
    new-instance v1, Ljava/lang/Exception;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "HTTP "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_8f
    .catchall {:try_start_68 .. :try_end_8f} :catchall_8f

    .line 118
    :catchall_8f
    move-exception p0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 119
    throw p0
.end method

.method static findUpdate(Landroid/content/Context;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lio/unica/fota/UpdateChecker$CheckFailed;
        }
    .end annotation

    .line 127
    invoke-static {p0}, Lio/unica/fota/UpdateChecker;->selectUpdate(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 128
    if-nez v0, :cond_9

    .line 129
    invoke-static {p0}, Lio/unica/fota/PartProxy;->clear(Landroid/content/Context;)V

    .line 131
    :cond_9
    return-object v0
.end method

.method private static finishSession(Ljava/lang/String;)V
    .registers 5

    .line 313
    invoke-static {p0}, Lcom/idm/fotaagent/enabler/fumo/IntentManager;->sendFotaStatus(Ljava/lang/String;)V

    .line 314
    sget-object v0, Lcom/idm/fotaagent/enabler/ui/notification/manager/NotificationId;->NOTIFICATION_ID_PRIMARY:Lcom/idm/fotaagent/enabler/ui/notification/manager/NotificationId;

    invoke-static {v0}, Lcom/idm/fotaagent/enabler/ui/notification/manager/NotificationTypeManager;->cancel(Lcom/idm/fotaagent/enabler/ui/notification/manager/NotificationId;)V

    .line 315
    invoke-static {}, Lcom/idm/fotaagent/scheduler/IDMSchedulerHandler;->getInstance()Lcom/idm/fotaagent/scheduler/IDMSchedulerHandler;

    move-result-object v0

    sget-object v1, Lcom/idm/fotaagent/scheduler/interfaces/IDMSchedulerInterface$IDM_SCHEDULE_EVENT;->SCHEDULE_EVENT_SCHEDULE_FINISH:Lcom/idm/fotaagent/scheduler/interfaces/IDMSchedulerInterface$IDM_SCHEDULE_EVENT;

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, p0, v2, v3}, Lcom/idm/fotaagent/scheduler/IDMSchedulerHandler;->idmSendMessage(Lcom/idm/fotaagent/scheduler/interfaces/IDMSchedulerInterface$IDM_SCHEDULE_EVENT;Ljava/lang/Object;J)V

    .line 317
    return-void
.end method

.method public static firstPollingTime()J
    .registers 4

    .line 299
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x493e0

    add-long/2addr v0, v2

    new-instance v2, Ljava/util/Random;

    invoke-direct {v2}, Ljava/util/Random;-><init>()V

    const v3, 0x493e0

    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method private static getProp(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 77
    const-string v0, ""

    :try_start_2
    const-string v1, "android.os.SystemProperties"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 78
    const-string v2, "get"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x1

    aput-object v4, v3, v5

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    filled-new-array {p0, v0}, [Ljava/lang/Object;

    move-result-object p0

    .line 79
    const/4 v2, 0x0

    invoke-virtual {v1, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_26
    .catchall {:try_start_2 .. :try_end_26} :catchall_27

    .line 78
    return-object p0

    .line 80
    :catchall_27
    move-exception p0

    .line 81
    return-object v0
.end method

.method private static jobPending()Z
    .registers 4

    .line 282
    const/4 v0, 0x1

    :try_start_1
    new-instance v1, Lcom/idm/fotaagent/database/sqlite/database/dao/ActionInfoDao;

    invoke-direct {v1}, Lcom/idm/fotaagent/database/sqlite/database/dao/ActionInfoDao;-><init>()V

    invoke-virtual {v1}, Lcom/idm/fotaagent/database/sqlite/database/dao/ActionInfoDao;->getEntity()Ljava/lang/Object;

    move-result-object v1
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_f

    if-eqz v1, :cond_d

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    return v0

    .line 283
    :catchall_f
    move-exception v1

    .line 284
    const-string v2, "UnicaFota"

    const-string v3, "cannot read the job table"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 285
    return v0
.end method

.method static synthetic lambda$startDMTask$0(Ljava/lang/String;)V
    .registers 1

    .line 309
    invoke-static {p0}, Lio/unica/fota/UpdateChecker;->runUserCheck(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$waitForScheduler$1(Landroid/os/Handler;Ljava/util/concurrent/CountDownLatch;)V
    .registers 3

    .line 330
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lio/unica/fota/UpdateChecker$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lio/unica/fota/UpdateChecker$$ExternalSyntheticLambda0;-><init>(Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static nextPollingTime()J
    .registers 4

    .line 291
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x5265c00

    add-long/2addr v0, v2

    new-instance v2, Ljava/util/Random;

    invoke-direct {v2}, Ljava/util/Random;-><init>()V

    const v3, 0x6ddd00

    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method private static parseLong(Ljava/lang/String;)J
    .registers 3

    .line 87
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_9

    return-wide v0

    .line 88
    :catch_9
    move-exception p0

    .line 89
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public static poll(Landroid/content/Context;)Z
    .registers 5

    .line 263
    invoke-static {}, Lio/unica/fota/UpdateChecker;->jobPending()Z

    move-result v0

    const/4 v1, 0x1

    const-string v2, "UnicaFota"

    if-eqz v0, :cond_f

    .line 264
    const-string p0, "periodic check skipped: an update job is already pending"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    return v1

    .line 268
    :cond_f
    :try_start_f
    invoke-static {p0}, Lio/unica/fota/UpdateChecker;->findUpdate(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 269
    if-eqz v0, :cond_1d

    .line 270
    new-instance v3, Lio/unica/fota/UpdateReceiver$Job;

    invoke-direct {v3, p0, v0}, Lio/unica/fota/UpdateReceiver$Job;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v3}, Lio/unica/fota/UpdateReceiver$Job;->run()V
    :try_end_1d
    .catch Lio/unica/fota/UpdateChecker$CheckFailed; {:try_start_f .. :try_end_1d} :catch_1e

    .line 272
    :cond_1d
    return v1

    .line 273
    :catch_1e
    move-exception p0

    .line 274
    const-string v0, "periodic check failed"

    invoke-static {v2, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 275
    const/4 p0, 0x0

    return p0
.end method

.method private static publishParts(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;)Ljava/lang/String;
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lio/unica/fota/UpdateChecker$CheckFailed;
        }
    .end annotation

    .line 213
    const-string v0, "url"

    const-string v1, "size"

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 214
    nop

    .line 216
    :try_start_a
    invoke-virtual/range {p3 .. p3}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-eqz v3, :cond_fe

    .line 217
    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    move-wide v6, v3

    :goto_14
    invoke-virtual/range {p3 .. p3}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v5, v8, :cond_69

    .line 218
    move-object/from16 v8, p3

    invoke-virtual {v8, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 219
    invoke-virtual {v9, v1}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v10

    .line 220
    cmp-long v12, v10, v3

    if-lez v12, :cond_50

    .line 221
    new-instance v12, Ljava/net/URL;

    new-instance v13, Ljava/net/URL;

    move-object/from16 v14, p1

    invoke-direct {v13, v14}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v12, v13, v9}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v12}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v9

    .line 222
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v12, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v9

    invoke-virtual {v9, v1, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v9

    invoke-virtual {v2, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 223
    add-long/2addr v6, v10

    .line 217
    add-int/lit8 v5, v5, 0x1

    goto :goto_14

    .line 220
    :cond_50
    new-instance p0, Ljava/lang/Exception;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bad size for part "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_69
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_69} :catch_106

    .line 227
    :cond_69
    nop

    .line 231
    :try_start_6a
    invoke-static/range {p2 .. p2}, Lio/unica/fota/UpdateChecker;->fetch(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_6e
    .catch Ljava/lang/Exception; {:try_start_6a .. :try_end_6e} :catch_e1

    .line 234
    nop

    .line 235
    const-string v1, "<size>\\s*(\\d+)\\s*</size>"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 236
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_c2

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    cmp-long v1, v8, v6

    if-nez v1, :cond_c2

    .line 239
    const-string v1, "<objectURI>.*?</objectURI>"

    const/16 v3, 0x20

    invoke-static {v1, v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 240
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_ba

    .line 243
    const-string v1, "<objectURI>http://127.0.0.1:47821/unica/package.bin</objectURI>"

    invoke-static {v1}, Ljava/util/regex/Matcher;->quoteReplacement(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->replaceFirst(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 247
    :try_start_a9
    invoke-static {p0, v0, v2}, Lio/unica/fota/PartProxy;->publish(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONArray;)V
    :try_end_ac
    .catch Ljava/lang/Exception; {:try_start_a9 .. :try_end_ac} :catch_b0

    .line 250
    nop

    .line 251
    const-string p0, "http://127.0.0.1:47821/unica/dd.xml"

    return-object p0

    .line 248
    :catch_b0
    move-exception v0

    move-object p0, v0

    .line 249
    new-instance v0, Lio/unica/fota/UpdateChecker$CheckFailed;

    const-string v1, "cannot start the part proxy"

    invoke-direct {v0, v1, p0}, Lio/unica/fota/UpdateChecker$CheckFailed;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 241
    :cond_ba
    new-instance p0, Lio/unica/fota/UpdateChecker$CheckFailed;

    const-string v0, "descriptor has no objectURI"

    invoke-direct {p0, v0, v4}, Lio/unica/fota/UpdateChecker$CheckFailed;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p0

    .line 237
    :cond_c2
    new-instance p0, Lio/unica/fota/UpdateChecker$CheckFailed;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "descriptor size does not match the parts ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v4}, Lio/unica/fota/UpdateChecker$CheckFailed;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p0

    .line 232
    :catch_e1
    move-exception v0

    move-object p0, v0

    .line 233
    new-instance v0, Lio/unica/fota/UpdateChecker$CheckFailed;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cannot read "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v2, p2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lio/unica/fota/UpdateChecker$CheckFailed;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 216
    :cond_fe
    :try_start_fe
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "empty part list"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_106
    .catch Ljava/lang/Exception; {:try_start_fe .. :try_end_106} :catch_106

    .line 225
    :catch_106
    move-exception v0

    move-object p0, v0

    .line 226
    new-instance v0, Lio/unica/fota/UpdateChecker$CheckFailed;

    const-string v1, "bad part list"

    invoke-direct {v0, v1, p0}, Lio/unica/fota/UpdateChecker$CheckFailed;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static runUserCheck(Ljava/lang/String;)V
    .registers 5

    .line 347
    const-string v0, "UnicaFota"

    :try_start_2
    invoke-static {}, Lcom/idm/fotaagent/IDMApplication;->idmGetContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lio/unica/fota/UpdateChecker;->findUpdate(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1
    :try_end_a
    .catch Lio/unica/fota/UpdateChecker$CheckFailed; {:try_start_2 .. :try_end_a} :catch_50
    .catchall {:try_start_2 .. :try_end_a} :catchall_46

    .line 358
    nop

    .line 362
    invoke-static {p0}, Lio/unica/fota/UpdateChecker;->finishSession(Ljava/lang/String;)V

    .line 363
    invoke-static {}, Lio/unica/fota/UpdateChecker;->waitForScheduler()V

    .line 364
    if-eqz v1, :cond_1f

    invoke-static {}, Lio/unica/fota/UpdateChecker;->jobPending()Z

    move-result p0

    if-eqz p0, :cond_1f

    .line 365
    const-string p0, "update found, but an update job is already pending"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 366
    return-void

    .line 368
    :cond_1f
    if-nez v1, :cond_39

    .line 369
    invoke-static {}, Lcom/idm/fotaagent/enabler/ui/IDMUIManager;->getInstance()Lcom/idm/fotaagent/enabler/ui/IDMUIManager;

    move-result-object p0

    sget-object v0, Lcom/idm/fotaagent/enabler/ui/interfaces/IDMUIEventInterface$UIACTIVITY;->NO_UPDATABLE_VERSION:Lcom/idm/fotaagent/enabler/ui/interfaces/IDMUIEventInterface$UIACTIVITY;

    new-instance v1, Lcom/idm/fotaagent/BundleWrapper;

    invoke-direct {v1}, Lcom/idm/fotaagent/BundleWrapper;-><init>()V

    .line 371
    const v2, 0x7f13006e

    invoke-virtual {v1, v2}, Lcom/idm/fotaagent/BundleWrapper;->setResourceId(I)Lcom/idm/fotaagent/BundleWrapper;

    move-result-object v1

    .line 369
    const-wide/16 v2, 0x29b

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/idm/fotaagent/enabler/ui/IDMUIManager;->sendActivityMessageDelayed(Lcom/idm/fotaagent/enabler/ui/interfaces/IDMUIEventInterface$UIACTIVITY;Lcom/idm/fotaagent/BundleWrapper;J)V

    .line 372
    return-void

    .line 374
    :cond_39
    new-instance p0, Lio/unica/fota/UpdateReceiver$Job;

    invoke-static {}, Lcom/idm/fotaagent/IDMApplication;->idmGetContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Lio/unica/fota/UpdateReceiver$Job;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p0}, Lio/unica/fota/UpdateReceiver$Job;->run()V

    .line 375
    return-void

    .line 354
    :catchall_46
    move-exception v1

    .line 355
    const-string v2, "update check crashed"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 356
    invoke-static {p0}, Lio/unica/fota/UpdateChecker;->finishSession(Ljava/lang/String;)V

    .line 357
    return-void

    .line 348
    :catch_50
    move-exception v1

    .line 349
    const-string v2, "update check failed"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 350
    invoke-static {p0}, Lio/unica/fota/UpdateChecker;->finishSession(Ljava/lang/String;)V

    .line 351
    invoke-static {}, Lcom/idm/fotaagent/enabler/ui/IDMUIManager;->getInstance()Lcom/idm/fotaagent/enabler/ui/IDMUIManager;

    move-result-object p0

    sget-object v0, Lcom/idm/fotaagent/enabler/ui/interfaces/IDMUIEventInterface$UIDIALOG;->IDM_DIALOG_CONNECT_FAIL:Lcom/idm/fotaagent/enabler/ui/interfaces/IDMUIEventInterface$UIDIALOG;

    invoke-virtual {p0, v0}, Lcom/idm/fotaagent/enabler/ui/IDMUIManager;->sendDialogMessage(Lcom/idm/fotaagent/enabler/ui/interfaces/IDMUIEventInterface$UIDIALOG;)V

    .line 353
    return-void
.end method

.method private static selectUpdate(Landroid/content/Context;)Ljava/lang/String;
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lio/unica/fota/UpdateChecker$CheckFailed;
        }
    .end annotation

    .line 135
    const-string v0, "ro.unica.ota.manifest"

    invoke-static {v0}, Lio/unica/fota/UpdateChecker;->getProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 136
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v2, "UnicaFota"

    const/4 v3, 0x0

    if-eqz v0, :cond_15

    .line 137
    const-string v0, "ro.unica.ota.manifest is not set; no ROM updates"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    return-object v3

    .line 140
    :cond_15
    const-string v0, "ro.unica.timestamp"

    invoke-static {v0}, Lio/unica/fota/UpdateChecker;->getProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/unica/fota/UpdateChecker;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    .line 141
    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-gtz v0, :cond_2b

    .line 142
    const-string v0, "ro.unica.timestamp is not set; no ROM updates"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    return-object v3

    .line 145
    :cond_2b
    const-string v0, "ro.unica.device"

    invoke-static {v0}, Lio/unica/fota/UpdateChecker;->getProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 149
    :try_start_31
    new-instance v6, Lorg/json/JSONObject;

    invoke-static {v1}, Lio/unica/fota/UpdateChecker;->fetch(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_3a} :catch_1b1

    .line 152
    nop

    .line 154
    const-string v7, "device"

    const-string v8, ""

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 155
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_76

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_76

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_76

    .line 156
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "manifest is for "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ", this is "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    return-object v3

    .line 160
    :cond_76
    const-string v0, "builds"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 161
    if-eqz v0, :cond_1a5

    .line 165
    nop

    .line 166
    nop

    .line 167
    nop

    .line 168
    nop

    .line 169
    nop

    .line 170
    const/4 v6, 0x0

    move-object v9, v3

    move-object v12, v9

    move-object v13, v12

    move-wide v10, v4

    move v7, v6

    :goto_89
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v6, v14, :cond_ed

    .line 171
    invoke-virtual {v0, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    .line 172
    if-nez v14, :cond_9a

    move-object/from16 v16, v3

    move-wide/from16 v17, v4

    goto :goto_e6

    .line 173
    :cond_9a
    const-string v15, "timestamp"

    move-object/from16 v16, v3

    move-wide/from16 v17, v4

    const-wide/16 v3, -0x1

    invoke-virtual {v14, v15, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v19

    .line 174
    const-string v5, "dd"

    invoke-virtual {v14, v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 175
    cmp-long v15, v19, v17

    if-lez v15, :cond_e6

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_b7

    goto :goto_e6

    .line 176
    :cond_b7
    const-string v15, "base_timestamp"

    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v21

    .line 177
    if-eqz v21, :cond_c8

    invoke-virtual {v14, v15, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    cmp-long v3, v3, v17

    if-eqz v3, :cond_c8

    goto :goto_e6

    .line 178
    :cond_c8
    cmp-long v3, v19, v10

    if-gtz v3, :cond_d2

    if-nez v3, :cond_e6

    if-eqz v21, :cond_e6

    if-nez v7, :cond_e6

    .line 179
    :cond_d2
    nop

    .line 180
    nop

    .line 181
    nop

    .line 182
    const-string v3, "version"

    invoke-virtual {v14, v3, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 183
    const-string v3, "parts"

    invoke-virtual {v14, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v13

    move-object v9, v5

    move-wide/from16 v10, v19

    move/from16 v7, v21

    .line 170
    :cond_e6
    :goto_e6
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v3, v16

    move-wide/from16 v4, v17

    goto :goto_89

    .line 186
    :cond_ed
    move-object/from16 v16, v3

    move-wide/from16 v17, v4

    if-nez v9, :cond_112

    .line 187
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "up to date ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v3, v17

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    return-object v16

    .line 191
    :cond_112
    :try_start_112
    new-instance v0, Ljava/net/URL;

    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v3, v9}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_120
    .catch Ljava/lang/Exception; {:try_start_112 .. :try_end_120} :catch_18b

    .line 194
    nop

    .line 195
    nop

    .line 196
    if-eqz v7, :cond_127

    const-string v3, "incremental"

    goto :goto_129

    :cond_127
    const-string v3, "full"

    .line 197
    :goto_129
    const-string v4, ", "

    if-eqz v13, :cond_148

    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " parts"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :cond_148
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "update "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") dd="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 195
    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    if-nez v13, :cond_184

    .line 200
    invoke-static/range {p0 .. p0}, Lio/unica/fota/PartProxy;->clear(Landroid/content/Context;)V

    .line 201
    return-object v0

    .line 203
    :cond_184
    move-object/from16 v2, p0

    invoke-static {v2, v1, v0, v13}, Lio/unica/fota/UpdateChecker;->publishParts(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 192
    :catch_18b
    move-exception v0

    .line 193
    new-instance v1, Lio/unica/fota/UpdateChecker$CheckFailed;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "bad dd URL "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lio/unica/fota/UpdateChecker$CheckFailed;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 162
    :cond_1a5
    move-object/from16 v16, v3

    new-instance v0, Lio/unica/fota/UpdateChecker$CheckFailed;

    const-string v1, "manifest has no builds"

    move-object/from16 v2, v16

    invoke-direct {v0, v1, v2}, Lio/unica/fota/UpdateChecker$CheckFailed;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 150
    :catch_1b1
    move-exception v0

    .line 151
    new-instance v2, Lio/unica/fota/UpdateChecker$CheckFailed;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "cannot read "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1, v0}, Lio/unica/fota/UpdateChecker$CheckFailed;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method public static startDMTask(Lcom/idm/service/actioninfo/IDMActionInfo;)V
    .registers 3

    .line 308
    invoke-virtual {p0}, Lcom/idm/service/actioninfo/IDMActionInfo;->idmGetSessionId()Ljava/lang/String;

    move-result-object p0

    .line 309
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/unica/fota/UpdateChecker$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lio/unica/fota/UpdateChecker$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;)V

    const-string p0, "UnicaFotaCheck"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 310
    return-void
.end method

.method private static waitForScheduler()V
    .registers 6

    .line 326
    const-string v0, "UnicaFota"

    :try_start_2
    const-class v1, Lcom/idm/fotaagent/scheduler/IDMSchedulerHandler;

    const-string v2, "handler"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 327
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 328
    invoke-static {}, Lcom/idm/fotaagent/scheduler/IDMSchedulerHandler;->getInstance()Lcom/idm/fotaagent/scheduler/IDMSchedulerHandler;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    .line 329
    new-instance v3, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v3, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 330
    new-instance v2, Lio/unica/fota/UpdateChecker$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, v3}, Lio/unica/fota/UpdateChecker$$ExternalSyntheticLambda1;-><init>(Landroid/os/Handler;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 331
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0xf

    invoke-virtual {v3, v4, v5, v1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v1

    if-eqz v1, :cond_30

    .line 332
    return-void

    .line 334
    :cond_30
    const-string v1, "scheduler still busy, starting the job anyway"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_35
    .catchall {:try_start_2 .. :try_end_35} :catchall_36

    .line 341
    goto :goto_43

    .line 335
    :catchall_36
    move-exception v1

    .line 336
    const-string v2, "cannot reach the scheduler queue; waiting instead"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 338
    const-wide/16 v0, 0xbb8

    :try_start_3e
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_41
    .catch Ljava/lang/InterruptedException; {:try_start_3e .. :try_end_41} :catch_42

    .line 340
    goto :goto_43

    .line 339
    :catch_42
    move-exception v0

    .line 342
    :goto_43
    return-void
.end method
