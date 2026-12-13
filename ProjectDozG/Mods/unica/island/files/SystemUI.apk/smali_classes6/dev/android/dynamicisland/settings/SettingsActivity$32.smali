.class public final synthetic Ldev/android/dynamicisland/settings/SettingsActivity$32;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/SettingsActivity;"
    method = "lambda$chooseApps$21"
    proto = "(Ljava/lang/Runnable;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/SettingsActivity;

.field public final synthetic f$1:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/SettingsActivity;Ljava/lang/Runnable;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity$32;->f$0:Ldev/android/dynamicisland/settings/SettingsActivity;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/SettingsActivity$32;->f$1:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity$32;->f$0:Ldev/android/dynamicisland/settings/SettingsActivity;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity$32;->f$1:Ljava/lang/Runnable;

    invoke-static {v0, v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->$r8$lambda$fKjwKR4tAz-jZCarUtaKSITjKOA(Ldev/android/dynamicisland/settings/SettingsActivity;Ljava/lang/Runnable;)V

    return-void
.end method
