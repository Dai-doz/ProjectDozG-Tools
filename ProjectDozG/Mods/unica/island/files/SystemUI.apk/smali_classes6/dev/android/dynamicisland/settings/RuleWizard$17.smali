.class public final synthetic Ldev/android/dynamicisland/settings/RuleWizard$17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/RuleWizard;"
    method = "lambda$kindRow$14"
    proto = "(ZLandroid/view/View;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/RuleWizard;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/RuleWizard;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/RuleWizard$17;->f$0:Ldev/android/dynamicisland/settings/RuleWizard;

    iput-boolean p2, p0, Ldev/android/dynamicisland/settings/RuleWizard$17;->f$1:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard$17;->f$0:Ldev/android/dynamicisland/settings/RuleWizard;

    iget-boolean v1, p0, Ldev/android/dynamicisland/settings/RuleWizard$17;->f$1:Z

    invoke-static {v0, v1, p1}, Ldev/android/dynamicisland/settings/RuleWizard;->$r8$lambda$TFvP0kgxYCansLBxHeaJibhMf6I(Ldev/android/dynamicisland/settings/RuleWizard;ZLandroid/view/View;)V

    return-void
.end method
