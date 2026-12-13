.class public final Ldev/android/dynamicisland/settings/UserRules;
.super Ljava/lang/Object;
.source "UserRules.java"


# static fields
.field static final LABEL_LANGUAGE:Ljava/lang/String; = "en"

.field private static final LABEL_LANGUAGES:[Ljava/lang/String;

.field static final MAX_STAGE:I = 0x9


# instance fields
.field private root:Lorg/json/JSONObject;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 19
    const-string v0, "en"

    const-string v1, "ko"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/settings/UserRules;->LABEL_LANGUAGES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Lorg/json/JSONObject;)V
    .registers 2

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Ldev/android/dynamicisland/settings/UserRules;->root:Lorg/json/JSONObject;

    .line 26
    invoke-direct {p0}, Ldev/android/dynamicisland/settings/UserRules;->dropJunk()V

    .line 27
    return-void
.end method

.method private static addUnique(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 444
    :try_start_0
    invoke-static {p0, p1}, Ldev/android/dynamicisland/settings/UserRules;->array(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 445
    const/4 p1, 0x0

    :goto_5
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge p1, v0, :cond_19

    .line 446
    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 447
    return-void

    .line 445
    :cond_16
    add-int/lit8 p1, p1, 0x1

    goto :goto_5

    .line 450
    :cond_19
    invoke-virtual {p0, p2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_1c
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_1c} :catch_1e

    .line 453
    nop

    .line 454
    return-void

    .line 451
    :catch_1e
    move-exception p0

    .line 452
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static array(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 434
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 435
    if-nez v0, :cond_e

    .line 436
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 437
    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 439
    :cond_e
    return-object v0
.end method

.method private dropJunk()V
    .registers 12

    .line 31
    iget-object v0, p0, Ldev/android/dynamicisland/settings/UserRules;->root:Lorg/json/JSONObject;

    const-string v1, "smart_rules"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 32
    if-nez v0, :cond_10

    .line 33
    iget-object v0, p0, Ldev/android/dynamicisland/settings/UserRules;->root:Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 34
    return-void

    .line 36
    :cond_10
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 37
    const/4 v3, 0x0

    move v4, v3

    :goto_17
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_4f

    .line 38
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 39
    if-nez v5, :cond_24

    .line 40
    goto :goto_4c

    .line 42
    :cond_24
    const-string v6, "signals"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    .line 43
    if-eqz v7, :cond_49

    .line 44
    new-instance v8, Lorg/json/JSONArray;

    invoke-direct {v8}, Lorg/json/JSONArray;-><init>()V

    .line 45
    move v9, v3

    :goto_32
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v9, v10, :cond_44

    .line 46
    invoke-virtual {v7, v9}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    .line 47
    if-eqz v10, :cond_41

    .line 48
    invoke-virtual {v8, v10}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 45
    :cond_41
    add-int/lit8 v9, v9, 0x1

    goto :goto_32

    .line 52
    :cond_44
    :try_start_44
    invoke-virtual {v5, v6, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_47
    .catch Lorg/json/JSONException; {:try_start_44 .. :try_end_47} :catch_48

    .line 55
    goto :goto_49

    .line 53
    :catch_48
    move-exception v6

    .line 57
    :cond_49
    :goto_49
    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 37
    :goto_4c
    add-int/lit8 v4, v4, 0x1

    goto :goto_17

    .line 60
    :cond_4f
    :try_start_4f
    iget-object v0, p0, Ldev/android/dynamicisland/settings/UserRules;->root:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_54
    .catch Lorg/json/JSONException; {:try_start_4f .. :try_end_54} :catch_55

    .line 63
    goto :goto_56

    .line 61
    :catch_55
    move-exception v0

    .line 64
    :goto_56
    return-void
.end method

.method private find(Ljava/lang/String;Z)Lorg/json/JSONObject;
    .registers 8

    .line 342
    iget-object v0, p0, Ldev/android/dynamicisland/settings/UserRules;->root:Lorg/json/JSONObject;

    const-string v1, "smart_rules"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 343
    const/4 v2, 0x0

    :goto_9
    const-string v3, "id"

    if-eqz v0, :cond_29

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v2, v4, :cond_29

    .line 344
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_26

    .line 345
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1

    .line 343
    :cond_26
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 348
    :cond_29
    if-nez p2, :cond_2d

    .line 349
    const/4 p1, 0x0

    return-object p1

    .line 352
    :cond_2d
    if-nez v0, :cond_39

    .line 353
    :try_start_2f
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 354
    iget-object p2, p0, Ldev/android/dynamicisland/settings/UserRules;->root:Lorg/json/JSONObject;

    invoke-virtual {p2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 356
    :cond_39
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p2, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 357
    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_45
    .catch Lorg/json/JSONException; {:try_start_2f .. :try_end_45} :catch_46

    .line 358
    return-object p1

    .line 359
    :catch_46
    move-exception p1

    .line 360
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method private labelsFor(Ljava/lang/String;Ljava/lang/String;Z)Lorg/json/JSONObject;
    .registers 7

    .line 370
    const-string v0, "status_labels"

    :try_start_2
    iget-object v1, p0, Ldev/android/dynamicisland/settings/UserRules;->root:Lorg/json/JSONObject;

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 371
    if-nez v1, :cond_16

    if-eqz p3, :cond_16

    .line 372
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 373
    iget-object v2, p0, Ldev/android/dynamicisland/settings/UserRules;->root:Lorg/json/JSONObject;

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 375
    :cond_16
    const/4 v0, 0x0

    if-nez v1, :cond_1b

    move-object v2, v0

    goto :goto_1f

    :cond_1b
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 376
    :goto_1f
    if-nez v2, :cond_2b

    if-eqz p3, :cond_2b

    .line 377
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 378
    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 380
    :cond_2b
    if-nez v2, :cond_2e

    goto :goto_32

    :cond_2e
    invoke-virtual {v2, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 381
    :goto_32
    if-nez v0, :cond_3e

    if-eqz p3, :cond_3e

    .line 382
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 383
    invoke-virtual {v2, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3e
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_3e} :catch_3f

    .line 385
    :cond_3e
    return-object v0

    .line 386
    :catch_3f
    move-exception p1

    .line 387
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method private labelsOf(Ljava/lang/String;Z)Lorg/json/JSONObject;
    .registers 4

    .line 365
    const-string v0, "en"

    invoke-direct {p0, p1, v0, p2}, Ldev/android/dynamicisland/settings/UserRules;->labelsFor(Ljava/lang/String;Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public static parse(Ljava/lang/String;)Ldev/android/dynamicisland/settings/UserRules;
    .registers 3

    .line 69
    if-eqz p0, :cond_19

    :try_start_2
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_19

    .line 70
    new-instance v0, Ldev/android/dynamicisland/settings/UserRules;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ldev/android/dynamicisland/settings/UserRules;-><init>(Lorg/json/JSONObject;)V
    :try_end_16
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_16} :catch_17

    return-object v0

    .line 72
    :catch_17
    move-exception p0

    goto :goto_1a

    .line 74
    :cond_19
    nop

    .line 75
    :goto_1a
    new-instance p0, Ldev/android/dynamicisland/settings/UserRules;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-direct {p0, v0}, Ldev/android/dynamicisland/settings/UserRules;-><init>(Lorg/json/JSONObject;)V

    return-object p0
.end method

.method private static removeFrom(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 457
    if-nez p0, :cond_4

    const/4 v0, 0x0

    goto :goto_8

    :cond_4
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 458
    :goto_8
    if-nez v0, :cond_b

    .line 459
    return-void

    .line 461
    :cond_b
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 462
    const/4 v2, 0x0

    :goto_11
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_2b

    .line 463
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_28

    .line 464
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 462
    :cond_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 468
    :cond_2b
    :try_start_2b
    invoke-virtual {p0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2e
    .catch Lorg/json/JSONException; {:try_start_2b .. :try_end_2e} :catch_30

    .line 471
    nop

    .line 472
    return-void

    .line 469
    :catch_30
    move-exception p0

    .line 470
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private setKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5

    .line 202
    if-nez p3, :cond_10

    .line 203
    const/4 p3, 0x0

    :try_start_3
    invoke-direct {p0, p1, p3}, Ldev/android/dynamicisland/settings/UserRules;->find(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p3

    .line 204
    if-eqz p3, :cond_f

    .line 205
    invoke-virtual {p3, p2}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 206
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/UserRules;->tidy(Ljava/lang/String;)V

    .line 208
    :cond_f
    goto :goto_18

    .line 209
    :cond_10
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Ldev/android/dynamicisland/settings/UserRules;->find(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_18
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_18} :catch_1a

    .line 213
    :goto_18
    nop

    .line 214
    return-void

    .line 211
    :catch_1a
    move-exception p1

    .line 212
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method public static slug(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 90
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_16
    if-ge v3, v1, :cond_3e

    aget-char v4, p0, v3

    .line 91
    invoke-static {v4}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v5

    if-eqz v5, :cond_24

    .line 92
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_3b

    .line 93
    :cond_24
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_3b

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v4

    const/16 v5, 0x5f

    if-eq v4, v5, :cond_3b

    .line 94
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 90
    :cond_3b
    :goto_3b
    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    .line 97
    :cond_3e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 98
    :goto_42
    const-string v0, "_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_55

    .line 99
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_42

    .line 101
    :cond_55
    return-object p0
.end method

.method private static strings(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 475
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 476
    if-nez p0, :cond_9

    const/4 p0, 0x0

    goto :goto_d

    :cond_9
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 477
    :goto_d
    const/4 p1, 0x0

    :goto_e
    if-eqz p0, :cond_20

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge p1, v1, :cond_20

    .line 478
    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 477
    add-int/lit8 p1, p1, 0x1

    goto :goto_e

    .line 480
    :cond_20
    return-object v0
.end method

.method private tidy(Ljava/lang/String;)V
    .registers 10

    .line 393
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ldev/android/dynamicisland/settings/UserRules;->find(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    .line 394
    invoke-direct {p0, p1, v0}, Ldev/android/dynamicisland/settings/UserRules;->labelsOf(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v2

    .line 395
    const-string v3, "ko"

    invoke-direct {p0, p1, v3, v0}, Ldev/android/dynamicisland/settings/UserRules;->labelsFor(Ljava/lang/String;Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v3

    .line 396
    const/4 v4, 0x1

    if-eqz v2, :cond_18

    invoke-virtual {v2}, Lorg/json/JSONObject;->length()I

    move-result v2

    if-nez v2, :cond_21

    :cond_18
    if-eqz v3, :cond_23

    invoke-virtual {v3}, Lorg/json/JSONObject;->length()I

    move-result v2

    if-nez v2, :cond_21

    goto :goto_23

    :cond_21
    move v2, v0

    goto :goto_24

    :cond_23
    :goto_23
    move v2, v4

    .line 397
    :goto_24
    if-eqz v1, :cond_74

    .line 398
    const-string v3, "exclude_patterns"

    const-string v5, "text_triggers"

    const-string v6, "signals"

    const-string v7, "package_hints"

    filled-new-array {v6, v7, v3, v5}, [Ljava/lang/String;

    move-result-object v3

    move v5, v0

    :goto_33
    const/4 v6, 0x4

    if-ge v5, v6, :cond_4a

    aget-object v6, v3, v5

    .line 399
    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    .line 400
    if-eqz v7, :cond_47

    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-nez v7, :cond_47

    .line 401
    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 398
    :cond_47
    add-int/lit8 v5, v5, 0x1

    goto :goto_33

    .line 404
    :cond_4a
    nop

    .line 405
    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    .line 406
    :goto_4f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6d

    .line 407
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 408
    const-string v5, "id"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6c

    const-string v5, "max_stage"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6c

    .line 409
    move v4, v0

    .line 411
    :cond_6c
    goto :goto_4f

    .line 412
    :cond_6d
    if-eqz v4, :cond_74

    if-eqz v2, :cond_74

    .line 413
    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/settings/UserRules;->remove(Ljava/lang/String;)V

    .line 416
    :cond_74
    if-eqz v2, :cond_ad

    iget-object v1, p0, Ldev/android/dynamicisland/settings/UserRules;->root:Lorg/json/JSONObject;

    const-string v2, "status_labels"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_ad

    .line 417
    iget-object v1, p0, Ldev/android/dynamicisland/settings/UserRules;->root:Lorg/json/JSONObject;

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 418
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 419
    if-eqz v3, :cond_a2

    .line 420
    sget-object v4, Ldev/android/dynamicisland/settings/UserRules;->LABEL_LANGUAGES:[Ljava/lang/String;

    array-length v5, v4

    :goto_8f
    if-ge v0, v5, :cond_99

    aget-object v6, v4, v0

    .line 421
    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 420
    add-int/lit8 v0, v0, 0x1

    goto :goto_8f

    .line 423
    :cond_99
    invoke-virtual {v3}, Lorg/json/JSONObject;->length()I

    move-result v0

    if-nez v0, :cond_a2

    .line 424
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 427
    :cond_a2
    invoke-virtual {v1}, Lorg/json/JSONObject;->length()I

    move-result p1

    if-nez p1, :cond_ad

    .line 428
    iget-object p1, p0, Ldev/android/dynamicisland/settings/UserRules;->root:Lorg/json/JSONObject;

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 431
    :cond_ad
    return-void
.end method


# virtual methods
.method public addExclude(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 226
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Ldev/android/dynamicisland/settings/UserRules;->find(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "exclude_patterns"

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, v0, p2}, Ldev/android/dynamicisland/settings/UserRules;->addUnique(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    return-void
.end method

.method public addPackage(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 217
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Ldev/android/dynamicisland/settings/UserRules;->find(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "package_hints"

    invoke-static {p1, v0, p2}, Ldev/android/dynamicisland/settings/UserRules;->addUnique(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    .line 218
    return-void
.end method

.method public addSignal(Ljava/lang/String;ILjava/lang/String;)V
    .registers 5

    .line 235
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Ldev/android/dynamicisland/settings/UserRules;->addSignal(Ljava/lang/String;ILjava/lang/String;I)V

    .line 236
    return-void
.end method

.method public addSignal(Ljava/lang/String;ILjava/lang/String;I)V
    .registers 10

    .line 240
    const-string v0, "max_stage"

    const/4 v1, 0x1

    invoke-direct {p0, p1, v1}, Ldev/android/dynamicisland/settings/UserRules;->find(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v2

    .line 241
    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/settings/UserRules;->signals(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_34

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/Object;

    .line 242
    const/4 v4, 0x0

    aget-object v4, v3, v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, p2, :cond_33

    aget-object v3, v3, v1

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_33

    .line 243
    return-void

    .line 245
    :cond_33
    goto :goto_f

    .line 247
    :cond_34
    :try_start_34
    const-string p1, "signals"

    invoke-static {v2, p1}, Ldev/android/dynamicisland/settings/UserRules;->array(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 248
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "stage"

    invoke-virtual {v3, v4, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "pattern"

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v3, v4, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p3

    .line 249
    if-lez p4, :cond_56

    .line 250
    const-string v3, "percent_group"

    invoke-virtual {p3, v3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 252
    :cond_56
    invoke-virtual {p1, p3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 253
    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v2, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_64
    .catch Lorg/json/JSONException; {:try_start_34 .. :try_end_64} :catch_66

    .line 256
    nop

    .line 257
    return-void

    .line 254
    :catch_66
    move-exception p1

    .line 255
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method public addTrigger(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 192
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Ldev/android/dynamicisland/settings/UserRules;->find(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "text_triggers"

    invoke-static {p1, v0, p2}, Ldev/android/dynamicisland/settings/UserRules;->addUnique(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    .line 193
    return-void
.end method

.method public create(Ljava/lang/String;)V
    .registers 3

    .line 308
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Ldev/android/dynamicisland/settings/UserRules;->find(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 309
    return-void
.end method

.method public excludes(Ljava/lang/String;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 124
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ldev/android/dynamicisland/settings/UserRules;->find(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "exclude_patterns"

    invoke-static {p1, v0}, Ldev/android/dynamicisland/settings/UserRules;->strings(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public flag(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 4

    .line 159
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ldev/android/dynamicisland/settings/UserRules;->find(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    .line 160
    if-eqz p1, :cond_17

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_17

    :cond_e
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    goto :goto_18

    :cond_17
    :goto_17
    const/4 p1, 0x0

    :goto_18
    return-object p1
.end method

.method public has(Ljava/lang/String;)Z
    .registers 3

    .line 116
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ldev/android/dynamicisland/settings/UserRules;->find(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_8

    const/4 v0, 0x1

    :cond_8
    return v0
.end method

.method public isEmpty()Z
    .registers 4

    .line 84
    iget-object v0, p0, Ldev/android/dynamicisland/settings/UserRules;->root:Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->length()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_29

    iget-object v0, p0, Ldev/android/dynamicisland/settings/UserRules;->root:Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->length()I

    move-result v0

    if-ne v0, v1, :cond_28

    iget-object v0, p0, Ldev/android/dynamicisland/settings/UserRules;->root:Lorg/json/JSONObject;

    const-string v2, "smart_rules"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_28

    iget-object v0, p0, Ldev/android/dynamicisland/settings/UserRules;->root:Lorg/json/JSONObject;

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_28

    goto :goto_29

    :cond_28
    const/4 v1, 0x0

    :cond_29
    :goto_29
    return v1
.end method

.method public label(Ljava/lang/String;I)Ljava/lang/String;
    .registers 5

    .line 147
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ldev/android/dynamicisland/settings/UserRules;->labelsOf(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    .line 148
    const/4 v0, 0x0

    if-nez p1, :cond_9

    :cond_8
    goto :goto_1b

    :cond_9
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1b
    return-object v0
.end method

.method public maxStage(Ljava/lang/String;)I
    .registers 4

    .line 141
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ldev/android/dynamicisland/settings/UserRules;->find(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    .line 142
    if-nez p1, :cond_8

    goto :goto_e

    :cond_8
    const-string v1, "max_stage"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    :goto_e
    return v0
.end method

.method public number(Ljava/lang/String;Ljava/lang/String;)I
    .registers 4

    .line 153
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ldev/android/dynamicisland/settings/UserRules;->find(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    .line 154
    if-nez p1, :cond_8

    goto :goto_c

    :cond_8
    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    :goto_c
    return v0
.end method

.method public packages(Ljava/lang/String;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 120
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ldev/android/dynamicisland/settings/UserRules;->find(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "package_hints"

    invoke-static {p1, v0}, Ldev/android/dynamicisland/settings/UserRules;->strings(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public remove(Ljava/lang/String;)V
    .registers 8

    .line 313
    iget-object v0, p0, Ldev/android/dynamicisland/settings/UserRules;->root:Lorg/json/JSONObject;

    const-string v1, "smart_rules"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 314
    if-eqz v0, :cond_3d

    .line 315
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 316
    const/4 v3, 0x0

    :goto_10
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_30

    .line 317
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "id"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2d

    .line 318
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 316
    :cond_2d
    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    .line 322
    :cond_30
    :try_start_30
    iget-object v0, p0, Ldev/android/dynamicisland/settings/UserRules;->root:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_35
    .catch Lorg/json/JSONException; {:try_start_30 .. :try_end_35} :catch_36

    .line 325
    goto :goto_3d

    .line 323
    :catch_36
    move-exception p1

    .line 324
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 327
    :cond_3d
    :goto_3d
    iget-object v0, p0, Ldev/android/dynamicisland/settings/UserRules;->root:Lorg/json/JSONObject;

    const-string v2, "status_labels"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 328
    if-eqz v0, :cond_55

    .line 329
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 330
    invoke-virtual {v0}, Lorg/json/JSONObject;->length()I

    move-result p1

    if-nez p1, :cond_55

    .line 331
    iget-object p1, p0, Ldev/android/dynamicisland/settings/UserRules;->root:Lorg/json/JSONObject;

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 334
    :cond_55
    iget-object p1, p0, Ldev/android/dynamicisland/settings/UserRules;->root:Lorg/json/JSONObject;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_6e

    iget-object p1, p0, Ldev/android/dynamicisland/settings/UserRules;->root:Lorg/json/JSONObject;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-nez p1, :cond_6e

    .line 335
    iget-object p1, p0, Ldev/android/dynamicisland/settings/UserRules;->root:Lorg/json/JSONObject;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 337
    :cond_6e
    return-void
.end method

.method public removeExclude(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 230
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ldev/android/dynamicisland/settings/UserRules;->find(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "exclude_patterns"

    invoke-static {v0, v1, p2}, Ldev/android/dynamicisland/settings/UserRules;->removeFrom(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    .line 231
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/UserRules;->tidy(Ljava/lang/String;)V

    .line 232
    return-void
.end method

.method public removePackage(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 221
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ldev/android/dynamicisland/settings/UserRules;->find(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "package_hints"

    invoke-static {v0, v1, p2}, Ldev/android/dynamicisland/settings/UserRules;->removeFrom(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    .line 222
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/UserRules;->tidy(Ljava/lang/String;)V

    .line 223
    return-void
.end method

.method public removeSignal(Ljava/lang/String;ILjava/lang/String;)V
    .registers 11

    .line 260
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ldev/android/dynamicisland/settings/UserRules;->find(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    .line 261
    const-string v2, "signals"

    if-nez v1, :cond_b

    const/4 v3, 0x0

    goto :goto_f

    :cond_b
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 262
    :goto_f
    if-nez v3, :cond_12

    .line 263
    return-void

    .line 265
    :cond_12
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    .line 266
    nop

    :goto_18
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v0, v5, :cond_3c

    .line 267
    invoke-virtual {v3, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 268
    const-string v6, "stage"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    if-ne v6, p2, :cond_36

    const-string v6, "pattern"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_39

    .line 269
    :cond_36
    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 266
    :cond_39
    add-int/lit8 v0, v0, 0x1

    goto :goto_18

    .line 273
    :cond_3c
    :try_start_3c
    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3f
    .catch Lorg/json/JSONException; {:try_start_3c .. :try_end_3f} :catch_44

    .line 276
    nop

    .line 277
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/UserRules;->tidy(Ljava/lang/String;)V

    .line 278
    return-void

    .line 274
    :catch_44
    move-exception p1

    .line 275
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method public removeTrigger(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 196
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ldev/android/dynamicisland/settings/UserRules;->find(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "text_triggers"

    invoke-static {v0, v1, p2}, Ldev/android/dynamicisland/settings/UserRules;->removeFrom(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    .line 197
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/UserRules;->tidy(Ljava/lang/String;)V

    .line 198
    return-void
.end method

.method public ruleIds()Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 107
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 108
    iget-object v1, p0, Ldev/android/dynamicisland/settings/UserRules;->root:Lorg/json/JSONObject;

    const-string v2, "smart_rules"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 109
    const/4 v2, 0x0

    :goto_e
    if-eqz v1, :cond_26

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_26

    .line 110
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "id"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 109
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 112
    :cond_26
    return-object v0
.end method

.method public setFlag(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V
    .registers 4

    .line 183
    invoke-direct {p0, p1, p2, p3}, Ldev/android/dynamicisland/settings/UserRules;->setKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 184
    return-void
.end method

.method public setLabel(Ljava/lang/String;ILjava/lang/String;)V
    .registers 10

    .line 283
    :try_start_0
    sget-object v0, Ldev/android/dynamicisland/settings/UserRules;->LABEL_LANGUAGES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_30

    aget-object v3, v0, v2

    .line 284
    const/4 v4, 0x1

    invoke-direct {p0, p1, v3, v4}, Ldev/android/dynamicisland/settings/UserRules;->labelsFor(Ljava/lang/String;Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v3

    .line 285
    if-eqz p3, :cond_26

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1a

    goto :goto_26

    .line 288
    :cond_1a
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2d

    .line 286
    :cond_26
    :goto_26
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 283
    :goto_2d
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 291
    :cond_30
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/UserRules;->tidy(Ljava/lang/String;)V
    :try_end_33
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_33} :catch_35

    .line 294
    nop

    .line 295
    return-void

    .line 292
    :catch_35
    move-exception p1

    .line 293
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method public setMaxStage(Ljava/lang/String;I)V
    .registers 6

    .line 300
    const/4 v0, 0x1

    :try_start_1
    invoke-direct {p0, p1, v0}, Ldev/android/dynamicisland/settings/UserRules;->find(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "max_stage"

    const/16 v2, 0x9

    invoke-static {v2, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {p1, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_14
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_14} :catch_16

    .line 303
    nop

    .line 304
    return-void

    .line 301
    :catch_16
    move-exception p1

    .line 302
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method public setNumber(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 4

    .line 178
    if-lez p3, :cond_7

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    goto :goto_8

    :cond_7
    const/4 p3, 0x0

    :goto_8
    invoke-direct {p0, p1, p2, p3}, Ldev/android/dynamicisland/settings/UserRules;->setKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 179
    return-void
.end method

.method public setText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 188
    if-eqz p3, :cond_12

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_12

    :cond_d
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    goto :goto_13

    :cond_12
    :goto_12
    const/4 p3, 0x0

    :goto_13
    invoke-direct {p0, p1, p2, p3}, Ldev/android/dynamicisland/settings/UserRules;->setKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 189
    return-void
.end method

.method public signals(Ljava/lang/String;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 129
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 130
    const/4 v1, 0x0

    invoke-direct {p0, p1, v1}, Ldev/android/dynamicisland/settings/UserRules;->find(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    .line 131
    if-nez p1, :cond_e

    const/4 p1, 0x0

    goto :goto_14

    :cond_e
    const-string v2, "signals"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 132
    :goto_14
    move v2, v1

    :goto_15
    if-eqz p1, :cond_45

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_45

    .line 133
    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 134
    const-string v4, "stage"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "pattern"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "percent_group"

    invoke-virtual {v3, v6, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v4, v5, v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 132
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    .line 136
    :cond_45
    return-object v0
.end method

.method public text(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 165
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ldev/android/dynamicisland/settings/UserRules;->find(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    .line 166
    const-string v0, ""

    if-nez p1, :cond_a

    goto :goto_e

    :cond_a
    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 167
    :goto_e
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_15

    const/4 v0, 0x0

    :cond_15
    return-object v0
.end method

.method public toJson()Ljava/lang/String;
    .registers 2

    .line 80
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/UserRules;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    goto :goto_e

    :cond_8
    iget-object v0, p0, Ldev/android/dynamicisland/settings/UserRules;->root:Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_e
    return-object v0
.end method

.method public triggers(Ljava/lang/String;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 171
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ldev/android/dynamicisland/settings/UserRules;->find(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "text_triggers"

    invoke-static {p1, v0}, Ldev/android/dynamicisland/settings/UserRules;->strings(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
