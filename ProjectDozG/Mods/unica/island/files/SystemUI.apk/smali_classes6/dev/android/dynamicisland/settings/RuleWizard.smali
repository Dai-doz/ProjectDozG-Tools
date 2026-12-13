.class final Ldev/android/dynamicisland/settings/RuleWizard;
.super Ljava/lang/Object;
.source "RuleWizard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/settings/RuleWizard$Stage;,
        Ldev/android/dynamicisland/settings/RuleWizard$Text;
    }
.end annotation


# static fields
.field private static final MAX_STAGES:I = 0x6


# instance fields
.field private accent:Ljava/lang/String;

.field private final activity:Ldev/android/dynamicisland/settings/SettingsActivity;

.field private final editor:Ldev/android/dynamicisland/settings/RuleEditor;

.field private fresh:Z

.field private hideOriginal:Z

.field private name:Ljava/lang/String;

.field private final packages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final rules:Ldev/android/dynamicisland/settings/RulesScreen;

.field private sample:Ljava/lang/String;

.field private final stages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/settings/RuleWizard$Stage;",
            ">;"
        }
    .end annotation
.end field

.field private state:Z

.field private final ui:Ldev/android/dynamicisland/settings/OneUi;

.field private final words:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$0SAqi6_YyswhPkc1xRpHFUAhHNE(Ldev/android/dynamicisland/settings/RuleWizard;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/RuleWizard;->lambda$page$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$41jt89pbqGOGB1S2IK_T9-KsIT8(Ldev/android/dynamicisland/settings/RuleWizard;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/RuleWizard;->lambda$page$1(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$4wERQJBaGOR4Ag4D79Mjh6ZCCq0(Ldev/android/dynamicisland/settings/RuleWizard;Ldev/android/dynamicisland/settings/RuleWizard$Text;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Ldev/android/dynamicisland/settings/RuleWizard;->lambda$textDialog$16(Ldev/android/dynamicisland/settings/RuleWizard$Text;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$6gUFLFgopr6sCjRur9dwAGJNIt4(Ldev/android/dynamicisland/settings/RuleWizard;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/RuleWizard;->lambda$page$9()V

    return-void
.end method

.method public static synthetic $r8$lambda$DEZCkWGNske3K_TyNPCBobIn5Dc(Ldev/android/dynamicisland/settings/RuleWizard;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/RuleWizard;->lambda$page$13(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$FQyatMSCdhEH3ajtELkNs2hQvkM(Ldev/android/dynamicisland/settings/RuleWizard;Ljava/lang/Boolean;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/RuleWizard;->lambda$page$12(Ljava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic $r8$lambda$HChsG4zDZG5dSWCx85XSi0M3xtk(Ldev/android/dynamicisland/settings/RuleWizard;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/RuleWizard;->lambda$page$3(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$O_Z5RMLRJ_cd61UEFw2FtT_xTS0(Ldev/android/dynamicisland/settings/RuleWizard;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/RuleWizard;->lambda$page$6(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$P3xZZa5ORbWacdmQlp15bn0oxLg(Ldev/android/dynamicisland/settings/RuleWizard;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/RuleWizard;->lambda$page$7()V

    return-void
.end method

.method public static synthetic $r8$lambda$PkGRTMzlPMUL7fKMjZBHshhMEHI(Ldev/android/dynamicisland/settings/RuleWizard;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/RuleWizard;->lambda$page$5(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Q2M4d6Yg_4D5r9rVQl32RYHD3lI(Ldev/android/dynamicisland/settings/RuleWizard;I)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/RuleWizard;->lambda$page$8(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$TFvP0kgxYCansLBxHeaJibhMf6I(Ldev/android/dynamicisland/settings/RuleWizard;ZLandroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/settings/RuleWizard;->lambda$kindRow$14(ZLandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Y7eCwqr7RxrBD1Q_RHwF7QfqIDs(Ldev/android/dynamicisland/settings/RuleWizard;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/RuleWizard;->lambda$page$0(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_FbTo5r_Zev6q5d_fyluSjhwtZs(Ldev/android/dynamicisland/settings/RuleWizard;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/RuleWizard;->lambda$page$11()V

    return-void
.end method

.method public static synthetic $r8$lambda$aEf6N8qD31OGdnkEwUA-uvWIg1Q(Ldev/android/dynamicisland/settings/RuleWizard;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/RuleWizard;->lambda$page$4()V

    return-void
.end method

.method public static synthetic $r8$lambda$cFOz8elT9kEycglmogv8Ix5Ijw4(Ldev/android/dynamicisland/settings/RuleWizard;Landroid/widget/EditText;Ldev/android/dynamicisland/settings/RuleWizard$Stage;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/AlertDialog;Landroid/view/View;)V
    .registers 7

    invoke-direct/range {p0 .. p6}, Ldev/android/dynamicisland/settings/RuleWizard;->lambda$stageDialog$17(Landroid/widget/EditText;Ldev/android/dynamicisland/settings/RuleWizard$Stage;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jRW02OR11Cw98MabyfBUfDpYrDY(Ldev/android/dynamicisland/settings/RuleWizard;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/RuleWizard;->nameDialog()V

    return-void
.end method

.method public static synthetic $r8$lambda$l_15aJsfjt49qBfuw82UR2JSqpc(Ldev/android/dynamicisland/settings/RuleWizard;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/RuleWizard;->lambda$nameDialog$15(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$sqqbNLMYcLSXFk7kk6i4jAJEje8(Ldev/android/dynamicisland/settings/RuleWizard;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/RuleWizard;->lambda$create$18(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$xrrUWRV7dLCGCwwZkNDgzMMpX_E(Ldev/android/dynamicisland/settings/RuleWizard;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/RuleWizard;->lambda$page$10(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetsample(Ldev/android/dynamicisland/settings/RuleWizard;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->sample:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputsample(Ldev/android/dynamicisland/settings/RuleWizard;Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->sample:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$mverdictFor(Ldev/android/dynamicisland/settings/RuleWizard;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/RuleWizard;->verdictFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Ldev/android/dynamicisland/settings/SettingsActivity;Ldev/android/dynamicisland/settings/OneUi;Ldev/android/dynamicisland/settings/RulesScreen;Ldev/android/dynamicisland/settings/RuleEditor;)V
    .registers 7

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    const-string v0, ""

    iput-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->name:Ljava/lang/String;

    .line 42
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->packages:Ljava/util/List;

    .line 43
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->words:Ljava/util/List;

    .line 44
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->stages:Ljava/util/List;

    .line 47
    const/4 v1, 0x1

    iput-boolean v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->fresh:Z

    .line 48
    iput-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->sample:Ljava/lang/String;

    .line 51
    iput-object p1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    .line 52
    iput-object p2, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    .line 53
    iput-object p3, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    .line 54
    iput-object p4, p0, Ldev/android/dynamicisland/settings/RuleWizard;->editor:Ldev/android/dynamicisland/settings/RuleEditor;

    .line 55
    return-void
.end method

.method private create()V
    .registers 13

    .line 313
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->name:Ljava/lang/String;

    invoke-static {v0}, Ldev/android/dynamicisland/settings/UserRules;->slug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 314
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    .line 315
    const-string v0, "rule"

    .line 317
    :cond_e
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    invoke-virtual {v1}, Ldev/android/dynamicisland/settings/RulesScreen;->everything()Ldev/android/dynamicisland/island/rules/RuleDictionary;

    move-result-object v1

    .line 318
    nop

    .line 319
    const/4 v2, 0x2

    move-object v3, v0

    move v4, v2

    :goto_18
    invoke-virtual {v1, v3}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->rule(Ljava/lang/String;)Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;

    move-result-object v5

    const/4 v6, 0x1

    if-eqz v5, :cond_38

    .line 320
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "_"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 319
    add-int/2addr v4, v6

    goto :goto_18

    .line 322
    :cond_38
    nop

    .line 323
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    invoke-virtual {v0}, Ldev/android/dynamicisland/settings/RulesScreen;->user()Ldev/android/dynamicisland/settings/UserRules;

    move-result-object v0

    .line 324
    invoke-virtual {v0, v3}, Ldev/android/dynamicisland/settings/UserRules;->create(Ljava/lang/String;)V

    .line 325
    const-string v1, "name"

    iget-object v4, p0, Ldev/android/dynamicisland/settings/RuleWizard;->name:Ljava/lang/String;

    invoke-virtual {v0, v3, v1, v4}, Ldev/android/dynamicisland/settings/UserRules;->setText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 326
    nop

    .line 327
    iget-boolean v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->state:Z

    if-eqz v1, :cond_50

    move v1, v6

    goto :goto_56

    :cond_50
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->stages:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 328
    :goto_56
    const/4 v4, 0x0

    move v5, v4

    move v7, v5

    :goto_59
    if-ge v5, v1, :cond_99

    .line 329
    iget-object v8, p0, Ldev/android/dynamicisland/settings/RuleWizard;->stages:Ljava/util/List;

    invoke-interface {v8, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ldev/android/dynamicisland/settings/RuleWizard$Stage;

    .line 330
    iget-object v9, v8, Ldev/android/dynamicisland/settings/RuleWizard$Stage;->pattern:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_96

    iget-object v9, v8, Ldev/android/dynamicisland/settings/RuleWizard$Stage;->pattern:Ljava/lang/String;

    invoke-static {v9, v6}, Ldev/android/dynamicisland/island/rules/Rx;->compile(Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v9

    if-nez v9, :cond_74

    .line 331
    goto :goto_96

    .line 334
    :cond_74
    iget-boolean v9, p0, Ldev/android/dynamicisland/settings/RuleWizard;->state:Z

    if-eqz v9, :cond_7a

    move v9, v6

    goto :goto_7b

    :cond_7a
    move v9, v5

    .line 335
    :goto_7b
    iget-object v10, v8, Ldev/android/dynamicisland/settings/RuleWizard$Stage;->pattern:Ljava/lang/String;

    iget v11, v8, Ldev/android/dynamicisland/settings/RuleWizard$Stage;->percentGroup:I

    invoke-virtual {v0, v3, v9, v10, v11}, Ldev/android/dynamicisland/settings/UserRules;->addSignal(Ljava/lang/String;ILjava/lang/String;I)V

    .line 336
    iget-object v10, v8, Ldev/android/dynamicisland/settings/RuleWizard$Stage;->label:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_8d

    iget-object v8, p0, Ldev/android/dynamicisland/settings/RuleWizard;->name:Ljava/lang/String;

    goto :goto_8f

    :cond_8d
    iget-object v8, v8, Ldev/android/dynamicisland/settings/RuleWizard$Stage;->label:Ljava/lang/String;

    :goto_8f
    invoke-virtual {v0, v3, v9, v8}, Ldev/android/dynamicisland/settings/UserRules;->setLabel(Ljava/lang/String;ILjava/lang/String;)V

    .line 337
    invoke-static {v7, v9}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 328
    :cond_96
    :goto_96
    add-int/lit8 v5, v5, 0x1

    goto :goto_59

    .line 339
    :cond_99
    iget-boolean v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->state:Z

    if-eqz v1, :cond_9e

    goto :goto_9f

    :cond_9e
    move v2, v6

    :goto_9f
    iget-boolean v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->state:Z

    add-int/2addr v7, v1

    invoke-static {v2, v7}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v3, v1}, Ldev/android/dynamicisland/settings/UserRules;->setMaxStage(Ljava/lang/String;I)V

    .line 340
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->packages:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_af
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_bf

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 341
    invoke-virtual {v0, v3, v2}, Ldev/android/dynamicisland/settings/UserRules;->addPackage(Ljava/lang/String;Ljava/lang/String;)V

    .line 342
    goto :goto_af

    .line 343
    :cond_bf
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->words:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_c5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_d5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 344
    invoke-virtual {v0, v3, v2}, Ldev/android/dynamicisland/settings/UserRules;->addTrigger(Ljava/lang/String;Ljava/lang/String;)V

    .line 345
    goto :goto_c5

    .line 346
    :cond_d5
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->accent:Ljava/lang/String;

    if-eqz v1, :cond_e0

    .line 347
    const-string v1, "accent"

    iget-object v2, p0, Ldev/android/dynamicisland/settings/RuleWizard;->accent:Ljava/lang/String;

    invoke-virtual {v0, v3, v1, v2}, Ldev/android/dynamicisland/settings/UserRules;->setText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 349
    :cond_e0
    iget-boolean v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->state:Z

    if-eqz v1, :cond_f4

    .line 350
    const-string v1, "show_progress"

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v3, v1, v2}, Ldev/android/dynamicisland/settings/UserRules;->setFlag(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 351
    const-string v1, "ttl_min"

    const/16 v2, 0x5a0

    invoke-virtual {v0, v3, v1, v2}, Ldev/android/dynamicisland/settings/UserRules;->setNumber(Ljava/lang/String;Ljava/lang/String;I)V

    .line 353
    :cond_f4
    iget-boolean v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->hideOriginal:Z

    if-eqz v1, :cond_101

    .line 354
    const-string v1, "hide_original"

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v3, v1, v2}, Ldev/android/dynamicisland/settings/UserRules;->setFlag(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 356
    :cond_101
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    invoke-virtual {v1, v0}, Ldev/android/dynamicisland/settings/RulesScreen;->save(Ldev/android/dynamicisland/settings/UserRules;)V

    .line 357
    iput-boolean v6, p0, Ldev/android/dynamicisland/settings/RuleWizard;->fresh:Z

    .line 358
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget v1, Ldev/android/dynamicisland/R$string;->wiz_made:I

    invoke-static {v0, v1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 359
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->goBack()V

    .line 360
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    new-instance v1, Ldev/android/dynamicisland/settings/RuleWizard$4;

    invoke-direct {v1, p0, v3}, Ldev/android/dynamicisland/settings/RuleWizard$4;-><init>(Ldev/android/dynamicisland/settings/RuleWizard;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->open(Ljava/lang/Runnable;)V

    .line 361
    return-void
.end method

.method private kindRow(Landroid/widget/LinearLayout;ZII)V
    .registers 14

    .line 195
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 196
    const/16 v1, 0x30

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 197
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v2, 0x16

    invoke-virtual {v1, v2}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v1

    iget-object v3, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v4, 0xe

    invoke-virtual {v3, v4}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v3

    iget-object v5, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v5, v2}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v2

    iget-object v5, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v5, v4}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v5

    invoke-virtual {v0, v1, v3, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 198
    new-instance v1, Landroid/widget/RadioButton;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/RuleWizard;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v1, v2}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 199
    iget-boolean v2, p0, Ldev/android/dynamicisland/settings/RuleWizard;->state:Z

    const/4 v3, 0x1

    const/4 v5, 0x0

    if-ne v2, p2, :cond_3a

    move v2, v3

    goto :goto_3b

    :cond_3a
    move v2, v5

    :goto_3b
    invoke-virtual {v1, v2}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 200
    invoke-virtual {v1, v5}, Landroid/widget/RadioButton;->setClickable(Z)V

    .line 201
    invoke-virtual {v1, v5}, Landroid/widget/RadioButton;->setFocusable(Z)V

    .line 202
    iget-boolean v2, p0, Ldev/android/dynamicisland/settings/RuleWizard;->state:Z

    iget-object v6, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    if-ne v2, p2, :cond_4d

    iget v2, v6, Ldev/android/dynamicisland/settings/OneUi;->accent:I

    goto :goto_4f

    :cond_4d
    iget v2, v6, Ldev/android/dynamicisland/settings/OneUi;->muted:I

    :goto_4f
    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/RadioButton;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 203
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v6, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v7, 0x28

    invoke-virtual {v6, v7}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v6

    iget-object v8, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v8, v7}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v7

    invoke-direct {v2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 204
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/RuleWizard;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 205
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 206
    iget-object v2, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v2, v4}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v2

    invoke-virtual {v1, v2, v5, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 207
    iget-object v2, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v3, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    new-array v6, v5, [Ljava/lang/Object;

    invoke-virtual {v3, p3, v6}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    iget-object v3, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v3, v3, Ldev/android/dynamicisland/settings/OneUi;->textColor:I

    const/16 v6, 0x11

    invoke-virtual {v2, p3, v6, v3}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p3

    invoke-virtual {v1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 208
    iget-object p3, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    new-array v3, v5, [Ljava/lang/Object;

    invoke-virtual {v2, p4, v3}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p4

    iget-object v2, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v2, v2, Ldev/android/dynamicisland/settings/OneUi;->muted:I

    invoke-virtual {p3, p4, v4, v2}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p3

    .line 209
    iget-object p4, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/4 v2, 0x3

    invoke-virtual {p4, v2}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result p4

    invoke-virtual {p3, v5, p4, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 210
    invoke-virtual {v1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 211
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p4, 0x3f800000    # 1.0f

    const/4 v2, -0x2

    invoke-direct {p3, v5, v2, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    new-instance p3, Ldev/android/dynamicisland/settings/RuleWizard$17;

    invoke-direct {p3, p0, p2}, Ldev/android/dynamicisland/settings/RuleWizard$17;-><init>(Ldev/android/dynamicisland/settings/RuleWizard;Z)V

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 216
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    invoke-direct {p2, p3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 217
    return-void
.end method

.method private synthetic lambda$create$18(Ljava/lang/String;)V
    .registers 3

    .line 360
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/settings/RulesScreen;->rulePage(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$kindRow$14(ZLandroid/view/View;)V
    .registers 3

    .line 213
    iput-boolean p1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->state:Z

    .line 214
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->refresh()V

    .line 215
    return-void
.end method

.method private synthetic lambda$nameDialog$15(Ljava/lang/String;)V
    .registers 2

    .line 222
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->name:Ljava/lang/String;

    return-void
.end method

.method private synthetic lambda$page$0(Ljava/lang/String;)V
    .registers 3

    .line 92
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->packages:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 93
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->refresh()V

    .line 94
    return-void
.end method

.method private synthetic lambda$page$1(Ljava/lang/String;)V
    .registers 3

    .line 97
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->packages:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 98
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->packages:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 100
    :cond_d
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->refresh()V

    .line 101
    return-void
.end method

.method private synthetic lambda$page$10(Ljava/lang/String;)V
    .registers 2

    .line 143
    iput-object p1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->accent:Ljava/lang/String;

    .line 144
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->refresh()V

    .line 145
    return-void
.end method

.method private synthetic lambda$page$11()V
    .registers 4

    .line 142
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->editor:Ldev/android/dynamicisland/settings/RuleEditor;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->accent:Ljava/lang/String;

    new-instance v2, Ldev/android/dynamicisland/settings/RuleWizard$2;

    invoke-direct {v2, p0}, Ldev/android/dynamicisland/settings/RuleWizard$2;-><init>(Ldev/android/dynamicisland/settings/RuleWizard;)V

    invoke-virtual {v0, v1, v2}, Ldev/android/dynamicisland/settings/RuleEditor;->colorDialog(Ljava/lang/String;Ljava/util/function/Consumer;)V

    return-void
.end method

.method private synthetic lambda$page$12(Ljava/lang/Boolean;)V
    .registers 2

    .line 147
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->hideOriginal:Z

    return-void
.end method

.method private synthetic lambda$page$13(Landroid/view/View;)V
    .registers 2

    .line 182
    invoke-direct {p0}, Ldev/android/dynamicisland/settings/RuleWizard;->create()V

    return-void
.end method

.method private synthetic lambda$page$2()V
    .registers 3

    .line 96
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    new-instance v1, Ldev/android/dynamicisland/settings/RuleWizard$20;

    invoke-direct {v1, p0}, Ldev/android/dynamicisland/settings/RuleWizard$20;-><init>(Ldev/android/dynamicisland/settings/RuleWizard;)V

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/RulesScreen;->pickApp(Ldev/android/dynamicisland/settings/RulesScreen$Picked;)V

    return-void
.end method

.method private synthetic lambda$page$3(Ljava/lang/String;)V
    .registers 3

    .line 104
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 105
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1d

    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->packages:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d

    .line 106
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->packages:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 108
    :cond_1d
    return-void
.end method

.method private synthetic lambda$page$4()V
    .registers 4

    .line 103
    sget v0, Ldev/android/dynamicisland/R$string;->wiz_package_type:I

    new-instance v1, Ldev/android/dynamicisland/settings/RuleWizard$18;

    invoke-direct {v1, p0}, Ldev/android/dynamicisland/settings/RuleWizard$18;-><init>(Ldev/android/dynamicisland/settings/RuleWizard;)V

    const-string v2, "com.example.app"

    invoke-direct {p0, v0, v2, v1}, Ldev/android/dynamicisland/settings/RuleWizard;->textDialog(ILjava/lang/String;Ldev/android/dynamicisland/settings/RuleWizard$Text;)V

    return-void
.end method

.method private synthetic lambda$page$5(Ljava/lang/String;)V
    .registers 3

    .line 111
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->words:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 112
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->refresh()V

    .line 113
    return-void
.end method

.method private synthetic lambda$page$6(Ljava/lang/String;)V
    .registers 3

    .line 117
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 118
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1d

    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->words:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d

    .line 119
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->words:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 121
    :cond_1d
    return-void
.end method

.method private synthetic lambda$page$7()V
    .registers 4

    .line 116
    sget v0, Ldev/android/dynamicisland/R$string;->rule_trigger_add:I

    new-instance v1, Ldev/android/dynamicisland/settings/RuleWizard$19;

    invoke-direct {v1, p0}, Ldev/android/dynamicisland/settings/RuleWizard$19;-><init>(Ldev/android/dynamicisland/settings/RuleWizard;)V

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2, v1}, Ldev/android/dynamicisland/settings/RuleWizard;->textDialog(ILjava/lang/String;Ldev/android/dynamicisland/settings/RuleWizard$Text;)V

    return-void
.end method

.method private synthetic lambda$page$8(I)V
    .registers 2

    .line 130
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/RuleWizard;->stageDialog(I)V

    return-void
.end method

.method private synthetic lambda$page$9()V
    .registers 4

    .line 134
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->stages:Ljava/util/List;

    new-instance v1, Ldev/android/dynamicisland/settings/RuleWizard$Stage;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ldev/android/dynamicisland/settings/RuleWizard$Stage;-><init>(Ldev/android/dynamicisland/settings/RuleWizard-IA;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 135
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->refresh()V

    .line 136
    return-void
.end method

.method private synthetic lambda$stageDialog$17(Landroid/widget/EditText;Ldev/android/dynamicisland/settings/RuleWizard$Stage;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/AlertDialog;Landroid/view/View;)V
    .registers 8

    .line 266
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-interface {p1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 267
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p6

    if-nez p6, :cond_25

    const/4 p6, 0x1

    invoke-static {p1, p6}, Ldev/android/dynamicisland/island/rules/Rx;->compile(Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v0

    if-nez v0, :cond_25

    .line 268
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget p2, Ldev/android/dynamicisland/R$string;->stage_pattern_bad:I

    invoke-static {p1, p2, p6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 269
    return-void

    .line 271
    :cond_25
    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p3

    invoke-interface {p3}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p2, Ldev/android/dynamicisland/settings/RuleWizard$Stage;->label:Ljava/lang/String;

    .line 272
    iput-object p1, p2, Ldev/android/dynamicisland/settings/RuleWizard$Stage;->pattern:Ljava/lang/String;

    .line 274
    :try_start_35
    invoke-virtual {p4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-interface {p1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p2, Ldev/android/dynamicisland/settings/RuleWizard$Stage;->percentGroup:I
    :try_end_47
    .catch Ljava/lang/NumberFormatException; {:try_start_35 .. :try_end_47} :catch_48

    .line 277
    goto :goto_4c

    .line 275
    :catch_48
    move-exception p1

    .line 276
    const/4 p1, 0x0

    iput p1, p2, Ldev/android/dynamicisland/settings/RuleWizard$Stage;->percentGroup:I

    .line 278
    :goto_4c
    invoke-virtual {p5}, Landroid/app/AlertDialog;->dismiss()V

    .line 279
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->refresh()V

    .line 280
    return-void
.end method

.method private synthetic lambda$textDialog$16(Ldev/android/dynamicisland/settings/RuleWizard$Text;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .registers 5

    .line 236
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-interface {p2}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ldev/android/dynamicisland/settings/RuleWizard$Text;->on(Ljava/lang/String;)V

    .line 237
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->refresh()V

    .line 238
    return-void
.end method

.method private nameDialog()V
    .registers 4

    .line 222
    sget v0, Ldev/android/dynamicisland/R$string;->rule_label:I

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->name:Ljava/lang/String;

    new-instance v2, Ldev/android/dynamicisland/settings/RuleWizard$5;

    invoke-direct {v2, p0}, Ldev/android/dynamicisland/settings/RuleWizard$5;-><init>(Ldev/android/dynamicisland/settings/RuleWizard;)V

    invoke-direct {p0, v0, v1, v2}, Ldev/android/dynamicisland/settings/RuleWizard;->textDialog(ILjava/lang/String;Ldev/android/dynamicisland/settings/RuleWizard$Text;)V

    .line 223
    return-void
.end method

.method private readStages()I
    .registers 7

    .line 287
    nop

    .line 288
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_4
    iget-boolean v3, p0, Ldev/android/dynamicisland/settings/RuleWizard;->state:Z

    const/4 v4, 0x1

    if-eqz v3, :cond_b

    move v3, v4

    goto :goto_11

    :cond_b
    iget-object v3, p0, Ldev/android/dynamicisland/settings/RuleWizard;->stages:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    :goto_11
    if-ge v1, v3, :cond_2f

    .line 289
    iget-object v3, p0, Ldev/android/dynamicisland/settings/RuleWizard;->stages:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/android/dynamicisland/settings/RuleWizard$Stage;

    iget-object v3, v3, Ldev/android/dynamicisland/settings/RuleWizard$Stage;->pattern:Ljava/lang/String;

    .line 290
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2a

    invoke-static {v3, v4}, Ldev/android/dynamicisland/island/rules/Rx;->compile(Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v3

    if-eqz v3, :cond_2a

    goto :goto_2b

    :cond_2a
    move v4, v0

    :goto_2b
    add-int/2addr v2, v4

    .line 288
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 292
    :cond_2f
    return v2
.end method

.method private reset()V
    .registers 6

    .line 58
    const-string v0, ""

    iput-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->name:Ljava/lang/String;

    .line 59
    const/4 v1, 0x0

    iput-boolean v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->state:Z

    .line 60
    iget-object v2, p0, Ldev/android/dynamicisland/settings/RuleWizard;->packages:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 61
    iget-object v2, p0, Ldev/android/dynamicisland/settings/RuleWizard;->words:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 62
    iget-object v2, p0, Ldev/android/dynamicisland/settings/RuleWizard;->stages:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 63
    iget-object v2, p0, Ldev/android/dynamicisland/settings/RuleWizard;->stages:Ljava/util/List;

    new-instance v3, Ldev/android/dynamicisland/settings/RuleWizard$Stage;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Ldev/android/dynamicisland/settings/RuleWizard$Stage;-><init>(Ldev/android/dynamicisland/settings/RuleWizard-IA;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 64
    iput-object v4, p0, Ldev/android/dynamicisland/settings/RuleWizard;->accent:Ljava/lang/String;

    .line 65
    iput-boolean v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->hideOriginal:Z

    .line 66
    iput-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->sample:Ljava/lang/String;

    .line 67
    iput-boolean v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->fresh:Z

    .line 68
    return-void
.end method

.method private stageDialog(I)V
    .registers 11

    .line 242
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->stages:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v3, p1

    check-cast v3, Ldev/android/dynamicisland/settings/RuleWizard$Stage;

    .line 243
    new-instance p1, Landroid/widget/LinearLayout;

    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {p1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 244
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 245
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v1, 0x16

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v0

    iget-object v2, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v4, 0x8

    invoke-virtual {v2, v4}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v2

    iget-object v4, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v4, v1}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v1

    const/4 v4, 0x0

    invoke-virtual {p1, v0, v2, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 246
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v2, Ldev/android/dynamicisland/R$string;->stage_name:I

    new-array v5, v4, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v5}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, v3, Ldev/android/dynamicisland/settings/RuleWizard$Stage;->label:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v4}, Ldev/android/dynamicisland/settings/RulesScreen;->field(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v0

    .line 247
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 248
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v5, Ldev/android/dynamicisland/R$string;->stage_add_pattern:I

    new-array v6, v4, [Ljava/lang/Object;

    invoke-virtual {v2, v5, v6}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    iget-object v5, v3, Ldev/android/dynamicisland/settings/RuleWizard$Stage;->pattern:Ljava/lang/String;

    invoke-virtual {v1, v2, v5, v4}, Ldev/android/dynamicisland/settings/RulesScreen;->field(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v2

    .line 249
    sget v1, Ldev/android/dynamicisland/R$string;->stage_pattern_hint:I

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setHint(I)V

    .line 250
    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 251
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v6, -0x1

    invoke-direct {v1, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 252
    iget-object v5, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v7, 0xe

    invoke-virtual {v5, v7}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 253
    invoke-virtual {p1, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 254
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v5, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v7, Ldev/android/dynamicisland/R$string;->stage_pattern_help:I

    new-array v8, v4, [Ljava/lang/Object;

    invoke-virtual {v5, v7, v8}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget-object v7, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v7, v7, Ldev/android/dynamicisland/settings/OneUi;->muted:I

    const/16 v8, 0xc

    invoke-virtual {v1, v5, v8, v7}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v1

    .line 255
    iget-object v5, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/4 v7, 0x4

    invoke-virtual {v5, v7}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v5

    invoke-virtual {v1, v4, v5, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 256
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 257
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    iget-object v5, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v7, Ldev/android/dynamicisland/R$string;->stage_percent_group:I

    new-array v8, v4, [Ljava/lang/Object;

    invoke-virtual {v5, v7, v8}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget v7, v3, Ldev/android/dynamicisland/settings/RuleWizard$Stage;->percentGroup:I

    const/4 v8, 0x0

    if-lez v7, :cond_ae

    iget v7, v3, Ldev/android/dynamicisland/settings/RuleWizard$Stage;->percentGroup:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_af

    :cond_ae
    move-object v7, v8

    :goto_af
    invoke-virtual {v1, v5, v7, v4}, Ldev/android/dynamicisland/settings/RulesScreen;->field(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v5

    .line 258
    const/4 v1, 0x2

    invoke-virtual {v5, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 259
    invoke-virtual {p1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 260
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->editor:Ldev/android/dynamicisland/settings/RuleEditor;

    invoke-virtual {v1, p1, v2, v5}, Ldev/android/dynamicisland/settings/RuleEditor;->liveTest(Landroid/widget/LinearLayout;Landroid/widget/EditText;Landroid/widget/EditText;)V

    .line 261
    new-instance v1, Landroid/widget/ScrollView;

    iget-object v4, p0, Ldev/android/dynamicisland/settings/RuleWizard;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v1, v4}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 262
    invoke-virtual {v1, p1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 263
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v4, p0, Ldev/android/dynamicisland/settings/RuleWizard;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {p1, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-boolean v4, p0, Ldev/android/dynamicisland/settings/RuleWizard;->state:Z

    if-eqz v4, :cond_d7

    sget v4, Ldev/android/dynamicisland/R$string;->wiz_step_state:I

    goto :goto_d9

    :cond_d7
    sget v4, Ldev/android/dynamicisland/R$string;->wiz_step_stages:I

    :goto_d9
    invoke-virtual {p1, v4}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 264
    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    sget v1, Ldev/android/dynamicisland/R$string;->save:I

    invoke-virtual {p1, v1, v8}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/high16 v1, 0x1040000

    invoke-virtual {p1, v1, v8}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    .line 265
    invoke-virtual {p1, v6}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v7

    move-object v4, v0

    new-instance v0, Ldev/android/dynamicisland/settings/RuleWizard$0;

    move-object v1, p0

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Ldev/android/dynamicisland/settings/RuleWizard$0;-><init>(Ldev/android/dynamicisland/settings/RuleWizard;Landroid/widget/EditText;Ldev/android/dynamicisland/settings/RuleWizard$Stage;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/AlertDialog;)V

    invoke-virtual {v7, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 281
    return-void
.end method

.method private step(II)V
    .registers 7

    .line 191
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v1

    iget-object v2, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v2, p2, v3}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ". "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ldev/android/dynamicisland/settings/OneUi;->category(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 192
    return-void
.end method

.method private textDialog(ILjava/lang/String;Ldev/android/dynamicisland/settings/RuleWizard$Text;)V
    .registers 10

    .line 230
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p1, v3}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p2, v2}, Ldev/android/dynamicisland/settings/RulesScreen;->field(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object p2

    .line 231
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 232
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v3, 0x16

    invoke-virtual {v1, v3}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v1

    iget-object v4, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v4

    iget-object v5, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v5, v3}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v3

    invoke-virtual {v0, v1, v4, v3, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 233
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 234
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/RuleWizard;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    sget v0, Ldev/android/dynamicisland/R$string;->save:I

    new-instance v1, Ldev/android/dynamicisland/settings/RuleWizard$3;

    invoke-direct {v1, p0, p3, p2}, Ldev/android/dynamicisland/settings/RuleWizard$3;-><init>(Ldev/android/dynamicisland/settings/RuleWizard;Ldev/android/dynamicisland/settings/RuleWizard$Text;Landroid/widget/EditText;)V

    .line 235
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 238
    const/high16 p2, 0x1040000

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 239
    return-void
.end method

.method private verdictFor(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 297
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    .line 298
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v0, Ldev/android/dynamicisland/R$string;->wiz_try_hint:I

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p1, v0, v1}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 300
    :cond_16
    iget-boolean v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->state:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_1d

    move v0, v1

    goto :goto_24

    :cond_1d
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->stages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v2

    :goto_24
    if-ltz v0, :cond_89

    .line 301
    iget-object v3, p0, Ldev/android/dynamicisland/settings/RuleWizard;->stages:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/android/dynamicisland/settings/RuleWizard$Stage;

    .line 302
    iget-object v4, v3, Ldev/android/dynamicisland/settings/RuleWizard$Stage;->pattern:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_39

    move-object v4, v5

    goto :goto_3f

    :cond_39
    iget-object v4, v3, Ldev/android/dynamicisland/settings/RuleWizard$Stage;->pattern:Ljava/lang/String;

    invoke-static {v4, v2}, Ldev/android/dynamicisland/island/rules/Rx;->compile(Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v4

    .line 303
    :goto_3f
    if-nez v4, :cond_42

    goto :goto_46

    :cond_42
    invoke-virtual {v4, p1}, Ldev/android/dynamicisland/island/rules/Rx;->find(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 304
    :goto_46
    if-eqz v5, :cond_86

    .line 305
    iget-object p1, v3, Ldev/android/dynamicisland/settings/RuleWizard$Stage;->label:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5b

    iget-object p1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v2, Ldev/android/dynamicisland/R$string;->stage_unnamed:I

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p1, v2, v1}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_5d

    :cond_5b
    iget-object p1, v3, Ldev/android/dynamicisland/settings/RuleWizard$Stage;->label:Ljava/lang/String;

    .line 306
    :goto_5d
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v2, Ldev/android/dynamicisland/R$string;->wiz_try_yes:I

    iget-boolean v3, p0, Ldev/android/dynamicisland/settings/RuleWizard;->state:Z

    if-eqz v3, :cond_66

    goto :goto_7d

    :cond_66
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "  "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_7d
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 300
    :cond_86
    add-int/lit8 v0, v0, -0x1

    goto :goto_24

    .line 309
    :cond_89
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v0, Ldev/android/dynamicisland/R$string;->wiz_try_no:I

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p1, v0, v1}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method page()V
    .registers 14

    .line 72
    iget-boolean v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->fresh:Z

    if-eqz v0, :cond_7

    .line 73
    invoke-direct {p0}, Ldev/android/dynamicisland/settings/RuleWizard;->reset()V

    .line 75
    :cond_7
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v2, Ldev/android/dynamicisland/R$string;->wiz_title:I

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v4}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->subPage(Ljava/lang/CharSequence;)V

    .line 76
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 77
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v4, Ldev/android/dynamicisland/R$string;->wiz_intro:I

    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v4, v5}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ldev/android/dynamicisland/settings/OneUi;->note(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 79
    sget v1, Ldev/android/dynamicisland/R$string;->wiz_step_name:I

    const/4 v2, 0x1

    invoke-direct {p0, v2, v1}, Ldev/android/dynamicisland/settings/RuleWizard;->step(II)V

    .line 80
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v1, v0}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 81
    iget-object v4, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v5, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v6, Ldev/android/dynamicisland/R$string;->rule_label:I

    new-array v7, v3, [Ljava/lang/Object;

    invoke-virtual {v5, v6, v7}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Ldev/android/dynamicisland/settings/RuleWizard;->name:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_57

    iget-object v6, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v7, Ldev/android/dynamicisland/R$string;->wiz_not_set:I

    new-array v8, v3, [Ljava/lang/Object;

    invoke-virtual {v6, v7, v8}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    goto :goto_59

    :cond_57
    iget-object v6, p0, Ldev/android/dynamicisland/settings/RuleWizard;->name:Ljava/lang/String;

    :goto_59
    new-instance v7, Ldev/android/dynamicisland/settings/RuleWizard$6;

    invoke-direct {v7, p0}, Ldev/android/dynamicisland/settings/RuleWizard$6;-><init>(Ldev/android/dynamicisland/settings/RuleWizard;)V

    invoke-virtual {v4, v1, v5, v6, v7}, Ldev/android/dynamicisland/settings/OneUi;->valueRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 83
    const/4 v1, 0x2

    sget v4, Ldev/android/dynamicisland/R$string;->wiz_step_kind:I

    invoke-direct {p0, v1, v4}, Ldev/android/dynamicisland/settings/RuleWizard;->step(II)V

    .line 84
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v1, v0}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 85
    sget v4, Ldev/android/dynamicisland/R$string;->wiz_kind_flow:I

    sget v5, Ldev/android/dynamicisland/R$string;->wiz_kind_flow_sum:I

    invoke-direct {p0, v1, v3, v4, v5}, Ldev/android/dynamicisland/settings/RuleWizard;->kindRow(Landroid/widget/LinearLayout;ZII)V

    .line 86
    sget v4, Ldev/android/dynamicisland/R$string;->wiz_kind_state:I

    sget v5, Ldev/android/dynamicisland/R$string;->wiz_kind_state_sum:I

    invoke-direct {p0, v1, v2, v4, v5}, Ldev/android/dynamicisland/settings/RuleWizard;->kindRow(Landroid/widget/LinearLayout;ZII)V

    .line 88
    const/4 v1, 0x3

    sget v4, Ldev/android/dynamicisland/R$string;->wiz_step_apps:I

    invoke-direct {p0, v1, v4}, Ldev/android/dynamicisland/settings/RuleWizard;->step(II)V

    .line 89
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v1, v0}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 90
    iget-object v4, p0, Ldev/android/dynamicisland/settings/RuleWizard;->packages:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_8d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_ae

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 91
    iget-object v6, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v7, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v8, Ldev/android/dynamicisland/R$string;->wiz_tap_remove:I

    new-array v9, v3, [Ljava/lang/Object;

    invoke-virtual {v7, v8, v9}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ldev/android/dynamicisland/settings/RuleWizard$8;

    invoke-direct {v8, p0, v5}, Ldev/android/dynamicisland/settings/RuleWizard$8;-><init>(Ldev/android/dynamicisland/settings/RuleWizard;Ljava/lang/String;)V

    invoke-virtual {v6, v1, v5, v7, v8}, Ldev/android/dynamicisland/settings/OneUi;->actionRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 95
    goto :goto_8d

    .line 96
    :cond_ae
    iget-object v4, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v5, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v6, Ldev/android/dynamicisland/R$string;->rule_app_add:I

    new-array v7, v3, [Ljava/lang/Object;

    invoke-virtual {v5, v6, v7}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ldev/android/dynamicisland/settings/RuleWizard$9;

    invoke-direct {v6, p0}, Ldev/android/dynamicisland/settings/RuleWizard$9;-><init>(Ldev/android/dynamicisland/settings/RuleWizard;)V

    const/4 v7, 0x0

    invoke-virtual {v4, v1, v5, v7, v6}, Ldev/android/dynamicisland/settings/OneUi;->actionRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 102
    iget-object v4, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v5, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v6, Ldev/android/dynamicisland/R$string;->wiz_package_type:I

    new-array v8, v3, [Ljava/lang/Object;

    invoke-virtual {v5, v6, v8}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v8, Ldev/android/dynamicisland/R$string;->wiz_package_type_sum:I

    new-array v9, v3, [Ljava/lang/Object;

    invoke-virtual {v6, v8, v9}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ldev/android/dynamicisland/settings/RuleWizard$10;

    invoke-direct {v8, p0}, Ldev/android/dynamicisland/settings/RuleWizard$10;-><init>(Ldev/android/dynamicisland/settings/RuleWizard;)V

    invoke-virtual {v4, v1, v5, v6, v8}, Ldev/android/dynamicisland/settings/OneUi;->actionRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 109
    iget-object v4, p0, Ldev/android/dynamicisland/settings/RuleWizard;->words:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_e7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_121

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 110
    iget-object v6, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u201c"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\u201d"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iget-object v9, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v10, Ldev/android/dynamicisland/R$string;->wiz_tap_remove:I

    new-array v11, v3, [Ljava/lang/Object;

    invoke-virtual {v9, v10, v11}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ldev/android/dynamicisland/settings/RuleWizard$11;

    invoke-direct {v10, p0, v5}, Ldev/android/dynamicisland/settings/RuleWizard$11;-><init>(Ldev/android/dynamicisland/settings/RuleWizard;Ljava/lang/String;)V

    invoke-virtual {v6, v1, v8, v9, v10}, Ldev/android/dynamicisland/settings/OneUi;->actionRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 114
    goto :goto_e7

    .line 115
    :cond_121
    iget-object v4, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v5, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v6, Ldev/android/dynamicisland/R$string;->rule_trigger_add:I

    new-array v8, v3, [Ljava/lang/Object;

    invoke-virtual {v5, v6, v8}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v8, Ldev/android/dynamicisland/R$string;->wiz_word_sum:I

    new-array v9, v3, [Ljava/lang/Object;

    invoke-virtual {v6, v8, v9}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ldev/android/dynamicisland/settings/RuleWizard$12;

    invoke-direct {v8, p0}, Ldev/android/dynamicisland/settings/RuleWizard$12;-><init>(Ldev/android/dynamicisland/settings/RuleWizard;)V

    invoke-virtual {v4, v1, v5, v6, v8}, Ldev/android/dynamicisland/settings/OneUi;->actionRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 123
    iget-boolean v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->state:Z

    if-eqz v1, :cond_146

    sget v1, Ldev/android/dynamicisland/R$string;->wiz_step_state:I

    goto :goto_148

    :cond_146
    sget v1, Ldev/android/dynamicisland/R$string;->wiz_step_stages:I

    :goto_148
    const/4 v4, 0x4

    invoke-direct {p0, v4, v1}, Ldev/android/dynamicisland/settings/RuleWizard;->step(II)V

    .line 124
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v1, v0}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 125
    iget-boolean v4, p0, Ldev/android/dynamicisland/settings/RuleWizard;->state:Z

    if-eqz v4, :cond_158

    move v4, v2

    goto :goto_15e

    :cond_158
    iget-object v4, p0, Ldev/android/dynamicisland/settings/RuleWizard;->stages:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    .line 126
    :goto_15e
    move v5, v3

    :goto_15f
    const-string v6, ""

    if-ge v5, v4, :cond_1cc

    .line 127
    nop

    .line 128
    iget-object v8, p0, Ldev/android/dynamicisland/settings/RuleWizard;->stages:Ljava/util/List;

    invoke-interface {v8, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ldev/android/dynamicisland/settings/RuleWizard$Stage;

    .line 129
    iget-boolean v9, p0, Ldev/android/dynamicisland/settings/RuleWizard;->state:Z

    if-eqz v9, :cond_171

    goto :goto_184

    :cond_171
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, "  "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_184
    iget-object v9, v8, Ldev/android/dynamicisland/settings/RuleWizard$Stage;->label:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_197

    iget-object v9, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v10, Ldev/android/dynamicisland/R$string;->stage_unnamed:I

    new-array v11, v3, [Ljava/lang/Object;

    invoke-virtual {v9, v10, v11}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    goto :goto_199

    :cond_197
    iget-object v9, v8, Ldev/android/dynamicisland/settings/RuleWizard$Stage;->label:Ljava/lang/String;

    :goto_199
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 130
    iget-object v9, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v10, v8, Ldev/android/dynamicisland/settings/RuleWizard$Stage;->pattern:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_1bf

    iget-object v8, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v10, Ldev/android/dynamicisland/R$string;->wiz_no_pattern:I

    new-array v11, v3, [Ljava/lang/Object;

    invoke-virtual {v8, v10, v11}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    goto :goto_1c1

    :cond_1bf
    iget-object v8, v8, Ldev/android/dynamicisland/settings/RuleWizard$Stage;->pattern:Ljava/lang/String;

    :goto_1c1
    new-instance v10, Ldev/android/dynamicisland/settings/RuleWizard$13;

    invoke-direct {v10, p0, v5}, Ldev/android/dynamicisland/settings/RuleWizard$13;-><init>(Ldev/android/dynamicisland/settings/RuleWizard;I)V

    invoke-virtual {v9, v1, v6, v8, v10}, Ldev/android/dynamicisland/settings/OneUi;->linkRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 126
    add-int/lit8 v5, v5, 0x1

    goto :goto_15f

    .line 132
    :cond_1cc
    iget-boolean v4, p0, Ldev/android/dynamicisland/settings/RuleWizard;->state:Z

    if-nez v4, :cond_1ed

    iget-object v4, p0, Ldev/android/dynamicisland/settings/RuleWizard;->stages:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x6

    if-ge v4, v5, :cond_1ed

    .line 133
    iget-object v4, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v5, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v8, Ldev/android/dynamicisland/R$string;->stage_add:I

    new-array v9, v3, [Ljava/lang/Object;

    invoke-virtual {v5, v8, v9}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    new-instance v8, Ldev/android/dynamicisland/settings/RuleWizard$14;

    invoke-direct {v8, p0}, Ldev/android/dynamicisland/settings/RuleWizard$14;-><init>(Ldev/android/dynamicisland/settings/RuleWizard;)V

    invoke-virtual {v4, v1, v5, v7, v8}, Ldev/android/dynamicisland/settings/OneUi;->actionRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 139
    :cond_1ed
    const/4 v1, 0x5

    sget v4, Ldev/android/dynamicisland/R$string;->wiz_step_card:I

    invoke-direct {p0, v1, v4}, Ldev/android/dynamicisland/settings/RuleWizard;->step(II)V

    .line 140
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v1, v0}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 141
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v4, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v5, Ldev/android/dynamicisland/R$string;->rule_accent:I

    new-array v7, v3, [Ljava/lang/Object;

    invoke-virtual {v4, v5, v7}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Ldev/android/dynamicisland/settings/RuleWizard;->accent:Ljava/lang/String;

    if-nez v5, :cond_214

    iget-object v5, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v7, Ldev/android/dynamicisland/R$string;->rule_time_default:I

    new-array v9, v3, [Ljava/lang/Object;

    invoke-virtual {v5, v7, v9}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    goto :goto_216

    :cond_214
    iget-object v5, p0, Ldev/android/dynamicisland/settings/RuleWizard;->accent:Ljava/lang/String;

    :goto_216
    new-instance v7, Ldev/android/dynamicisland/settings/RuleWizard$15;

    invoke-direct {v7, p0}, Ldev/android/dynamicisland/settings/RuleWizard$15;-><init>(Ldev/android/dynamicisland/settings/RuleWizard;)V

    invoke-virtual {v1, v8, v4, v5, v7}, Ldev/android/dynamicisland/settings/OneUi;->valueRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 146
    iget-object v7, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v4, Ldev/android/dynamicisland/R$string;->rule_hide_original:I

    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v4, v5}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v4, Ldev/android/dynamicisland/R$string;->rule_hide_original_sum:I

    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v4, v5}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    iget-boolean v11, p0, Ldev/android/dynamicisland/settings/RuleWizard;->hideOriginal:Z

    new-instance v12, Ldev/android/dynamicisland/settings/RuleWizard$16;

    invoke-direct {v12, p0}, Ldev/android/dynamicisland/settings/RuleWizard$16;-><init>(Ldev/android/dynamicisland/settings/RuleWizard;)V

    invoke-virtual/range {v7 .. v12}, Ldev/android/dynamicisland/settings/OneUi;->switchRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZLjava/util/function/Consumer;)Landroid/widget/Switch;

    .line 149
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v4, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v5, Ldev/android/dynamicisland/R$string;->wiz_step_try:I

    new-array v7, v3, [Ljava/lang/Object;

    invoke-virtual {v4, v5, v7}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v0, v4}, Ldev/android/dynamicisland/settings/OneUi;->category(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 150
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v1, v0}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 151
    iget-object v4, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    iget-object v5, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v7, Ldev/android/dynamicisland/R$string;->stage_sample:I

    new-array v8, v3, [Ljava/lang/Object;

    invoke-virtual {v5, v7, v8}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget-object v7, p0, Ldev/android/dynamicisland/settings/RuleWizard;->sample:Ljava/lang/String;

    invoke-virtual {v4, v5, v7, v2}, Ldev/android/dynamicisland/settings/RulesScreen;->field(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v4

    .line 152
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v7, p0, Ldev/android/dynamicisland/settings/RuleWizard;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v5, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 153
    iget-object v7, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v8, 0x16

    invoke-virtual {v7, v8}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v7

    iget-object v9, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v10, 0x8

    invoke-virtual {v9, v10}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v9

    iget-object v11, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v11, v8}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v11

    invoke-virtual {v5, v7, v9, v11, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 154
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/4 v11, -0x1

    invoke-direct {v7, v11, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 156
    iget-object v5, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v7, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v7, v7, Ldev/android/dynamicisland/settings/OneUi;->muted:I

    const/16 v9, 0xe

    invoke-virtual {v5, v6, v9, v7}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v5

    .line 157
    iget-object v6, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v6, v8}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v6

    iget-object v7, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v7, v10}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v7

    iget-object v9, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v9, v8}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v8

    iget-object v9, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v10, 0x10

    invoke-virtual {v9, v10}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v9

    invoke-virtual {v5, v6, v7, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 158
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 159
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->sample:Ljava/lang/String;

    invoke-direct {p0, v1}, Ldev/android/dynamicisland/settings/RuleWizard;->verdictFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 160
    new-instance v1, Ldev/android/dynamicisland/settings/RuleWizard$1;

    invoke-direct {v1, p0, v5}, Ldev/android/dynamicisland/settings/RuleWizard$1;-><init>(Ldev/android/dynamicisland/settings/RuleWizard;Landroid/widget/TextView;)V

    invoke-virtual {v4, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 176
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2ef

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->packages:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2e7

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard;->words:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2ef

    :cond_2e7
    invoke-direct {p0}, Ldev/android/dynamicisland/settings/RuleWizard;->readStages()I

    move-result v1

    if-lez v1, :cond_2ef

    move v1, v2

    goto :goto_2f0

    :cond_2ef
    move v1, v3

    .line 177
    :goto_2f0
    iget-object v4, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v5, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    sget v6, Ldev/android/dynamicisland/R$string;->rule_create:I

    new-array v7, v3, [Ljava/lang/Object;

    invoke-virtual {v5, v6, v7}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x11

    invoke-virtual {v4, v5, v6, v11}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v4

    .line 178
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 179
    iget-object v5, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v6, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v6, v6, Ldev/android/dynamicisland/settings/OneUi;->accent:I

    iget-object v7, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v8, 0x1c

    invoke-virtual {v7, v8}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v7

    invoke-virtual {v5, v6, v7}, Ldev/android/dynamicisland/settings/OneUi;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 180
    if-eqz v1, :cond_31f

    const/high16 v5, 0x3f800000    # 1.0f

    goto :goto_322

    :cond_31f
    const v5, 0x3ecccccd    # 0.4f

    :goto_322
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setAlpha(F)V

    .line 181
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 182
    new-instance v5, Ldev/android/dynamicisland/settings/RuleWizard$7;

    invoke-direct {v5, p0}, Ldev/android/dynamicisland/settings/RuleWizard$7;-><init>(Ldev/android/dynamicisland/settings/RuleWizard;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 183
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v6, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v7, 0xdc

    invoke-virtual {v6, v7}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v6

    iget-object v7, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v9, 0x36

    invoke-virtual {v7, v9}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 184
    iget-object v6, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v6, v8}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 185
    iput v2, v5, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 186
    invoke-virtual {v0, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 187
    iget-object v2, p0, Ldev/android/dynamicisland/settings/RuleWizard;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v4, p0, Ldev/android/dynamicisland/settings/RuleWizard;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    if-eqz v1, :cond_35b

    sget v1, Ldev/android/dynamicisland/R$string;->wiz_ready:I

    goto :goto_35d

    :cond_35b
    sget v1, Ldev/android/dynamicisland/R$string;->wiz_not_ready:I

    :goto_35d
    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v4, v1, v3}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Ldev/android/dynamicisland/settings/OneUi;->note(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 188
    return-void
.end method
