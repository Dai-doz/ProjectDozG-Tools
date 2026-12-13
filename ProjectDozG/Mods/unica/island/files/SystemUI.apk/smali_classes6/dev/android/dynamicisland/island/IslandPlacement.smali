.class final Ldev/android/dynamicisland/island/IslandPlacement;
.super Ljava/lang/Object;
.source "IslandPlacement.java"


# static fields
.field private static final BAR_STATE_KEYGUARD:I = 0x1

.field private static final BAR_STATE_SHADE:I = 0x0

.field private static final BAR_STATE_SHADE_LOCKED:I = 0x2

.field private static final CUTOUT_CENTER_TOLERANCE_DP:F = 10.0f

.field private static final CUTOUT_VISIBLE_RATIO:F = 0.78f

.field private static final FALLBACK_CENTER_Y_LANDSCAPE_DP:F = 15.0f

.field private static final FALLBACK_CENTER_Y_PORTRAIT_DP:F = 22.0f

.field private static final FALLBACK_STATUS_BAR_HEIGHT_DP:F = 30.0f

.field private static final LANDSCAPE_ASPECT:F = 1.2f

.field private static final MIN_EXIT_TARGET_HEIGHT_DP:F = 30.0f

.field private static final MIN_EXIT_TARGET_WIDTH_DP:F = 90.0f

.field private static final PILL_SIDE_FRACTION:F = 0.25f

.field private static final STATUS_BAR_CENTER_RATIO:F = 0.53f

.field private static final TABLET_MIN_WIDTH_DP:F = 600.0f

.field private static final UNLOCK_REVEAL_DELAY_MS:J = 0xc8L

.field private static final WINDOW_EXTRA_HEIGHT_DP:F = 55.0f

.field private static final WINDOW_FALLBACK_MS:J = 0x3a98L


# instance fields
.field private final audio:Ldev/android/dynamicisland/island/feedback/AudioLevels;

.field private barState:I

.field private centerYLandscape:F

.field private centerYPortrait:F

.field private final ctx:Landroid/content/Context;

.field private final density:F

.field private dozing:Z

.field private final exit:Ldev/android/dynamicisland/island/window/ExitAnimationBridge;

.field private exitPackages:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final fader:Ldev/android/dynamicisland/island/window/StatusBarIconFader;

.field private final host:Ldev/android/dynamicisland/island/view/IslandHost;

.field private landscapeSuppressed:Z

.field private lastSuppressed:Z

.field private final main:Landroid/os/Handler;

.field private neededHeight:I

.field private revealPending:Z

.field private final revealTimer:Ljava/lang/Runnable;

.field private final scratch:Landroid/graphics/RectF;

