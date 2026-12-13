.class public final synthetic Ldev/android/dynamicisland/settings/SettingsActivity$26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/SettingsActivity;"
    method = "lambda$appsPage$13"
    proto = "([Landroid/widget/TextView;Landroid/content/DialogInterface;I)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/SettingsActivity;

.field public final synthetic f$1:[Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/SettingsActivity;[Landroid/widget/TextView;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity$26;->f$0:Ldev/android/dynamicisland/settings/SettingsActivity;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/SettingsActivity$26;->f$1:[Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity$26;->f$0:Ldev/android/dynamicisland/settings/SettingsActivity;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity$26;->f$1:[Landroid/widget/TextView;

    invoke-static {v0, v1, p1, p2}, Ldev/android/dynamicisland/settings/SettingsActivity;->$r8$lambda$njOH3e9PQ3OD47LiFHz5UZYdzSM(Ldev/android/dynamicisland/settings/SettingsActivity;[Landroid/widget/TextView;Landroid/content/DialogInterface;I)V

    return-void
.end method
