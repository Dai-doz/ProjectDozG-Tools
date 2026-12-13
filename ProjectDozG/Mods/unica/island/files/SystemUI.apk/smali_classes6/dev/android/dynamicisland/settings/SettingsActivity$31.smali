.class public final synthetic Ldev/android/dynamicisland/settings/SettingsActivity$31;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/SettingsActivity;"
    method = "lambda$chooseApps$19"
    proto = "(Ljava/util/Set;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/SettingsActivity;

.field public final synthetic f$1:Ljava/util/Set;

.field public final synthetic f$2:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/SettingsActivity;Ljava/util/Set;Ljava/lang/Runnable;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity$31;->f$0:Ldev/android/dynamicisland/settings/SettingsActivity;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/SettingsActivity$31;->f$1:Ljava/util/Set;

    iput-object p3, p0, Ldev/android/dynamicisland/settings/SettingsActivity$31;->f$2:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity$31;->f$0:Ldev/android/dynamicisland/settings/SettingsActivity;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity$31;->f$1:Ljava/util/Set;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/SettingsActivity$31;->f$2:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2, p1, p2}, Ldev/android/dynamicisland/settings/SettingsActivity;->$r8$lambda$YVHqGfQQM6TL8_EJaS2FFXTBqzs(Ldev/android/dynamicisland/settings/SettingsActivity;Ljava/util/Set;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V

    return-void
.end method
