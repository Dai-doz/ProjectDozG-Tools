.class public final Ldev/android/dynamicisland/island/window/IslandWindow;
.super Ljava/lang/Object;
.source "IslandWindow.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/island/window/IslandWindow$Root;,
        Ldev/android/dynamicisland/island/window/IslandWindow$Listener;,
        Ldev/android/dynamicisland/island/window/IslandWindow$ReplyListener;
    }
.end annotation


# static fields
.field private static final PRIVATE_FLAGS:I = 0x20000050

.field private static final TYPE_STATUS_BAR_ADDITIONAL:I = 0x7f9

.field private static final WINDOW_FLAGS:I = 0x1800128


# instance fields
.field private added:Z

.field final context:Landroid/content/Context;

.field private final latestRegion:Landroid/graphics/Region;

.field private final params:Landroid/view/WindowManager$LayoutParams;

.field private replyBar:Ldev/android/dynamicisland/island/window/ReplyBar;

.field private requestedHeight:I

.field private final root:Ldev/android/dynamicisland/island/window/IslandWindow$Root;

.field private final surfaceFader:Ldev/android/dynamicisland/island/window/SurfaceFader;

.field private final touchRegion:Landroid/graphics/Region;

.field public final view:Ldev/android/dynamicisland/island/view/IslandView;

.field private watchingOutside:Z

.field private final windowManager:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ldev/android/dynamicisland/island/view/IslandHost;Ldev/android/dynamicisland/island/window/IslandWindow$Listener;)V
    .registers 7

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    new-instance v0, Landroid/graphics/Region;

    invoke-direct {v0}, Landroid/graphics/Region;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->touchRegion:Landroid/graphics/Region;

    .line 50
    new-instance v0, Landroid/graphics/Region;

    invoke-direct {v0}, Landroid/graphics/Region;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->latestRegion:Landroid/graphics/Region;

    .line 51
    new-instance v0, Ldev/android/dynamicisland/island/window/SurfaceFader;

    invoke-direct {v0}, Ldev/android/dynamicisland/island/window/SurfaceFader;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->surfaceFader:Ldev/android/dynamicisland/island/window/SurfaceFader;

    .line 65
    invoke-static {p1}, Ldev/android/dynamicisland/island/window/IslandWindow;->createWindowContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->context:Landroid/content/Context;

    .line 66
    iget-object p1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->context:Landroid/content/Context;

    const-class v0, Landroid/view/WindowManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->windowManager:Landroid/view/WindowManager;

    .line 68
    new-instance p1, Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->context:Landroid/content/Context;

    invoke-direct {p1, v0, p2}, Ldev/android/dynamicisland/island/view/IslandView;-><init>(Landroid/content/Context;Ldev/android/dynamicisland/island/view/IslandHost;)V

    iput-object p1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->view:Ldev/android/dynamicisland/island/view/IslandView;

    .line 69
    new-instance p1, Ldev/android/dynamicisland/island/window/BlurLayer;

    iget-object p2, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->context:Landroid/content/Context;

    invoke-direct {p1, p2}, Ldev/android/dynamicisland/island/window/BlurLayer;-><init>(Landroid/content/Context;)V

    .line 70
    iget-object p2, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {p2, p1}, Ldev/android/dynamicisland/island/view/IslandView;->setBlurSink(Ldev/android/dynamicisland/island/view/BlurSink;)V

    .line 71
    new-instance p2, Landroid/widget/FrameLayout;

    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->context:Landroid/content/Context;

    invoke-direct {p2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 72
    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 73
    iget-object v1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v1, p2}, Ldev/android/dynamicisland/island/view/IslandView;->setRemoteLayer(Landroid/view/ViewGroup;)V

    .line 75
    new-instance v1, Ldev/android/dynamicisland/island/window/IslandWindow$Root;

    iget-object v2, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->context:Landroid/content/Context;

    invoke-direct {v1, v2, p3}, Ldev/android/dynamicisland/island/window/IslandWindow$Root;-><init>(Landroid/content/Context;Ldev/android/dynamicisland/island/window/IslandWindow$Listener;)V

    iput-object v1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->root:Ldev/android/dynamicisland/island/window/IslandWindow$Root;

    .line 76
    iget-object p3, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->root:Ldev/android/dynamicisland/island/window/IslandWindow$Root;

    invoke-virtual {p3, v0}, Ldev/android/dynamicisland/island/window/IslandWindow$Root;->setClipChildren(Z)V

    .line 77
    iget-object p3, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->root:Ldev/android/dynamicisland/island/window/IslandWindow$Root;

    invoke-static {}, Ldev/android/dynamicisland/island/window/IslandWindow;->matchParent()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p3, p1, v0}, Ldev/android/dynamicisland/island/window/IslandWindow$Root;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    iget-object p1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->root:Ldev/android/dynamicisland/island/window/IslandWindow$Root;

    iget-object p3, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-static {}, Ldev/android/dynamicisland/island/window/IslandWindow;->matchParent()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, p3, v0}, Ldev/android/dynamicisland/island/window/IslandWindow$Root;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 79
    iget-object p1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->root:Ldev/android/dynamicisland/island/window/IslandWindow$Root;

    invoke-static {}, Ldev/android/dynamicisland/island/window/IslandWindow;->matchParent()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Ldev/android/dynamicisland/island/window/IslandWindow$Root;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    invoke-static {}, Ldev/android/dynamicisland/island/window/IslandWindow;->createLayoutParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iput-object p1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->params:Landroid/view/WindowManager$LayoutParams;

    .line 82
    iget-object p1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->root:Ldev/android/dynamicisland/island/window/IslandWindow$Root;

    iget-object p2, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->touchRegion:Landroid/graphics/Region;

    invoke-static {p1, p2}, Ldev/android/dynamicisland/island/window/TouchableRegionHook;->install(Landroid/view/View;Landroid/graphics/Region;)V

    .line 83
    iget-object p1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->root:Ldev/android/dynamicisland/island/window/IslandWindow$Root;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/window/IslandWindow$Root;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    new-instance p2, Ldev/android/dynamicisland/island/window/IslandWindow$1;

    invoke-direct {p2, p0}, Ldev/android/dynamicisland/island/window/IslandWindow$1;-><init>(Ldev/android/dynamicisland/island/window/IslandWindow;)V

    invoke-virtual {p1, p2}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 84
    return-void
