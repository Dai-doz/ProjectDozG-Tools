.class final Ldev/android/dynamicisland/island/ShadeDragRelay;
.super Ljava/lang/Object;
.source "ShadeDragRelay.java"


# instance fields
.field private final ctx:Landroid/content/Context;

.field private expandedDirectly:Z

.field private handedOver:Z

.field private final statusBar:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/util/function/Supplier;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/function/Supplier<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Ldev/android/dynamicisland/island/ShadeDragRelay;->ctx:Landroid/content/Context;

    .line 21
    iput-object p2, p0, Ldev/android/dynamicisland/island/ShadeDragRelay;->statusBar:Ljava/util/function/Supplier;

    .line 22
    return-void
.end method

.method private expandPanel()V
    .registers 6

    .line 55
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/ShadeDragRelay;->expandedDirectly:Z

    if-eqz v0, :cond_5

    .line 56
    return-void

    .line 58
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/ShadeDragRelay;->expandedDirectly:Z

    .line 60
    :try_start_8
    iget-object v0, p0, Ldev/android/dynamicisland/island/ShadeDragRelay;->ctx:Landroid/content/Context;

    const-string v1, "statusbar"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 61
    if-eqz v0, :cond_24

    .line 62
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "expandNotificationsPanel"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_24
    .catchall {:try_start_8 .. :try_end_24} :catchall_25

    .line 66
    :cond_24
    goto :goto_2b

    .line 64
    :catchall_25
    move-exception v0

    .line 65
    const-string v1, "expand shade failed"

    invoke-static {v1, v0}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 67
    :goto_2b
    return-void
.end method


# virtual methods
.method move(Landroid/view/MotionEvent;)V
    .registers 4

    .line 42
    iget-object v0, p0, Ldev/android/dynamicisland/island/ShadeDragRelay;->statusBar:Ljava/util/function/Supplier;

    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 43
    iget-boolean v1, p0, Ldev/android/dynamicisland/island/ShadeDragRelay;->handedOver:Z

    if-eqz v1, :cond_20

    if-nez v0, :cond_f

    goto :goto_20

    .line 46
    :cond_f
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    .line 48
    :try_start_13
    invoke-virtual {v0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    :try_end_16
    .catchall {:try_start_13 .. :try_end_16} :catchall_1b

    .line 50
    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    .line 51
    nop

    .line 52
    return-void

    .line 50
    :catchall_1b
    move-exception v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    .line 51
    throw v0

    .line 44
    :cond_20
    :goto_20
    return-void
.end method

.method start(FFJ)V
    .registers 14

    .line 25
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/ShadeDragRelay;->handedOver:Z

    .line 26
    iput-boolean v0, p0, Ldev/android/dynamicisland/island/ShadeDragRelay;->expandedDirectly:Z

    .line 27
    iget-object v0, p0, Ldev/android/dynamicisland/island/ShadeDragRelay;->statusBar:Ljava/util/function/Supplier;

    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 28
    if-eqz v0, :cond_29

    .line 29
    const/4 v5, 0x0

    const/4 v8, 0x0

    move-wide v3, p3

    move v6, p1

    move v7, p2

    move-wide v1, p3

    invoke-static/range {v1 .. v8}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object p1

    .line 31
    :try_start_19
    invoke-virtual {v0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p2

    iput-boolean p2, p0, Ldev/android/dynamicisland/island/ShadeDragRelay;->handedOver:Z
    :try_end_1f
    .catchall {:try_start_19 .. :try_end_1f} :catchall_23

    .line 33
    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    .line 34
    goto :goto_29

    .line 33
    :catchall_23
    move-exception v0

    move-object p2, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    .line 34
    throw p2

    .line 36
    :cond_29
    :goto_29
    iget-boolean p1, p0, Ldev/android/dynamicisland/island/ShadeDragRelay;->handedOver:Z

    if-nez p1, :cond_30

    .line 37
    invoke-direct {p0}, Ldev/android/dynamicisland/island/ShadeDragRelay;->expandPanel()V

    .line 39
    :cond_30
    return-void
.end method
