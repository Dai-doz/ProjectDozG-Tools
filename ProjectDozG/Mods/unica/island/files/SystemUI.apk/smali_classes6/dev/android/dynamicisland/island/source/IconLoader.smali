.class final Ldev/android/dynamicisland/island/source/IconLoader;
.super Ljava/lang/Object;
.source "IconLoader.java"


# static fields
.field private static final BRIDGE_CHANNEL_PREFIX:Ljava/lang/String; = "livebridge_"

.field private static final CACHE_SIZE:I = 0x40

.field private static final KAKAO_NAVI:Ljava/lang/String; = "com.locnall.KimGiSa"

.field private static final LABEL_SCAN_GAP_MS:J = 0xea60L


# instance fields
.field private final ctx:Landroid/content/Context;

.field private final failedResources:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private labelsScannedAt:J

.field private final packageByLabel:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final resourceIcons:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/drawable/Drawable$ConstantState;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/IconLoader;->resourceIcons:Landroid/util/LruCache;

    .line 35
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/IconLoader;->failedResources:Ljava/util/Set;

    .line 36
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/IconLoader;->packageByLabel:Ljava/util/Map;

    .line 37
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Ldev/android/dynamicisland/island/source/IconLoader;->labelsScannedAt:J

    .line 40
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/IconLoader;->ctx:Landroid/content/Context;

    .line 41
    return-void
.end method

.method private markFailed(Ljava/lang/String;)V
    .registers 3

    .line 92
    if-eqz p1, :cond_7

    .line 93
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/IconLoader;->failedResources:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 95
    :cond_7
    return-void
.end method

.method private packageForLabel(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 147
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/IconLoader;->packageByLabel:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 148
    if-eqz v0, :cond_b

    .line 149
    return-object v0

    .line 151
    :cond_b
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 152
    iget-wide v2, p0, Ldev/android/dynamicisland/island/source/IconLoader;->labelsScannedAt:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-ltz v2, :cond_24

    iget-wide v2, p0, Ldev/android/dynamicisland/island/source/IconLoader;->labelsScannedAt:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0xea60

    cmp-long v2, v2, v4

    if-gtz v2, :cond_24

    .line 153
    const/4 p1, 0x0

    return-object p1

    .line 155
    :cond_24
    iput-wide v0, p0, Ldev/android/dynamicisland/island/source/IconLoader;->labelsScannedAt:J

    .line 156
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/IconLoader;->packageByLabel:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 158
    :try_start_2b
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/IconLoader;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 159
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.category.LAUNCHER"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 160
    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_47
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_69

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ResolveInfo;

    .line 161
    iget-object v3, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v3, v0}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 162
    iget-object v4, p0, Ldev/android/dynamicisland/island/source/IconLoader;->packageByLabel:Ljava/util/Map;

    iget-object v2, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-interface {v4, v3, v2}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_68
    .catchall {:try_start_2b .. :try_end_68} :catchall_6a

    .line 163
    goto :goto_47

    .line 166
    :cond_69
    goto :goto_70

    .line 164
    :catchall_6a
    move-exception v0

    .line 165
    const-string v1, "app labels failed"

    invoke-static {v1, v0}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 167
    :goto_70
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/IconLoader;->packageByLabel:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method appIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 4

    .line 98
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 99
    return-object v0

    .line 102
    :cond_4
    :try_start_4
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/IconLoader;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_f

    return-object p1

    .line 103
    :catchall_f
    move-exception p1

    .line 104
    return-object v0
.end method

