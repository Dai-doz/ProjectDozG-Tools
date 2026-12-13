.class Ldev/android/dynamicisland/settings/RuleWizard$1;
.super Ljava/lang/Object;
.source "RuleWizard.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/android/dynamicisland/settings/RuleWizard;->page()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/android/dynamicisland/settings/RuleWizard;

.field final synthetic val$verdict:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/settings/RuleWizard;Landroid/widget/TextView;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 160
    iput-object p1, p0, Ldev/android/dynamicisland/settings/RuleWizard$1;->this$0:Ldev/android/dynamicisland/settings/RuleWizard;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/RuleWizard$1;->val$verdict:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 4

    .line 171
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard$1;->this$0:Ldev/android/dynamicisland/settings/RuleWizard;

    invoke-interface {p1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldev/android/dynamicisland/settings/RuleWizard;->-$$Nest$fputsample(Ldev/android/dynamicisland/settings/RuleWizard;Ljava/lang/String;)V

    .line 172
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RuleWizard$1;->val$verdict:Landroid/widget/TextView;

    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard$1;->this$0:Ldev/android/dynamicisland/settings/RuleWizard;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard$1;->this$0:Ldev/android/dynamicisland/settings/RuleWizard;

    invoke-static {v1}, Ldev/android/dynamicisland/settings/RuleWizard;->-$$Nest$fgetsample(Ldev/android/dynamicisland/settings/RuleWizard;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldev/android/dynamicisland/settings/RuleWizard;->-$$Nest$mverdictFor(Ldev/android/dynamicisland/settings/RuleWizard;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 173
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 163
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 167
    return-void
.end method
