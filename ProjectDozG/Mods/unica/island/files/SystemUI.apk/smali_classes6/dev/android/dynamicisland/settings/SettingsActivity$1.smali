.class Ldev/android/dynamicisland/settings/SettingsActivity$1;
.super Landroid/database/ContentObserver;
.source "SettingsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/settings/SettingsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/android/dynamicisland/settings/SettingsActivity;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/settings/SettingsActivity;Landroid/os/Handler;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 44
    iput-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity$1;->this$0:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 2

    .line 45
    iget-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity$1;->this$0:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_19

    iget-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity$1;->this$0:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-static {p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->-$$Nest$fgetstack(Ldev/android/dynamicisland/settings/SettingsActivity;)Ljava/util/Deque;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Deque;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_19

    iget-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity$1;->this$0:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->render()V

    :cond_19
    return-void
.end method