.method load(Landroid/graphics/drawable/Icon;)Landroid/graphics/drawable/Drawable;
    .registers 3

    .line 44
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Ldev/android/dynamicisland/island/source/IconLoader;->load(Landroid/graphics/drawable/Icon;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method load(Landroid/graphics/drawable/Icon;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 6

    .line 52
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 53
    return-object v0

    .line 55
    :cond_4
    nop

    .line 57
    :try_start_5
    invoke-virtual {p1}, Landroid/graphics/drawable/Icon;->getType()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_5e

    .line 58
    invoke-virtual {p1}, Landroid/graphics/drawable/Icon;->getResPackage()Ljava/lang/String;

    move-result-object v1

    .line 59
    if-eqz v1, :cond_1b

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_19

    goto :goto_1b

    :cond_19
    move-object p2, v1

    goto :goto_27

    .line 60
    :cond_1b
    :goto_1b
    if-nez p2, :cond_1e

    .line 61
    return-object v0

    .line 63
    :cond_1e
    invoke-virtual {p1}, Landroid/graphics/drawable/Icon;->getResId()I

    move-result p1

    invoke-static {p2, p1}, Landroid/graphics/drawable/Icon;->createWithResource(Ljava/lang/String;I)Landroid/graphics/drawable/Icon;

    move-result-object p1

    .line 64
    nop

    .line 66
    :goto_27
    invoke-virtual {p1}, Landroid/graphics/drawable/Icon;->getResId()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, "/"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2
    :try_end_42
    .catchall {:try_start_5 .. :try_end_42} :catchall_83

    .line 67
    :try_start_42
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/IconLoader;->failedResources:Ljava/util/Set;

    invoke-interface {v1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4b

    .line 68
    return-object v0

    .line 70
    :cond_4b
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/IconLoader;->resourceIcons:Landroid/util/LruCache;

    invoke-virtual {v1, p2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable$ConstantState;

    .line 71
    if-eqz v1, :cond_5f

    .line 72
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1

    .line 57
    :cond_5e
    move-object p2, v0

    .line 75
    :cond_5f
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/IconLoader;->ctx:Landroid/content/Context;

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Icon;->loadDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 76
    if-nez p1, :cond_6b

    .line 77
    invoke-direct {p0, p2}, Ldev/android/dynamicisland/island/source/IconLoader;->markFailed(Ljava/lang/String;)V

    .line 78
    return-object v0

    .line 80
    :cond_6b
    if-eqz p2, :cond_7c

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v1

    if-eqz v1, :cond_7c

    .line 81
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/IconLoader;->resourceIcons:Landroid/util/LruCache;

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v2

    invoke-virtual {v1, p2, v2}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    :cond_7c
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_80
    .catchall {:try_start_42 .. :try_end_80} :catchall_81

    return-object p1

    .line 84
    :catchall_81
    move-exception p1

    goto :goto_85

    :catchall_83
    move-exception p1

    move-object p2, v0

    .line 86
    :goto_85
    invoke-direct {p0, p2}, Ldev/android/dynamicisland/island/source/IconLoader;->markFailed(Ljava/lang/String;)V

    .line 87
    return-object v0
.end method

.method mirroredAppIcon(Ljava/lang/String;Landroid/app/Notification;)Landroid/graphics/drawable/Drawable;
    .registers 5

    .line 134
    const/4 v0, 0x0

    if-eqz p2, :cond_3c

    const-string v1, "com.locnall.KimGiSa"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c

    goto :goto_3c

    .line 137
    :cond_c
    invoke-virtual {p2}, Landroid/app/Notification;->getChannelId()Ljava/lang/String;

    move-result-object p1

    .line 138
    iget-object p2, p2, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v1, "android.subText"

    invoke-virtual {p2, v1}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p2

    .line 139
    if-eqz p1, :cond_3b

    const-string v1, "livebridge_"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3b

    if-eqz p2, :cond_3b

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-nez p1, :cond_2b

    goto :goto_3b

    .line 142
    :cond_2b
    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/source/IconLoader;->packageForLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 143
    if-nez p1, :cond_36

    goto :goto_3a

    :cond_36
    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/source/IconLoader;->appIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    :goto_3a
    return-object v0

    .line 140
    :cond_3b
    :goto_3b
    return-object v0

    .line 135
    :cond_3c
    :goto_3c
    return-object v0
.end method

.method profileBadge(I)Landroid/graphics/drawable/Drawable;
    .registers 8

    .line 110
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 111
    return-object v0

    .line 114
    :cond_4
    :try_start_4
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/IconLoader;->ctx:Landroid/content/Context;

    const-class v2, Landroid/os/UserManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/UserManager;

    .line 116
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v3, "isManagedProfile"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v3, v4}, Ldev/android/dynamicisland/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_38

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v4, "isPrivateProfile"

    new-array v5, v3, [Ljava/lang/Object;

    .line 117
    invoke-static {v1, v4, v5}, Ldev/android/dynamicisland/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_36

    goto :goto_38

    :cond_36
    move v1, v3

    goto :goto_39

    :cond_38
    :goto_38
    const/4 v1, 0x1

    .line 118
    :goto_39
    if-nez v1, :cond_3c

    .line 119
    return-object v0

    .line 121
    :cond_3c
    const-class v1, Landroid/os/UserHandle;

    const-string v2, "of"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, v2, p1}, Ldev/android/dynamicisland/xposed/Refl;->callStatic(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 122
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/IconLoader;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "getUserBadgeForDensityNoBackground"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {p1, v3}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, v2, p1}, Ldev/android/dynamicisland/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 123
    instance-of v1, p1, Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_6a

    check-cast p1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_6a
    .catchall {:try_start_4 .. :try_end_6a} :catchall_6b

    :cond_6a
    return-object v0

    .line 124
    :catchall_6b
    move-exception p1

    .line 125
    return-object v0
.end method
