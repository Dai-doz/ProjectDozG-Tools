.class final Ldev/android/dynamicisland/island/window/TouchableRegionHook$AttachWatcher;
.super Ljava/lang/Object;
.source "TouchableRegionHook.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/island/window/TouchableRegionHook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "AttachWatcher"
.end annotation


# instance fields
.field final synthetic this$0:Ldev/android/dynamicisland/island/window/TouchableRegionHook;


# direct methods
.method private constructor <init>(Ldev/android/dynamicisland/island/window/TouchableRegionHook;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 59
    iput-object p1, p0, Ldev/android/dynamicisland/island/window/TouchableRegionHook$AttachWatcher;->this$0:Ldev/android/dynamicisland/island/window/TouchableRegionHook;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldev/android/dynamicisland/island/window/TouchableRegionHook;Ldev/android/dynamicisland/island/window/TouchableRegionHook-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/window/TouchableRegionHook$AttachWatcher;-><init>(Ldev/android/dynamicisland/island/window/TouchableRegionHook;)V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 4

    .line 63
    :try_start_0
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/TouchableRegionHook$AttachWatcher;->this$0:Ldev/android/dynamicisland/island/window/TouchableRegionHook;

    invoke-static {v0}, Ldev/android/dynamicisland/island/window/TouchableRegionHook;->-$$Nest$fgetaddListener(Ldev/android/dynamicisland/island/window/TouchableRegionHook;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    iget-object v1, p0, Ldev/android/dynamicisland/island/window/TouchableRegionHook$AttachWatcher;->this$0:Ldev/android/dynamicisland/island/window/TouchableRegionHook;

    invoke-static {v1}, Ldev/android/dynamicisland/island/window/TouchableRegionHook;->-$$Nest$fgetlistener(Ldev/android/dynamicisland/island/window/TouchableRegionHook;)Ljava/lang/Object;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_17
    .catchall {:try_start_0 .. :try_end_17} :catchall_18

    .line 66
    goto :goto_1e

    .line 64
    :catchall_18
    move-exception p1

    .line 65
    const-string v0, "addOnComputeInternalInsetsListener failed"

    invoke-static {v0, p1}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 67
    :goto_1e
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 7

    .line 72
    :try_start_0
    const-class v0, Landroid/view/ViewTreeObserver;

    const-string v1, "removeOnComputeInternalInsetsListener"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    iget-object v3, p0, Ldev/android/dynamicisland/island/window/TouchableRegionHook$AttachWatcher;->this$0:Ldev/android/dynamicisland/island/window/TouchableRegionHook;

    invoke-static {v3}, Ldev/android/dynamicisland/island/window/TouchableRegionHook;->-$$Nest$fgetlistenerClass(Ldev/android/dynamicisland/island/window/TouchableRegionHook;)Ljava/lang/Class;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 73
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    iget-object v1, p0, Ldev/android/dynamicisland/island/window/TouchableRegionHook$AttachWatcher;->this$0:Ldev/android/dynamicisland/island/window/TouchableRegionHook;

    invoke-static {v1}, Ldev/android/dynamicisland/island/window/TouchableRegionHook;->-$$Nest$fgetlistener(Ldev/android/dynamicisland/island/window/TouchableRegionHook;)Ljava/lang/Object;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_25
    .catchall {:try_start_0 .. :try_end_25} :catchall_26

    .line 76
    goto :goto_27

    .line 74
    :catchall_26
    move-exception p1

    .line 77
    :goto_27
    return-void
.end method
