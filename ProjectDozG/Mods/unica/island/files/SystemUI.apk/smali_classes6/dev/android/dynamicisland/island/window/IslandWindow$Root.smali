.class final Ldev/android/dynamicisland/island/window/IslandWindow$Root;
.super Landroid/widget/FrameLayout;
.source "IslandWindow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/island/window/IslandWindow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Root"
.end annotation


# instance fields
.field private final listener:Ldev/android/dynamicisland/island/window/IslandWindow$Listener;


# direct methods
.method constructor <init>(Landroid/content/Context;Ldev/android/dynamicisland/island/window/IslandWindow$Listener;)V
    .registers 3

    .line 321
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 322
    iput-object p2, p0, Ldev/android/dynamicisland/island/window/IslandWindow$Root;->listener:Ldev/android/dynamicisland/island/window/IslandWindow$Listener;

    .line 323
    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 4

    .line 333
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p1

    .line 334
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow$Root;->listener:Ldev/android/dynamicisland/island/window/IslandWindow$Listener;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ldev/android/dynamicisland/island/window/IslandWindow$Root$0;

    invoke-direct {v1, v0}, Ldev/android/dynamicisland/island/window/IslandWindow$Root$0;-><init>(Ldev/android/dynamicisland/island/window/IslandWindow$Listener;)V

    invoke-virtual {p0, v1}, Ldev/android/dynamicisland/island/window/IslandWindow$Root;->post(Ljava/lang/Runnable;)Z

    .line 335
    return-object p1
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    .line 327
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 328
    iget-object p1, p0, Ldev/android/dynamicisland/island/window/IslandWindow$Root;->listener:Ldev/android/dynamicisland/island/window/IslandWindow$Listener;

    invoke-interface {p1}, Ldev/android/dynamicisland/island/window/IslandWindow$Listener;->onWindowConfigurationChanged()V

    .line 329
    return-void
.end method
