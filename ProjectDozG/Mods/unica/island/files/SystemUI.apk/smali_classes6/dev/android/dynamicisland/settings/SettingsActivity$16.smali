.class public final synthetic Ldev/android/dynamicisland/settings/SettingsActivity$16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/window/OnBackInvokedCallback;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/SettingsActivity;"
    method = "goBack"
    proto = "()V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/SettingsActivity;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/SettingsActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity$16;->f$0:Ldev/android/dynamicisland/settings/SettingsActivity;

    return-void
.end method


# virtual methods
.method public final onBackInvoked()V
    .registers 2

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity$16;->f$0:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->goBack()V

    return-void
.end method