.field private final screenPos:[I

.field private final statusBarLayoutListener:Landroid/view/View$OnLayoutChangeListener;

.field private statusBarView:Landroid/view/View;

.field private statusBarWindowState:I

.field private view:Ldev/android/dynamicisland/island/view/IslandView;

.field private window:Ldev/android/dynamicisland/island/window/IslandWindow;

.field private final windowListener:Ldev/android/dynamicisland/island/window/IslandWindow$Listener;


# direct methods
.method public static synthetic $r8$lambda$253kZWReGfHBBobHdphLzBd4_78(Ldev/android/dynamicisland/island/IslandPlacement;Landroid/os/Handler;Landroid/view/View;IIIIIIII)V
    .registers 11

    invoke-direct/range {p0 .. p10}, Ldev/android/dynamicisland/island/IslandPlacement;->lambda$new$0(Landroid/os/Handler;Landroid/view/View;IIIIIIII)V

    return-void
.end method

.method public static synthetic $r8$lambda$ER-9AVONgwSrJU5wEPNesHdmHjw(Ldev/android/dynamicisland/island/IslandPlacement;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/island/IslandPlacement;->onRevealDelayElapsed()V

    return-void
.end method

.method public static synthetic $r8$lambda$nD7BrT12fgmoYCfnwpfamI1dAIw(Ldev/android/dynamicisland/island/IslandPlacement;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/island/IslandPlacement;->createWindowWithoutStatusBar()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/ClassLoader;Ldev/android/dynamicisland/island/view/IslandHost;Ldev/android/dynamicisland/island/window/IslandWindow$Listener;Ldev/android/dynamicisland/island/feedback/AudioLevels;)V
    .registers 8

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->centerYPortrait:F

    .line 83
    iput v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->centerYLandscape:F

    .line 85
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->exitPackages:Ljava/util/Set;

    .line 86
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->scratch:Landroid/graphics/RectF;

    .line 87
    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->screenPos:[I

    .line 89
    new-instance v0, Ldev/android/dynamicisland/island/IslandPlacement$1;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/island/IslandPlacement$1;-><init>(Ldev/android/dynamicisland/island/IslandPlacement;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->revealTimer:Ljava/lang/Runnable;

    .line 94
    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->ctx:Landroid/content/Context;

    .line 95
    iput-object p2, p0, Ldev/android/dynamicisland/island/IslandPlacement;->main:Landroid/os/Handler;

    .line 96
    iput-object p4, p0, Ldev/android/dynamicisland/island/IslandPlacement;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    .line 97
    iput-object p5, p0, Ldev/android/dynamicisland/island/IslandPlacement;->windowListener:Ldev/android/dynamicisland/island/window/IslandWindow$Listener;

    .line 98
    iput-object p6, p0, Ldev/android/dynamicisland/island/IslandPlacement;->audio:Ldev/android/dynamicisland/island/feedback/AudioLevels;

    .line 99
    new-instance p4, Ldev/android/dynamicisland/island/IslandPlacement$2;

    invoke-direct {p4, p0, p2}, Ldev/android/dynamicisland/island/IslandPlacement$2;-><init>(Ldev/android/dynamicisland/island/IslandPlacement;Landroid/os/Handler;)V

    iput-object p4, p0, Ldev/android/dynamicisland/island/IslandPlacement;->statusBarLayoutListener:Landroid/view/View$OnLayoutChangeListener;

    .line 100
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->density:F

    .line 101
    new-instance p1, Ldev/android/dynamicisland/island/window/ExitAnimationBridge;

    invoke-direct {p1, p3}, Ldev/android/dynamicisland/island/window/ExitAnimationBridge;-><init>(Ljava/lang/ClassLoader;)V

    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->exit:Ldev/android/dynamicisland/island/window/ExitAnimationBridge;

    .line 102
    new-instance p1, Ldev/android/dynamicisland/island/window/StatusBarIconFader;

    iget p2, p0, Ldev/android/dynamicisland/island/IslandPlacement;->density:F

    invoke-direct {p1, p2}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;-><init>(F)V

    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->fader:Ldev/android/dynamicisland/island/window/StatusBarIconFader;

    .line 103
    return-void
.end method

.method private applyWindowHeight()V
    .registers 5

    .line 353
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->window:Ldev/android/dynamicisland/island/window/IslandWindow;

    if-nez v0, :cond_5

    .line 354
    return-void

    .line 356
    :cond_5
    iget v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->neededHeight:I

    invoke-direct {p0}, Ldev/android/dynamicisland/island/IslandPlacement;->pillCenterY()F

    move-result v1

    iget v2, p0, Ldev/android/dynamicisland/island/IslandPlacement;->density:F

    const/high16 v3, 0x425c0000    # 55.0f

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 357
    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->view:Ldev/android/dynamicisland/island/view/IslandView;

    if-eqz v1, :cond_33

    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/view/IslandView;->isExpanded()Z

    move-result v1

    if-eqz v1, :cond_33

    .line 358
    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->window:Ldev/android/dynamicisland/island/window/IslandWindow;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/window/IslandWindow;->windowBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 360
    :cond_33
    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->window:Ldev/android/dynamicisland/island/window/IslandWindow;

    invoke-virtual {v1, v0}, Ldev/android/dynamicisland/island/window/IslandWindow;->setWindowHeight(I)V

    .line 361
    return-void
.end method

.method private cameraHoleDiameter(F)F
    .registers 5

    .line 323
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->window:Ldev/android/dynamicisland/island/window/IslandWindow;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/window/IslandWindow;->cutout()Landroid/view/DisplayCutout;

    move-result-object v0

    .line 324
    if-nez v0, :cond_a

    const/4 v0, 0x0

    goto :goto_e

    :cond_a
    invoke-virtual {v0}, Landroid/view/DisplayCutout;->getBoundingRectTop()Landroid/graphics/Rect;

    move-result-object v0

    .line 325
    :goto_e
    if-eqz v0, :cond_3b

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3b

    .line 326
    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v1

    sub-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget v1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->density:F

    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v1, v2

    cmpl-float p1, p1, v1

    if-ltz p1, :cond_29

    goto :goto_3b

    .line 329
    :cond_29
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result p1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    int-to-float p1, p1

    const v0, 0x3f47ae14    # 0.78f

    mul-float/2addr p1, v0

    return p1

    .line 327
    :cond_3b
    :goto_3b
    const/4 p1, 0x0

    return p1
.end method

.method private createWindowWithoutStatusBar()V
    .registers 3

    .line 131
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->window:Ldev/android/dynamicisland/island/window/IslandWindow;

    if-nez v0, :cond_14

    .line 132
    const-string v0, "status bar view never attached, creating the island window without it"

    invoke-static {v0}, Ldev/android/dynamicisland/xposed/XLog;->i(Ljava/lang/String;)V

    .line 133
    const-string v0, "window"

    const-string v1, "created by fallback timer (status bar view not seen)"

    invoke-static {v0, v1}, Ldev/android/dynamicisland/xposed/Diagnostics;->fact(Ljava/lang/String;Ljava/lang/String;)V

    .line 134
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/island/IslandPlacement;->ensureWindow(Z)V

    .line 136
    :cond_14
    return-void
.end method

.method private synthetic lambda$new$0(Landroid/os/Handler;Landroid/view/View;IIIIIIII)V
    .registers 11

    .line 99
    new-instance p2, Ldev/android/dynamicisland/island/IslandController$4;

    invoke-direct {p2, p0}, Ldev/android/dynamicisland/island/IslandController$4;-><init>(Ldev/android/dynamicisland/island/IslandPlacement;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private onRevealDelayElapsed()V
    .registers 2

    .line 221
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->revealPending:Z

    .line 222
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/IslandPlacement;->updateSuppression()V

    .line 223
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->view:Ldev/android/dynamicisland/island/view/IslandView;

    if-eqz v0, :cond_f

    .line 224
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/IslandView;->reveal()V

    .line 226
    :cond_f
    return-void
.end method

.method private pillCenterX(I)F
    .registers 4

    .line 302
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->pillAnchor()I

    move-result v0

    packed-switch v0, :pswitch_data_20

    .line 310
    int-to-float p1, p1

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    goto :goto_16

    .line 307
    :pswitch_c
    int-to-float p1, p1

    const/high16 v0, 0x3f400000    # 0.75f

    mul-float/2addr p1, v0

    .line 308
    goto :goto_16

    .line 304
    :pswitch_11
    int-to-float p1, p1

    const/high16 v0, 0x3e800000    # 0.25f

    mul-float/2addr p1, v0

    .line 305
    nop

    .line 313
    :goto_16
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->pillXDp()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->density:F

    mul-float/2addr v0, v1

    add-float/2addr p1, v0

    return p1

    :pswitch_data_20
    .packed-switch 0x2
        :pswitch_11
        :pswitch_c
    .end packed-switch
.end method

.method private pillCenterY()F
    .registers 4

    .line 318
    invoke-direct {p0}, Ldev/android/dynamicisland/island/IslandPlacement;->statusBarCenterY()F

    move-result v0

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->pillYDp()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Ldev/android/dynamicisland/island/IslandPlacement;->density:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method private static pillRect(FFFF)Landroid/graphics/Rect;
    .registers 7

    .line 396
    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p2, v0

    .line 397
    div-float/2addr p3, v0

    .line 398
    new-instance v1, Landroid/graphics/Rect;

    div-float/2addr p0, v0

    sub-float v0, p0, p2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    sub-float v2, p1, p3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-float/2addr p0, p2

    .line 399
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    add-float/2addr p3, p1

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-direct {v1, v0, v2, p0, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 398
    return-object v1
.end method

.method private statusBarCenterY()F
    .registers 5

    .line 334
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->statusBarView:Landroid/view/View;

    if-eqz v0, :cond_41

    .line 335
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->statusBarView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    const-string v2, "com.android.systemui"

    const-string v3, "status_bar_contents"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 336
    if-nez v0, :cond_18

    const/4 v0, 0x0

    goto :goto_1e

    :cond_18
    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->statusBarView:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 337
    :goto_1e
    if-eqz v0, :cond_41

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    if-lez v1, :cond_41

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_41

    .line 338
    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->screenPos:[I

    invoke-virtual {v0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 339
    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->screenPos:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    add-float/2addr v1, v0

    return v1

    .line 342
    :cond_41
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "status_bar_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 343
    if-eqz v0, :cond_5e

    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    goto :goto_63

    :cond_5e
    const/high16 v0, 0x41f00000    # 30.0f

    iget v1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->density:F

    mul-float/2addr v0, v1

    .line 344
    :goto_63
    const v1, 0x3f07ae14    # 0.53f

    mul-float/2addr v0, v1

    return v0
.end method

.method private syncFrame()V
    .registers 6

    .line 414
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/IslandPlacement;->ready()Z

    move-result v0

    if-nez v0, :cond_7

    .line 415
    return-void

    .line 417
    :cond_7
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->window:Ldev/android/dynamicisland/island/window/IslandWindow;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/window/IslandWindow;->invalidateTouchRegion()V

    .line 418
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/IslandView;->isFullyHidden()Z

    move-result v0

    .line 419
    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->window:Ldev/android/dynamicisland/island/window/IslandWindow;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ldev/android/dynamicisland/island/window/IslandWindow;->setShown(Z)V

    .line 420
    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/view/IslandView;->shadePulled()Z

    move-result v1

    if-nez v1, :cond_3f

    .line 421
    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, p0, Ldev/android/dynamicisland/island/IslandPlacement;->scratch:Landroid/graphics/RectF;

    invoke-virtual {v1, v3}, Ldev/android/dynamicisland/island/view/IslandView;->getCoverageBounds(Landroid/graphics/RectF;)V

    .line 422
    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->fader:Ldev/android/dynamicisland/island/window/StatusBarIconFader;

    iget-object v3, p0, Ldev/android/dynamicisland/island/IslandPlacement;->scratch:Landroid/graphics/RectF;

    if-nez v0, :cond_3b

    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/IslandView;->visibleAlpha()F

    move-result v0

    const v4, 0x3e99999a    # 0.3f

    cmpl-float v0, v0, v4

    if-lez v0, :cond_3b

    goto :goto_3c

    :cond_3b
    const/4 v2, 0x0

    :goto_3c
    invoke-virtual {v1, v3, v2}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->update(Landroid/graphics/RectF;Z)V

    .line 424
    :cond_3f
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->audio:Ldev/android/dynamicisland/island/feedback/AudioLevels;

    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/view/IslandView;->needsAudio()Z

    move-result v1

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/feedback/AudioLevels;->setActive(Z)V

    .line 425
    return-void
.end method


# virtual methods
.method ensureWindow(Z)V
    .registers 6

    .line 162
    invoke-static {}, Ldev/android/dynamicisland/island/NativeBridge;->shouldRun()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 163
    :cond_7
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->window:Ldev/android/dynamicisland/island/window/IslandWindow;

    if-nez v0, :cond_5c

    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->statusBarView:Landroid/view/View;

    if-nez v0, :cond_12

    if-nez p1, :cond_12

    goto :goto_5c

    .line 167
    :cond_12
    const/4 p1, 0x0

    :try_start_13
    new-instance v0, Ldev/android/dynamicisland/island/window/IslandWindow;

    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->ctx:Landroid/content/Context;

    iget-object v2, p0, Ldev/android/dynamicisland/island/IslandPlacement;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    iget-object v3, p0, Ldev/android/dynamicisland/island/IslandPlacement;->windowListener:Ldev/android/dynamicisland/island/window/IslandWindow$Listener;

    invoke-direct {v0, v1, v2, v3}, Ldev/android/dynamicisland/island/window/IslandWindow;-><init>(Landroid/content/Context;Ldev/android/dynamicisland/island/view/IslandHost;Ldev/android/dynamicisland/island/window/IslandWindow$Listener;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->window:Ldev/android/dynamicisland/island/window/IslandWindow;

    .line 168
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->window:Ldev/android/dynamicisland/island/window/IslandWindow;

    iget-object v0, v0, Ldev/android/dynamicisland/island/window/IslandWindow;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iput-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->view:Ldev/android/dynamicisland/island/view/IslandView;

    .line 169
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->window:Ldev/android/dynamicisland/island/window/IslandWindow;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/window/IslandWindow;->setShown(Z)V

    .line 170
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/IslandPlacement;->updateGeometry()V

    .line 171
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->window:Ldev/android/dynamicisland/island/window/IslandWindow;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/window/IslandWindow;->attach()V

    .line 172
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->window:Ldev/android/dynamicisland/island/window/IslandWindow;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/window/IslandWindow;->isAdded()Z

    move-result v0

    if-nez v0, :cond_46

    .line 173
    const-string v0, "island window could not be added, retrying on the next refresh"

    invoke-static {v0}, Ldev/android/dynamicisland/xposed/XLog;->event(Ljava/lang/String;)V

    .line 174
    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->window:Ldev/android/dynamicisland/island/window/IslandWindow;

    .line 175
    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->view:Ldev/android/dynamicisland/island/view/IslandView;

    .line 176
    return-void

    .line 178
    :cond_46
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/IslandPlacement;->updateSuppression()V

    .line 179
    const-string v0, "window"

    const-string v1, "created"

    invoke-static {v0, v1}, Ldev/android/dynamicisland/xposed/Diagnostics;->fact(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_50
    .catchall {:try_start_13 .. :try_end_50} :catchall_51

    .line 184
    goto :goto_5b

    .line 180
    :catchall_51
    move-exception v0

    .line 181
    const-string v1, "island window creation failed"

    invoke-static {v1, v0}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 182
    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->window:Ldev/android/dynamicisland/island/window/IslandWindow;

    .line 183
    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->view:Ldev/android/dynamicisland/island/view/IslandView;

    .line 185
    :goto_5b
    return-void

    .line 164
    :cond_5c
    :goto_5c
    return-void
.end method

.method public nativeStop()V
    .registers 3

    .line 427
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->statusBarView:Landroid/view/View;

    if-eqz v0, :cond_9

    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->statusBarView:Landroid/view/View;

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/island/IslandPlacement;->statusBarDetached(Landroid/view/View;)V

    .line 428
    :cond_9
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->window:Ldev/android/dynamicisland/island/window/IslandWindow;

    if-eqz v0, :cond_12

    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->window:Ldev/android/dynamicisland/island/window/IslandWindow;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/window/IslandWindow;->detach()V

    .line 429
    :cond_12
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->window:Ldev/android/dynamicisland/island/window/IslandWindow;

    iput-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->view:Ldev/android/dynamicisland/island/view/IslandView;

    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->revealPending:Z

    .line 430
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->main:Landroid/os/Handler;

    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->revealTimer:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 431
    return-void
.end method

.method onFrame()V
    .registers 3

    .line 407
    :try_start_0
    invoke-direct {p0}, Ldev/android/dynamicisland/island/IslandPlacement;->syncFrame()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 410
    goto :goto_a

    .line 408
    :catchall_4
    move-exception v0

    .line 409
    const-string v1, "IslandController.onIslandFrame"

    invoke-static {v1, v0}, Ldev/android/dynamicisland/xposed/XLog;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 411
    :goto_a
    return-void
.end method

.method pushExitTargets(Z)V
    .registers 10

    .line 380
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/IslandPlacement;->ready()Z

    move-result v0

    if-nez v0, :cond_7

    .line 381
    return-void

    .line 383
    :cond_7
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->window:Ldev/android/dynamicisland/island/window/IslandWindow;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/window/IslandWindow;->windowBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 384
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 385
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 386
    iget-object v2, p0, Ldev/android/dynamicisland/island/IslandPlacement;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v3, p0, Ldev/android/dynamicisland/island/IslandPlacement;->scratch:Landroid/graphics/RectF;

    invoke-virtual {v2, v3}, Ldev/android/dynamicisland/island/view/IslandView;->getRestingPillBounds(Landroid/graphics/RectF;)V

    .line 387
    iget-object v2, p0, Ldev/android/dynamicisland/island/IslandPlacement;->scratch:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    iget v3, p0, Ldev/android/dynamicisland/island/IslandPlacement;->density:F

    const/high16 v4, 0x42b40000    # 90.0f

    mul-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 388
    iget-object v3, p0, Ldev/android/dynamicisland/island/IslandPlacement;->scratch:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    iget v4, p0, Ldev/android/dynamicisland/island/IslandPlacement;->density:F

    const/high16 v5, 0x41f00000    # 30.0f

    mul-float/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 389
    iget v4, p0, Ldev/android/dynamicisland/island/IslandPlacement;->centerYPortrait:F

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    if-lez v4, :cond_54

    iget v4, p0, Ldev/android/dynamicisland/island/IslandPlacement;->centerYPortrait:F

    goto :goto_59

    :cond_54
    const/high16 v4, 0x41b00000    # 22.0f

    iget v6, p0, Ldev/android/dynamicisland/island/IslandPlacement;->density:F

    mul-float/2addr v4, v6

    .line 390
    :goto_59
    iget v6, p0, Ldev/android/dynamicisland/island/IslandPlacement;->centerYLandscape:F

    cmpl-float v5, v6, v5

    if-lez v5, :cond_62

    iget v5, p0, Ldev/android/dynamicisland/island/IslandPlacement;->centerYLandscape:F

    goto :goto_67

    :cond_62
    const/high16 v5, 0x41700000    # 15.0f

    iget v6, p0, Ldev/android/dynamicisland/island/IslandPlacement;->density:F

    mul-float/2addr v5, v6

    .line 391
    :goto_67
    iget-object v6, p0, Ldev/android/dynamicisland/island/IslandPlacement;->exit:Ldev/android/dynamicisland/island/window/ExitAnimationBridge;

    iget-object v7, p0, Ldev/android/dynamicisland/island/IslandPlacement;->exitPackages:Ljava/util/Set;

    int-to-float v1, v1

    invoke-static {v1, v4, v2, v3}, Ldev/android/dynamicisland/island/IslandPlacement;->pillRect(FFFF)Landroid/graphics/Rect;

    move-result-object v1

    int-to-float v0, v0

    .line 392
    invoke-static {v0, v5, v2, v3}, Ldev/android/dynamicisland/island/IslandPlacement;->pillRect(FFFF)Landroid/graphics/Rect;

    move-result-object v0

    .line 391
    invoke-virtual {v6, v7, v1, v0, p1}, Ldev/android/dynamicisland/island/window/ExitAnimationBridge;->push(Ljava/util/Collection;Landroid/graphics/Rect;Landroid/graphics/Rect;Z)V

    .line 393
    return-void
.end method

.method ready()Z
    .registers 2

    .line 121
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->window:Ldev/android/dynamicisland/island/window/IslandWindow;

    if-eqz v0, :cond_a

    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->view:Ldev/android/dynamicisland/island/view/IslandView;

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method scheduleFallbackWindow()V
    .registers 5

    .line 127
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->main:Landroid/os/Handler;

    new-instance v1, Ldev/android/dynamicisland/island/IslandPlacement$0;

    invoke-direct {v1, p0}, Ldev/android/dynamicisland/island/IslandPlacement$0;-><init>(Ldev/android/dynamicisland/island/IslandPlacement;)V

    const-wide/16 v2, 0x3a98

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 128
    return-void
.end method

.method setBarState(I)V
    .registers 7

    .line 191
    iget v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->barState:I

    if-ne v0, p1, :cond_5

    .line 192
    return-void

    .line 194
    :cond_5
    iget v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->barState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_12

    iget v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->barState:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_10

    goto :goto_12

    :cond_10
    const/4 v0, 0x0

    goto :goto_13

    :cond_12
    :goto_12
    move v0, v1

    .line 195
    :goto_13
    iget v2, p0, Ldev/android/dynamicisland/island/IslandPlacement;->barState:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "status bar state "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " -> "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldev/android/dynamicisland/xposed/XLog;->event(Ljava/lang/String;)V

    .line 196
    iput p1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->barState:I

    .line 197
    if-eqz v0, :cond_4d

    if-nez p1, :cond_4d

    .line 198
    iput-boolean v1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->revealPending:Z

    .line 199
    iget-object p1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->main:Landroid/os/Handler;

    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->revealTimer:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 200
    iget-object p1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->main:Landroid/os/Handler;

    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->revealTimer:Ljava/lang/Runnable;

    const-wide/16 v1, 0xc8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 202
    :cond_4d
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/IslandPlacement;->updateSuppression()V

    .line 203
    return-void
.end method

.method setDozing(Z)V
    .registers 4

    .line 206
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->dozing:Z

    if-eq v0, p1, :cond_1f

    .line 207
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dozing "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/android/dynamicisland/xposed/XLog;->event(Ljava/lang/String;)V

    .line 208
    iput-boolean p1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->dozing:Z

    .line 209
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/IslandPlacement;->updateSuppression()V

    .line 211
    :cond_1f
    return-void
.end method

.method setNeededHeight(I)V
    .registers 2

    .line 348
    iput p1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->neededHeight:I

    .line 349
    invoke-direct {p0}, Ldev/android/dynamicisland/island/IslandPlacement;->applyWindowHeight()V

    .line 350
    return-void
.end method

.method setOngoingActivityController(Ljava/lang/Object;)V
    .registers 3

    .line 366
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->exit:Ldev/android/dynamicisland/island/window/ExitAnimationBridge;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/window/ExitAnimationBridge;->setOngoingActivityController(Ljava/lang/Object;)V

    .line 367
    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->exitPackages:Ljava/util/Set;

    .line 368
    return-void
.end method

.method setStatusBarWindowState(I)V
    .registers 3

    .line 214
    iget v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->statusBarWindowState:I

    if-eq v0, p1, :cond_9

    .line 215
    iput p1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->statusBarWindowState:I

    .line 216
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/IslandPlacement;->updateSuppression()V

    .line 218
    :cond_9
    return-void
.end method

.method statusBar()Landroid/view/View;
    .registers 2

    .line 116
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->statusBarView:Landroid/view/View;

    return-object v0
.end method

.method statusBarAttached(Landroid/view/View;)V
    .registers 4

    .line 139
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->statusBarView:Landroid/view/View;

    if-ne v0, p1, :cond_5

    .line 140
    return-void

    .line 142
    :cond_5
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->statusBarView:Landroid/view/View;

    if-eqz v0, :cond_10

    .line 143
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->statusBarView:Landroid/view/View;

    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->statusBarLayoutListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 145
    :cond_10
    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->statusBarView:Landroid/view/View;

    .line 146
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->statusBarLayoutListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {p1, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 147
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->fader:Ldev/android/dynamicisland/island/window/StatusBarIconFader;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->attach(Landroid/view/View;)V

    .line 148
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/IslandPlacement;->ensureWindow(Z)V

    .line 149
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/IslandPlacement;->updateGeometry()V

    .line 150
    return-void
.end method

.method statusBarDetached(Landroid/view/View;)V
    .registers 3

    .line 153
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->statusBarView:Landroid/view/View;

    if-eq v0, p1, :cond_5

    .line 154
    return-void

    .line 156
    :cond_5
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->statusBarLayoutListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {p1, v0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 157
    iget-object p1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->fader:Ldev/android/dynamicisland/island/window/StatusBarIconFader;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->detach()V

    .line 158
    const/4 p1, 0x0

    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->statusBarView:Landroid/view/View;

    .line 159
    return-void
.end method

.method updateExitPackages(Ljava/util/Set;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 372
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->exitPackages:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 373
    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->exitPackages:Ljava/util/Set;

    .line 374
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/IslandPlacement;->pushExitTargets(Z)V

    .line 376
    :cond_e
    return-void
.end method

.method updateGeometry()V
    .registers 16

    .line 247
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->window:Ldev/android/dynamicisland/island/window/IslandWindow;

    if-nez v0, :cond_5

    .line 248
    return-void

    .line 250
    :cond_5
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->window:Ldev/android/dynamicisland/island/window/IslandWindow;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/window/IslandWindow;->windowBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 251
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    .line 252
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    .line 253
    if-lez v2, :cond_f8

    if-gtz v0, :cond_19

    goto/16 :goto_f8

    .line 256
    :cond_19
    invoke-direct {p0, v2}, Ldev/android/dynamicisland/island/IslandPlacement;->pillCenterX(I)F

    move-result v1

    .line 257
    invoke-direct {p0}, Ldev/android/dynamicisland/island/IslandPlacement;->pillCenterY()F

    move-result v3

    .line 259
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->pillAnchor()I

    move-result v4

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-nez v4, :cond_37

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->pillXDp()I

    move-result v4

    if-nez v4, :cond_37

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->pillYDp()I

    move-result v4

    if-nez v4, :cond_37

    move v4, v7

    goto :goto_38

    :cond_37
    move v4, v8

    .line 260
    :goto_38
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->holeMode()I

    move-result v5

    if-ne v5, v7, :cond_40

    move v9, v7

    goto :goto_41

    :cond_40
    move v9, v8

    .line 261
    :goto_41
    int-to-float v5, v2

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v5, v6

    const/4 v10, 0x0

    if-eqz v9, :cond_52

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->holeXDp()I

    move-result v11

    int-to-float v11, v11

    iget v12, p0, Ldev/android/dynamicisland/island/IslandPlacement;->density:F

    mul-float/2addr v11, v12

    goto :goto_53

    :cond_52
    move v11, v10

    :goto_53
    add-float/2addr v11, v6

    .line 262
    invoke-direct {p0}, Ldev/android/dynamicisland/island/IslandPlacement;->statusBarCenterY()F

    move-result v6

    if-eqz v9, :cond_63

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->holeYDp()I

    move-result v12

    int-to-float v12, v12

    iget v13, p0, Ldev/android/dynamicisland/island/IslandPlacement;->density:F

    mul-float/2addr v12, v13

    goto :goto_64

    :cond_63
    move v12, v10

    :goto_64
    add-float/2addr v12, v6

    .line 263
    if-eqz v4, :cond_6e

    if-eqz v9, :cond_6e

    .line 264
    nop

    .line 265
    move v1, v4

    move v3, v11

    move v4, v12

    goto :goto_72

    .line 267
    :cond_6e
    move v14, v3

    move v3, v1

    move v1, v4

    move v4, v14

    :goto_72
    if-le v2, v0, :cond_76

    move v6, v7

    goto :goto_77

    :cond_76
    move v6, v8

    .line 268
    :goto_77
    if-eqz v6, :cond_7c

    .line 269
    iput v4, p0, Ldev/android/dynamicisland/island/IslandPlacement;->centerYLandscape:F

    goto :goto_7e

    .line 271
    :cond_7c
    iput v4, p0, Ldev/android/dynamicisland/island/IslandPlacement;->centerYPortrait:F

    .line 273
    :goto_7e
    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v6

    int-to-float v6, v6

    iget v13, p0, Ldev/android/dynamicisland/island/IslandPlacement;->density:F

    div-float/2addr v6, v13

    const/high16 v13, 0x44160000    # 600.0f

    cmpl-float v6, v6, v13

    if-ltz v6, :cond_8e

    move v6, v7

    goto :goto_8f

    :cond_8e
    move v6, v8

    .line 274
    :goto_8f
    if-nez v6, :cond_9c

    int-to-float v0, v0

    const v13, 0x3f99999a    # 1.2f

    mul-float/2addr v0, v13

    cmpl-float v0, v5, v0

    if-lez v0, :cond_9c

    move v0, v7

    goto :goto_9d

    :cond_9c
    move v0, v8

    :goto_9d
    iput-boolean v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->landscapeSuppressed:Z

    .line 276
    nop

    .line 277
    if-eqz v1, :cond_bb

    .line 278
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->holeMode()I

    move-result v0

    packed-switch v0, :pswitch_data_fa

    .line 285
    invoke-direct {p0, v3}, Ldev/android/dynamicisland/island/IslandPlacement;->cameraHoleDiameter(F)F

    move-result v10

    move v5, v10

    goto :goto_bc

    .line 283
    :pswitch_af
    goto :goto_bb

    .line 280
    :pswitch_b0
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->holeDiameterDp()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->density:F

    mul-float v10, v0, v1

    .line 281
    move v5, v10

    goto :goto_bc

    .line 289
    :cond_bb
    :goto_bb
    move v5, v10

    :goto_bc
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->pillHeightPercent()I

    move-result v1

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->pillMinWidthDp()I

    move-result v10

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->pillMaxWidthDp()I

    move-result v13

    invoke-virtual {v0, v1, v10, v13}, Ldev/android/dynamicisland/island/view/IslandView;->setPillSize(III)V

    .line 290
    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual/range {v1 .. v6}, Ldev/android/dynamicisland/island/view/IslandView;->setGeometry(IFFFZ)V

    .line 292
    if-eqz v9, :cond_db

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->placementPreviewActive()Z

    move-result v0

    if-eqz v0, :cond_db

    goto :goto_dc

    :cond_db
    move v7, v8

    .line 293
    :goto_dc
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->view:Ldev/android/dynamicisland/island/view/IslandView;

    if-eqz v7, :cond_e1

    goto :goto_e3

    :cond_e1
    const/high16 v11, -0x40800000    # -1.0f

    :goto_e3
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->holeDiameterDp()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Ldev/android/dynamicisland/island/IslandPlacement;->density:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v11, v12, v1}, Ldev/android/dynamicisland/island/view/IslandView;->setHoleMarker(FFF)V

    .line 294
    invoke-direct {p0}, Ldev/android/dynamicisland/island/IslandPlacement;->applyWindowHeight()V

    .line 295
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/IslandPlacement;->updateSuppression()V

    .line 296
    invoke-virtual {p0, v8}, Ldev/android/dynamicisland/island/IslandPlacement;->pushExitTargets(Z)V

    .line 297
    return-void

    .line 254
    :cond_f8
    :goto_f8
    return-void

    nop

    :pswitch_data_fa
    .packed-switch 0x1
        :pswitch_b0
        :pswitch_af
    .end packed-switch
.end method

.method updateSuppression()V
    .registers 10

    .line 229
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->view:Ldev/android/dynamicisland/island/view/IslandView;

    if-nez v0, :cond_5

    .line 230
    return-void

    .line 232
    :cond_5
    iget v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->barState:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_13

    iget v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->barState:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_11

    goto :goto_13

    :cond_11
    move v0, v1

    goto :goto_14

    :cond_13
    :goto_13
    move v0, v2

    .line 233
    :goto_14
    iget v3, p0, Ldev/android/dynamicisland/island/IslandPlacement;->statusBarWindowState:I

    if-eqz v3, :cond_1a

    move v3, v2

    goto :goto_1b

    :cond_1a
    move v3, v1

    .line 234
    :goto_1b
    if-nez v0, :cond_2b

    iget-boolean v4, p0, Ldev/android/dynamicisland/island/IslandPlacement;->dozing:Z

    if-nez v4, :cond_2b

    if-nez v3, :cond_2b

    iget-boolean v4, p0, Ldev/android/dynamicisland/island/IslandPlacement;->landscapeSuppressed:Z

    if-nez v4, :cond_2b

    iget-boolean v4, p0, Ldev/android/dynamicisland/island/IslandPlacement;->revealPending:Z

    if-eqz v4, :cond_2c

    :cond_2b
    move v1, v2

    .line 235
    :cond_2c
    iget-boolean v2, p0, Ldev/android/dynamicisland/island/IslandPlacement;->lastSuppressed:Z

    if-eq v1, v2, :cond_8d

    .line 236
    iput-boolean v1, p0, Ldev/android/dynamicisland/island/IslandPlacement;->lastSuppressed:Z

    .line 237
    if-eqz v1, :cond_37

    const-string v2, "hidden"

    goto :goto_39

    :cond_37
    const-string v2, "shown"

    :goto_39
    iget-boolean v4, p0, Ldev/android/dynamicisland/island/IslandPlacement;->dozing:Z

    iget-boolean v5, p0, Ldev/android/dynamicisland/island/IslandPlacement;->landscapeSuppressed:Z

    iget-boolean v6, p0, Ldev/android/dynamicisland/island/IslandPlacement;->revealPending:Z

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "island "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, " (keyguard="

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " dozing="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " fullscreen="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " landscape="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " unlockReveal="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/android/dynamicisland/xposed/XLog;->event(Ljava/lang/String;)V

    .line 240
    :cond_8d
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/view/IslandView;->setSuppressed(Z)V

    .line 241
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/IslandPlacement;->onFrame()V

    .line 242
    return-void
.end method

.method view()Ldev/android/dynamicisland/island/view/IslandView;
    .registers 2

    .line 108
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->view:Ldev/android/dynamicisland/island/view/IslandView;

    return-object v0
.end method

.method window()Ldev/android/dynamicisland/island/window/IslandWindow;
    .registers 2

    .line 112
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandPlacement;->window:Ldev/android/dynamicisland/island/window/IslandWindow;

    return-object v0
.end method
