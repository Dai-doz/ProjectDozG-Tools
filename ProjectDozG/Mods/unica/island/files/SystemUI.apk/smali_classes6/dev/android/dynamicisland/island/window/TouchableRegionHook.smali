.class final Ldev/android/dynamicisland/island/window/TouchableRegionHook;
.super Ljava/lang/Object;
.source "TouchableRegionHook.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/island/window/TouchableRegionHook$AttachWatcher;
    }
.end annotation


# static fields
.field private static final INFO_CLASS:Ljava/lang/String; = "android.view.ViewTreeObserver$InternalInsetsInfo"

.field private static final LISTENER_CLASS:Ljava/lang/String; = "android.view.ViewTreeObserver$OnComputeInternalInsetsListener"

.field private static final TOUCHABLE_INSETS_REGION:I = 0x3


# instance fields
.field private addListener:Ljava/lang/reflect/Method;

.field private listener:Ljava/lang/Object;

.field private listenerClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private final region:Landroid/graphics/Region;

.field private regionField:Ljava/lang/reflect/Field;

.field private setTouchableInsets:Ljava/lang/reflect/Method;


# direct methods
.method public static synthetic $r8$lambda$do31HgXlGUgJwZ7siYmVm_eoBfw(Ldev/android/dynamicisland/island/window/TouchableRegionHook;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/android/dynamicisland/island/window/TouchableRegionHook;->lambda$resolve$0(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetaddListener(Ldev/android/dynamicisland/island/window/TouchableRegionHook;)Ljava/lang/reflect/Method;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/island/window/TouchableRegionHook;->addListener:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlistener(Ldev/android/dynamicisland/island/window/TouchableRegionHook;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/island/window/TouchableRegionHook;->listener:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlistenerClass(Ldev/android/dynamicisland/island/window/TouchableRegionHook;)Ljava/lang/Class;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/island/window/TouchableRegionHook;->listenerClass:Ljava/lang/Class;

    return-object p0
.end method

.method private constructor <init>(Landroid/graphics/Region;)V
    .registers 2

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Ldev/android/dynamicisland/island/window/TouchableRegionHook;->region:Landroid/graphics/Region;

    .line 31
    return-void
.end method

.method static install(Landroid/view/View;Landroid/graphics/Region;)V
    .registers 4

    .line 36
    :try_start_0
    new-instance v0, Ldev/android/dynamicisland/island/window/TouchableRegionHook;

    invoke-direct {v0, p1}, Ldev/android/dynamicisland/island/window/TouchableRegionHook;-><init>(Landroid/graphics/Region;)V

    .line 37
    invoke-direct {v0}, Ldev/android/dynamicisland/island/window/TouchableRegionHook;->resolve()V

    .line 38
    new-instance p1, Ldev/android/dynamicisland/island/window/TouchableRegionHook$AttachWatcher;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Ldev/android/dynamicisland/island/window/TouchableRegionHook$AttachWatcher;-><init>(Ldev/android/dynamicisland/island/window/TouchableRegionHook;Ldev/android/dynamicisland/island/window/TouchableRegionHook-IA;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    .line 41
    goto :goto_1b

    .line 39
    :catchall_15
    move-exception p0

    .line 40
    const-string p1, "touchable region unavailable"

    invoke-static {p1, p0}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 42
    :goto_1b
    return-void
.end method

.method private synthetic lambda$resolve$0(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 50
    const-string p1, "onComputeInternalInsets"

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_32

    if-eqz p3, :cond_32

    array-length p1, p3

    const/4 p2, 0x1

    if-ne p1, p2, :cond_32

    .line 51
    iget-object p1, p0, Ldev/android/dynamicisland/island/window/TouchableRegionHook;->setTouchableInsets:Ljava/lang/reflect/Method;

    const/4 p2, 0x0

    aget-object v0, p3, p2

    const/4 v1, 0x3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    iget-object p1, p0, Ldev/android/dynamicisland/island/window/TouchableRegionHook;->regionField:Ljava/lang/reflect/Field;

    aget-object p2, p3, p2

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Region;

    iget-object p2, p0, Ldev/android/dynamicisland/island/window/TouchableRegionHook;->region:Landroid/graphics/Region;

    invoke-virtual {p1, p2}, Landroid/graphics/Region;->set(Landroid/graphics/Region;)Z

    .line 54
    :cond_32
    const/4 p1, 0x0

    return-object p1
.end method

.method private resolve()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 45
    const-string v0, "android.view.ViewTreeObserver$OnComputeInternalInsetsListener"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/window/TouchableRegionHook;->listenerClass:Ljava/lang/Class;

    .line 46
    const-string v0, "android.view.ViewTreeObserver$InternalInsetsInfo"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 47
    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "setTouchableInsets"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Ldev/android/dynamicisland/island/window/TouchableRegionHook;->setTouchableInsets:Ljava/lang/reflect/Method;

    .line 48
    const-string v2, "touchableRegion"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/window/TouchableRegionHook;->regionField:Ljava/lang/reflect/Field;

    .line 49
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/TouchableRegionHook;->listenerClass:Ljava/lang/Class;

    new-instance v2, Ldev/android/dynamicisland/island/window/TouchableRegionHook$0;

    invoke-direct {v2, p0}, Ldev/android/dynamicisland/island/window/TouchableRegionHook$0;-><init>(Ldev/android/dynamicisland/island/window/TouchableRegionHook;)V

    invoke-static {v0, v2}, Ldev/android/dynamicisland/xposed/Refl;->proxy(Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/window/TouchableRegionHook;->listener:Ljava/lang/Object;

    .line 56
    const-class v0, Landroid/view/ViewTreeObserver;

    new-array v1, v1, [Ljava/lang/Class;

    iget-object v2, p0, Ldev/android/dynamicisland/island/window/TouchableRegionHook;->listenerClass:Ljava/lang/Class;

    aput-object v2, v1, v4

    const-string v2, "addOnComputeInternalInsetsListener"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/window/TouchableRegionHook;->addListener:Ljava/lang/reflect/Method;

    .line 57
    return-void
.end method
