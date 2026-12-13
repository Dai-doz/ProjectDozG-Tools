.class final Ldev/android/dynamicisland/settings/RulesScreen;
.super Ljava/lang/Object;
.source "RulesScreen.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/settings/RulesScreen$FrameHolder;,
        Ldev/android/dynamicisland/settings/RulesScreen$Picked;
    }
.end annotation


# static fields
.field private static final MAX_SHOWN_PATTERNS:I = 0x6


# instance fields
.field private final activity:Ldev/android/dynamicisland/settings/SettingsActivity;

.field private final editor:Ldev/android/dynamicisland/settings/RuleEditor;

.field private final prefs:Landroid/content/SharedPreferences;

.field private final ui:Ldev/android/dynamicisland/settings/OneUi;

.field private final wizard:Ldev/android/dynamicisland/settings/RuleWizard;


# direct methods
.method public static synthetic $r8$lambda$2qlboE6hK8wEGA6ydrtTJU1KIbQ(Ldev/android/dynamicisland/settings/RulesScreen;Landroid/content/DialogInterface;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$excludesDialog$20(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$3hqEa3ytmRB6kK3j2c3Ul_AyhlY(Ldev/android/dynamicisland/settings/RulesScreen;ZLjava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$rulePage$14(ZLjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$48ISq6OLwwLUtr1O2H_DPCcBPI4(Ldev/android/dynamicisland/settings/RulesScreen;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$listPage$3()V

    return-void
.end method

.method public static synthetic $r8$lambda$6_ikAXXMALRO4pDjMZLq2DNjP0w(Ldev/android/dynamicisland/settings/RulesScreen;Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;Ljava/lang/Boolean;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$listPage$0(Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;Ljava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic $r8$lambda$7pCNkDT-mz7TPryKKGteBegzrto(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$rulePage$12(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$8KB5-SWoW1Y5J9kmbdHO5lpWBwg(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$rulePage$6(Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$9m9dmSBh94DUO-eapfJ-2gAtFB0(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$rulePage$10(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$CVQwvIJD9hS0sYYYufwcXd1zExI(Ldev/android/dynamicisland/settings/RulesScreen;[Ljava/lang/String;[ZLjava/util/List;Ljava/util/List;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .registers 8

    invoke-direct/range {p0 .. p7}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$appsDialog$18([Ljava/lang/String;[ZLjava/util/List;Ljava/util/List;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$EkobTiH8kJ_ICyghG358_cabMgs(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$rulePage$8(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$F-wuW0LBoZ1_UdwuEPFoQyNdZlw(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$excludesDialog$19(Ljava/lang/String;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$HTnsK06CEU8zjipuF1pegcJSet8(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/CharSequence;Landroid/content/DialogInterface;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$importRules$22(Ljava/lang/CharSequence;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$HcbyvTKykywwt6ypwBIWjQDHJNw(Ldev/android/dynamicisland/settings/RulesScreen;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->importRules()V

    return-void
.end method

.method public static synthetic $r8$lambda$ML_JbVnB7un6Zj8FVB67N-jNRB0(Ldev/android/dynamicisland/settings/RulesScreen;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->exportRules()V

    return-void
.end method

.method public static synthetic $r8$lambda$NlTtI_GK0kt-Lu2P0dOFaT5gg2s(Ldev/android/dynamicisland/settings/RulesScreen;[Ljava/lang/String;Ldev/android/dynamicisland/settings/RulesScreen$Picked;Ljava/util/List;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$pickApp$28([Ljava/lang/String;Ldev/android/dynamicisland/settings/RulesScreen$Picked;Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NrnMHVZotFUhZSR1Kjr20hBHsDE(Ldev/android/dynamicisland/settings/RulesScreen;Ldev/android/dynamicisland/settings/RulesScreen$Picked;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$pickApp$29(Ldev/android/dynamicisland/settings/RulesScreen$Picked;)V

    return-void
.end method

.method public static synthetic $r8$lambda$PYmG-dsKa5-VOik-DxshSg0y51M(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$rulePage$7(Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZKxZXgYtSJmimEZD8q_xgOrAc3Y(Ldev/android/dynamicisland/settings/RulesScreen;Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$listPage$1(Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZYFwJ9fSf77QQ_HAYPk549bxGFI(Ldev/android/dynamicisland/settings/RulesScreen;Landroid/content/DialogInterface;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$confirmResetAll$23(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$_F_gafMaTqWOcUjcDRMQtEeLejo(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$rulePage$11(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$c5Wa3mu9WG2HsOgR2iSaxFG6C3U(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;ZLandroid/content/DialogInterface;I)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$rulePage$13(Ljava/lang/String;ZLandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$eHLp7LK1_lappnhm-pN0V3lHNwQ(Ldev/android/dynamicisland/settings/RulesScreen;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$listPage$4()V

    return-void
.end method

.method public static synthetic $r8$lambda$emndLG95tMVfpoKVs-uSQCrSxwM(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$rulePage$9(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$fKVQXzZ0Mp-47mvo2FiDHUMSsqE(Ldev/android/dynamicisland/settings/RulesScreen;Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$listPage$2(Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;)V

    return-void
.end method

.method public static synthetic $r8$lambda$fnTahj-G1opZ1KxRkC1fId_6i48(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;ILjava/lang/String;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .registers 6

    invoke-direct/range {p0 .. p5}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$stageDialog$15(Ljava/lang/String;ILjava/lang/String;Landroid/widget/LinearLayout;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$i2xJ8j1-70MjPjcdHXbDiYPL7WM(Ldev/android/dynamicisland/settings/RulesScreen;Landroid/widget/EditText;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$testPage$25(Landroid/widget/EditText;)V

    return-void
.end method

.method public static synthetic $r8$lambda$j_twXpZuPvcFL9DHIrep2UjUlCs(Ldev/android/dynamicisland/settings/RulesScreen;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->confirmResetAll()V

    return-void
.end method

.method public static synthetic $r8$lambda$mKxUo5TmLshmPicI6X2oLtKMbRo(Ldev/android/dynamicisland/settings/RulesScreen;Landroid/widget/EditText;Ljava/lang/String;Landroid/app/AlertDialog;Landroid/view/View;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$addExcludeDialog$21(Landroid/widget/EditText;Ljava/lang/String;Landroid/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mNb_AkAXDj5HFI-cySruMkl5N-c(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;Ljava/lang/Boolean;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$rulePage$5(Ljava/lang/String;Ljava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zwcMSjmq5tPNeykJEsrKz4ApzOE(Ldev/android/dynamicisland/settings/RulesScreen;Landroid/widget/EditText;Ljava/lang/String;ILandroid/widget/EditText;Landroid/widget/EditText;Landroid/app/AlertDialog;Landroid/view/View;)V
    .registers 8

    invoke-direct/range {p0 .. p7}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$stageDialog$16(Landroid/widget/EditText;Ljava/lang/String;ILandroid/widget/EditText;Landroid/widget/EditText;Landroid/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowResults(Ldev/android/dynamicisland/settings/RulesScreen;Landroid/widget/LinearLayout;Ldev/android/dynamicisland/island/rules/RuleDictionary;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Ldev/android/dynamicisland/settings/RulesScreen;->showResults(Landroid/widget/LinearLayout;Ldev/android/dynamicisland/island/rules/RuleDictionary;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Ldev/android/dynamicisland/settings/SettingsActivity;Ldev/android/dynamicisland/settings/OneUi;Landroid/content/SharedPreferences;)V
    .registers 5

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    .line 56
    iput-object p2, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    .line 57
    iput-object p3, p0, Ldev/android/dynamicisland/settings/RulesScreen;->prefs:Landroid/content/SharedPreferences;

    .line 58
    new-instance p3, Ldev/android/dynamicisland/settings/RuleEditor;

    invoke-direct {p3, p1, p2, p0}, Ldev/android/dynamicisland/settings/RuleEditor;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;Ldev/android/dynamicisland/settings/OneUi;Ldev/android/dynamicisland/settings/RulesScreen;)V

    iput-object p3, p0, Ldev/android/dynamicisland/settings/RulesScreen;->editor:Ldev/android/dynamicisland/settings/RuleEditor;

    .line 59
    new-instance p3, Ldev/android/dynamicisland/settings/RuleWizard;

    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->editor:Ldev/android/dynamicisland/settings/RuleEditor;

    invoke-direct {p3, p1, p2, p0, v0}, Ldev/android/dynamicisland/settings/RuleWizard;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;Ldev/android/dynamicisland/settings/OneUi;Ldev/android/dynamicisland/settings/RulesScreen;Ldev/android/dynamicisland/settings/RuleEditor;)V

    iput-object p3, p0, Ldev/android/dynamicisland/settings/RulesScreen;->wizard:Ldev/android/dynamicisland/settings/RuleWizard;

    .line 60
    return-void
.end method

.method private addExcludeDialog(Ljava/lang/String;)V
    .registers 7

    .line 435
    sget v0, Ldev/android/dynamicisland/R$string;->rule_exclude_add:I

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v2}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Ldev/android/dynamicisland/settings/RulesScreen;->field(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v0

    .line 436
    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 437
    new-instance v1, Ldev/android/dynamicisland/settings/RulesScreen$FrameHolder;

    iget-object v3, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    iget-object v4, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-direct {v1, v3, v4, v0}, Ldev/android/dynamicisland/settings/RulesScreen$FrameHolder;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;Ldev/android/dynamicisland/settings/OneUi;Landroid/view/View;)V

    .line 438
    new-instance v3, Landroid/app/AlertDialog$Builder;

    iget-object v4, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v4, Ldev/android/dynamicisland/R$string;->rule_exclude_add:I

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    iget-object v1, v1, Ldev/android/dynamicisland/settings/RulesScreen$FrameHolder;->view:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    sget v3, Ldev/android/dynamicisland/R$string;->save:I

    .line 439
    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const/high16 v3, 0x1040000

    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v1

    .line 440
    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v2

    new-instance v3, Ldev/android/dynamicisland/settings/RulesScreen$33;

    invoke-direct {v3, p0, v0, p1, v1}, Ldev/android/dynamicisland/settings/RulesScreen$33;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;Landroid/widget/EditText;Ljava/lang/String;Landroid/app/AlertDialog;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 452
    return-void
.end method

.method private appsDialog(Ljava/lang/String;)V
    .registers 11

    .line 368
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->everything()Ldev/android/dynamicisland/island/rules/RuleDictionary;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->rule(Ljava/lang/String;)Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;

    move-result-object v0

    .line 369
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->user()Ldev/android/dynamicisland/settings/UserRules;

    move-result-object v1

    .line 370
    invoke-virtual {v1, p1}, Ldev/android/dynamicisland/settings/UserRules;->packages(Ljava/lang/String;)Ljava/util/List;

    move-result-object v6

    .line 371
    new-instance v7, Ljava/util/ArrayList;

    iget-object v0, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->packageHints:Ljava/util/Set;

    invoke-direct {v7, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 372
    new-instance v0, Ldev/android/dynamicisland/settings/RulesScreen$25;

    invoke-direct {v0}, Ldev/android/dynamicisland/settings/RulesScreen$25;-><init>()V

    invoke-interface {v7, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 373
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    new-array v4, v0, [Ljava/lang/String;

    .line 374
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v1

    new-array v5, v1, [Z

    .line 375
    const/4 v1, 0x0

    :goto_2c
    if-ge v1, v0, :cond_5c

    .line 376
    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v6, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3b

    const-string v2, "\u270e "

    goto :goto_3d

    :cond_3b
    const-string v2, ""

    :goto_3d
    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v4, v1

    .line 377
    const/4 v2, 0x1

    aput-boolean v2, v5, v1

    .line 375
    add-int/lit8 v1, v1, 0x1

    goto :goto_2c

    .line 379
    :cond_5c
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v1, Ldev/android/dynamicisland/R$string;->rule_apps:I

    .line 380
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Ldev/android/dynamicisland/R$string;->rule_apps_help:I

    .line 381
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ldev/android/dynamicisland/settings/RulesScreen$26;

    invoke-direct {v1, v5}, Ldev/android/dynamicisland/settings/RulesScreen$26;-><init>([Z)V

    .line 382
    invoke-virtual {v0, v4, v5, v1}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Ldev/android/dynamicisland/settings/RulesScreen$27;

    move-object v3, p0

    move-object v8, p1

    invoke-direct/range {v2 .. v8}, Ldev/android/dynamicisland/settings/RulesScreen$27;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;[Ljava/lang/String;[ZLjava/util/List;Ljava/util/List;Ljava/lang/String;)V

    .line 383
    const p1, 0x104000a

    invoke-virtual {v0, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 393
    const/high16 v0, 0x1040000

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 394
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 395
    return-void
.end method

.method private confirmResetAll()V
    .registers 4

    .line 498
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v1, Ldev/android/dynamicisland/R$string;->rules_clear_custom:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Ldev/android/dynamicisland/R$string;->rules_clear_confirm:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ldev/android/dynamicisland/settings/RulesScreen$29;

    invoke-direct {v1, p0}, Ldev/android/dynamicisland/settings/RulesScreen$29;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;)V

    .line 499
    const v2, 0x104000a

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 503
    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 504
    return-void
.end method

.method private customJson()Ljava/lang/String;
    .registers 4

    .line 65
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "rules_custom"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private customStatus()Ljava/lang/String;
    .registers 3

    .line 153
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->user()Ldev/android/dynamicisland/settings/UserRules;

    move-result-object v0

    .line 154
    invoke-virtual {v0}, Ldev/android/dynamicisland/settings/UserRules;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_14

    sget v0, Ldev/android/dynamicisland/R$string;->rules_status_none:I

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2a

    :cond_14
    sget v1, Ldev/android/dynamicisland/R$string;->rules_status_some:I

    invoke-virtual {v0}, Ldev/android/dynamicisland/settings/UserRules;->ruleIds()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_2a
    return-object v0
.end method

.method private disabled()Ljava/util/Set;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 84
    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "rules_disabled"

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method private excludesDialog(Ljava/lang/String;)V
    .registers 11

    .line 398
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->user()Ldev/android/dynamicisland/settings/UserRules;

    move-result-object v0

    .line 399
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->shipped()Ldev/android/dynamicisland/island/rules/RuleDictionary;

    move-result-object v1

    invoke-virtual {v1, p1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->rule(Ljava/lang/String;)Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;

    move-result-object v1

    .line 400
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 401
    if-eqz v1, :cond_33

    .line 402
    iget-object v1, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->excludePatterns:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_19
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_33

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/android/dynamicisland/island/rules/Rx;

    .line 403
    invoke-virtual {v3}, Ldev/android/dynamicisland/island/rules/Rx;->source()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 404
    goto :goto_19

    .line 406
    :cond_33
    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/settings/UserRules;->excludes(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 407
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    const/4 v3, 0x0

    if-nez v1, :cond_47

    sget v1, Ldev/android/dynamicisland/R$string;->stage_none:I

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {p0, v1, v2}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_4f

    :cond_47
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    :goto_4f
    iget-object v2, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v2, v2, Ldev/android/dynamicisland/settings/OneUi;->muted:I

    invoke-direct {p0, v1, v2}, Ldev/android/dynamicisland/settings/RulesScreen;->patternText(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 408
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 409
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 410
    iget-object v4, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v5, 0x16

    invoke-virtual {v4, v5}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v4

    iget-object v6, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v7, 0x8

    invoke-virtual {v6, v7}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v6

    iget-object v7, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v7, v5}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v5

    invoke-virtual {v2, v4, v6, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 411
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 412
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_82
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_cb

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 413
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 414
    const/16 v5, 0x10

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 415
    iget-object v5, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v5, v5, Ldev/android/dynamicisland/settings/OneUi;->textColor:I

    invoke-direct {p0, v1, v5}, Ldev/android/dynamicisland/settings/RulesScreen;->patternText(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v5

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v3, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 416
    new-instance v5, Landroid/widget/Button;

    iget-object v6, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v5, v6}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 417
    sget v6, Ldev/android/dynamicisland/R$string;->remove:I

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setText(I)V

    .line 418
    invoke-virtual {v5, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 419
    new-instance v6, Ldev/android/dynamicisland/settings/RulesScreen$0;

    invoke-direct {v6, p0, p1, v1, v4}, Ldev/android/dynamicisland/settings/RulesScreen$0;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;Ljava/lang/String;Landroid/widget/LinearLayout;)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 425
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 426
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 427
    goto :goto_82

    .line 428
    :cond_cb
    new-instance p1, Landroid/widget/ScrollView;

    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {p1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 429
    invoke-virtual {p1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 430
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v1, Ldev/android/dynamicisland/R$string;->rule_excludes:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Ldev/android/dynamicisland/settings/RulesScreen$2;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/settings/RulesScreen$2;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;)V

    .line 431
    const v1, 0x104000a

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 432
    return-void
.end method

.method private exportRules()V
    .registers 5

    .line 468
    invoke-direct {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->customJson()Ljava/lang/String;

    move-result-object v0

    .line 469
    nop

    .line 473
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    .line 469
    const/4 v2, 0x0

    if-nez v0, :cond_14

    .line 470
    sget v0, Ldev/android/dynamicisland/R$string;->rules_export_none:I

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 471
    return-void

    .line 473
    :cond_14
    const-class v3, Landroid/content/ClipboardManager;

    invoke-virtual {v1, v3}, Ldev/android/dynamicisland/settings/SettingsActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    .line 474
    const-string v3, "DynamicIsland rules"

    invoke-static {v3, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 475
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget v1, Ldev/android/dynamicisland/R$string;->rules_export_done:I

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 476
    return-void
.end method

.method private importRules()V
    .registers 5

    .line 480
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    const-class v1, Landroid/content/ClipboardManager;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 481
    const/4 v1, 0x0

    if-nez v0, :cond_f

    move-object v0, v1

    goto :goto_13

    :cond_f
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    .line 482
    :goto_13
    if-eqz v0, :cond_28

    invoke-virtual {v0}, Landroid/content/ClipData;->getItemCount()I

    move-result v2

    if-nez v2, :cond_1c

    goto :goto_28

    :cond_1c
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    iget-object v2, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v0, v2}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v0

    goto :goto_29

    :cond_28
    :goto_28
    move-object v0, v1

    .line 483
    :goto_29
    if-nez v0, :cond_2d

    move-object v2, v1

    goto :goto_35

    :cond_2d
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->fromJson(Ljava/lang/String;)Ldev/android/dynamicisland/island/rules/RuleDictionary;

    move-result-object v2

    .line 484
    :goto_35
    if-eqz v2, :cond_67

    invoke-virtual {v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3e

    goto :goto_67

    .line 488
    :cond_3e
    new-instance v2, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v3, Ldev/android/dynamicisland/R$string;->rules_import:I

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    sget v3, Ldev/android/dynamicisland/R$string;->rules_import_confirm:I

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Ldev/android/dynamicisland/settings/RulesScreen$32;

    invoke-direct {v3, p0, v0}, Ldev/android/dynamicisland/settings/RulesScreen$32;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/CharSequence;)V

    .line 489
    const v0, 0x104000a

    invoke-virtual {v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 494
    const/high16 v2, 0x1040000

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 495
    return-void

    .line 485
    :cond_67
    :goto_67
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget v1, Ldev/android/dynamicisland/R$string;->rules_import_bad:I

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 486
    return-void
.end method

.method private synthetic lambda$addExcludeDialog$21(Landroid/widget/EditText;Ljava/lang/String;Landroid/app/AlertDialog;Landroid/view/View;)V
    .registers 6

    .line 441
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-interface {p1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 442
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p4

    const/4 v0, 0x1

    if-nez p4, :cond_2d

    invoke-static {p1, v0}, Ldev/android/dynamicisland/island/rules/Rx;->compile(Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object p4

    if-nez p4, :cond_1a

    goto :goto_2d

    .line 446
    :cond_1a
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->user()Ldev/android/dynamicisland/settings/UserRules;

    move-result-object p4

    .line 447
    invoke-virtual {p4, p2, p1}, Ldev/android/dynamicisland/settings/UserRules;->addExclude(Ljava/lang/String;Ljava/lang/String;)V

    .line 448
    invoke-virtual {p0, p4}, Ldev/android/dynamicisland/settings/RulesScreen;->save(Ldev/android/dynamicisland/settings/UserRules;)V

    .line 449
    invoke-virtual {p3}, Landroid/app/AlertDialog;->dismiss()V

    .line 450
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->refresh()V

    .line 451
    return-void

    .line 443
    :cond_2d
    :goto_2d
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget p2, Ldev/android/dynamicisland/R$string;->stage_pattern_bad:I

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 444
    return-void
.end method

.method static synthetic lambda$appsDialog$17([ZLandroid/content/DialogInterface;IZ)V
    .registers 4

    .line 382
    aput-boolean p3, p0, p2

    return-void
.end method

.method private synthetic lambda$appsDialog$18([Ljava/lang/String;[ZLjava/util/List;Ljava/util/List;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .registers 9

    .line 384
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->user()Ldev/android/dynamicisland/settings/UserRules;

    move-result-object p6

    .line 385
    const/4 p7, 0x0

    :goto_5
    array-length v0, p1

    if-ge p7, v0, :cond_22

    .line 386
    aget-boolean v0, p2, p7

    if-nez v0, :cond_1f

    invoke-interface {p4, p7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 387
    invoke-interface {p4, p7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p6, p5, v0}, Ldev/android/dynamicisland/settings/UserRules;->removePackage(Ljava/lang/String;Ljava/lang/String;)V

    .line 385
    :cond_1f
    add-int/lit8 p7, p7, 0x1

    goto :goto_5

    .line 390
    :cond_22
    invoke-virtual {p0, p6}, Ldev/android/dynamicisland/settings/RulesScreen;->save(Ldev/android/dynamicisland/settings/UserRules;)V

    .line 391
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->refresh()V

    .line 392
    return-void
.end method

.method private synthetic lambda$confirmResetAll$23(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 500
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "rules_custom"

    invoke-interface {p1, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "rules_disabled"

    invoke-interface {p1, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 501
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->refresh()V

    .line 502
    return-void
.end method

.method private synthetic lambda$excludesDialog$19(Ljava/lang/String;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .registers 5

    .line 420
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->user()Ldev/android/dynamicisland/settings/UserRules;

    move-result-object p4

    .line 421
    invoke-virtual {p4, p1, p2}, Ldev/android/dynamicisland/settings/UserRules;->removeExclude(Ljava/lang/String;Ljava/lang/String;)V

    .line 422
    invoke-virtual {p0, p4}, Ldev/android/dynamicisland/settings/RulesScreen;->save(Ldev/android/dynamicisland/settings/UserRules;)V

    .line 423
    const/16 p1, 0x8

    invoke-virtual {p3, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 424
    return-void
.end method

.method private synthetic lambda$excludesDialog$20(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 431
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->refresh()V

    return-void
.end method

.method private synthetic lambda$importRules$22(Ljava/lang/CharSequence;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 490
    iget-object p2, p0, Ldev/android/dynamicisland/settings/RulesScreen;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string p3, "rules_custom"

    invoke-interface {p2, p3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 491
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget p2, Ldev/android/dynamicisland/R$string;->rules_import_done:I

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 492
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->refresh()V

    .line 493
    return-void
.end method

.method private synthetic lambda$listPage$0(Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;Ljava/lang/Boolean;)V
    .registers 3

    .line 130
    iget-object p1, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->id:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/settings/RulesScreen;->setEnabled(Ljava/lang/String;Z)V

    return-void
.end method

.method private synthetic lambda$listPage$1(Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;)V
    .registers 2

    .line 131
    iget-object p1, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->id:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/settings/RulesScreen;->rulePage(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$listPage$2(Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;)V
    .registers 4

    .line 131
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    new-instance v1, Ldev/android/dynamicisland/settings/RulesScreen$13;

    invoke-direct {v1, p0, p1}, Ldev/android/dynamicisland/settings/RulesScreen$13;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;)V

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->open(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$listPage$3()V
    .registers 4

    .line 133
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->wizard:Ldev/android/dynamicisland/settings/RuleWizard;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Ldev/android/dynamicisland/settings/RulesScreen$12;

    invoke-direct {v2, v1}, Ldev/android/dynamicisland/settings/RulesScreen$12;-><init>(Ldev/android/dynamicisland/settings/RuleWizard;)V

    invoke-virtual {v0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->open(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$listPage$4()V
    .registers 3

    .line 137
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    new-instance v1, Ldev/android/dynamicisland/settings/RuleEditor$0;

    invoke-direct {v1, p0}, Ldev/android/dynamicisland/settings/RuleEditor$0;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;)V

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->open(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$pickApp$26(Ljava/util/Map$Entry;Ljava/util/Map$Entry;)I
    .registers 2

    .line 594
    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$pickApp$27(Ldev/android/dynamicisland/settings/RulesScreen$Picked;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 604
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-interface {p0, p1}, Ldev/android/dynamicisland/settings/RulesScreen$Picked;->on(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pickApp$28([Ljava/lang/String;Ldev/android/dynamicisland/settings/RulesScreen$Picked;Ljava/util/List;)V
    .registers 6

    .line 600
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_32

    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_32

    .line 603
    :cond_11
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v1, Ldev/android/dynamicisland/R$string;->test_pick_app:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ldev/android/dynamicisland/settings/RulesScreen$16;

    invoke-direct {v1, p2, p3}, Ldev/android/dynamicisland/settings/RulesScreen$16;-><init>(Ldev/android/dynamicisland/settings/RulesScreen$Picked;Ljava/util/List;)V

    .line 604
    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 605
    const/high16 p2, 0x1040000

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 606
    return-void

    .line 601
    :cond_32
    :goto_32
    return-void
.end method

.method private synthetic lambda$pickApp$29(Ldev/android/dynamicisland/settings/RulesScreen$Picked;)V
    .registers 9

    .line 587
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 588
    new-instance v1, Ljava/util/TreeMap;

    invoke-direct {v1}, Ljava/util/TreeMap;-><init>()V

    .line 589
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.MAIN"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "android.intent.category.LAUNCHER"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    .line 590
    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_21
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ResolveInfo;

    .line 591
    iget-object v5, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v0}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 592
    goto :goto_21

    .line 593
    :cond_3d
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 594
    new-instance v1, Ldev/android/dynamicisland/settings/RulesScreen$30;

    invoke-direct {v1}, Ldev/android/dynamicisland/settings/RulesScreen$30;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 595
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v2, v1, [Ljava/lang/String;

    .line 596
    nop

    :goto_55
    if-ge v3, v1, :cond_8b

    .line 597
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "\n"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    .line 596
    add-int/lit8 v3, v3, 0x1

    goto :goto_55

    .line 599
    :cond_8b
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    new-instance v3, Ldev/android/dynamicisland/settings/RulesScreen$31;

    invoke-direct {v3, p0, v2, p1, v0}, Ldev/android/dynamicisland/settings/RulesScreen$31;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;[Ljava/lang/String;Ldev/android/dynamicisland/settings/RulesScreen$Picked;Ljava/util/List;)V

    invoke-virtual {v1, v3}, Ldev/android/dynamicisland/settings/SettingsActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 607
    return-void
.end method

.method private synthetic lambda$rulePage$10(Ljava/lang/String;)V
    .registers 3

    .line 210
    new-instance v0, Ldev/android/dynamicisland/settings/RulesScreen$28;

    invoke-direct {v0, p0, p1}, Ldev/android/dynamicisland/settings/RulesScreen$28;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/RulesScreen;->pickApp(Ldev/android/dynamicisland/settings/RulesScreen$Picked;)V

    return-void
.end method

.method private synthetic lambda$rulePage$11(Ljava/lang/String;)V
    .registers 2

    .line 219
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/RulesScreen;->excludesDialog(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$rulePage$12(Ljava/lang/String;)V
    .registers 2

    .line 220
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/RulesScreen;->addExcludeDialog(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$rulePage$13(Ljava/lang/String;ZLandroid/content/DialogInterface;I)V
    .registers 5

    .line 229
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->user()Ldev/android/dynamicisland/settings/UserRules;

    move-result-object p3

    .line 230
    invoke-virtual {p3, p1}, Ldev/android/dynamicisland/settings/UserRules;->remove(Ljava/lang/String;)V

    .line 231
    invoke-virtual {p0, p3}, Ldev/android/dynamicisland/settings/RulesScreen;->save(Ldev/android/dynamicisland/settings/UserRules;)V

    .line 232
    if-eqz p2, :cond_16

    .line 233
    const/4 p2, 0x1

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/settings/RulesScreen;->setEnabled(Ljava/lang/String;Z)V

    .line 234
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->goBack()V

    goto :goto_1b

    .line 236
    :cond_16
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->refresh()V

    .line 238
    :goto_1b
    return-void
.end method

.method private synthetic lambda$rulePage$14(ZLjava/lang/String;)V
    .registers 5

    .line 225
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 226
    if-eqz p1, :cond_c

    sget v1, Ldev/android/dynamicisland/R$string;->rule_delete:I

    goto :goto_e

    :cond_c
    sget v1, Ldev/android/dynamicisland/R$string;->rule_reset:I

    :goto_e
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 227
    if-eqz p1, :cond_17

    sget v1, Ldev/android/dynamicisland/R$string;->rule_delete_confirm:I

    goto :goto_19

    :cond_17
    sget v1, Ldev/android/dynamicisland/R$string;->rule_reset_confirm:I

    :goto_19
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ldev/android/dynamicisland/settings/RulesScreen$3;

    invoke-direct {v1, p0, p2, p1}, Ldev/android/dynamicisland/settings/RulesScreen$3;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;Z)V

    .line 228
    const p1, 0x104000a

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 239
    const/high16 p2, 0x1040000

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 240
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 225
    return-void
.end method

.method private synthetic lambda$rulePage$5(Ljava/lang/String;Ljava/lang/Boolean;)V
    .registers 3

    .line 181
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/settings/RulesScreen;->setEnabled(Ljava/lang/String;Z)V

    return-void
.end method

.method private synthetic lambda$rulePage$6(Ljava/lang/String;I)V
    .registers 3

    .line 194
    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/settings/RulesScreen;->stageDialog(Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic lambda$rulePage$7(Ljava/lang/String;I)V
    .registers 4

    .line 198
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->user()Ldev/android/dynamicisland/settings/UserRules;

    move-result-object v0

    .line 199
    add-int/lit8 p2, p2, 0x1

    invoke-virtual {v0, p1, p2}, Ldev/android/dynamicisland/settings/UserRules;->setMaxStage(Ljava/lang/String;I)V

    .line 200
    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/RulesScreen;->save(Ldev/android/dynamicisland/settings/UserRules;)V

    .line 201
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->refresh()V

    .line 202
    return-void
.end method

.method private synthetic lambda$rulePage$8(Ljava/lang/String;)V
    .registers 2

    .line 209
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/RulesScreen;->appsDialog(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$rulePage$9(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 211
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->user()Ldev/android/dynamicisland/settings/UserRules;

    move-result-object v0

    .line 212
    invoke-virtual {v0, p1, p2}, Ldev/android/dynamicisland/settings/UserRules;->addPackage(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/RulesScreen;->save(Ldev/android/dynamicisland/settings/UserRules;)V

    .line 214
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->refresh()V

    .line 215
    return-void
.end method

.method private synthetic lambda$stageDialog$15(Ljava/lang/String;ILjava/lang/String;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .registers 6

    .line 287
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->user()Ldev/android/dynamicisland/settings/UserRules;

    move-result-object p5

    .line 288
    invoke-virtual {p5, p1, p2, p3}, Ldev/android/dynamicisland/settings/UserRules;->removeSignal(Ljava/lang/String;ILjava/lang/String;)V

    .line 289
    invoke-virtual {p0, p5}, Ldev/android/dynamicisland/settings/RulesScreen;->save(Ldev/android/dynamicisland/settings/UserRules;)V

    .line 290
    const/16 p1, 0x8

    invoke-virtual {p4, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 291
    return-void
.end method

.method private synthetic lambda$stageDialog$16(Landroid/widget/EditText;Ljava/lang/String;ILandroid/widget/EditText;Landroid/widget/EditText;Landroid/app/AlertDialog;Landroid/view/View;)V
    .registers 9

    .line 323
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-interface {p1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 324
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p7

    if-nez p7, :cond_25

    const/4 p7, 0x1

    invoke-static {p1, p7}, Ldev/android/dynamicisland/island/rules/Rx;->compile(Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v0

    if-nez v0, :cond_25

    .line 325
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget p2, Ldev/android/dynamicisland/R$string;->stage_pattern_bad:I

    invoke-static {p1, p2, p7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 326
    return-void

    .line 328
    :cond_25
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->user()Ldev/android/dynamicisland/settings/UserRules;

    move-result-object p7

    .line 329
    invoke-virtual {p4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p4

    invoke-interface {p4}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p7, p2, p3, p4}, Ldev/android/dynamicisland/settings/UserRules;->setLabel(Ljava/lang/String;ILjava/lang/String;)V

    .line 330
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p4

    if-nez p4, :cond_51

    .line 331
    nop

    .line 333
    :try_start_3b
    invoke-virtual {p5}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p4

    invoke-interface {p4}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p4
    :try_end_4b
    .catch Ljava/lang/NumberFormatException; {:try_start_3b .. :try_end_4b} :catch_4c

    .line 336
    goto :goto_4e

    .line 334
    :catch_4c
    move-exception p4

    const/4 p4, 0x0

    .line 337
    :goto_4e
    invoke-virtual {p7, p2, p3, p1, p4}, Ldev/android/dynamicisland/settings/UserRules;->addSignal(Ljava/lang/String;ILjava/lang/String;I)V

    .line 339
    :cond_51
    invoke-virtual {p0, p7}, Ldev/android/dynamicisland/settings/RulesScreen;->save(Ldev/android/dynamicisland/settings/UserRules;)V

    .line 340
    invoke-virtual {p6}, Landroid/app/AlertDialog;->dismiss()V

    .line 341
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->refresh()V

    .line 342
    return-void
.end method

.method static synthetic lambda$testPage$24(Landroid/widget/EditText;Ljava/lang/String;)V
    .registers 2

    .line 515
    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private synthetic lambda$testPage$25(Landroid/widget/EditText;)V
    .registers 3

    .line 515
    new-instance v0, Ldev/android/dynamicisland/settings/RulesScreen$11;

    invoke-direct {v0, p1}, Ldev/android/dynamicisland/settings/RulesScreen$11;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/RulesScreen;->pickApp(Ldev/android/dynamicisland/settings/RulesScreen$Picked;)V

    return-void
.end method

.method private patternText(Ljava/lang/String;I)Landroid/widget/TextView;
    .registers 5

    .line 346
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v1, 0xc

    invoke-virtual {v0, p1, v1, p2}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p1

    .line 347
    sget-object p2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 348
    iget-object p2, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/4 v0, 0x3

    invoke-virtual {p2, v0}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result p2

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v1, v0}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, p2, v1, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 349
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 350
    return-object p1
.end method

.method private ruleSummary(Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;)Ljava/lang/String;
    .registers 6

    .line 144
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 145
    iget-object v1, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->signals:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_21

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;

    .line 146
    iget v2, v2, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;->stage:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 147
    goto :goto_b

    .line 148
    :cond_21
    sget v1, Ldev/android/dynamicisland/R$string;->rule_summary_format:I

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v2, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->packageHints:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->signals:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v0, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 149
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->shipped()Ldev/android/dynamicisland/island/rules/RuleDictionary;

    move-result-object v1

    iget-object p1, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->id:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->rule(Ljava/lang/String;)Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;

    move-result-object p1

    if-nez p1, :cond_73

    sget p1, Ldev/android/dynamicisland/R$string;->rule_mine:I

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v1}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " \u00b7 "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_73
    return-object v0
.end method

.method private setEnabled(Ljava/lang/String;Z)V
    .registers 4

    .line 158
    invoke-direct {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->disabled()Ljava/util/Set;

    move-result-object v0

    .line 159
    if-eqz p2, :cond_a

    .line 160
    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_d

    .line 162
    :cond_a
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 164
    :goto_d
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "rules_disabled"

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 165
    return-void
.end method

.method private showResults(Landroid/widget/LinearLayout;Ldev/android/dynamicisland/island/rules/RuleDictionary;Ljava/lang/String;Ljava/lang/String;)V
    .registers 15

    .line 536
    invoke-static {p1}, Ldev/android/dynamicisland/settings/OneUi;->clear(Landroid/widget/LinearLayout;)V

    .line 537
    invoke-virtual {p4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_1d

    .line 538
    iget-object p2, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget p3, Ldev/android/dynamicisland/R$string;->test_empty:I

    new-array p4, v1, [Ljava/lang/Object;

    invoke-virtual {p0, p3, p4}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p1, p3, v2, v2}, Ldev/android/dynamicisland/settings/OneUi;->actionRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 539
    return-void

    .line 541
    :cond_1d
    nop

    .line 542
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p3, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3, p4, p2}, Ldev/android/dynamicisland/island/source/RuleSource;->hits(Ljava/lang/String;Ljava/lang/String;Ldev/android/dynamicisland/island/rules/RuleDictionary;)Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    move v0, v1

    :goto_31
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d5

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/android/dynamicisland/island/source/RuleSource$Hit;

    .line 543
    iget-object v4, v3, Ldev/android/dynamicisland/island/source/RuleSource$Hit;->rule:Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;

    iget-object v4, v4, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->id:Ljava/lang/String;

    iget v5, v3, Ldev/android/dynamicisland/island/source/RuleSource$Hit;->stage:I

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-virtual {p2, v4, v5, v6}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->statusText(Ljava/lang/String;ILjava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 544
    new-instance v5, Ljava/lang/StringBuilder;

    sget v6, Ldev/android/dynamicisland/R$string;->test_stage:I

    iget v7, v3, Ldev/android/dynamicisland/island/source/RuleSource$Hit;->stage:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {p0, v6, v7}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 545
    iget v6, v3, Ldev/android/dynamicisland/island/source/RuleSource$Hit;->percent:F

    const/4 v7, 0x0

    cmpl-float v6, v6, v7

    const-string v7, " \u00b7 "

    if-ltz v6, :cond_7f

    .line 546
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v8, v3, Ldev/android/dynamicisland/island/source/RuleSource$Hit;->percent:F

    const/high16 v9, 0x42c80000    # 100.0f

    mul-float/2addr v8, v9

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v8, 0x25

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 548
    :cond_7f
    iget-object v6, v3, Ldev/android/dynamicisland/island/source/RuleSource$Hit;->distance:Ljava/lang/String;

    if-eqz v6, :cond_8c

    .line 549
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, v3, Ldev/android/dynamicisland/island/source/RuleSource$Hit;->distance:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 551
    :cond_8c
    iget-object v6, v3, Ldev/android/dynamicisland/island/source/RuleSource$Hit;->subject:Ljava/lang/String;

    if-eqz v6, :cond_99

    .line 552
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, v3, Ldev/android/dynamicisland/island/source/RuleSource$Hit;->subject:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 554
    :cond_99
    iget-object v6, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v3, v3, Ldev/android/dynamicisland/island/source/RuleSource$Hit;->rule:Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;

    iget-object v3, v3, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->id:Ljava/lang/String;

    invoke-virtual {p0, v3}, Ldev/android/dynamicisland/settings/RulesScreen;->ruleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v4, :cond_b7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_b9

    :cond_b7
    const-string v4, ""

    :goto_b9
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, p1, v3, v4, v2}, Ldev/android/dynamicisland/settings/OneUi;->actionRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 555
    add-int/lit8 v0, v0, 0x1

    .line 556
    goto/16 :goto_31

    .line 558
    :cond_d5
    invoke-static {p2}, Ldev/android/dynamicisland/island/rules/RuleStore;->setForTesting(Ldev/android/dynamicisland/island/rules/RuleDictionary;)V

    .line 560
    :try_start_d8
    invoke-static {p4}, Ldev/android/dynamicisland/island/detect/OtpDetector;->detect(Ljava/lang/String;)Ldev/android/dynamicisland/island/detect/OtpDetector$Match;

    move-result-object p2

    .line 561
    if-eqz p2, :cond_f1

    .line 562
    iget-object p3, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v3, Ldev/android/dynamicisland/R$string;->test_code_title:I

    new-array v4, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v3, v4}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2}, Ldev/android/dynamicisland/island/detect/OtpDetector$Match;->display()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p1, v3, p2, v2}, Ldev/android/dynamicisland/settings/OneUi;->actionRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 563
    add-int/lit8 v0, v0, 0x1

    .line 565
    :cond_f1
    invoke-static {p4}, Ldev/android/dynamicisland/island/detect/TextProgress;->detect(Ljava/lang/String;)I

    move-result p2

    .line 566
    if-ltz p2, :cond_119

    .line 567
    iget-object p3, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget p4, Ldev/android/dynamicisland/R$string;->test_progress_title:I

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {p0, p4, v3}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p4

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, "%"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p1, p4, p2, v2}, Ldev/android/dynamicisland/settings/OneUi;->actionRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;
    :try_end_117
    .catchall {:try_start_d8 .. :try_end_117} :catchall_12d

    .line 568
    add-int/lit8 v0, v0, 0x1

    .line 571
    :cond_119
    invoke-static {v2}, Ldev/android/dynamicisland/island/rules/RuleStore;->setForTesting(Ldev/android/dynamicisland/island/rules/RuleDictionary;)V

    .line 572
    nop

    .line 573
    if-nez v0, :cond_12c

    .line 574
    iget-object p2, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget p3, Ldev/android/dynamicisland/R$string;->test_none:I

    new-array p4, v1, [Ljava/lang/Object;

    invoke-virtual {p0, p3, p4}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p1, p3, v2, v2}, Ldev/android/dynamicisland/settings/OneUi;->actionRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 576
    :cond_12c
    return-void

    .line 571
    :catchall_12d
    move-exception p1

    invoke-static {v2}, Ldev/android/dynamicisland/island/rules/RuleStore;->setForTesting(Ldev/android/dynamicisland/island/rules/RuleDictionary;)V

    .line 572
    throw p1
.end method

.method private stageDialog(Ljava/lang/String;I)V
    .registers 19

    .line 245
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    invoke-virtual {v1}, Ldev/android/dynamicisland/settings/RulesScreen;->user()Ldev/android/dynamicisland/settings/UserRules;

    move-result-object v0

    .line 246
    invoke-virtual {v1}, Ldev/android/dynamicisland/settings/RulesScreen;->shipped()Ldev/android/dynamicisland/island/rules/RuleDictionary;

    move-result-object v4

    invoke-virtual {v4, v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->rule(Ljava/lang/String;)Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;

    move-result-object v4

    .line 247
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v5, v1, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v6, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 248
    const/4 v5, 0x1

    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 249
    iget-object v7, v1, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v8, 0x16

    invoke-virtual {v7, v8}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v7

    iget-object v9, v1, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v10, 0x8

    invoke-virtual {v9, v10}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v9

    iget-object v10, v1, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v10, v8}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v8

    const/4 v10, 0x0

    invoke-virtual {v6, v7, v9, v8, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 251
    sget v7, Ldev/android/dynamicisland/R$string;->stage_name:I

    new-array v8, v10, [Ljava/lang/Object;

    invoke-virtual {v1, v7, v8}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v2, v3}, Ldev/android/dynamicisland/settings/UserRules;->label(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v7, v8, v10}, Ldev/android/dynamicisland/settings/RulesScreen;->field(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v7

    .line 252
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 254
    iget-object v8, v1, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v9, Ldev/android/dynamicisland/R$string;->stage_shipped_patterns:I

    new-array v11, v10, [Ljava/lang/Object;

    invoke-virtual {v1, v9, v11}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    iget-object v11, v1, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v11, v11, Ldev/android/dynamicisland/settings/OneUi;->muted:I

    const/16 v12, 0xd

    invoke-virtual {v8, v9, v12, v11}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v8

    .line 255
    iget-object v9, v1, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v11, 0xe

    invoke-virtual {v9, v11}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v9

    iget-object v13, v1, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/4 v14, 0x2

    invoke-virtual {v13, v14}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v13

    invoke-virtual {v8, v10, v9, v10, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 256
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 257
    nop

    .line 258
    if-eqz v4, :cond_a5

    .line 259
    iget-object v4, v4, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->signals:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v8, v10

    :goto_7d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_a6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;

    .line 260
    iget v13, v9, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;->stage:I

    if-ne v13, v3, :cond_a4

    add-int/lit8 v13, v8, 0x1

    const/4 v15, 0x6

    if-ge v8, v15, :cond_a3

    .line 261
    iget-object v8, v9, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;->pattern:Ldev/android/dynamicisland/island/rules/Rx;

    invoke-virtual {v8}, Ldev/android/dynamicisland/island/rules/Rx;->source()Ljava/lang/String;

    move-result-object v8

    iget-object v9, v1, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v9, v9, Ldev/android/dynamicisland/settings/OneUi;->muted:I

    invoke-direct {v1, v8, v9}, Ldev/android/dynamicisland/settings/RulesScreen;->patternText(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 263
    :cond_a3
    move v8, v13

    :cond_a4
    goto :goto_7d

    .line 258
    :cond_a5
    move v8, v10

    .line 265
    :cond_a6
    if-nez v8, :cond_bb

    .line 266
    sget v4, Ldev/android/dynamicisland/R$string;->stage_none:I

    new-array v8, v10, [Ljava/lang/Object;

    invoke-virtual {v1, v4, v8}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    iget-object v8, v1, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v8, v8, Ldev/android/dynamicisland/settings/OneUi;->muted:I

    invoke-direct {v1, v4, v8}, Ldev/android/dynamicisland/settings/RulesScreen;->patternText(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 269
    :cond_bb
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 270
    invoke-virtual {v0, v2}, Ldev/android/dynamicisland/settings/UserRules;->signals(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_e6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Ljava/lang/Object;

    .line 271
    aget-object v9, v8, v10

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    if-ne v9, v3, :cond_e5

    .line 272
    aget-object v8, v8, v5

    check-cast v8, Ljava/lang/String;

    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 274
    :cond_e5
    goto :goto_c8

    .line 275
    :cond_e6
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v8, -0x2

    if-nez v0, :cond_160

    .line 276
    iget-object v0, v1, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v5, Ldev/android/dynamicisland/R$string;->stage_my_patterns:I

    new-array v9, v10, [Ljava/lang/Object;

    invoke-virtual {v1, v5, v9}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget-object v9, v1, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v9, v9, Ldev/android/dynamicisland/settings/OneUi;->accent:I

    invoke-virtual {v0, v5, v12, v9}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v0

    .line 277
    iget-object v5, v1, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v5, v11}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v5

    iget-object v9, v1, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v9, v14}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v9

    invoke-virtual {v0, v10, v5, v10, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 278
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 279
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_115
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_160

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/lang/String;

    .line 280
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v0, v1, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 281
    const/16 v0, 0x10

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 282
    iget-object v0, v1, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v0, v0, Ldev/android/dynamicisland/settings/OneUi;->textColor:I

    invoke-direct {v1, v4, v0}, Ldev/android/dynamicisland/settings/RulesScreen;->patternText(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v12, v10, v8, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v0, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 283
    new-instance v12, Landroid/widget/Button;

    iget-object v0, v1, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v12, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 284
    sget v0, Ldev/android/dynamicisland/R$string;->remove:I

    invoke-virtual {v12, v0}, Landroid/widget/Button;->setText(I)V

    .line 285
    invoke-virtual {v12, v10}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 286
    new-instance v0, Ldev/android/dynamicisland/settings/RulesScreen$14;

    invoke-direct/range {v0 .. v5}, Ldev/android/dynamicisland/settings/RulesScreen$14;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;ILjava/lang/String;Landroid/widget/LinearLayout;)V

    invoke-virtual {v12, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 292
    invoke-virtual {v5, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 293
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 294
    move-object/from16 v2, p1

    goto :goto_115

    .line 297
    :cond_160
    sget v0, Ldev/android/dynamicisland/R$string;->stage_add_pattern:I

    new-array v2, v10, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2, v10}, Ldev/android/dynamicisland/settings/RulesScreen;->field(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v0

    .line 298
    sget v4, Ldev/android/dynamicisland/R$string;->stage_pattern_hint:I

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setHint(I)V

    .line 299
    sget-object v4, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 300
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 301
    iget-object v8, v1, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v8, v11}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v8

    iput v8, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 302
    invoke-virtual {v6, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 303
    iget-object v4, v1, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v8, Ldev/android/dynamicisland/R$string;->stage_pattern_help:I

    new-array v9, v10, [Ljava/lang/Object;

    invoke-virtual {v1, v8, v9}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    iget-object v9, v1, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v9, v9, Ldev/android/dynamicisland/settings/OneUi;->muted:I

    const/16 v11, 0xc

    invoke-virtual {v4, v8, v11, v9}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v4

    .line 304
    iget-object v8, v1, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/4 v9, 0x4

    invoke-virtual {v8, v9}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v8

    invoke-virtual {v4, v10, v8, v10, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 305
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 306
    sget v4, Ldev/android/dynamicisland/R$string;->stage_percent_group:I

    new-array v8, v10, [Ljava/lang/Object;

    invoke-virtual {v1, v4, v8}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4, v2, v10}, Ldev/android/dynamicisland/settings/RulesScreen;->field(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v4

    .line 307
    invoke-virtual {v4, v14}, Landroid/widget/EditText;->setInputType(I)V

    .line 308
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 309
    iget-object v8, v1, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v12, Ldev/android/dynamicisland/R$string;->stage_percent_help:I

    new-array v13, v10, [Ljava/lang/Object;

    invoke-virtual {v1, v12, v13}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    iget-object v13, v1, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v13, v13, Ldev/android/dynamicisland/settings/OneUi;->muted:I

    invoke-virtual {v8, v12, v11, v13}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v8

    .line 310
    iget-object v11, v1, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v11, v9}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v9

    invoke-virtual {v8, v10, v9, v10, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 311
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 312
    iget-object v8, v1, Ldev/android/dynamicisland/settings/RulesScreen;->editor:Ldev/android/dynamicisland/settings/RuleEditor;

    invoke-virtual {v8, v6, v0, v4}, Ldev/android/dynamicisland/settings/RuleEditor;->liveTest(Landroid/widget/LinearLayout;Landroid/widget/EditText;Landroid/widget/EditText;)V

    .line 314
    new-instance v8, Landroid/widget/ScrollView;

    iget-object v9, v1, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v8, v9}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 315
    invoke-virtual {v8, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 316
    new-instance v6, Landroid/app/AlertDialog$Builder;

    iget-object v9, v1, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v6, v9}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 317
    invoke-virtual/range {p0 .. p1}, Ldev/android/dynamicisland/settings/RulesScreen;->ruleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " \u00b7 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 318
    invoke-virtual {v6, v8}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    sget v8, Ldev/android/dynamicisland/R$string;->save:I

    .line 319
    invoke-virtual {v6, v8, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 320
    const/high16 v8, 0x1040000

    invoke-virtual {v6, v8, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 321
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v2

    .line 322
    invoke-virtual {v2, v5}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v8

    move-object v5, v7

    move-object v7, v2

    move-object v2, v0

    new-instance v0, Ldev/android/dynamicisland/settings/RulesScreen$15;

    move-object v6, v4

    move v4, v3

    move-object/from16 v3, p1

    invoke-direct/range {v0 .. v7}, Ldev/android/dynamicisland/settings/RulesScreen$15;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;Landroid/widget/EditText;Ljava/lang/String;ILandroid/widget/EditText;Landroid/widget/EditText;Landroid/app/AlertDialog;)V

    invoke-virtual {v8, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 343
    return-void
.end method


# virtual methods
.method everything()Ldev/android/dynamicisland/island/rules/RuleDictionary;
    .registers 3

    .line 93
    new-instance v0, Ldev/android/dynamicisland/island/rules/RuleConfig;

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->customJson()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ldev/android/dynamicisland/island/rules/RuleConfig;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ldev/android/dynamicisland/island/rules/RuleStore;->build(Ldev/android/dynamicisland/island/rules/RuleConfig;)Ldev/android/dynamicisland/island/rules/RuleDictionary;

    move-result-object v0

    return-object v0
.end method

.method field(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;
    .registers 6

    .line 354
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 355
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 356
    xor-int/lit8 p1, p3, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 357
    nop

    .line 358
    if-eqz p3, :cond_15

    const/high16 p1, 0x20000

    goto :goto_16

    :cond_15
    const/4 p1, 0x0

    :goto_16
    const p3, 0x80001

    or-int/2addr p1, p3

    .line 357
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setInputType(I)V

    .line 359
    if-eqz p2, :cond_22

    .line 360
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 362
    :cond_22
    return-object v0
.end method

.method listPage()V
    .registers 12

    .line 120
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget v1, Ldev/android/dynamicisland/R$string;->rules_title:I

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v1, v3}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->subPage(Ljava/lang/CharSequence;)V

    .line 121
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 122
    iget-object v3, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget v5, Ldev/android/dynamicisland/R$string;->setting_smart_rules:I

    sget v6, Ldev/android/dynamicisland/R$string;->setting_smart_rules_desc:I

    const-string v7, "smart_rules"

    const/4 v8, 0x1

    invoke-virtual/range {v3 .. v8}, Ldev/android/dynamicisland/settings/SettingsActivity;->toggle(Landroid/widget/LinearLayout;IILjava/lang/String;Z)Landroid/widget/Switch;

    .line 123
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v1

    sget v3, Ldev/android/dynamicisland/R$string;->rules_about:I

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v3, v4}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ldev/android/dynamicisland/settings/OneUi;->note(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 125
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v1

    sget v3, Ldev/android/dynamicisland/R$string;->group_rule_cards:I

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v3, v4}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ldev/android/dynamicisland/settings/OneUi;->category(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 126
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 127
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->everything()Ldev/android/dynamicisland/island/rules/RuleDictionary;

    move-result-object v0

    .line 128
    invoke-direct {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->disabled()Ljava/util/Set;

    move-result-object v1

    .line 129
    iget-object v0, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->smartRules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_66
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;

    .line 130
    move-object v5, v3

    iget-object v3, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v6, v5, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->id:Ljava/lang/String;

    invoke-virtual {p0, v6}, Ldev/android/dynamicisland/settings/RulesScreen;->ruleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object v7, v5

    move-object v5, v6

    invoke-direct {p0, v7}, Ldev/android/dynamicisland/settings/RulesScreen;->ruleSummary(Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;)Ljava/lang/String;

    move-result-object v6

    iget-object v8, v7, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->id:Ljava/lang/String;

    invoke-interface {v1, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    xor-int/lit8 v8, v8, 0x1

    move-object v9, v7

    move v7, v8

    new-instance v8, Ldev/android/dynamicisland/settings/RulesScreen$4;

    invoke-direct {v8, p0, v9}, Ldev/android/dynamicisland/settings/RulesScreen$4;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;)V

    move-object v10, v9

    new-instance v9, Ldev/android/dynamicisland/settings/RulesScreen$5;

    invoke-direct {v9, p0, v10}, Ldev/android/dynamicisland/settings/RulesScreen$5;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;)V

    invoke-virtual/range {v3 .. v9}, Ldev/android/dynamicisland/settings/OneUi;->ruleRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZLjava/util/function/Consumer;Ljava/lang/Runnable;)Landroid/widget/Switch;

    .line 132
    goto :goto_66

    .line 133
    :cond_9a
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v1, Ldev/android/dynamicisland/R$string;->rule_new:I

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v1, v3}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    sget v3, Ldev/android/dynamicisland/R$string;->rule_new_sum:I

    new-array v5, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v3, v5}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ldev/android/dynamicisland/settings/RulesScreen$6;

    invoke-direct {v5, p0}, Ldev/android/dynamicisland/settings/RulesScreen$6;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;)V

    invoke-virtual {v0, v4, v1, v3, v5}, Ldev/android/dynamicisland/settings/OneUi;->actionRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 135
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v1

    sget v3, Ldev/android/dynamicisland/R$string;->group_rule_tools:I

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v3, v4}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ldev/android/dynamicisland/settings/OneUi;->category(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 136
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 137
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v3, Ldev/android/dynamicisland/R$string;->rule_test:I

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v3, v4}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    sget v4, Ldev/android/dynamicisland/R$string;->rule_test_sum:I

    new-array v5, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v4, v5}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ldev/android/dynamicisland/settings/RulesScreen$7;

    invoke-direct {v5, p0}, Ldev/android/dynamicisland/settings/RulesScreen$7;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;)V

    invoke-virtual {v1, v0, v3, v4, v5}, Ldev/android/dynamicisland/settings/OneUi;->linkRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 138
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v3, Ldev/android/dynamicisland/R$string;->rules_export:I

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v3, v4}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    sget v4, Ldev/android/dynamicisland/R$string;->rules_export_sum:I

    new-array v5, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v4, v5}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ldev/android/dynamicisland/settings/RulesScreen$8;

    invoke-direct {v5, p0}, Ldev/android/dynamicisland/settings/RulesScreen$8;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;)V

    invoke-virtual {v1, v0, v3, v4, v5}, Ldev/android/dynamicisland/settings/OneUi;->actionRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 139
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v3, Ldev/android/dynamicisland/R$string;->rules_import:I

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v3, v4}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    sget v4, Ldev/android/dynamicisland/R$string;->rules_import_sum:I

    new-array v5, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v4, v5}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ldev/android/dynamicisland/settings/RulesScreen$9;

    invoke-direct {v5, p0}, Ldev/android/dynamicisland/settings/RulesScreen$9;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;)V

    invoke-virtual {v1, v0, v3, v4, v5}, Ldev/android/dynamicisland/settings/OneUi;->actionRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 140
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v3, Ldev/android/dynamicisland/R$string;->rules_clear_custom:I

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v3, v2}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->customStatus()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ldev/android/dynamicisland/settings/RulesScreen$10;

    invoke-direct {v4, p0}, Ldev/android/dynamicisland/settings/RulesScreen$10;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;)V

    invoke-virtual {v1, v0, v2, v3, v4}, Ldev/android/dynamicisland/settings/OneUi;->actionRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 141
    return-void
.end method

.method pickApp(Ldev/android/dynamicisland/settings/RulesScreen$Picked;)V
    .registers 4

    .line 586
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Ldev/android/dynamicisland/settings/RulesScreen$34;

    invoke-direct {v1, p0, p1}, Ldev/android/dynamicisland/settings/RulesScreen$34;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;Ldev/android/dynamicisland/settings/RulesScreen$Picked;)V

    const-string p1, "pick-app"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 607
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 608
    return-void
.end method

.method ruleName(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 101
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x0

    sparse-switch v0, :sswitch_data_d0

    :cond_8
    goto :goto_64

    :sswitch_9
    const-string v0, "navigation"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x2

    goto :goto_65

    :sswitch_13
    const-string v0, "external_device"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x6

    goto :goto_65

    :sswitch_1d
    const-string v0, "relay"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 v0, 0x8

    goto :goto_65

    :sswitch_28
    const-string v0, "taxi"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x3

    goto :goto_65

    :sswitch_32
    const-string v0, "food"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    move v0, v1

    goto :goto_65

    :sswitch_3c
    const-string v0, "vpn"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x7

    goto :goto_65

    :sswitch_46
    const-string v0, "battery"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x5

    goto :goto_65

    :sswitch_50
    const-string v0, "wearable"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x4

    goto :goto_65

    :sswitch_5a
    const-string v0, "parcel"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_65

    :goto_64
    const/4 v0, -0x1

    :goto_65
    packed-switch v0, :pswitch_data_f6

    .line 112
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->everything()Ldev/android/dynamicisland/island/rules/RuleDictionary;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->rule(Ljava/lang/String;)Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;

    move-result-object v0

    .line 113
    if-eqz v0, :cond_ce

    iget-object v1, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->options:Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;

    iget-object v1, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->name:Ljava/lang/String;

    if-eqz v1, :cond_ce

    iget-object p1, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->options:Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;

    iget-object p1, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->name:Ljava/lang/String;

    goto :goto_ce

    .line 110
    :pswitch_7d
    sget p1, Ldev/android/dynamicisland/R$string;->rule_name_relay:I

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 109
    :pswitch_86
    sget p1, Ldev/android/dynamicisland/R$string;->rule_name_vpn:I

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 108
    :pswitch_8f
    sget p1, Ldev/android/dynamicisland/R$string;->rule_name_device:I

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 107
    :pswitch_98
    sget p1, Ldev/android/dynamicisland/R$string;->rule_name_battery:I

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 106
    :pswitch_a1
    sget p1, Ldev/android/dynamicisland/R$string;->rule_name_wearable:I

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 105
    :pswitch_aa
    sget p1, Ldev/android/dynamicisland/R$string;->rule_name_taxi:I

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 104
    :pswitch_b3
    sget p1, Ldev/android/dynamicisland/R$string;->rule_name_navigation:I

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 103
    :pswitch_bc
    sget p1, Ldev/android/dynamicisland/R$string;->rule_name_parcel:I

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 102
    :pswitch_c5
    sget p1, Ldev/android/dynamicisland/R$string;->rule_name_food:I

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 113
    :cond_ce
    :goto_ce
    return-object p1

    nop

    :sswitch_data_d0
    .sparse-switch
        -0x3b54fff7 -> :sswitch_5a
        -0x2b84a2a7 -> :sswitch_50
        -0x13be51f3 -> :sswitch_46
        0x1c8f4 -> :sswitch_3c
        0x300c5e -> :sswitch_32
        0x36361e -> :sswitch_28
        0x6760291 -> :sswitch_1d
        0x82aed4a -> :sswitch_13
        0x6f060a14 -> :sswitch_9
    .end sparse-switch

    :pswitch_data_f6
    .packed-switch 0x0
        :pswitch_c5
        :pswitch_bc
        :pswitch_b3
        :pswitch_aa
        :pswitch_a1
        :pswitch_98
        :pswitch_8f
        :pswitch_86
        :pswitch_7d
    .end packed-switch
.end method

.method rulePage(Ljava/lang/String;)V
    .registers 16

    .line 170
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/settings/RulesScreen;->ruleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->subPage(Ljava/lang/CharSequence;)V

    .line 171
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->everything()Ldev/android/dynamicisland/island/rules/RuleDictionary;

    move-result-object v0

    .line 172
    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->rule(Ljava/lang/String;)Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;

    move-result-object v1

    .line 173
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->user()Ldev/android/dynamicisland/settings/UserRules;

    move-result-object v2

    .line 174
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->shipped()Ldev/android/dynamicisland/island/rules/RuleDictionary;

    move-result-object v3

    invoke-virtual {v3, p1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->rule(Ljava/lang/String;)Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;

    move-result-object v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v3, :cond_23

    move v3, v4

    goto :goto_24

    :cond_23
    move v3, v5

    .line 175
    :goto_24
    nop

    .line 179
    iget-object v6, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    .line 175
    if-nez v1, :cond_3b

    .line 176
    iget-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object p1

    sget v0, Ldev/android/dynamicisland/R$string;->rule_gone:I

    new-array v1, v5, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ldev/android/dynamicisland/settings/OneUi;->note(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 177
    return-void

    .line 179
    :cond_3b
    iget-object v7, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v7}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v7

    invoke-virtual {v6, v7}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 180
    iget-object v8, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v6, Ldev/android/dynamicisland/R$string;->rule_enabled:I

    new-array v7, v5, [Ljava/lang/Object;

    invoke-virtual {p0, v6, v7}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    if-eqz v3, :cond_5a

    sget v6, Ldev/android/dynamicisland/R$string;->rule_own_note:I

    new-array v7, v5, [Ljava/lang/Object;

    invoke-virtual {p0, v6, v7}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    goto :goto_62

    :cond_5a
    sget v6, Ldev/android/dynamicisland/R$string;->rule_shipped_note:I

    new-array v7, v5, [Ljava/lang/Object;

    invoke-virtual {p0, v6, v7}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    :goto_62
    move-object v11, v6

    .line 181
    invoke-direct {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->disabled()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    xor-int/lit8 v12, v6, 0x1

    new-instance v13, Ldev/android/dynamicisland/settings/RulesScreen$17;

    invoke-direct {v13, p0, p1}, Ldev/android/dynamicisland/settings/RulesScreen$17;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;)V

    .line 180
    invoke-virtual/range {v8 .. v13}, Ldev/android/dynamicisland/settings/OneUi;->switchRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZLjava/util/function/Consumer;)Landroid/widget/Switch;

    .line 183
    iget-object v6, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v7, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v7}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v7

    sget v8, Ldev/android/dynamicisland/R$string;->group_stages:I

    new-array v9, v5, [Ljava/lang/Object;

    invoke-virtual {p0, v8, v9}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Ldev/android/dynamicisland/settings/OneUi;->category(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 184
    iget-object v6, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v7, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v7}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v7

    invoke-virtual {v6, v7}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 185
    iget v7, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->maxStage:I

    invoke-virtual {v2, p1}, Ldev/android/dynamicisland/settings/UserRules;->maxStage(Ljava/lang/String;)I

    move-result v2

    invoke-static {v7, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 186
    move v7, v5

    :goto_9f
    if-gt v7, v2, :cond_104

    .line 187
    nop

    .line 188
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v8

    invoke-virtual {v0, p1, v7, v8}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->statusText(Ljava/lang/String;ILjava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    .line 189
    nop

    .line 190
    iget-object v9, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->signals:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    move v10, v5

    :goto_b2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_c7

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;

    .line 191
    iget v11, v11, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;->stage:I

    if-ne v11, v7, :cond_c4

    move v11, v4

    goto :goto_c5

    :cond_c4
    move v11, v5

    :goto_c5
    add-int/2addr v10, v11

    .line 192
    goto :goto_b2

    .line 193
    :cond_c7
    if-eqz v8, :cond_ca

    goto :goto_d2

    :cond_ca
    sget v8, Ldev/android/dynamicisland/R$string;->stage_unnamed:I

    new-array v9, v5, [Ljava/lang/Object;

    invoke-virtual {p0, v8, v9}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    :goto_d2
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, "  "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 194
    iget-object v9, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v11, Ldev/android/dynamicisland/R$string;->stage_summary:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {p0, v11, v10}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ldev/android/dynamicisland/settings/RulesScreen$18;

    invoke-direct {v11, p0, p1, v7}, Ldev/android/dynamicisland/settings/RulesScreen$18;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;I)V

    invoke-virtual {v9, v6, v8, v10, v11}, Ldev/android/dynamicisland/settings/OneUi;->linkRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 186
    add-int/lit8 v7, v7, 0x1

    goto :goto_9f

    .line 196
    :cond_104
    const/16 v0, 0x9

    const/4 v4, 0x0

    if-ge v2, v0, :cond_11b

    .line 197
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v7, Ldev/android/dynamicisland/R$string;->stage_add:I

    new-array v8, v5, [Ljava/lang/Object;

    invoke-virtual {p0, v7, v8}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ldev/android/dynamicisland/settings/RulesScreen$19;

    invoke-direct {v8, p0, p1, v2}, Ldev/android/dynamicisland/settings/RulesScreen$19;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;I)V

    invoke-virtual {v0, v6, v7, v4, v8}, Ldev/android/dynamicisland/settings/OneUi;->actionRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 205
    :cond_11b
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->editor:Ldev/android/dynamicisland/settings/RuleEditor;

    invoke-virtual {v0, p1, v1, v3}, Ldev/android/dynamicisland/settings/RuleEditor;->sections(Ljava/lang/String;Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;Z)V

    .line 207
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v2

    sget v6, Ldev/android/dynamicisland/R$string;->group_apps:I

    new-array v7, v5, [Ljava/lang/Object;

    invoke-virtual {p0, v6, v7}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v2, v6}, Ldev/android/dynamicisland/settings/OneUi;->category(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 208
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 209
    iget-object v2, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v6, Ldev/android/dynamicisland/R$string;->rule_apps:I

    new-array v7, v5, [Ljava/lang/Object;

    invoke-virtual {p0, v6, v7}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    sget v7, Ldev/android/dynamicisland/R$string;->rule_apps_sum:I

    iget-object v8, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->packageHints:Ljava/util/Set;

    invoke-interface {v8}, Ljava/util/Set;->size()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {p0, v7, v8}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ldev/android/dynamicisland/settings/RulesScreen$20;

    invoke-direct {v8, p0, p1}, Ldev/android/dynamicisland/settings/RulesScreen$20;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;)V

    invoke-virtual {v2, v0, v6, v7, v8}, Ldev/android/dynamicisland/settings/OneUi;->linkRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 210
    iget-object v2, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v6, Ldev/android/dynamicisland/R$string;->rule_app_add:I

    new-array v7, v5, [Ljava/lang/Object;

    invoke-virtual {p0, v6, v7}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ldev/android/dynamicisland/settings/RulesScreen$21;

    invoke-direct {v7, p0, p1}, Ldev/android/dynamicisland/settings/RulesScreen$21;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;)V

    invoke-virtual {v2, v0, v6, v4, v7}, Ldev/android/dynamicisland/settings/OneUi;->actionRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 217
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v2

    sget v6, Ldev/android/dynamicisland/R$string;->group_excludes:I

    new-array v7, v5, [Ljava/lang/Object;

    invoke-virtual {p0, v6, v7}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v2, v6}, Ldev/android/dynamicisland/settings/OneUi;->category(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 218
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 219
    iget-object v2, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v6, Ldev/android/dynamicisland/R$string;->rule_excludes:I

    new-array v7, v5, [Ljava/lang/Object;

    invoke-virtual {p0, v6, v7}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    sget v7, Ldev/android/dynamicisland/R$string;->rule_apps_sum:I

    iget-object v1, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->excludePatterns:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v7, v1}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v7, Ldev/android/dynamicisland/settings/RulesScreen$22;

    invoke-direct {v7, p0, p1}, Ldev/android/dynamicisland/settings/RulesScreen$22;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;)V

    invoke-virtual {v2, v0, v6, v1, v7}, Ldev/android/dynamicisland/settings/OneUi;->linkRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 220
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v2, Ldev/android/dynamicisland/R$string;->rule_exclude_add:I

    new-array v6, v5, [Ljava/lang/Object;

    invoke-virtual {p0, v2, v6}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    sget v6, Ldev/android/dynamicisland/R$string;->rule_exclude_hint:I

    new-array v7, v5, [Ljava/lang/Object;

    invoke-virtual {p0, v6, v7}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ldev/android/dynamicisland/settings/RulesScreen$23;

    invoke-direct {v7, p0, p1}, Ldev/android/dynamicisland/settings/RulesScreen$23;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;)V

    invoke-virtual {v1, v0, v2, v6, v7}, Ldev/android/dynamicisland/settings/OneUi;->actionRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 222
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v1

    sget v2, Ldev/android/dynamicisland/R$string;->group_mine:I

    new-array v6, v5, [Ljava/lang/Object;

    invoke-virtual {p0, v2, v6}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ldev/android/dynamicisland/settings/OneUi;->category(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 223
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 224
    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    if-eqz v3, :cond_202

    sget v2, Ldev/android/dynamicisland/R$string;->rule_delete:I

    new-array v6, v5, [Ljava/lang/Object;

    invoke-virtual {p0, v2, v6}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_20a

    :cond_202
    sget v2, Ldev/android/dynamicisland/R$string;->rule_reset:I

    new-array v6, v5, [Ljava/lang/Object;

    invoke-virtual {p0, v2, v6}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    :goto_20a
    if-eqz v3, :cond_20d

    goto :goto_215

    :cond_20d
    sget v4, Ldev/android/dynamicisland/R$string;->rule_reset_sum:I

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {p0, v4, v5}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    :goto_215
    new-instance v5, Ldev/android/dynamicisland/settings/RulesScreen$24;

    invoke-direct {v5, p0, v3, p1}, Ldev/android/dynamicisland/settings/RulesScreen$24;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;ZLjava/lang/String;)V

    invoke-virtual {v1, v0, v2, v4, v5}, Ldev/android/dynamicisland/settings/OneUi;->actionRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 241
    return-void
.end method

.method save(Ldev/android/dynamicisland/settings/UserRules;)V
    .registers 4

    .line 73
    invoke-virtual {p1}, Ldev/android/dynamicisland/settings/UserRules;->toJson()Ljava/lang/String;

    move-result-object p1

    .line 74
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 75
    const-string v1, "rules_custom"

    if-nez p1, :cond_12

    .line 76
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_15

    .line 78
    :cond_12
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 80
    :goto_15
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 81
    return-void
.end method

.method shipped()Ldev/android/dynamicisland/island/rules/RuleDictionary;
    .registers 2

    .line 89
    sget-object v0, Ldev/android/dynamicisland/island/rules/RuleConfig;->DEFAULT:Ldev/android/dynamicisland/island/rules/RuleConfig;

    invoke-static {v0}, Ldev/android/dynamicisland/island/rules/RuleStore;->build(Ldev/android/dynamicisland/island/rules/RuleConfig;)Ldev/android/dynamicisland/island/rules/RuleDictionary;

    move-result-object v0

    return-object v0
.end method

.method varargs str(I[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    .line 97
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v0, p1, p2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method testPage()V
    .registers 16

    .line 510
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget v1, Ldev/android/dynamicisland/R$string;->rule_test:I

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v1, v3}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->subPage(Ljava/lang/CharSequence;)V

    .line 511
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v1

    sget v3, Ldev/android/dynamicisland/R$string;->test_input:I

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v3, v4}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ldev/android/dynamicisland/settings/OneUi;->category(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 512
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 513
    iget-object v3, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v0, Ldev/android/dynamicisland/R$string;->test_package:I

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    sget v0, Ldev/android/dynamicisland/R$string;->test_package_hint:I

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x1

    invoke-virtual/range {v3 .. v8}, Ldev/android/dynamicisland/settings/OneUi;->inputRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZ)Landroid/widget/EditText;

    move-result-object v13

    .line 514
    iget-object v3, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v0, Ldev/android/dynamicisland/R$string;->test_text:I

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    sget v0, Ldev/android/dynamicisland/R$string;->test_text_hint:I

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v8}, Ldev/android/dynamicisland/settings/OneUi;->inputRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZ)Landroid/widget/EditText;

    move-result-object v14

    .line 515
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v1, Ldev/android/dynamicisland/R$string;->test_pick_app:I

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v1, v3}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ldev/android/dynamicisland/settings/RulesScreen$35;

    invoke-direct {v3, p0, v13}, Ldev/android/dynamicisland/settings/RulesScreen$35;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;Landroid/widget/EditText;)V

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v1, v5, v3}, Ldev/android/dynamicisland/settings/OneUi;->actionRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 517
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v1

    sget v3, Ldev/android/dynamicisland/R$string;->test_result:I

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v3, v4}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ldev/android/dynamicisland/settings/OneUi;->category(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 518
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v11

    .line 519
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v1

    sget v3, Ldev/android/dynamicisland/R$string;->test_help:I

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v3, v2}, Ldev/android/dynamicisland/settings/RulesScreen;->str(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ldev/android/dynamicisland/settings/OneUi;->note(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 521
    new-instance v0, Ldev/android/dynamicisland/island/rules/RuleConfig;

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->customJson()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->disabled()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/rules/RuleConfig;-><init>(Ljava/lang/String;Ljava/util/Set;)V

    invoke-static {v0}, Ldev/android/dynamicisland/island/rules/RuleStore;->build(Ldev/android/dynamicisland/island/rules/RuleConfig;)Ldev/android/dynamicisland/island/rules/RuleDictionary;

    move-result-object v12

    .line 522
    new-instance v9, Ldev/android/dynamicisland/settings/RulesScreen$1;

    move-object v10, p0

    invoke-direct/range {v9 .. v14}, Ldev/android/dynamicisland/settings/RulesScreen$1;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;Landroid/widget/LinearLayout;Ldev/android/dynamicisland/island/rules/RuleDictionary;Landroid/widget/EditText;Landroid/widget/EditText;)V

    .line 529
    invoke-virtual {v13, v9}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 530
    invoke-virtual {v14, v9}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 531
    invoke-interface {v9, v5}, Landroid/text/TextWatcher;->afterTextChanged(Landroid/text/Editable;)V

    .line 532
    return-void
.end method

.method user()Ldev/android/dynamicisland/settings/UserRules;
    .registers 2

    .line 69
    invoke-direct {p0}, Ldev/android/dynamicisland/settings/RulesScreen;->customJson()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/android/dynamicisland/settings/UserRules;->parse(Ljava/lang/String;)Ldev/android/dynamicisland/settings/UserRules;

    move-result-object v0

    return-object v0
.end method
