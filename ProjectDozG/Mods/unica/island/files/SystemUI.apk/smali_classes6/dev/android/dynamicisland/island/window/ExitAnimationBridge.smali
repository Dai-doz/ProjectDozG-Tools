.class public final Ldev/android/dynamicisland/island/window/ExitAnimationBridge;
.super Ljava/lang/Object;
.source "ExitAnimationBridge.java"


# static fields
.field private static final CHIP_INFO_CLASS:Ljava/lang/String; = "com.android.systemui.shared.launcher.OnGoingChipInfo"

.field private static final LISTENER_DESCRIPTOR:Ljava/lang/String; = "com.android.systemui.shared.launcher.IOnGoingChipListener"

.field private static final TRANSACTION_ON_CHIP_INFO_CHANGED:I = 0x2


# instance fields
.field private chipInfoCtor:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private controller:Ljava/lang/Object;

.field private lastSent:Ljava/lang/String;

.field private final systemUiLoader:Ljava/lang/ClassLoader;


# direct methods
.method public constructor <init>(Ljava/lang/ClassLoader;)V
    .registers 2

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Ldev/android/dynamicisland/island/window/ExitAnimationBridge;->systemUiLoader:Ljava/lang/ClassLoader;

    .line 35
    return-void
.end method

.method private chipInfos(Ljava/util/Collection;Landroid/graphics/Rect;Landroid/graphics/Rect;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/graphics/Rect;",
            "Landroid/graphics/Rect;",
            ")",
            "Ljava/util/List<",
            "Landroid/os/Parcelable;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 80
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/ExitAnimationBridge;->chipInfoCtor:Ljava/lang/reflect/Constructor;

    if-nez v0, :cond_24

    .line 81
    const-string v0, "com.android.systemui.shared.launcher.OnGoingChipInfo"

    iget-object v1, p0, Ldev/android/dynamicisland/island/window/ExitAnimationBridge;->systemUiLoader:Ljava/lang/ClassLoader;

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 82
    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-class v3, Landroid/graphics/Rect;

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-class v3, Landroid/graphics/Rect;

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/window/ExitAnimationBridge;->chipInfoCtor:Ljava/lang/reflect/Constructor;

    .line 84
    :cond_24
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 85
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_31
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_57

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 86
    iget-object v2, p0, Ldev/android/dynamicisland/island/window/ExitAnimationBridge;->chipInfoCtor:Ljava/lang/reflect/Constructor;

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3, p2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4, p3}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    filled-new-array {v1, v3, v4}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Parcelable;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 87
    goto :goto_31

    .line 88
    :cond_57
    return-object v0
.end method

.method private launcherBinder()Landroid/os/IBinder;
    .registers 4

    .line 74
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/ExitAnimationBridge;->controller:Ljava/lang/Object;

    const-string v1, "mChipInfoListener"

    invoke-static {v0, v1}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 75
    const/4 v1, 0x0

    if-nez v0, :cond_d

    move-object v0, v1

    goto :goto_13

    :cond_d
    const-string v2, "mRemote"

    invoke-static {v0, v2}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 76
    :goto_13
    instance-of v2, v0, Landroid/os/IBinder;

    if-eqz v2, :cond_1a

    move-object v1, v0

    check-cast v1, Landroid/os/IBinder;

    :cond_1a
    return-object v1
.end method

.method private static transact(Landroid/os/IBinder;Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/IBinder;",
            "Ljava/util/List<",
            "Landroid/os/Parcelable;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 92
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 94
    :try_start_4
    const-string v1, "com.android.systemui.shared.launcher.IOnGoingChipListener"

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 95
    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;I)V

    .line 96
    const/4 p1, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x2

    invoke-interface {p0, v2, v0, p1, v1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_13
    .catchall {:try_start_4 .. :try_end_13} :catchall_18

    .line 98
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 99
    nop

    .line 100
    return-void

    .line 98
    :catchall_18
    move-exception p0

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 99
    throw p0
.end method


# virtual methods
.method public push(Ljava/util/Collection;Landroid/graphics/Rect;Landroid/graphics/Rect;Z)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/graphics/Rect;",
            "Landroid/graphics/Rect;",
            "Z)V"
        }
    .end annotation

    .line 49
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/ExitAnimationBridge;->controller:Ljava/lang/Object;

    if-nez v0, :cond_5

    .line 50
    return-void

    .line 52
    :cond_5
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "|"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 53
    iget-object v1, p0, Ldev/android/dynamicisland/island/window/ExitAnimationBridge;->lastSent:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 54
    if-eqz v1, :cond_3b

    if-nez p4, :cond_3b

    .line 55
    return-void

    .line 57
    :cond_3b
    invoke-direct {p0}, Ldev/android/dynamicisland/island/window/ExitAnimationBridge;->launcherBinder()Landroid/os/IBinder;

    move-result-object p4

    .line 58
    if-nez p4, :cond_42

    .line 59
    return-void

    .line 62
    :cond_42
    :try_start_42
    invoke-direct {p0, p1, p2, p3}, Ldev/android/dynamicisland/island/window/ExitAnimationBridge;->chipInfos(Ljava/util/Collection;Landroid/graphics/Rect;Landroid/graphics/Rect;)Ljava/util/List;

    move-result-object v2

    invoke-static {p4, v2}, Ldev/android/dynamicisland/island/window/ExitAnimationBridge;->transact(Landroid/os/IBinder;Ljava/util/List;)V

    .line 63
    iput-object v0, p0, Ldev/android/dynamicisland/island/window/ExitAnimationBridge;->lastSent:Ljava/lang/String;

    .line 64
    if-nez v1, :cond_83

    .line 65
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "exit targets -> "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p4, " "

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " / "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldev/android/dynamicisland/xposed/XLog;->d(Ljava/lang/String;)V
    :try_end_83
    .catchall {:try_start_42 .. :try_end_83} :catchall_84

    .line 69
    :cond_83
    goto :goto_8a

    .line 67
    :catchall_84
    move-exception p1

    .line 68
    const-string p2, "exit target push failed"

    invoke-static {p2, p1}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 70
    :goto_8a
    return-void
.end method

.method public setOngoingActivityController(Ljava/lang/Object;)V
    .registers 2

    .line 39
    iput-object p1, p0, Ldev/android/dynamicisland/island/window/ExitAnimationBridge;->controller:Ljava/lang/Object;

    .line 40
    const/4 p1, 0x0

    iput-object p1, p0, Ldev/android/dynamicisland/island/window/ExitAnimationBridge;->lastSent:Ljava/lang/String;

    .line 41
    return-void
.end method
