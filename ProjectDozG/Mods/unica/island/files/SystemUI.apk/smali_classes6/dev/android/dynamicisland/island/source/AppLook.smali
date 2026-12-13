.class final Ldev/android/dynamicisland/island/source/AppLook;
.super Ljava/lang/Object;
.source "AppLook.java"


# instance fields
.field private final ctx:Landroid/content/Context;

.field private final icons:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/drawable/Drawable$ConstantState;",
            ">;"
        }
    .end annotation
.end field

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


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/AppLook;->labels:Ljava/util/Map;

    .line 14
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/AppLook;->icons:Ljava/util/Map;

    .line 17
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/AppLook;->ctx:Landroid/content/Context;

    .line 18
    return-void
.end method


# virtual methods
.method icon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 5

    .line 40
    :try_start_0
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/AppLook;->icons:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable$ConstantState;

    .line 41
    if-eqz v0, :cond_13

    .line 42
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1

    .line 44
    :cond_13
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/AppLook;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 45
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v1

    if-eqz v1, :cond_2c

    .line 46
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/AppLook;->icons:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v2

    invoke-interface {v1, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2c
    .catchall {:try_start_0 .. :try_end_2c} :catchall_2d

    .line 48
    :cond_2c
    return-object v0

    .line 49
    :catchall_2d
    move-exception p1

    .line 50
    const-string v0, "AppLook.icon"

    invoke-static {v0, p1}, Ldev/android/dynamicisland/xposed/XLog;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 51
    const/4 p1, 0x0

    return-object p1
.end method

.method label(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 22
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/AppLook;->labels:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 23
    if-eqz v0, :cond_b

    .line 24
    return-object v0

    .line 26
    :cond_b
    nop

    .line 28
    :try_start_c
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/AppLook;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 29
    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_20

    .line 32
    goto :goto_22

    .line 30
    :catchall_20
    move-exception v0

    move-object v0, p1

    .line 33
    :goto_22
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/AppLook;->labels:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    return-object v0
.end method
