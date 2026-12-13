.class public final synthetic Ldev/android/dynamicisland/settings/SettingsActivity$18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/SettingsActivity;"
    method = "lambda$confirmRestart$22"
    proto = "(Landroid/content/DialogInterface;I)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/SettingsActivity;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/SettingsActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity$18;->f$0:Ldev/android/dynamicisland/settings/SettingsActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity$18;->f$0:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-static {v0, p1, p2}, Ldev/android/dynamicisland/settings/SettingsActivity;->$r8$lambda$szxJ4Ux7hjij6gMXvw2v0Hz23cc(Ldev/android/dynamicisland/settings/SettingsActivity;Landroid/content/DialogInterface;I)V

    return-void
.end method
