.class public final synthetic Ldev/android/dynamicisland/settings/SettingsActivity$22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/SettingsActivity;"
    method = "lambda$secondsRow$11"
    proto = "(Ljava/lang/String;[I[Landroid/widget/TextView;Landroid/content/DialogInterface;I)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/SettingsActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:[I

.field public final synthetic f$3:[Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/SettingsActivity;Ljava/lang/String;[I[Landroid/widget/TextView;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity$22;->f$0:Ldev/android/dynamicisland/settings/SettingsActivity;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/SettingsActivity$22;->f$1:Ljava/lang/String;

    iput-object p3, p0, Ldev/android/dynamicisland/settings/SettingsActivity$22;->f$2:[I

    iput-object p4, p0, Ldev/android/dynamicisland/settings/SettingsActivity$22;->f$3:[Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 9

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity$22;->f$0:Ldev/android/dynamicisland/settings/SettingsActivity;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity$22;->f$1:Ljava/lang/String;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/SettingsActivity$22;->f$2:[I

    iget-object v3, p0, Ldev/android/dynamicisland/settings/SettingsActivity$22;->f$3:[Landroid/widget/TextView;

    move-object v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Ldev/android/dynamicisland/settings/SettingsActivity;->$r8$lambda$4XP4QvlcdO4o6AKMF4IHiT3ppq0(Ldev/android/dynamicisland/settings/SettingsActivity;Ljava/lang/String;[I[Landroid/widget/TextView;Landroid/content/DialogInterface;I)V

    return-void
.end method
