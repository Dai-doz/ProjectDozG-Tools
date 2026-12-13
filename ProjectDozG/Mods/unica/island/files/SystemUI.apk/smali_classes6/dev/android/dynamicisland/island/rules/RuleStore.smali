.class public final Ldev/android/dynamicisland/island/rules/RuleStore;
.super Ljava/lang/Object;
.source "RuleStore.java"


# static fields
.field private static final BUILTIN:[Ljava/lang/String;

.field private static final LOCK:Ljava/lang/Object;

.field private static volatile built:Z

.field private static volatile builtFor:I

.field private static volatile current:Ldev/android/dynamicisland/island/rules/RuleDictionary;

.field private static volatile forTesting:Ldev/android/dynamicisland/island/rules/RuleDictionary;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 16
    const-string v0, "/dev/android/dynamicisland/rules/builtin-ko.json"

    const-string v1, "/dev/android/dynamicisland/rules/builtin-en.json"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/rules/RuleStore;->BUILTIN:[Ljava/lang/String;

    .line 18
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ldev/android/dynamicisland/island/rules/RuleStore;->LOCK:Ljava/lang/Object;

    .line 19
    invoke-static {}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->empty()Ldev/android/dynamicisland/island/rules/RuleDictionary;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/rules/RuleStore;->current:Ldev/android/dynamicisland/island/rules/RuleDictionary;

    .line 20
    const/4 v0, 0x0

    sput v0, Ldev/android/dynamicisland/island/rules/RuleStore;->builtFor:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    return-void
.end method

.method public static build(Ldev/android/dynamicisland/island/rules/RuleConfig;)Ldev/android/dynamicisland/island/rules/RuleDictionary;
    .registers 8

    .line 48
    invoke-static {}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->empty()Ldev/android/dynamicisland/island/rules/RuleDictionary;

    move-result-object v0

    .line 50
    sget-object v1, Ldev/android/dynamicisland/island/rules/RuleStore;->BUILTIN:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_8
    if-ge v3, v2, :cond_3a

    aget-object v4, v1, v3

    .line 51
    invoke-static {v4}, Ldev/android/dynamicisland/island/rules/RuleStore;->readResource(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->fromJson(Ljava/lang/String;)Ldev/android/dynamicisland/island/rules/RuleDictionary;

    move-result-object v5

    .line 52
    if-eqz v5, :cond_1b

    .line 53
    invoke-virtual {v0, v5}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->mergedWith(Ldev/android/dynamicisland/island/rules/RuleDictionary;)Ldev/android/dynamicisland/island/rules/RuleDictionary;

    move-result-object v0

    goto :goto_37

    .line 55
    :cond_1b
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "rule file "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " could not be loaded"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ldev/android/dynamicisland/xposed/XLog;->i(Ljava/lang/String;)V

    .line 50
    :goto_37
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 58
    :cond_3a
    iget-object v1, p0, Ldev/android/dynamicisland/island/rules/RuleConfig;->custom:Ljava/lang/String;

    invoke-static {v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->fromJson(Ljava/lang/String;)Ldev/android/dynamicisland/island/rules/RuleDictionary;

    move-result-object v1

    .line 59
    if-nez v1, :cond_43

    goto :goto_47

    :cond_43
    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->mergedWith(Ldev/android/dynamicisland/island/rules/RuleDictionary;)Ldev/android/dynamicisland/island/rules/RuleDictionary;

    move-result-object v0

    :goto_47
    iget-object p0, p0, Ldev/android/dynamicisland/island/rules/RuleConfig;->disabled:Ljava/util/Set;

    invoke-virtual {v0, p0}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->without(Ljava/util/Set;)Ldev/android/dynamicisland/island/rules/RuleDictionary;

    move-result-object p0

    return-object p0
.end method

.method public static current()Ldev/android/dynamicisland/island/rules/RuleDictionary;
    .registers 4

    .line 29
    sget-object v0, Ldev/android/dynamicisland/island/rules/RuleStore;->forTesting:Ldev/android/dynamicisland/island/rules/RuleDictionary;

    .line 30
    if-eqz v0, :cond_5

    .line 31
    return-object v0

    .line 33
    :cond_5
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->rulesConfig()Ldev/android/dynamicisland/island/rules/RuleConfig;

    move-result-object v0

    .line 34
    sget-boolean v1, Ldev/android/dynamicisland/island/rules/RuleStore;->built:Z

    if-eqz v1, :cond_13

    sget v1, Ldev/android/dynamicisland/island/rules/RuleStore;->builtFor:I

    iget v2, v0, Ldev/android/dynamicisland/island/rules/RuleConfig;->revision:I

    if-eq v1, v2, :cond_2e

    .line 35
    :cond_13
    sget-object v1, Ldev/android/dynamicisland/island/rules/RuleStore;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 36
    :try_start_16
    sget-boolean v2, Ldev/android/dynamicisland/island/rules/RuleStore;->built:Z

    if-eqz v2, :cond_20

    sget v2, Ldev/android/dynamicisland/island/rules/RuleStore;->builtFor:I

    iget v3, v0, Ldev/android/dynamicisland/island/rules/RuleConfig;->revision:I

    if-eq v2, v3, :cond_2d

    .line 37
    :cond_20
    invoke-static {v0}, Ldev/android/dynamicisland/island/rules/RuleStore;->build(Ldev/android/dynamicisland/island/rules/RuleConfig;)Ldev/android/dynamicisland/island/rules/RuleDictionary;

    move-result-object v2

    sput-object v2, Ldev/android/dynamicisland/island/rules/RuleStore;->current:Ldev/android/dynamicisland/island/rules/RuleDictionary;

    .line 38
    iget v0, v0, Ldev/android/dynamicisland/island/rules/RuleConfig;->revision:I

    sput v0, Ldev/android/dynamicisland/island/rules/RuleStore;->builtFor:I

    .line 39
    const/4 v0, 0x1

    sput-boolean v0, Ldev/android/dynamicisland/island/rules/RuleStore;->built:Z

    .line 41
    :cond_2d
    monitor-exit v1
    :try_end_2e
    .catchall {:try_start_16 .. :try_end_2e} :catchall_31

    .line 43
    :cond_2e
    sget-object v0, Ldev/android/dynamicisland/island/rules/RuleStore;->current:Ldev/android/dynamicisland/island/rules/RuleDictionary;

    return-object v0

    .line 41
    :catchall_31
    move-exception v0

    :try_start_32
    monitor-exit v1
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_31

    throw v0
.end method

.method private static readResource(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 63
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Ldev/android/dynamicisland/island/rules/BuiltinRules;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 64
    if-nez p0, :cond_e

    .line 65
    nop

    .line 73
    if-eqz p0, :cond_d

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_d} :catch_3e

    .line 65
    :cond_d
    return-object v0

    .line 67
    :cond_e
    :try_start_e
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 68
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 69
    :goto_17
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-ltz v3, :cond_22

    .line 70
    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_17

    .line 72
    :cond_22
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_2c
    .catchall {:try_start_e .. :try_end_2c} :catchall_32

    .line 73
    if-eqz p0, :cond_31

    :try_start_2e
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_31} :catch_3e

    .line 72
    :cond_31
    return-object v1

    .line 63
    :catchall_32
    move-exception v1

    if-eqz p0, :cond_3d

    :try_start_35
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_39

    goto :goto_3d

    :catchall_39
    move-exception p0

    :try_start_3a
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3d
    :goto_3d
    throw v1
    :try_end_3e
    .catch Ljava/io/IOException; {:try_start_3a .. :try_end_3e} :catch_3e

    .line 73
    :catch_3e
    move-exception p0

    .line 74
    return-object v0
.end method

.method static reset()V
    .registers 2

    .line 85
    sget-object v0, Ldev/android/dynamicisland/island/rules/RuleStore;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 86
    const/4 v1, 0x0

    :try_start_4
    sput-boolean v1, Ldev/android/dynamicisland/island/rules/RuleStore;->built:Z

    .line 87
    invoke-static {}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->empty()Ldev/android/dynamicisland/island/rules/RuleDictionary;

    move-result-object v1

    sput-object v1, Ldev/android/dynamicisland/island/rules/RuleStore;->current:Ldev/android/dynamicisland/island/rules/RuleDictionary;

    .line 88
    monitor-exit v0

    .line 89
    return-void

    .line 88
    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_e

    throw v1
.end method

.method public static setForTesting(Ldev/android/dynamicisland/island/rules/RuleDictionary;)V
    .registers 1

    .line 80
    sput-object p0, Ldev/android/dynamicisland/island/rules/RuleStore;->forTesting:Ldev/android/dynamicisland/island/rules/RuleDictionary;

    .line 81
    return-void
.end method
