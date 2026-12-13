.class final Ldev/android/dynamicisland/settings/GlobalPrefs$Edit;
.super Ljava/lang/Object;
.source "GlobalPrefs.java"

# interfaces
.implements Landroid/content/SharedPreferences$Editor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/settings/GlobalPrefs;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Edit"
.end annotation


# instance fields
.field private clear:Z

.field private final pending:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Ldev/android/dynamicisland/settings/GlobalPrefs;


# direct methods
.method public static synthetic $r8$lambda$3B6YjJ-qXqLUGoeWpDzN8p8-JZA(Ldev/android/dynamicisland/settings/GlobalPrefs$Edit;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/GlobalPrefs$Edit;->lambda$apply$0()V

    return-void
.end method

.method private constructor <init>(Ldev/android/dynamicisland/settings/GlobalPrefs;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 50
    iput-object p1, p0, Ldev/android/dynamicisland/settings/GlobalPrefs$Edit;->this$0:Ldev/android/dynamicisland/settings/GlobalPrefs;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/GlobalPrefs$Edit;->pending:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Ldev/android/dynamicisland/settings/GlobalPrefs;Ldev/android/dynamicisland/settings/GlobalPrefs-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/GlobalPrefs$Edit;-><init>(Ldev/android/dynamicisland/settings/GlobalPrefs;)V

    return-void
.end method

.method private synthetic lambda$apply$0()V
    .registers 4

    .line 71
    iget-object v0, p0, Ldev/android/dynamicisland/settings/GlobalPrefs$Edit;->this$0:Ldev/android/dynamicisland/settings/GlobalPrefs;

    invoke-static {v0}, Ldev/android/dynamicisland/settings/GlobalPrefs;->-$$Nest$fgetctx(Ldev/android/dynamicisland/settings/GlobalPrefs;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "Cannot save island settings. The rules or app list may be too large."

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method public apply()V
    .registers 3

    .line 70
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/GlobalPrefs$Edit;->commit()Z

    move-result v0

    if-nez v0, :cond_17

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Ldev/android/dynamicisland/settings/GlobalPrefs$Edit$0;

    invoke-direct {v1, p0}, Ldev/android/dynamicisland/settings/GlobalPrefs$Edit$0;-><init>(Ldev/android/dynamicisland/settings/GlobalPrefs$Edit;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 72
    :cond_17
    return-void
.end method

.method public clear()Landroid/content/SharedPreferences$Editor;
    .registers 2

    .line 59
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/android/dynamicisland/settings/GlobalPrefs$Edit;->clear:Z

    return-object p0
.end method

.method public commit()Z
    .registers 7

    .line 60
    invoke-static {}, Ldev/android/dynamicisland/settings/GlobalPrefs;->-$$Nest$sfgetLOCK()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 61
    :try_start_5
    iget-boolean v1, p0, Ldev/android/dynamicisland/settings/GlobalPrefs$Edit;->clear:Z

    if-eqz v1, :cond_f

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    goto :goto_15

    :cond_f
    iget-object v1, p0, Ldev/android/dynamicisland/settings/GlobalPrefs$Edit;->this$0:Ldev/android/dynamicisland/settings/GlobalPrefs;

    invoke-static {v1}, Ldev/android/dynamicisland/settings/GlobalPrefs;->-$$Nest$mread(Ldev/android/dynamicisland/settings/GlobalPrefs;)Ljava/util/Map;

    move-result-object v1

    .line 62
    :goto_15
    iget-object v2, p0, Ldev/android/dynamicisland/settings/GlobalPrefs$Edit;->pending:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_47

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_39

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1f

    :cond_39
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1f

    .line 63
    :cond_47
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V
    :try_end_4c
    .catchall {:try_start_5 .. :try_end_4c} :catchall_ab

    .line 64
    :try_start_4c
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_54
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_82

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    instance-of v5, v5, Ljava/util/Set;

    if-eqz v5, :cond_7a

    new-instance v5, Lorg/json/JSONArray;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    invoke-direct {v5, v3}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    goto :goto_7e

    :cond_7a
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    :goto_7e
    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_81
    .catch Lorg/json/JSONException; {:try_start_4c .. :try_end_81} :catch_a4
    .catchall {:try_start_4c .. :try_end_81} :catchall_ab

    goto :goto_54

    .line 65
    :cond_82
    nop

    .line 66
    :try_start_83
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/high16 v3, 0x20000

    if-le v2, v3, :cond_92

    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 67
    :cond_92
    iget-object v2, p0, Ldev/android/dynamicisland/settings/GlobalPrefs$Edit;->this$0:Ldev/android/dynamicisland/settings/GlobalPrefs;

    invoke-static {v2}, Ldev/android/dynamicisland/settings/GlobalPrefs;->-$$Nest$fgetctx(Ldev/android/dynamicisland/settings/GlobalPrefs;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "unica_dynamic_island_config"

    invoke-static {v2, v3, v1}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    monitor-exit v0

    return v1

    .line 65
    :catch_a4
    move-exception v1

    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    .line 68
    :catchall_ab
    move-exception v1

    monitor-exit v0
    :try_end_ad
    .catchall {:try_start_83 .. :try_end_ad} :catchall_ab

    throw v1
.end method

.method public putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    .registers 4

    .line 57
    iget-object v0, p0, Ldev/android/dynamicisland/settings/GlobalPrefs$Edit;->pending:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;
    .registers 4

    .line 56
    iget-object v0, p0, Ldev/android/dynamicisland/settings/GlobalPrefs$Edit;->pending:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    .registers 4

    .line 54
    iget-object v0, p0, Ldev/android/dynamicisland/settings/GlobalPrefs$Edit;->pending:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;
    .registers 5

    .line 55
    iget-object v0, p0, Ldev/android/dynamicisland/settings/GlobalPrefs$Edit;->pending:Ljava/util/Map;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    .registers 4

    .line 52
    iget-object v0, p0, Ldev/android/dynamicisland/settings/GlobalPrefs$Edit;->pending:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/content/SharedPreferences$Editor;"
        }
    .end annotation

    .line 53
    iget-object v0, p0, Ldev/android/dynamicisland/settings/GlobalPrefs$Edit;->pending:Ljava/util/Map;

    if-nez p2, :cond_6

    const/4 p2, 0x0

    goto :goto_c

    :cond_6
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1, p2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    move-object p2, v1

    :goto_c
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    .registers 4

    .line 58
    iget-object v0, p0, Ldev/android/dynamicisland/settings/GlobalPrefs$Edit;->pending:Ljava/util/Map;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method