.end method

.method private static createLayoutParams()Landroid/view/WindowManager$LayoutParams;
    .registers 7

    .line 101
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    const v5, 0x1800128

    const/4 v6, -0x3

    const/4 v2, -0x1

    const/4 v3, 0x1

    const/16 v4, 0x7f9

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 103
    const/16 v0, 0x33

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 104
    const/4 v0, 0x3

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 105
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/view/WindowManager$LayoutParams;->setFitInsetsTypes(I)V

    .line 106
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    .line 107
    const-string v0, "DynamicIsland"

    invoke-virtual {v1, v0}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 109
    :try_start_1f
    const-class v0, Landroid/view/WindowManager$LayoutParams;

    const-string v2, "privateFlags"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 110
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v2

    const v3, 0x20000050

    or-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_32
    .catchall {:try_start_1f .. :try_end_32} :catchall_33

    .line 113
    goto :goto_39

    .line 111
    :catchall_33
    move-exception v0

    .line 112
    const-string v2, "privateFlags not set"

    invoke-static {v2, v0}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 114
    :goto_39
    return-object v1
.end method

.method private static createWindowContext(Landroid/content/Context;)Landroid/content/Context;
    .registers 4

    .line 87
    const-class v0, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    .line 89
    const/16 v1, 0x7f9

    const/4 v2, 0x0

    :try_start_10
    invoke-virtual {p0, v0, v1, v2}, Landroid/content/Context;->createWindowContext(Landroid/view/Display;ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object p0
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_15

    return-object p0

    .line 90
    :catchall_15
    move-exception v1

    .line 91
    const-string v2, "createWindowContext failed, falling back to display context"

    invoke-static {v2, v1}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 92
    invoke-virtual {p0, v0}, Landroid/content/Context;->createDisplayContext(Landroid/view/Display;)Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method private static matchParent()Landroid/widget/FrameLayout$LayoutParams;
    .registers 2

    .line 97
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private pushLayout()V
    .registers 4

    .line 194
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->added:Z

    if-nez v0, :cond_5

    .line 195
    return-void

    .line 198
    :cond_5
    :try_start_5
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->windowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->root:Ldev/android/dynamicisland/island/window/IslandWindow$Root;

    iget-object v2, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_e
    .catchall {:try_start_5 .. :try_end_e} :catchall_f

    .line 201
    goto :goto_15

    .line 199
    :catchall_f
    move-exception v0

    .line 200
    const-string v1, "updateViewLayout failed"

    invoke-static {v1, v0}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 202
    :goto_15
    return-void
.end method


# virtual methods
.method applySurfaceFade()V
    .registers 3

    .line 275
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->added:Z

    if-eqz v0, :cond_b

    .line 276
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->surfaceFader:Ldev/android/dynamicisland/island/window/SurfaceFader;

    iget-object v1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->root:Ldev/android/dynamicisland/island/window/IslandWindow$Root;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/window/SurfaceFader;->apply(Landroid/view/View;)V

    .line 278
    :cond_b
    return-void
.end method

.method public attach()V
    .registers 4

    .line 120
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->added:Z

    if-eqz v0, :cond_5

    .line 121
    return-void

    .line 124
    :cond_5
    :try_start_5
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->windowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->root:Ldev/android/dynamicisland/island/window/IslandWindow$Root;

    iget-object v2, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->added:Z

    .line 126
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->params:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "island window added, height="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/android/dynamicisland/xposed/XLog;->i(Ljava/lang/String;)V
    :try_end_2b
    .catchall {:try_start_5 .. :try_end_2b} :catchall_2c

    .line 129
    goto :goto_32

    .line 127
    :catchall_2c
    move-exception v0

    .line 128
    const-string v1, "addView failed"

    invoke-static {v1, v0}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 130
    :goto_32
    return-void
.end method

.method public cutout()Landroid/view/DisplayCutout;
    .registers 3

    .line 295
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->root:Ldev/android/dynamicisland/island/window/IslandWindow$Root;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/window/IslandWindow$Root;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    .line 296
    if-eqz v0, :cond_13

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v1

    if-eqz v1, :cond_13

    .line 297
    invoke-virtual {v0}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v0

    return-object v0

    .line 300
    :cond_13
    const/4 v0, 0x0

    :try_start_14
    iget-object v1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v1

    .line 301
    if-eqz v1, :cond_20

    invoke-virtual {v1}, Landroid/view/Display;->getCutout()Landroid/view/DisplayCutout;

    move-result-object v0
    :try_end_20
    .catchall {:try_start_14 .. :try_end_20} :catchall_21

    :cond_20
    return-object v0

    .line 302
    :catchall_21
    move-exception v1

    .line 303
    return-object v0
.end method

.method public detach()V
    .registers 3

    .line 137
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->added:Z

    if-nez v0, :cond_5

    .line 138
    return-void

    .line 141
    :cond_5
    :try_start_5
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->windowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->root:Ldev/android/dynamicisland/island/window/IslandWindow$Root;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_c
    .catchall {:try_start_5 .. :try_end_c} :catchall_d

    .line 144
    goto :goto_13

    .line 142
    :catchall_d
    move-exception v0

    .line 143
    const-string v1, "removeView failed"

    invoke-static {v1, v0}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 145
    :goto_13
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->added:Z

    .line 146
    return-void
.end method

.method public hideReply()V
    .registers 3

    .line 245
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->replyBar:Ldev/android/dynamicisland/island/window/ReplyBar;

    .line 246
    const/4 v1, 0x0

    iput-object v1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->replyBar:Ldev/android/dynamicisland/island/window/ReplyBar;

    .line 247
    if-eqz v0, :cond_13

    .line 249
    :try_start_7
    iget-object v1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->windowManager:Landroid/view/WindowManager;

    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_c
    .catchall {:try_start_7 .. :try_end_c} :catchall_d

    .line 252
    goto :goto_13

    .line 250
    :catchall_d
    move-exception v0

    .line 251
    const-string v1, "reply bar not removed"

    invoke-static {v1, v0}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 254
    :cond_13
    :goto_13
    return-void
.end method

.method public invalidateTouchRegion()V
    .registers 3

    .line 186
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->latestRegion:Landroid/graphics/Region;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/IslandView;->getTouchRegion(Landroid/graphics/Region;)V

    .line 187
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->latestRegion:Landroid/graphics/Region;

    iget-object v1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->touchRegion:Landroid/graphics/Region;

    invoke-virtual {v0, v1}, Landroid/graphics/Region;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d

    .line 188
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->touchRegion:Landroid/graphics/Region;

    iget-object v1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->latestRegion:Landroid/graphics/Region;

    invoke-virtual {v0, v1}, Landroid/graphics/Region;->set(Landroid/graphics/Region;)Z

    .line 189
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->root:Ldev/android/dynamicisland/island/window/IslandWindow$Root;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/window/IslandWindow$Root;->invalidate()V

    .line 191
    :cond_1d
    return-void
.end method

.method public isAdded()Z
    .registers 2

    .line 133
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->added:Z

    return v0
.end method

.method isAttached()Z
    .registers 2

    .line 149
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->added:Z

    return v0
.end method

.method public isReplying()Z
    .registers 2

    .line 257
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->replyBar:Ldev/android/dynamicisland/island/window/ReplyBar;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public onPreDraw()Z
    .registers 2

    .line 282
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->surfaceFader:Ldev/android/dynamicisland/island/window/SurfaceFader;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/window/SurfaceFader;->isNeutral()Z

    move-result v0

    if-nez v0, :cond_b

    .line 283
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/window/IslandWindow;->applySurfaceFade()V

    .line 285
    :cond_b
    const/4 v0, 0x1

    return v0
.end method

.method rotation()I
    .registers 3

    .line 309
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v1

    .line 310
    if-eqz v1, :cond_d

    invoke-virtual {v1}, Landroid/view/Display;->getRotation()I

    move-result v0
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_e

    :cond_d
    return v0

    .line 311
    :catchall_e
    move-exception v1

    .line 312
    return v0
.end method

.method public setShown(Z)V
    .registers 3

    .line 153
    if-eqz p1, :cond_4

    const/4 p1, 0x0

    goto :goto_6

    :cond_4
    const/16 p1, 0x8

    .line 154
    :goto_6
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->root:Ldev/android/dynamicisland/island/window/IslandWindow$Root;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/window/IslandWindow$Root;->getVisibility()I

    move-result v0

    if-eq v0, p1, :cond_13

    .line 155
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->root:Ldev/android/dynamicisland/island/window/IslandWindow$Root;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/window/IslandWindow$Root;->setVisibility(I)V

    .line 157
    :cond_13
    return-void
.end method

.method public setSurfaceFade(FFFF)Z
    .registers 6

    .line 268
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->surfaceFader:Ldev/android/dynamicisland/island/window/SurfaceFader;

    invoke-virtual {v0, p1, p2, p3, p4}, Ldev/android/dynamicisland/island/window/SurfaceFader;->set(FFFF)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 269
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/window/IslandWindow;->applySurfaceFade()V

    .line 271
    :cond_b
    iget-object p1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->surfaceFader:Ldev/android/dynamicisland/island/window/SurfaceFader;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/window/SurfaceFader;->hasFailed()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public setWatchOutsideTouch(Z)V
    .registers 4

    .line 172
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->watchingOutside:Z

    if-ne v0, p1, :cond_5

    .line 173
    return-void

    .line 175
    :cond_5
    iput-boolean p1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->watchingOutside:Z

    .line 176
    nop

    .line 179
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->params:Landroid/view/WindowManager$LayoutParams;

    .line 176
    if-eqz p1, :cond_14

    .line 177
    iget p1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/high16 v1, 0x40000

    or-int/2addr p1, v1

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    goto :goto_1c

    .line 179
    :cond_14
    iget p1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const v1, -0x40001

    and-int/2addr p1, v1

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 181
    :goto_1c
    invoke-direct {p0}, Ldev/android/dynamicisland/island/window/IslandWindow;->pushLayout()V

    .line 182
    return-void
.end method

.method public setWindowHeight(I)V
    .registers 4

    .line 163
    iget v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->requestedHeight:I

    if-ne p1, v0, :cond_5

    .line 164
    return-void

    .line 166
    :cond_5
    iput p1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->requestedHeight:I

    .line 167
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->params:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, 0x1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 168
    invoke-direct {p0}, Ldev/android/dynamicisland/island/window/IslandWindow;->pushLayout()V

    .line 169
    return-void
.end method

.method public showReply(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ldev/android/dynamicisland/island/window/IslandWindow$ReplyListener;)Z
    .registers 12

    .line 214
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/window/IslandWindow;->hideReply()V

    .line 216
    const/4 v1, 0x0

    :try_start_4
    new-instance v0, Ldev/android/dynamicisland/island/window/ReplyBar;

    iget-object v2, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->context:Landroid/content/Context;

    invoke-direct {v0, v2, p1, p2, p3}, Ldev/android/dynamicisland/island/window/ReplyBar;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ldev/android/dynamicisland/island/window/ReplyBar$Listener;)V

    .line 217
    iget-object p1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->context:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    .line 218
    const/high16 p2, 0x41400000    # 12.0f

    mul-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 219
    new-instance v2, Landroid/view/WindowManager$LayoutParams;

    .line 220
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/window/IslandWindow;->windowBounds()Landroid/graphics/Rect;

    move-result-object p3

    invoke-virtual {p3}, Landroid/graphics/Rect;->width()I

    move-result p3

    mul-int/lit8 p2, p2, 0x2

    sub-int v3, p3, p2

    const v6, 0x1040120

    const/4 v7, -0x3

    const/4 v4, -0x2

    const/16 v5, 0x7f9

    invoke-direct/range {v2 .. v7}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 225
    const/16 p2, 0x51

    iput p2, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 226
    const/high16 p2, 0x41000000    # 8.0f

    mul-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 227
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result p1

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result p2

    or-int/2addr p1, p2

    invoke-virtual {v2, p1}, Landroid/view/WindowManager$LayoutParams;->setFitInsetsTypes(I)V

    .line 228
    const/16 p1, 0x15

    iput p1, v2, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    .line 229
    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    .line 230
    const-string p1, "DynamicIslandReply"

    invoke-virtual {v2, p1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 231
    const-class p1, Landroid/view/WindowManager$LayoutParams;

    const-string p2, "privateFlags"

    invoke-virtual {p1, p2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 232
    invoke-virtual {p1, v2}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p2

    const p3, 0x20000050

    or-int/2addr p2, p3

    invoke-virtual {p1, v2, p2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 233
    iget-object p1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->windowManager:Landroid/view/WindowManager;

    invoke-interface {p1, v0, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 234
    iput-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->replyBar:Ldev/android/dynamicisland/island/window/ReplyBar;

    .line 235
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Ldev/android/dynamicisland/island/window/IslandWindow$0;

    invoke-direct {p1, v0}, Ldev/android/dynamicisland/island/window/IslandWindow$0;-><init>(Ldev/android/dynamicisland/island/window/ReplyBar;)V

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/window/ReplyBar;->post(Ljava/lang/Runnable;)Z
    :try_end_7f
    .catchall {:try_start_4 .. :try_end_7f} :catchall_81

    .line 236
    const/4 p1, 0x1

    return p1

    .line 237
    :catchall_81
    move-exception v0

    move-object p1, v0

    .line 238
    const-string p2, "reply bar not shown"

    invoke-static {p2, p1}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 239
    const/4 p1, 0x0

    iput-object p1, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->replyBar:Ldev/android/dynamicisland/island/window/ReplyBar;

    .line 240
    return v1
.end method

.method public windowBounds()Landroid/graphics/Rect;
    .registers 2

    .line 291
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow;->windowManager:Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    return-object v0
.end method
