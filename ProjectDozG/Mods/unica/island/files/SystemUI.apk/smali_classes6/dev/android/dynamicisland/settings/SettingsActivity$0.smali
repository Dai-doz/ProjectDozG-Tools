.class public final synthetic Ldev/android/dynamicisland/settings/SettingsActivity$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/SettingsActivity;"
    method = "lambda$secondsRow$12"
    proto = "(Ljava/lang/String;I[II[Landroid/widget/TextView;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/SettingsActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I

.field public final synthetic f$3:[I

.field public final synthetic f$4:I

.field public final synthetic f$5:[Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/SettingsActivity;Ljava/lang/String;I[II[Landroid/widget/TextView;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity$0;->f$0:Ldev/android/dynamicisland/settings/SettingsActivity;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/SettingsActivity$0;->f$1:Ljava/lang/String;

    iput p3, p0, Ldev/android/dynamicisland/settings/SettingsActivity$0;->f$2:I

    iput-object p4, p0, Ldev/android/dynamicisland/settings/SettingsActivity$0;->f$3:[I

    iput p5, p0, Ldev/android/dynamicisland/settings/SettingsActivity$0;->f$4:I

    iput-object p6, p0, Ldev/android/dynamicisland/settings/SettingsActivity$0;->f$5:[Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity$0;->f$0:Ldev/android/dynamicisland/settings/SettingsActivity;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity$0;->f$1:Ljava/lang/String;

    iget v2, p0, Ldev/android/dynamicisland/settings/SettingsActivity$0;->f$2:I

    iget-object v3, p0, Ldev/android/dynamicisland/settings/SettingsActivity$0;->f$3:[I

    iget v4, p0, Ldev/android/dynamicisland/settings/SettingsActivity$0;->f$4:I

    iget-object v5, p0, Ldev/android/dynamicisland/settings/SettingsActivity$0;->f$5:[Landroid/widget/TextView;

    invoke-static/range {v0 .. v5}, Ldev/android/dynamicisland/settings/SettingsActivity;->$r8$lambda$F1bKdcwSvP7TTnIGwrHXzCYn0Ww(Ldev/android/dynamicisland/settings/SettingsActivity;Ljava/lang/String;I[II[Landroid/widget/TextView;)V

    return-void
.end method
