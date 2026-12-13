.class public final Ldev/android/dynamicisland/settings/SettingsActivity;
.super Landroid/app/Activity;
.source "SettingsActivity.java"


# static fields
.field private static final AUTO_COLLAPSE_CHOICES:[I

.field private static final PAUSED_CHOICES:[I


# instance fields
.field private animation:Ldev/android/dynamicisland/settings/AnimationScreen;

.field private final masterObserver:Landroid/database/ContentObserver;

.field private page:Landroid/widget/LinearLayout;

.field private position:Ldev/android/dynamicisland/settings/PositionScreen;

.field private prefs:Landroid/content/SharedPreferences;

.field private rules:Ldev/android/dynamicisland/settings/RulesScreen;

.field private scroll:Landroid/widget/ScrollView;

.field private final stack:Ljava/util/Deque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Deque<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private ui:Ldev/android/dynamicisland/settings/OneUi;


# direct methods
.method public static synthetic $r8$lambda$4XP4QvlcdO4o6AKMF4IHiT3ppq0(Ldev/android/dynamicisland/settings/SettingsActivity;Ljava/lang/String;[I[Landroid/widget/TextView;Landroid/content/DialogInterface;I)V
    .registers 6

    invoke-direct/range {p0 .. p5}, Ldev/android/dynamicisland/settings/SettingsActivity;->lambda$secondsRow$11(Ljava/lang/String;[I[Landroid/widget/TextView;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$4wVmd3dM4XvkcxA7PjXWKBznJVY(Ldev/android/dynamicisland/settings/SettingsActivity;[Landroid/widget/TextView;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->lambda$appsPage$16([Landroid/widget/TextView;)V

    return-void
.end method

.method public static synthetic $r8$lambda$6Q4IXqAJdBIF764scGr3xSYdB4M(Ldev/android/dynamicisland/settings/SettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->notificationsPage()V

    return-void
.end method

.method public static synthetic $r8$lambda$6awbRyDWLdNhbN8GNXkjXlFD9eA(Ldev/android/dynamicisland/settings/SettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->lambda$hub$7()V

    return-void
.end method

.method public static synthetic $r8$lambda$CCWWYjB73OUzwODlM78Y3GvstwY(Ldev/android/dynamicisland/settings/SettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->lambda$hub$5()V

    return-void
.end method

.method public static synthetic $r8$lambda$F1bKdcwSvP7TTnIGwrHXzCYn0Ww(Ldev/android/dynamicisland/settings/SettingsActivity;Ljava/lang/String;I[II[Landroid/widget/TextView;)V
    .registers 6

    invoke-direct/range {p0 .. p5}, Ldev/android/dynamicisland/settings/SettingsActivity;->lambda$secondsRow$12(Ljava/lang/String;I[II[Landroid/widget/TextView;)V

    return-void
.end method

.method public static synthetic $r8$lambda$HQ2i3W0sJRlMKHpS6byJFb1xEQc(Ldev/android/dynamicisland/settings/SettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->appsPage()V

    return-void
.end method

.method public static synthetic $r8$lambda$KozjILVEaJa2bXS6P3K9rur3qCQ(Ldev/android/dynamicisland/settings/SettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->hub()V

    return-void
.end method

.method public static synthetic $r8$lambda$Rw8CPNW6FY7eQw8Hvm8bJd_C24U(Ldev/android/dynamicisland/settings/SettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->lambda$hub$8()V

    return-void
.end method

.method public static synthetic $r8$lambda$YVHqGfQQM6TL8_EJaS2FFXTBqzs(Ldev/android/dynamicisland/settings/SettingsActivity;Ljava/util/Set;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Ldev/android/dynamicisland/settings/SettingsActivity;->lambda$chooseApps$19(Ljava/util/Set;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$eZH1KqMNpTmFf-FsZpBXzYn_bxc(Ldev/android/dynamicisland/settings/SettingsActivity;[Ljava/lang/String;[ZLjava/util/List;Ljava/util/Set;Ljava/lang/Runnable;)V
    .registers 6

    invoke-direct/range {p0 .. p5}, Ldev/android/dynamicisland/settings/SettingsActivity;->lambda$chooseApps$20([Ljava/lang/String;[ZLjava/util/List;Ljava/util/Set;Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic $r8$lambda$fKjwKR4tAz-jZCarUtaKSITjKOA(Ldev/android/dynamicisland/settings/SettingsActivity;Ljava/lang/Runnable;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->lambda$chooseApps$21(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic $r8$lambda$g1ZV5SfYPdShXB-yHhwAmeyQ-ZQ(Ldev/android/dynamicisland/settings/SettingsActivity;[Landroid/widget/TextView;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->lambda$appsPage$15([Landroid/widget/TextView;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mB0aiFmsQQ_BMqy-oNMq3VnQ6lE(Ldev/android/dynamicisland/settings/SettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->displayPage()V

    return-void
.end method

.method public static synthetic $r8$lambda$njOH3e9PQ3OD47LiFHz5UZYdzSM(Ldev/android/dynamicisland/settings/SettingsActivity;[Landroid/widget/TextView;Landroid/content/DialogInterface;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/android/dynamicisland/settings/SettingsActivity;->lambda$appsPage$13([Landroid/widget/TextView;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$o7EX7SQ7IARA0tYpkN_0ZZTP6QM(Ldev/android/dynamicisland/settings/SettingsActivity;[Landroid/widget/TextView;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->lambda$appsPage$14([Landroid/widget/TextView;)V

    return-void
.end method

.method public static synthetic $r8$lambda$p0eBQbglPnmbpvzY2q3ivNdYmp8(Ldev/android/dynamicisland/settings/SettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->lambda$hub$6()V

    return-void
.end method

.method public static synthetic $r8$lambda$pnWTC3TEb0SHJt64cCLDZs9jyZQ(Ldev/android/dynamicisland/settings/SettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->lambda$hub$10()V

    return-void
.end method

.method public static synthetic $r8$lambda$pnWnC71gsusc09MJH9SeJkY8FDg(Ldev/android/dynamicisland/settings/SettingsActivity;Ljava/lang/String;Ljava/lang/Boolean;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/settings/SettingsActivity;->lambda$toggle$0(Ljava/lang/String;Ljava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic $r8$lambda$psm5DiI3MavpAkchiM-CmHRQZ6A(Ldev/android/dynamicisland/settings/SettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->lambda$hub$9()V

    return-void
.end method

.method public static synthetic $r8$lambda$ra8XBor_xoBOiXkKhI_8kGmMUOs(Ldev/android/dynamicisland/settings/SettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->lambda$hub$3()V

    return-void
.end method

.method public static synthetic $r8$lambda$so5R0xqZk83R2In7MfOWPNJKBow(Ldev/android/dynamicisland/settings/SettingsActivity;Ljava/lang/Boolean;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->lambda$hub$2(Ljava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic $r8$lambda$szxJ4Ux7hjij6gMXvw2v0Hz23cc(Ldev/android/dynamicisland/settings/SettingsActivity;Landroid/content/DialogInterface;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/settings/SettingsActivity;->lambda$confirmRestart$22(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$vA0_AQV_JE_0cCHGBKnqD8AFVIY(Ldev/android/dynamicisland/settings/SettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->lambda$hub$4()V

    return-void
.end method

.method public static synthetic $r8$lambda$wsJnjIDeq_kDCQwfgO4tDrHvmEI(Ldev/android/dynamicisland/settings/SettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->eventsPage()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetstack(Ldev/android/dynamicisland/settings/SettingsActivity;)Ljava/util/Deque;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->stack:Ljava/util/Deque;

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 41
    const/16 v0, 0x9

    new-array v0, v0, [I

    fill-array-data v0, :array_12

    sput-object v0, Ldev/android/dynamicisland/settings/SettingsActivity;->AUTO_COLLAPSE_CHOICES:[I

    .line 42
    const/4 v0, 0x6

    new-array v0, v0, [I

    fill-array-data v0, :array_28

    sput-object v0, Ldev/android/dynamicisland/settings/SettingsActivity;->PAUSED_CHOICES:[I

    return-void

    :array_12
    .array-data 4
        0x2
        0x3
        0x4
        0x6
        0x8
        0xa
        0xf
        0x14
        0x1e
    .end array-data

    :array_28
    .array-data 4
        0xa
        0x1e
        0x3c
        0x78
        0xb4
        0x12c
    .end array-data
.end method

.method public constructor <init>()V
    .registers 4

    .line 40
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 44
    new-instance v0, Ldev/android/dynamicisland/settings/SettingsActivity$1;

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v0, p0, v1}, Ldev/android/dynamicisland/settings/SettingsActivity$1;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;Landroid/os/Handler;)V

    iput-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->masterObserver:Landroid/database/ContentObserver;

    .line 56
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->stack:Ljava/util/Deque;

    return-void
.end method

.method private appsPage()V
    .registers 8

    .line 309
    sget v0, Ldev/android/dynamicisland/R$string;->apps_title:I

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->subPage(Ljava/lang/CharSequence;)V

    .line 310
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 311
    const/4 v1, 0x1

    new-array v2, v1, [Landroid/widget/TextView;

    .line 312
    new-array v1, v1, [Landroid/widget/TextView;

    .line 313
    iget-object v3, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v4, Ldev/android/dynamicisland/R$string;->apps_mode:I

    invoke-virtual {p0, v4}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->modeLabel()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ldev/android/dynamicisland/settings/SettingsActivity$14;

    invoke-direct {v6, p0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity$14;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;[Landroid/widget/TextView;)V

    invoke-virtual {v3, v0, v4, v5, v6}, Ldev/android/dynamicisland/settings/OneUi;->valueRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 325
    iget-object v2, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v3, Ldev/android/dynamicisland/R$string;->apps_choose:I

    invoke-virtual {p0, v3}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget v5, Ldev/android/dynamicisland/R$string;->apps_status:I

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->listedApps()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->size()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {p0, v5, v6}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ldev/android/dynamicisland/settings/SettingsActivity$15;

    invoke-direct {v6, p0, v1}, Ldev/android/dynamicisland/settings/SettingsActivity$15;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;[Landroid/widget/TextView;)V

    invoke-virtual {v2, v0, v3, v5, v6}, Ldev/android/dynamicisland/settings/OneUi;->valueRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    aput-object v0, v1, v4

    .line 327
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    sget v2, Ldev/android/dynamicisland/R$string;->apps_only_listed_desc:I

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ldev/android/dynamicisland/settings/OneUi;->note(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 328
    return-void
.end method

.method private appsSummary()Ljava/lang/String;
    .registers 4

    .line 299
    const-string v0, "apps_only_listed"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->flag(Ljava/lang/String;Z)Z

    move-result v0

    .line 300
    invoke-direct {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->listedApps()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    .line 301
    sget v2, Ldev/android/dynamicisland/R$string;->apps_summary_format:I

    if-eqz v0, :cond_16

    sget v0, Ldev/android/dynamicisland/R$string;->apps_whitelist_short:I

    goto :goto_18

    :cond_16
    sget v0, Ldev/android/dynamicisland/R$string;->apps_blacklist_short:I

    :goto_18
    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v2, v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private chooseApps(Ljava/lang/Runnable;)V
    .registers 4

    .line 336
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Ldev/android/dynamicisland/settings/SettingsActivity$32;

    invoke-direct {v1, p0, p1}, Ldev/android/dynamicisland/settings/SettingsActivity$32;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;Ljava/lang/Runnable;)V

    const-string p1, "list-apps"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 378
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 379
    return-void
.end method

.method private confirmRestart()V
    .registers 4

    .line 386
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v1, Ldev/android/dynamicisland/R$string;->restart_systemui:I

    .line 387
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Ldev/android/dynamicisland/R$string;->restart_systemui_confirm:I

    .line 388
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ldev/android/dynamicisland/settings/SettingsActivity$18;

    invoke-direct {v1, p0}, Ldev/android/dynamicisland/settings/SettingsActivity$18;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;)V

    .line 389
    const v2, 0x104000a

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 390
    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 391
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 392
    return-void
.end method

.method private varargs dependent(Landroid/widget/Switch;[Landroid/view/View;)V
    .registers 4

    .line 159
    invoke-virtual {p1}, Landroid/widget/Switch;->isChecked()Z

    move-result v0

    invoke-static {v0, p2}, Ldev/android/dynamicisland/settings/OneUi;->setDependentsEnabled(Z[Landroid/view/View;)V

    .line 160
    new-instance v0, Ldev/android/dynamicisland/settings/SettingsActivity$21;

    invoke-direct {v0, p2}, Ldev/android/dynamicisland/settings/SettingsActivity$21;-><init>([Landroid/view/View;)V

    invoke-static {p1, v0}, Ldev/android/dynamicisland/settings/OneUi;->listen(Landroid/widget/Switch;Ljava/util/function/Consumer;)V

    .line 161
    return-void
.end method

.method private displayPage()V
    .registers 15

    .line 213
    sget v0, Ldev/android/dynamicisland/R$string;->hub_display:I

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->subPage(Ljava/lang/CharSequence;)V

    .line 214
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    sget v2, Ldev/android/dynamicisland/R$string;->group_appearance:I

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ldev/android/dynamicisland/settings/OneUi;->category(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 215
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 216
    sget v4, Ldev/android/dynamicisland/R$string;->setting_card_header:I

    sget v5, Ldev/android/dynamicisland/R$string;->setting_card_header_desc:I

    const-string v6, "card_header"

    const/4 v7, 0x1

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Ldev/android/dynamicisland/settings/SettingsActivity;->toggle(Landroid/widget/LinearLayout;IILjava/lang/String;Z)Landroid/widget/Switch;

    .line 217
    sget v4, Ldev/android/dynamicisland/R$string;->setting_visualizer:I

    sget v5, Ldev/android/dynamicisland/R$string;->setting_visualizer_desc:I

    const-string v6, "visualizer"

    invoke-virtual/range {v2 .. v7}, Ldev/android/dynamicisland/settings/SettingsActivity;->toggle(Landroid/widget/LinearLayout;IILjava/lang/String;Z)Landroid/widget/Switch;

    .line 218
    sget v4, Ldev/android/dynamicisland/R$string;->setting_color_icons:I

    sget v5, Ldev/android/dynamicisland/R$string;->setting_color_icons_desc:I

    const-string v6, "compact_color_icons"

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Ldev/android/dynamicisland/settings/SettingsActivity;->toggle(Landroid/widget/LinearLayout;IILjava/lang/String;Z)Landroid/widget/Switch;

    .line 220
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    sget v2, Ldev/android/dynamicisland/R$string;->group_feedback:I

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ldev/android/dynamicisland/settings/OneUi;->category(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 221
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 222
    sget v10, Ldev/android/dynamicisland/R$string;->setting_haptics:I

    sget v11, Ldev/android/dynamicisland/R$string;->setting_haptics_desc:I

    const-string v12, "haptics"

    const/4 v13, 0x1

    move-object v8, p0

    invoke-virtual/range {v8 .. v13}, Ldev/android/dynamicisland/settings/SettingsActivity;->toggle(Landroid/widget/LinearLayout;IILjava/lang/String;Z)Landroid/widget/Switch;

    .line 224
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    sget v2, Ldev/android/dynamicisland/R$string;->group_timing:I

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ldev/android/dynamicisland/settings/OneUi;->category(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 225
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 226
    sget v10, Ldev/android/dynamicisland/R$string;->setting_auto_collapse:I

    const/4 v12, 0x6

    sget-object v13, Ldev/android/dynamicisland/settings/SettingsActivity;->AUTO_COLLAPSE_CHOICES:[I

    const-string v11, "auto_collapse_s"

    invoke-direct/range {v8 .. v13}, Ldev/android/dynamicisland/settings/SettingsActivity;->secondsRow(Landroid/widget/LinearLayout;ILjava/lang/String;I[I)V

    .line 227
    sget v10, Ldev/android/dynamicisland/R$string;->setting_paused_timeout:I

    const/16 v12, 0x3c

    sget-object v13, Ldev/android/dynamicisland/settings/SettingsActivity;->PAUSED_CHOICES:[I

    const-string v11, "paused_timeout_s"

    invoke-direct/range {v8 .. v13}, Ldev/android/dynamicisland/settings/SettingsActivity;->secondsRow(Landroid/widget/LinearLayout;ILjava/lang/String;I[I)V

    .line 228
    return-void
.end method

.method private eventsPage()V
    .registers 15

    .line 252
    sget v0, Ldev/android/dynamicisland/R$string;->hub_events:I

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->subPage(Ljava/lang/CharSequence;)V

    .line 253
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    sget v2, Ldev/android/dynamicisland/R$string;->group_charging:I

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ldev/android/dynamicisland/settings/OneUi;->category(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 254
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 255
    sget v4, Ldev/android/dynamicisland/R$string;->setting_event_charging:I

    sget v5, Ldev/android/dynamicisland/R$string;->setting_event_charging_desc:I

    const-string v6, "event_charging"

    const/4 v7, 0x1

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Ldev/android/dynamicisland/settings/SettingsActivity;->toggle(Landroid/widget/LinearLayout;IILjava/lang/String;Z)Landroid/widget/Switch;

    .line 256
    sget v4, Ldev/android/dynamicisland/R$string;->setting_event_ringer:I

    sget v5, Ldev/android/dynamicisland/R$string;->setting_event_ringer_desc:I

    const-string v6, "event_ringer"

    invoke-virtual/range {v2 .. v7}, Ldev/android/dynamicisland/settings/SettingsActivity;->toggle(Landroid/widget/LinearLayout;IILjava/lang/String;Z)Landroid/widget/Switch;

    .line 257
    sget v4, Ldev/android/dynamicisland/R$string;->setting_event_bluetooth:I

    sget v5, Ldev/android/dynamicisland/R$string;->setting_event_bluetooth_desc:I

    const-string v6, "event_bluetooth"

    invoke-virtual/range {v2 .. v7}, Ldev/android/dynamicisland/settings/SettingsActivity;->toggle(Landroid/widget/LinearLayout;IILjava/lang/String;Z)Landroid/widget/Switch;

    .line 258
    sget v4, Ldev/android/dynamicisland/R$string;->setting_event_toggles:I

    sget v5, Ldev/android/dynamicisland/R$string;->setting_event_toggles_desc:I

    const-string v6, "event_toggles"

    invoke-virtual/range {v2 .. v7}, Ldev/android/dynamicisland/settings/SettingsActivity;->toggle(Landroid/widget/LinearLayout;IILjava/lang/String;Z)Landroid/widget/Switch;

    .line 260
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    sget v2, Ldev/android/dynamicisland/R$string;->group_privacy:I

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ldev/android/dynamicisland/settings/OneUi;->category(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 261
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 262
    sget v10, Ldev/android/dynamicisland/R$string;->setting_privacy:I

    sget v11, Ldev/android/dynamicisland/R$string;->setting_privacy_desc:I

    const-string v12, "privacy_indicator"

    const/4 v13, 0x1

    move-object v8, p0

    invoke-virtual/range {v8 .. v13}, Ldev/android/dynamicisland/settings/SettingsActivity;->toggle(Landroid/widget/LinearLayout;IILjava/lang/String;Z)Landroid/widget/Switch;

    move-result-object v0

    .line 263
    sget v10, Ldev/android/dynamicisland/R$string;->setting_privacy_location:I

    sget v11, Ldev/android/dynamicisland/R$string;->setting_privacy_location_desc:I

    const-string v12, "privacy_location"

    const/4 v13, 0x0

    invoke-virtual/range {v8 .. v13}, Ldev/android/dynamicisland/settings/SettingsActivity;->toggle(Landroid/widget/LinearLayout;IILjava/lang/String;Z)Landroid/widget/Switch;

    move-result-object v1

    .line 264
    const/4 v2, 0x1

    new-array v2, v2, [Landroid/view/View;

    const/4 v3, 0x0

    invoke-static {v1}, Ldev/android/dynamicisland/settings/OneUi;->rowOf(Landroid/widget/Switch;)Landroid/view/View;

    move-result-object v1

    aput-object v1, v2, v3

    invoke-direct {p0, v0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->dependent(Landroid/widget/Switch;[Landroid/view/View;)V

    .line 265
    return-void
.end method

.method private static firstLines(Ljava/lang/String;I)Ljava/lang/String;
    .registers 5

    .line 197
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 198
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 199
    const/4 v1, 0x0

    :goto_c
    array-length v2, p0

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-ge v1, v2, :cond_26

    .line 200
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_1e

    .line 201
    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 203
    :cond_1e
    aget-object v2, p0, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 199
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 205
    :cond_26
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private flag(Ljava/lang/String;Z)Z
    .registers 4

    .line 149
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method private hub()V
    .registers 9

    .line 166
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    sget v2, Ldev/android/dynamicisland/R$string;->app_name:I

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Ldev/android/dynamicisland/R$string;->settings_hint:I

    invoke-virtual {p0, v3}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x60

    invoke-virtual {v0, v1, v2, v3, v4}, Ldev/android/dynamicisland/settings/OneUi;->title(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V

    .line 167
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    sget v2, Ldev/android/dynamicisland/R$string;->back:I

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ldev/android/dynamicisland/settings/SettingsActivity$3;

    invoke-direct {v3, p0}, Ldev/android/dynamicisland/settings/SettingsActivity$3;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;)V

    invoke-virtual {v0, v1, v2, v3}, Ldev/android/dynamicisland/settings/OneUi;->backButton(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 168
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 169
    iget-object v2, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    .line 170
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "unica_dynamic_island"

    const/4 v4, 0x0

    invoke-static {v0, v1, v4}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_41

    move v6, v1

    goto :goto_42

    :cond_41
    move v6, v4

    :goto_42
    new-instance v7, Ldev/android/dynamicisland/settings/SettingsActivity$4;

    invoke-direct {v7, p0}, Ldev/android/dynamicisland/settings/SettingsActivity$4;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;)V

    .line 169
    const-string v4, "Enable Dynamic Island"

    const-string v5, "Turn off to restore the standard status bar."

    invoke-virtual/range {v2 .. v7}, Ldev/android/dynamicisland/settings/OneUi;->switchRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZLjava/util/function/Consumer;)Landroid/widget/Switch;

    .line 173
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    sget v2, Ldev/android/dynamicisland/R$string;->hub_settings:I

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ldev/android/dynamicisland/settings/OneUi;->category(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 174
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 175
    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v2, Ldev/android/dynamicisland/R$string;->hub_display:I

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Ldev/android/dynamicisland/R$string;->hub_display_sum:I

    invoke-virtual {p0, v3}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ldev/android/dynamicisland/settings/SettingsActivity$5;

    invoke-direct {v4, p0}, Ldev/android/dynamicisland/settings/SettingsActivity$5;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;)V

    invoke-virtual {v1, v0, v2, v3, v4}, Ldev/android/dynamicisland/settings/OneUi;->linkRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 176
    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v2, Ldev/android/dynamicisland/R$string;->anim_title:I

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Ldev/android/dynamicisland/R$string;->anim_sum:I

    invoke-virtual {p0, v3}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ldev/android/dynamicisland/settings/SettingsActivity$6;

    invoke-direct {v4, p0}, Ldev/android/dynamicisland/settings/SettingsActivity$6;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;)V

    invoke-virtual {v1, v0, v2, v3, v4}, Ldev/android/dynamicisland/settings/OneUi;->linkRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 177
    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v2, Ldev/android/dynamicisland/R$string;->pos_title:I

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Ldev/android/dynamicisland/R$string;->pos_sum:I

    invoke-virtual {p0, v3}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ldev/android/dynamicisland/settings/SettingsActivity$7;

    invoke-direct {v4, p0}, Ldev/android/dynamicisland/settings/SettingsActivity$7;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;)V

    invoke-virtual {v1, v0, v2, v3, v4}, Ldev/android/dynamicisland/settings/OneUi;->linkRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 178
    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v2, Ldev/android/dynamicisland/R$string;->hub_notifications:I

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Ldev/android/dynamicisland/R$string;->hub_notifications_sum:I

    invoke-virtual {p0, v3}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ldev/android/dynamicisland/settings/SettingsActivity$8;

    invoke-direct {v4, p0}, Ldev/android/dynamicisland/settings/SettingsActivity$8;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;)V

    invoke-virtual {v1, v0, v2, v3, v4}, Ldev/android/dynamicisland/settings/OneUi;->linkRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 179
    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v2, Ldev/android/dynamicisland/R$string;->hub_events:I

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Ldev/android/dynamicisland/R$string;->hub_events_sum:I

    invoke-virtual {p0, v3}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ldev/android/dynamicisland/settings/SettingsActivity$9;

    invoke-direct {v4, p0}, Ldev/android/dynamicisland/settings/SettingsActivity$9;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;)V

    invoke-virtual {v1, v0, v2, v3, v4}, Ldev/android/dynamicisland/settings/OneUi;->linkRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 180
    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v2, Ldev/android/dynamicisland/R$string;->apps_title:I

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->appsSummary()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ldev/android/dynamicisland/settings/SettingsActivity$10;

    invoke-direct {v4, p0}, Ldev/android/dynamicisland/settings/SettingsActivity$10;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;)V

    invoke-virtual {v1, v0, v2, v3, v4}, Ldev/android/dynamicisland/settings/OneUi;->linkRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 181
    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v2, Ldev/android/dynamicisland/R$string;->rules_title:I

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Ldev/android/dynamicisland/R$string;->hub_rules_sum:I

    invoke-virtual {p0, v3}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ldev/android/dynamicisland/settings/SettingsActivity$11;

    invoke-direct {v4, p0}, Ldev/android/dynamicisland/settings/SettingsActivity$11;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;)V

    invoke-virtual {v1, v0, v2, v3, v4}, Ldev/android/dynamicisland/settings/OneUi;->linkRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 183
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    sget v2, Ldev/android/dynamicisland/R$string;->hub_about:I

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ldev/android/dynamicisland/settings/OneUi;->category(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 184
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 185
    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v2, Ldev/android/dynamicisland/R$string;->hub_version:I

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->version()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Dynamic Island "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v1, v0, v2, v3, v4}, Ldev/android/dynamicisland/settings/OneUi;->actionRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 186
    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    sget v2, Ldev/android/dynamicisland/R$string;->hub_author:I

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Ldev/android/dynamicisland/R$string;->hub_author_text:I

    invoke-virtual {p0, v3}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ldev/android/dynamicisland/settings/SettingsActivity$12;

    invoke-direct {v4, p0}, Ldev/android/dynamicisland/settings/SettingsActivity$12;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;)V

    invoke-virtual {v1, v0, v2, v3, v4}, Ldev/android/dynamicisland/settings/OneUi;->linkRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 194
    return-void
.end method

.method private synthetic lambda$appsPage$13([Landroid/widget/TextView;Landroid/content/DialogInterface;I)V
    .registers 6

    .line 318
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    .line 319
    iget-object p2, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p3, v1, :cond_e

    goto :goto_f

    :cond_e
    move v1, v0

    :goto_f
    const-string p3, "apps_only_listed"

    invoke-interface {p2, p3, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 320
    aget-object p1, p1, v0

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->modeLabel()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 321
    return-void
.end method

.method private synthetic lambda$appsPage$14([Landroid/widget/TextView;)V
    .registers 6

    .line 314
    const-string v0, "apps_only_listed"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->flag(Ljava/lang/String;Z)Z

    move-result v0

    .line 315
    sget v1, Ldev/android/dynamicisland/R$string;->apps_blacklist:I

    invoke-virtual {p0, v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget v2, Ldev/android/dynamicisland/R$string;->apps_whitelist:I

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 316
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v3, Ldev/android/dynamicisland/R$string;->apps_mode:I

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 317
    new-instance v3, Ldev/android/dynamicisland/settings/SettingsActivity$26;

    invoke-direct {v3, p0, p1}, Ldev/android/dynamicisland/settings/SettingsActivity$26;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;[Landroid/widget/TextView;)V

    invoke-virtual {v2, v1, v0, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 322
    const/high16 v0, 0x1040000

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 323
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 324
    return-void
.end method

.method private synthetic lambda$appsPage$15([Landroid/widget/TextView;)V
    .registers 4

    .line 326
    const/4 v0, 0x0

    aget-object p1, p1, v0

    sget v0, Ldev/android/dynamicisland/R$string;->apps_status:I

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->listedApps()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private synthetic lambda$appsPage$16([Landroid/widget/TextView;)V
    .registers 3

    .line 326
    new-instance v0, Ldev/android/dynamicisland/settings/SettingsActivity$25;

    invoke-direct {v0, p0, p1}, Ldev/android/dynamicisland/settings/SettingsActivity$25;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;[Landroid/widget/TextView;)V

    invoke-direct {p0, v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->chooseApps(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$chooseApps$17(Ljava/util/Map$Entry;Ljava/util/Map$Entry;)I
    .registers 2

    .line 350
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

.method static synthetic lambda$chooseApps$18(Ljava/util/List;Ljava/util/Set;Landroid/content/DialogInterface;IZ)V
    .registers 5

    .line 364
    invoke-interface {p0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map$Entry;

    invoke-interface {p0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 365
    if-eqz p4, :cond_12

    .line 366
    invoke-interface {p1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_15

    .line 368
    :cond_12
    invoke-interface {p1, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 370
    :goto_15
    return-void
.end method

.method private synthetic lambda$chooseApps$19(Ljava/util/Set;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .registers 5

    .line 372
    iget-object p3, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    const-string p4, "apps_listed"

    invoke-interface {p3, p4, p1}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 373
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    .line 374
    return-void
.end method

.method private synthetic lambda$chooseApps$20([Ljava/lang/String;[ZLjava/util/List;Ljava/util/Set;Ljava/lang/Runnable;)V
    .registers 8

    .line 358
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_38

    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_38

    .line 361
    :cond_d
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v1, Ldev/android/dynamicisland/R$string;->apps_choose:I

    .line 362
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ldev/android/dynamicisland/settings/SettingsActivity$30;

    invoke-direct {v1, p3, p4}, Ldev/android/dynamicisland/settings/SettingsActivity$30;-><init>(Ljava/util/List;Ljava/util/Set;)V

    .line 363
    invoke-virtual {v0, p1, p2, v1}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Ldev/android/dynamicisland/settings/SettingsActivity$31;

    invoke-direct {p2, p0, p4, p5}, Ldev/android/dynamicisland/settings/SettingsActivity$31;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;Ljava/util/Set;Ljava/lang/Runnable;)V

    .line 371
    const p3, 0x104000a

    invoke-virtual {p1, p3, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 375
    const/high16 p2, 0x1040000

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 376
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 377
    return-void

    .line 359
    :cond_38
    :goto_38
    return-void
.end method

.method private synthetic lambda$chooseApps$21(Ljava/lang/Runnable;)V
    .registers 11

    .line 337
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 338
    invoke-direct {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->listedApps()Ljava/util/Set;

    move-result-object v6

    .line 339
    new-instance v1, Ljava/util/TreeMap;

    invoke-direct {v1}, Ljava/util/TreeMap;-><init>()V

    .line 340
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.MAIN"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "android.intent.category.LAUNCHER"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    .line 341
    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_23
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ResolveInfo;

    .line 342
    iget-object v5, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v0}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 343
    goto :goto_23

    .line 344
    :cond_3f
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_43
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_59

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 345
    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_58

    .line 346
    invoke-interface {v1, v2, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 348
    :cond_58
    goto :goto_43

    .line 349
    :cond_59
    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-direct {v5, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 350
    new-instance v0, Ldev/android/dynamicisland/settings/SettingsActivity$27;

    invoke-direct {v0}, Ldev/android/dynamicisland/settings/SettingsActivity$27;-><init>()V

    invoke-interface {v5, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 351
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    move v1, v3

    new-array v3, v0, [Ljava/lang/String;

    .line 352
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v2

    new-array v4, v2, [Z

    .line 353
    nop

    :goto_78
    if-ge v1, v0, :cond_be

    .line 354
    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v8, "\n"

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v3, v1

    .line 355
    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v6, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    aput-boolean v2, v4, v1

    .line 353
    add-int/lit8 v1, v1, 0x1

    goto :goto_78

    .line 357
    :cond_be
    new-instance v1, Ldev/android/dynamicisland/settings/SettingsActivity$28;

    move-object v2, p0

    move-object v7, p1

    invoke-direct/range {v1 .. v7}, Ldev/android/dynamicisland/settings/SettingsActivity$28;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;[Ljava/lang/String;[ZLjava/util/List;Ljava/util/Set;Ljava/lang/Runnable;)V

    invoke-virtual {p0, v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 378
    return-void
.end method

.method private synthetic lambda$confirmRestart$22(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 389
    invoke-direct {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->restartSystemUi()V

    return-void
.end method

.method static synthetic lambda$dependent$1([Landroid/view/View;Ljava/lang/Boolean;)V
    .registers 2

    .line 160
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {p1, p0}, Ldev/android/dynamicisland/settings/OneUi;->setDependentsEnabled(Z[Landroid/view/View;)V

    return-void
.end method

.method private synthetic lambda$hub$10()V
    .registers 4

    .line 187
    new-instance v0, Landroid/content/Intent;

    .line 188
    const-string v1, "https://github.com/sampple-korea/dynamicisland"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 189
    :try_start_d
    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_10
    .catch Landroid/content/ActivityNotFoundException; {:try_start_d .. :try_end_10} :catch_11

    .line 191
    goto :goto_1c

    .line 189
    :catch_11
    move-exception v0

    .line 190
    const-string v0, "No app available to open this link."

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 192
    :goto_1c
    return-void
.end method

.method private synthetic lambda$hub$2(Ljava/lang/Boolean;)V
    .registers 4

    .line 171
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const-string v1, "unica_dynamic_island"

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    return-void
.end method

.method private synthetic lambda$hub$3()V
    .registers 2

    .line 175
    new-instance v0, Ldev/android/dynamicisland/settings/SettingsActivity$2;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/settings/SettingsActivity$2;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;)V

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->open(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$hub$4()V
    .registers 3

    .line 176
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->animation:Ldev/android/dynamicisland/settings/AnimationScreen;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ldev/android/dynamicisland/settings/SettingsActivity$33;

    invoke-direct {v1, v0}, Ldev/android/dynamicisland/settings/SettingsActivity$33;-><init>(Ldev/android/dynamicisland/settings/AnimationScreen;)V

    invoke-virtual {p0, v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->open(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$hub$5()V
    .registers 3

    .line 177
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->position:Ldev/android/dynamicisland/settings/PositionScreen;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ldev/android/dynamicisland/settings/SettingsActivity$20;

    invoke-direct {v1, v0}, Ldev/android/dynamicisland/settings/SettingsActivity$20;-><init>(Ldev/android/dynamicisland/settings/PositionScreen;)V

    invoke-virtual {p0, v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->open(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$hub$6()V
    .registers 2

    .line 178
    new-instance v0, Ldev/android/dynamicisland/settings/SettingsActivity$13;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/settings/SettingsActivity$13;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;)V

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->open(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$hub$7()V
    .registers 2

    .line 179
    new-instance v0, Ldev/android/dynamicisland/settings/SettingsActivity$24;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/settings/SettingsActivity$24;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;)V

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->open(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$hub$8()V
    .registers 2

    .line 180
    new-instance v0, Ldev/android/dynamicisland/settings/SettingsActivity$19;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/settings/SettingsActivity$19;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;)V

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->open(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$hub$9()V
    .registers 3

    .line 181
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ldev/android/dynamicisland/settings/SettingsActivity$23;

    invoke-direct {v1, v0}, Ldev/android/dynamicisland/settings/SettingsActivity$23;-><init>(Ldev/android/dynamicisland/settings/RulesScreen;)V

    invoke-virtual {p0, v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->open(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$secondsRow$11(Ljava/lang/String;[I[Landroid/widget/TextView;Landroid/content/DialogInterface;I)V
    .registers 7

    .line 283
    invoke-interface {p4}, Landroid/content/DialogInterface;->dismiss()V

    .line 284
    iget-object p4, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p4

    aget v0, p2, p5

    invoke-interface {p4, p1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 285
    const/4 p1, 0x0

    aget-object p1, p3, p1

    aget p2, p2, p5

    invoke-direct {p0, p2}, Ldev/android/dynamicisland/settings/SettingsActivity;->seconds(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 286
    return-void
.end method

.method private synthetic lambda$secondsRow$12(Ljava/lang/String;I[II[Landroid/widget/TextView;)V
    .registers 10

    .line 272
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    .line 273
    array-length v0, p3

    new-array v0, v0, [Ljava/lang/String;

    .line 274
    nop

    .line 275
    const/4 v1, -0x1

    const/4 v2, 0x0

    :goto_c
    array-length v3, p3

    if-ge v2, v3, :cond_1f

    .line 276
    aget v3, p3, v2

    invoke-direct {p0, v3}, Ldev/android/dynamicisland/settings/SettingsActivity;->seconds(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    .line 277
    aget v3, p3, v2

    if-ne v3, p2, :cond_1c

    .line 278
    move v1, v2

    .line 275
    :cond_1c
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 281
    :cond_1f
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, p4}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance p4, Ldev/android/dynamicisland/settings/SettingsActivity$22;

    invoke-direct {p4, p0, p1, p3, p5}, Ldev/android/dynamicisland/settings/SettingsActivity$22;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;Ljava/lang/String;[I[Landroid/widget/TextView;)V

    .line 282
    invoke-virtual {p2, v0, v1, p4}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 287
    const/high16 p2, 0x1040000

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 288
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 289
    return-void
.end method

.method private synthetic lambda$toggle$0(Ljava/lang/String;Ljava/lang/Boolean;)V
    .registers 4

    .line 154
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private listedApps()Ljava/util/Set;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 305
    new-instance v0, Ljava/util/LinkedHashSet;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "apps_listed"

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method private modeLabel()Ljava/lang/String;
    .registers 3

    .line 331
    const-string v0, "apps_only_listed"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->flag(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_c

    sget v0, Ldev/android/dynamicisland/R$string;->apps_whitelist:I

    goto :goto_e

    :cond_c
    sget v0, Ldev/android/dynamicisland/R$string;->apps_blacklist:I

    :goto_e
    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private notificationsPage()V
    .registers 15

    .line 231
    sget v0, Ldev/android/dynamicisland/R$string;->hub_notifications:I

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->subPage(Ljava/lang/CharSequence;)V

    .line 232
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    sget v2, Ldev/android/dynamicisland/R$string;->group_banners:I

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ldev/android/dynamicisland/settings/OneUi;->category(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 233
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 234
    sget v4, Ldev/android/dynamicisland/R$string;->setting_heads_up:I

    sget v5, Ldev/android/dynamicisland/R$string;->setting_heads_up_desc:I

    const-string v6, "heads_up_island"

    const/4 v7, 0x1

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Ldev/android/dynamicisland/settings/SettingsActivity;->toggle(Landroid/widget/LinearLayout;IILjava/lang/String;Z)Landroid/widget/Switch;

    .line 235
    sget v4, Ldev/android/dynamicisland/R$string;->setting_all_notifications:I

    sget v5, Ldev/android/dynamicisland/R$string;->setting_all_notifications_desc:I

    const-string v6, "all_notifications_island"

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Ldev/android/dynamicisland/settings/SettingsActivity;->toggle(Landroid/widget/LinearLayout;IILjava/lang/String;Z)Landroid/widget/Switch;

    .line 236
    sget v4, Ldev/android/dynamicisland/R$string;->setting_progress:I

    sget v5, Ldev/android/dynamicisland/R$string;->setting_progress_desc:I

    const-string v6, "progress_notifications"

    const/4 v7, 0x1

    invoke-virtual/range {v2 .. v7}, Ldev/android/dynamicisland/settings/SettingsActivity;->toggle(Landroid/widget/LinearLayout;IILjava/lang/String;Z)Landroid/widget/Switch;

    move-result-object v0

    .line 237
    sget v4, Ldev/android/dynamicisland/R$string;->setting_hide_progress:I

    sget v5, Ldev/android/dynamicisland/R$string;->setting_hide_progress_desc:I

    const-string v6, "hide_progress_originals"

    invoke-virtual/range {v2 .. v7}, Ldev/android/dynamicisland/settings/SettingsActivity;->toggle(Landroid/widget/LinearLayout;IILjava/lang/String;Z)Landroid/widget/Switch;

    move-result-object v1

    .line 238
    const/4 v2, 0x1

    new-array v3, v2, [Landroid/view/View;

    invoke-static {v1}, Ldev/android/dynamicisland/settings/OneUi;->rowOf(Landroid/widget/Switch;)Landroid/view/View;

    move-result-object v1

    const/4 v4, 0x0

    aput-object v1, v3, v4

    invoke-direct {p0, v0, v3}, Ldev/android/dynamicisland/settings/SettingsActivity;->dependent(Landroid/widget/Switch;[Landroid/view/View;)V

    .line 240
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    sget v3, Ldev/android/dynamicisland/R$string;->group_codes:I

    invoke-virtual {p0, v3}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ldev/android/dynamicisland/settings/OneUi;->category(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 241
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 242
    sget v10, Ldev/android/dynamicisland/R$string;->setting_otp:I

    sget v11, Ldev/android/dynamicisland/R$string;->setting_otp_desc:I

    const-string v12, "otp_card"

    const/4 v13, 0x1

    move-object v8, p0

    invoke-virtual/range {v8 .. v13}, Ldev/android/dynamicisland/settings/SettingsActivity;->toggle(Landroid/widget/LinearLayout;IILjava/lang/String;Z)Landroid/widget/Switch;

    move-result-object v0

    .line 243
    sget v10, Ldev/android/dynamicisland/R$string;->setting_otp_copy:I

    sget v11, Ldev/android/dynamicisland/R$string;->setting_otp_copy_desc:I

    const-string v12, "otp_auto_copy"

    const/4 v13, 0x0

    invoke-virtual/range {v8 .. v13}, Ldev/android/dynamicisland/settings/SettingsActivity;->toggle(Landroid/widget/LinearLayout;IILjava/lang/String;Z)Landroid/widget/Switch;

    move-result-object v1

    .line 244
    new-array v2, v2, [Landroid/view/View;

    invoke-static {v1}, Ldev/android/dynamicisland/settings/OneUi;->rowOf(Landroid/widget/Switch;)Landroid/view/View;

    move-result-object v1

    aput-object v1, v2, v4

    invoke-direct {p0, v0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->dependent(Landroid/widget/Switch;[Landroid/view/View;)V

    .line 246
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    sget v2, Ldev/android/dynamicisland/R$string;->group_calls:I

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ldev/android/dynamicisland/settings/OneUi;->category(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 247
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 248
    sget v10, Ldev/android/dynamicisland/R$string;->setting_calls:I

    sget v11, Ldev/android/dynamicisland/R$string;->setting_calls_desc:I

    const-string v12, "third_party_calls"

    const/4 v13, 0x1

    invoke-virtual/range {v8 .. v13}, Ldev/android/dynamicisland/settings/SettingsActivity;->toggle(Landroid/widget/LinearLayout;IILjava/lang/String;Z)Landroid/widget/Switch;

    .line 249
    return-void
.end method

.method private openPrefs()Landroid/content/SharedPreferences;
    .registers 2

    .line 399
    invoke-static {p0}, Ldev/android/dynamicisland/settings/ModuleSettings;->openStore(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private restartSystemUi()V
    .registers 1

    .line 394
    return-void
.end method

.method private seconds(I)Ljava/lang/String;
    .registers 3

    .line 293
    sget v0, Ldev/android/dynamicisland/R$string;->seconds_format:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private secondsRow(Landroid/widget/LinearLayout;ILjava/lang/String;I[I)V
    .registers 16

    .line 270
    const/4 v0, 0x1

    new-array v7, v0, [Landroid/widget/TextView;

    .line 271
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {p0, p2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v8

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1, p3, p4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-direct {p0, v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->seconds(I)Ljava/lang/String;

    move-result-object v9

    new-instance v1, Ldev/android/dynamicisland/settings/SettingsActivity$0;

    move-object v2, p0

    move v6, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    invoke-direct/range {v1 .. v7}, Ldev/android/dynamicisland/settings/SettingsActivity$0;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;Ljava/lang/String;I[II[Landroid/widget/TextView;)V

    invoke-virtual {v0, p1, v8, v9, v1}, Ldev/android/dynamicisland/settings/OneUi;->valueRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, v7, p2

    .line 290
    return-void
.end method

.method private version()Ljava/lang/String;
    .registers 2

    .line 208
    const-string v0, "0.1.11-dev11 \u00b7 native ROM"

    return-object v0
.end method


# virtual methods
.method goBack()V
    .registers 3

    .line 116
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->stack:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_18

    .line 117
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->stack:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->pop()Ljava/lang/Object;

    .line 118
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->render()V

    .line 119
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->scroll:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/widget/ScrollView;->scrollTo(II)V

    goto :goto_1b

    .line 121
    :cond_18
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->finish()V

    .line 123
    :goto_1b
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6

    .line 60
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->requestWindowFeature(I)Z

    .line 61
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 62
    invoke-static {p0}, Ldev/android/dynamicisland/settings/GlobalPrefs;->bind(Landroid/content/Context;)V

    .line 63
    invoke-direct {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->openPrefs()Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    .line 64
    new-instance p1, Ldev/android/dynamicisland/settings/OneUi;

    invoke-direct {p1, p0}, Ldev/android/dynamicisland/settings/OneUi;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    .line 65
    new-instance p1, Ldev/android/dynamicisland/settings/RulesScreen;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-direct {p1, p0, v1, v2}, Ldev/android/dynamicisland/settings/RulesScreen;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;Ldev/android/dynamicisland/settings/OneUi;Landroid/content/SharedPreferences;)V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->rules:Ldev/android/dynamicisland/settings/RulesScreen;

    .line 66
    new-instance p1, Ldev/android/dynamicisland/settings/AnimationScreen;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-direct {p1, p0, v1, v2}, Ldev/android/dynamicisland/settings/AnimationScreen;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;Ldev/android/dynamicisland/settings/OneUi;Landroid/content/SharedPreferences;)V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->animation:Ldev/android/dynamicisland/settings/AnimationScreen;

    .line 67
    new-instance p1, Ldev/android/dynamicisland/settings/PositionScreen;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-direct {p1, p0, v1, v2}, Ldev/android/dynamicisland/settings/PositionScreen;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;Ldev/android/dynamicisland/settings/OneUi;Landroid/content/SharedPreferences;)V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->position:Ldev/android/dynamicisland/settings/PositionScreen;

    .line 68
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v1, v1, Ldev/android/dynamicisland/settings/OneUi;->background:I

    invoke-virtual {p1, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 69
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v1, v1, Ldev/android/dynamicisland/settings/OneUi;->background:I

    invoke-virtual {p1, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 70
    iget-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-boolean p1, p1, Ldev/android/dynamicisland/settings/OneUi;->dark:Z

    if-nez p1, :cond_61

    .line 71
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const/16 v1, 0x2010

    invoke-virtual {p1, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 74
    :cond_61
    new-instance p1, Landroid/widget/ScrollView;

    invoke-direct {p1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->scroll:Landroid/widget/ScrollView;

    .line 75
    iget-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 76
    iget-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->scroll:Landroid/widget/ScrollView;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v1, v1, Ldev/android/dynamicisland/settings/OneUi;->background:I

    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 77
    iget-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->setFitsSystemWindows(Z)V

    .line 78
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    .line 79
    iget-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 80
    iget-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v0

    iget-object v2, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v2, v1}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v1

    iget-object v2, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v3, 0x28

    invoke-virtual {v2, v3}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 81
    iget-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->scroll:Landroid/widget/ScrollView;

    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 82
    iget-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->setContentView(Landroid/view/View;)V

    .line 83
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v0, "unica_settings_bg_transparency_enabled"

    invoke-static {p1, v0, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    if-eqz p1, :cond_d5

    .line 84
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/high16 v0, 0x100000

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 85
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v0, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 86
    iget-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p1, v3}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 88
    :cond_d5
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object p1

    new-instance v0, Ldev/android/dynamicisland/settings/SettingsActivity$16;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/settings/SettingsActivity$16;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;)V

    invoke-interface {p1, v3, v0}, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V

    .line 89
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v0, "unica_dynamic_island"

    invoke-static {v0}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->masterObserver:Landroid/database/ContentObserver;

    invoke-virtual {p1, v0, v3, v1}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 90
    new-instance p1, Ldev/android/dynamicisland/settings/SettingsActivity$17;

    invoke-direct {p1, p0}, Ldev/android/dynamicisland/settings/SettingsActivity$17;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;)V

    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->open(Ljava/lang/Runnable;)V

    .line 91
    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .line 47
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->masterObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .registers 2

    .line 95
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 96
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->position:Ldev/android/dynamicisland/settings/PositionScreen;

    invoke-virtual {v0}, Ldev/android/dynamicisland/settings/PositionScreen;->stop()V

    .line 97
    return-void
.end method

.method protected onResume()V
    .registers 2

    .line 101
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 102
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->stack:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e

    .line 103
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->render()V

    .line 105
    :cond_e
    return-void
.end method

.method open(Ljava/lang/Runnable;)V
    .registers 3

    .line 110
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->stack:Ljava/util/Deque;

    invoke-interface {v0, p1}, Ljava/util/Deque;->push(Ljava/lang/Object;)V

    .line 111
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->render()V

    .line 112
    iget-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->scroll:Landroid/widget/ScrollView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 113
    return-void
.end method

.method page()Landroid/widget/LinearLayout;
    .registers 2

    .line 140
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method refresh()V
    .registers 1

    .line 145
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/SettingsActivity;->render()V

    .line 146
    return-void
.end method

.method render()V
    .registers 2

    .line 126
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->position:Ldev/android/dynamicisland/settings/PositionScreen;

    invoke-virtual {v0}, Ldev/android/dynamicisland/settings/PositionScreen;->stop()V

    .line 127
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 128
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->stack:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 129
    return-void
.end method

.method subPage(Ljava/lang/CharSequence;)V
    .registers 6

    .line 133
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    sget v2, Ldev/android/dynamicisland/R$string;->back:I

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ldev/android/dynamicisland/settings/SettingsActivity$3;

    invoke-direct {v3, p0}, Ldev/android/dynamicisland/settings/SettingsActivity$3;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;)V

    invoke-virtual {v0, v1, v2, v3}, Ldev/android/dynamicisland/settings/OneUi;->backButton(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 134
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->page:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    const/16 v3, 0x8

    invoke-virtual {v0, v1, p1, v2, v3}, Ldev/android/dynamicisland/settings/OneUi;->title(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V

    .line 135
    return-void
.end method

.method toggle(Landroid/widget/LinearLayout;IILjava/lang/String;Z)Landroid/widget/Switch;
    .registers 8

    .line 153
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {p0, p2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p3}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p4, p5}, Ldev/android/dynamicisland/settings/SettingsActivity;->flag(Ljava/lang/String;Z)Z

    move-result p5

    move-object v1, p4

    move p4, p5

    new-instance p5, Ldev/android/dynamicisland/settings/SettingsActivity$29;

    invoke-direct {p5, p0, v1}, Ldev/android/dynamicisland/settings/SettingsActivity$29;-><init>(Ldev/android/dynamicisland/settings/SettingsActivity;Ljava/lang/String;)V

    move-object p0, v0

    invoke-virtual/range {p0 .. p5}, Ldev/android/dynamicisland/settings/OneUi;->switchRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZLjava/util/function/Consumer;)Landroid/widget/Switch;

    move-result-object p1

    return-object p1
.end method
