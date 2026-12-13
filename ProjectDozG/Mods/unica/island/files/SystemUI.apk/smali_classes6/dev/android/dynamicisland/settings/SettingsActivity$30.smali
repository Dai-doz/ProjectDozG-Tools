.class public final synthetic Ldev/android/dynamicisland/settings/SettingsActivity$30;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnMultiChoiceClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/SettingsActivity;"
    method = "lambda$chooseApps$18"
    proto = "(Ljava/util/List;Ljava/util/Set;Landroid/content/DialogInterface;IZ)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;Ljava/util/Set;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity$30;->f$0:Ljava/util/List;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/SettingsActivity$30;->f$1:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;IZ)V
    .registers 6

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity$30;->f$0:Ljava/util/List;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity$30;->f$1:Ljava/util/Set;

    invoke-static {v0, v1, p1, p2, p3}, Ldev/android/dynamicisland/settings/SettingsActivity;->lambda$chooseApps$18(Ljava/util/List;Ljava/util/Set;Landroid/content/DialogInterface;IZ)V

    return-void
.end method
