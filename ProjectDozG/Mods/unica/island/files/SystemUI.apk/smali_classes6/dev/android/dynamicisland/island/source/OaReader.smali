.class final Ldev/android/dynamicisland/island/source/OaReader;
.super Ljava/lang/Object;
.source "OaReader.java"


# static fields
.field static final HELPER:Ljava/lang/String; = "com.android.systemui.statusbar.phone.ongoingactivity.OngoingActivityDataHelper"

.field private static final HIDDEN:Ljava/lang/String; = "hiddenOngoingActivityDataList"

.field private static final SHOWING:Ljava/lang/String; = "mOngoingActivityLists"


# instance fields
.field private final helper:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/ClassLoader;)V
    .registers 3

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    const-string v0, "com.android.systemui.statusbar.phone.ongoingactivity.OngoingActivityDataHelper"

    invoke-static {v0, p1}, Ldev/android/dynamicisland/xposed/Refl;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    iput-object p1, p0, Ldev/android/dynamicisland/island/source/OaReader;->helper:Ljava/lang/Class;

    .line 26
    return-void
.end method


# virtual methods
.method activities()Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 54
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 55
    const-string v1, "mOngoingActivityLists"

    const-string v2, "hiddenOngoingActivityDataList"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    :goto_e
    const/4 v3, 0x2

    if-ge v2, v3, :cond_25

    aget-object v3, v1, v2

    .line 56
    iget-object v4, p0, Ldev/android/dynamicisland/island/source/OaReader;->helper:Ljava/lang/Class;

    invoke-static {v4, v3}, Ldev/android/dynamicisland/xposed/Refl;->getStatic(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 57
    instance-of v4, v3, Ljava/util/List;

    if-eqz v4, :cond_22

    .line 58
    check-cast v3, Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 55
    :cond_22
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 61
    :cond_25
    return-object v0
.end method

.method available()Z
    .registers 2

    .line 29
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaReader;->helper:Ljava/lang/Class;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method findByNotificationKey(Ljava/lang/String;)Ljava/lang/Object;
    .registers 5

    .line 66
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/source/OaReader;->activities()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 67
    if-eqz v1, :cond_21

    const-string v2, "mNotiID"

    invoke-static {v1, v2}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    .line 68
    return-object v1

    .line 70
    :cond_21
    goto :goto_8

    .line 71
    :cond_22
    const/4 p1, 0x0

    return-object p1
.end method

.method foregroundPackage()Ljava/lang/String;
    .registers 3

    .line 34
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaReader;->helper:Ljava/lang/Class;

    const-string v1, "baseActivityComponentName"

    invoke-static {v0, v1}, Ldev/android/dynamicisland/xposed/Refl;->getStatic(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 35
    instance-of v1, v0, Landroid/content/ComponentName;

    if-eqz v1, :cond_13

    check-cast v0, Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    return-object v0
.end method

.method nowBarOnly(Ljava/lang/String;)Ljava/lang/Object;
    .registers 4

    .line 76
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaReader;->helper:Ljava/lang/Class;

    const-string v1, "onlyShownNowbarItemMap"

    invoke-static {v0, v1}, Ldev/android/dynamicisland/xposed/Refl;->getStatic(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 77
    instance-of v1, v0, Ljava/util/Map;

    if-eqz v1, :cond_13

    .line 78
    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 80
    :cond_13
    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/source/OaReader;->findByNotificationKey(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method pipPackages()Ljava/util/Set;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 40
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 41
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/OaReader;->helper:Ljava/lang/Class;

    const-string v2, "pipEnabledComponentNameList"

    invoke-static {v1, v2}, Ldev/android/dynamicisland/xposed/Refl;->getStatic(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 42
    instance-of v2, v1, Ljava/util/Collection;

    if-eqz v2, :cond_2f

    .line 43
    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_17
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 44
    instance-of v3, v2, Landroid/content/ComponentName;

    if-eqz v3, :cond_2e

    .line 45
    check-cast v2, Landroid/content/ComponentName;

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 47
    :cond_2e
    goto :goto_17

    .line 49
    :cond_2f
    return-object v0
.end method
