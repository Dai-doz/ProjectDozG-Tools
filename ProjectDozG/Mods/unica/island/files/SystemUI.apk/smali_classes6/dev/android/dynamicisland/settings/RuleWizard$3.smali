.class public final synthetic Ldev/android/dynamicisland/settings/RuleWizard$3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/RuleWizard;"
    method = "lambda$textDialog$16"
    proto = "(Ldev/android/dynamicisland/settings/RuleWizard$Text;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/RuleWizard;

.field public final synthetic f$1:Ldev/android/dynamicisland/settings/RuleWizard$Text;

.field public final synthetic f$2:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/RuleWizard;Ldev/android/dynamicisland/settings/RuleWizard$Text;Landroid/widget/EditText;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/RuleWizard$3;->f$0:Ldev/android/dynamicisland/settings/RuleWizard;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/RuleWizard$3;->f$1:Ldev/android/dynamicisland/settings/RuleWizard$Text;

    iput-object p3, p0, Ldev/android/dynamicisland/settings/RuleWizard$3;->f$2:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard$3;->f$0:Ldev/android/dynamicisland/settings/RuleWizard;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard$3;->f$1:Ldev/android/dynamicisland/settings/RuleWizard$Text;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/RuleWizard$3;->f$2:Landroid/widget/EditText;

    invoke-static {v0, v1, v2, p1, p2}, Ldev/android/dynamicisland/settings/RuleWizard;->$r8$lambda$4wERQJBaGOR4Ag4D79Mjh6ZCCq0(Ldev/android/dynamicisland/settings/RuleWizard;Ldev/android/dynamicisland/settings/RuleWizard$Text;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method
