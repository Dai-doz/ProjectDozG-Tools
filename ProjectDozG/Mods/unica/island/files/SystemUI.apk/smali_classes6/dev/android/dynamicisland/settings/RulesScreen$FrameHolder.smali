.class final Ldev/android/dynamicisland/settings/RulesScreen$FrameHolder;
.super Ljava/lang/Object;
.source "RulesScreen.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/settings/RulesScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FrameHolder"
.end annotation


# instance fields
.field final view:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/settings/SettingsActivity;Ldev/android/dynamicisland/settings/OneUi;Landroid/view/View;)V
    .registers 7

    .line 458
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 459
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen$FrameHolder;->view:Landroid/widget/LinearLayout;

    .line 460
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen$FrameHolder;->view:Landroid/widget/LinearLayout;

    const/16 v0, 0x16

    invoke-virtual {p2, v0}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v1

    const/16 v2, 0x8

    invoke-virtual {p2, v2}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v2

    invoke-virtual {p2, v0}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result p2

    const/4 v0, 0x0

    invoke-virtual {p1, v1, v2, p2, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 461
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen$FrameHolder;->view:Landroid/widget/LinearLayout;

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-direct {p2, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 462
    return-void
.end method
