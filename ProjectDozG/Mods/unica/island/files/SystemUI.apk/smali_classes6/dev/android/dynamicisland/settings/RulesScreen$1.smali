.class Ldev/android/dynamicisland/settings/RulesScreen$1;
.super Ljava/lang/Object;
.source "RulesScreen.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/android/dynamicisland/settings/RulesScreen;->testPage()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/android/dynamicisland/settings/RulesScreen;

.field final synthetic val$dictionary:Ldev/android/dynamicisland/island/rules/RuleDictionary;

.field final synthetic val$pkg:Landroid/widget/EditText;

.field final synthetic val$results:Landroid/widget/LinearLayout;

.field final synthetic val$text:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/settings/RulesScreen;Landroid/widget/LinearLayout;Ldev/android/dynamicisland/island/rules/RuleDictionary;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 522
    iput-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen$1;->this$0:Ldev/android/dynamicisland/settings/RulesScreen;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/RulesScreen$1;->val$results:Landroid/widget/LinearLayout;

    iput-object p3, p0, Ldev/android/dynamicisland/settings/RulesScreen$1;->val$dictionary:Ldev/android/dynamicisland/island/rules/RuleDictionary;

    iput-object p4, p0, Ldev/android/dynamicisland/settings/RulesScreen$1;->val$pkg:Landroid/widget/EditText;

    iput-object p5, p0, Ldev/android/dynamicisland/settings/RulesScreen$1;->val$text:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 6

    .line 526
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen$1;->this$0:Ldev/android/dynamicisland/settings/RulesScreen;

    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen$1;->val$results:Landroid/widget/LinearLayout;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen$1;->val$dictionary:Ldev/android/dynamicisland/island/rules/RuleDictionary;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/RulesScreen$1;->val$pkg:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-interface {v2}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Ldev/android/dynamicisland/settings/RulesScreen$1;->val$text:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-interface {v3}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v0, v1, v2, v3}, Ldev/android/dynamicisland/settings/RulesScreen;->-$$Nest$mshowResults(Ldev/android/dynamicisland/settings/RulesScreen;Landroid/widget/LinearLayout;Ldev/android/dynamicisland/island/rules/RuleDictionary;Ljava/lang/String;Ljava/lang/String;)V

    .line 527
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 523
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 524
    return-void
.end method
