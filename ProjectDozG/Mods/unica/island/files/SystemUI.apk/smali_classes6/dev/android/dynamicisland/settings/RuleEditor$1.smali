.class Ldev/android/dynamicisland/settings/RuleEditor$1;
.super Ljava/lang/Object;
.source "RuleEditor.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/android/dynamicisland/settings/RuleEditor;->liveTest(Landroid/widget/LinearLayout;Landroid/widget/EditText;Landroid/widget/EditText;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/android/dynamicisland/settings/RuleEditor;

.field final synthetic val$group:Landroid/widget/EditText;

.field final synthetic val$pattern:Landroid/widget/EditText;

.field final synthetic val$sample:Landroid/widget/EditText;

.field final synthetic val$verdict:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/settings/RuleEditor;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/EditText;)V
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

    .line 244
    iput-object p1, p0, Ldev/android/dynamicisland/settings/RuleEditor$1;->this$0:Ldev/android/dynamicisland/settings/RuleEditor;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/RuleEditor$1;->val$pattern:Landroid/widget/EditText;

    iput-object p3, p0, Ldev/android/dynamicisland/settings/RuleEditor$1;->val$sample:Landroid/widget/EditText;

    iput-object p4, p0, Ldev/android/dynamicisland/settings/RuleEditor$1;->val$verdict:Landroid/widget/TextView;

    iput-object p5, p0, Ldev/android/dynamicisland/settings/RuleEditor$1;->val$group:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 6

    .line 255
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RuleEditor$1;->val$pattern:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-interface {p1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 256
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleEditor$1;->val$sample:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    .line 257
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_d2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_26

    goto/16 :goto_d2

    .line 261
    :cond_26
    const/4 v1, 0x1

    invoke-static {p1, v1}, Ldev/android/dynamicisland/island/rules/Rx;->compile(Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object p1

    .line 262
    if-nez p1, :cond_42

    .line 263
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RuleEditor$1;->val$verdict:Landroid/widget/TextView;

    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleEditor$1;->this$0:Ldev/android/dynamicisland/settings/RuleEditor;

    invoke-static {v0}, Ldev/android/dynamicisland/settings/RuleEditor;->-$$Nest$fgetui(Ldev/android/dynamicisland/settings/RuleEditor;)Ldev/android/dynamicisland/settings/OneUi;

    move-result-object v0

    iget v0, v0, Ldev/android/dynamicisland/settings/OneUi;->warn:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 264
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RuleEditor$1;->val$verdict:Landroid/widget/TextView;

    sget v0, Ldev/android/dynamicisland/R$string;->stage_pattern_bad:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 265
    return-void

    .line 267
    :cond_42
    invoke-virtual {p1, v0}, Ldev/android/dynamicisland/island/rules/Rx;->find(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 268
    nop

    .line 273
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleEditor$1;->val$verdict:Landroid/widget/TextView;

    .line 268
    if-nez p1, :cond_5e

    .line 269
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RuleEditor$1;->this$0:Ldev/android/dynamicisland/settings/RuleEditor;

    invoke-static {p1}, Ldev/android/dynamicisland/settings/RuleEditor;->-$$Nest$fgetui(Ldev/android/dynamicisland/settings/RuleEditor;)Ldev/android/dynamicisland/settings/OneUi;

    move-result-object p1

    iget p1, p1, Ldev/android/dynamicisland/settings/OneUi;->muted:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 270
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RuleEditor$1;->val$verdict:Landroid/widget/TextView;

    sget v0, Ldev/android/dynamicisland/R$string;->stage_sample_no:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 271
    return-void

    .line 273
    :cond_5e
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleEditor$1;->this$0:Ldev/android/dynamicisland/settings/RuleEditor;

    invoke-static {v1}, Ldev/android/dynamicisland/settings/RuleEditor;->-$$Nest$fgetui(Ldev/android/dynamicisland/settings/RuleEditor;)Ldev/android/dynamicisland/settings/OneUi;

    move-result-object v1

    iget v1, v1, Ldev/android/dynamicisland/settings/OneUi;->good:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 274
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleEditor$1;->this$0:Ldev/android/dynamicisland/settings/RuleEditor;

    invoke-static {v0}, Ldev/android/dynamicisland/settings/RuleEditor;->-$$Nest$fgetrules(Ldev/android/dynamicisland/settings/RuleEditor;)Ldev/android/dynamicisland/settings/RulesScreen;

    move-result-object v0

    sget v1, Ldev/android/dynamicisland/R$string;->stage_sample_yes:I

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 275
    nop

    .line 277
    :try_start_7e
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleEditor$1;->val$group:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_90
    .catch Ljava/lang/NumberFormatException; {:try_start_7e .. :try_end_90} :catch_91

    .line 280
    goto :goto_93

    .line 278
    :catch_91
    move-exception v1

    const/4 v1, 0x0

    .line 281
    :goto_93
    if-lez v1, :cond_cc

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->groupCount()I

    move-result v2

    if-gt v1, v2, :cond_cc

    invoke-virtual {p1, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_cc

    .line 282
    iget-object v2, p0, Ldev/android/dynamicisland/settings/RuleEditor$1;->this$0:Ldev/android/dynamicisland/settings/RuleEditor;

    invoke-static {v2}, Ldev/android/dynamicisland/settings/RuleEditor;->-$$Nest$fgetrules(Ldev/android/dynamicisland/settings/RuleEditor;)Ldev/android/dynamicisland/settings/RulesScreen;

    move-result-object v2

    sget v3, Ldev/android/dynamicisland/R$string;->stage_sample_percent:I

    invoke-virtual {p1, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, v3, p1}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 284
    :cond_cc
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RuleEditor$1;->val$verdict:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 285
    return-void

    .line 258
    :cond_d2
    :goto_d2
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RuleEditor$1;->val$verdict:Landroid/widget/TextView;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 259
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 247
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 251
    return-void
.end method
