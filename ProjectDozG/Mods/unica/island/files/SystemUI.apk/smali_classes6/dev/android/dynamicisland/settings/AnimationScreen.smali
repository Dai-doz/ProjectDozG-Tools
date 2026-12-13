.class final Ldev/android/dynamicisland/settings/AnimationScreen;
.super Ljava/lang/Object;
.source "AnimationScreen.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;
    }
.end annotation


# instance fields
.field private final activity:Ldev/android/dynamicisland/settings/SettingsActivity;

.field private opened:Z

.field private pendingLegacy:Z

.field private final prefs:Landroid/content/SharedPreferences;

.field private final ui:Ldev/android/dynamicisland/settings/OneUi;


# direct methods
.method public static synthetic $r8$lambda$-kly27ZnXlw5gk1WVbvC3o7zzkU(Ldev/android/dynamicisland/settings/AnimationScreen;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/AnimationScreen;->lambda$page$2(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$X7cVpmBnuXmlzBF1GwOd_SfmNoU(Ldev/android/dynamicisland/settings/AnimationScreen;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/AnimationScreen;->lambda$page$0(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$pFkufWp3EVNBq6kfEl2XfYpQcAU(Ldev/android/dynamicisland/settings/AnimationScreen;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/AnimationScreen;->lambda$page$1(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetactivity(Ldev/android/dynamicisland/settings/AnimationScreen;)Ldev/android/dynamicisland/settings/SettingsActivity;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetui(Ldev/android/dynamicisland/settings/AnimationScreen;)Ldev/android/dynamicisland/settings/OneUi;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    return-object p0
.end method

.method constructor <init>(Ldev/android/dynamicisland/settings/SettingsActivity;Ldev/android/dynamicisland/settings/OneUi;Landroid/content/SharedPreferences;)V
    .registers 4

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    .line 32
    iput-object p2, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    .line 33
    iput-object p3, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->prefs:Landroid/content/SharedPreferences;

    .line 34
    return-void
.end method

.method private choice(Landroid/widget/LinearLayout;IIZ)Landroid/widget/LinearLayout;
    .registers 13

    .line 113
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x1

    const/16 v3, 0x16

    if-lez v0, :cond_3e

    .line 114
    new-instance v0, Landroid/view/View;

    iget-object v4, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v0, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 115
    iget-object v4, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v4, v4, Ldev/android/dynamicisland/settings/OneUi;->divider:I

    invoke-virtual {v0, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 116
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v5, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v5, v2}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-direct {v4, v1, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 117
    iget-object v5, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v6, 0x46

    invoke-virtual {v5, v6}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 118
    iget-object v5, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v5, v3}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 119
    invoke-virtual {p1, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    :cond_3e
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v4, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v0, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 122
    const/16 v4, 0x30

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 123
    iget-object v4, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v4, v3}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v4

    iget-object v5, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v6, 0x10

    invoke-virtual {v5, v6}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v5

    iget-object v7, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v7, v3}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v3

    iget-object v7, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v7, v6}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v6

    invoke-virtual {v0, v4, v5, v3, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 124
    new-instance v3, Landroid/widget/RadioButton;

    iget-object v4, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v3, v4}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 125
    invoke-virtual {v3, p4}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 126
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/RadioButton;->setClickable(Z)V

    .line 127
    invoke-virtual {v3, v4}, Landroid/widget/RadioButton;->setFocusable(Z)V

    .line 128
    iget-object v5, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    if-eqz p4, :cond_7f

    iget p4, v5, Ldev/android/dynamicisland/settings/OneUi;->accent:I

    goto :goto_81

    :cond_7f
    iget p4, v5, Ldev/android/dynamicisland/settings/OneUi;->muted:I

    :goto_81
    invoke-static {p4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p4

    invoke-virtual {v3, p4}, Landroid/widget/RadioButton;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 129
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v5, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v6, 0x28

    invoke-virtual {v5, v6}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v5

    iget-object v7, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v7, v6}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v6

    invoke-direct {p4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    new-instance p4, Landroid/widget/LinearLayout;

    iget-object v3, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {p4, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 131
    invoke-virtual {p4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 132
    iget-object v2, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v3, 0xe

    invoke-virtual {v2, v3}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v2

    invoke-virtual {p4, v2, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 133
    iget-object v2, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v5, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v5, p2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    iget-object v5, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v5, v5, Ldev/android/dynamicisland/settings/OneUi;->textColor:I

    const/16 v6, 0x12

    invoke-virtual {v2, p2, v6, v5}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p4, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    iget-object p2, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v2, p3}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object p3

    iget-object v2, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v2, v2, Ldev/android/dynamicisland/settings/OneUi;->muted:I

    invoke-virtual {p2, p3, v3, v2}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p2

    .line 135
    iget-object p3, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/4 v2, 0x4

    invoke-virtual {p3, v2}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result p3

    invoke-virtual {p2, v4, p3, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 136
    invoke-virtual {p4, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 137
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x3f800000    # 1.0f

    const/4 v2, -0x2

    invoke-direct {p2, v4, v2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p4, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 138
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 139
    return-object v0
.end method

.method private synthetic lambda$page$0(Landroid/view/View;)V
    .registers 2

    .line 66
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/AnimationScreen;->select(Z)V

    return-void
.end method

.method private synthetic lambda$page$1(Landroid/view/View;)V
    .registers 2

    .line 67
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/AnimationScreen;->select(Z)V

    return-void
.end method

.method private synthetic lambda$page$2(Landroid/view/View;)V
    .registers 2

    .line 76
    invoke-direct {p0}, Ldev/android/dynamicisland/settings/AnimationScreen;->save()V

    return-void
.end method

.method private page()V
    .registers 12

    .line 50
    iget-object v0, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 51
    iget-object v1, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget v3, Ldev/android/dynamicisland/R$string;->anim_title:I

    invoke-virtual {v2, v3}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->subPage(Ljava/lang/CharSequence;)V

    .line 53
    iget-object v1, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v1, v0}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 54
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 55
    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 56
    iget-object v4, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v5, 0xc

    invoke-virtual {v4, v5}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v4

    iget-object v6, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v7, 0x18

    invoke-virtual {v6, v7}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v6

    iget-object v7, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v7, v5}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v5

    iget-object v7, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v8, 0x14

    invoke-virtual {v7, v8}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v7

    invoke-virtual {v2, v4, v6, v5, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 57
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 58
    sget v1, Ldev/android/dynamicisland/R$string;->anim_new:I

    const/4 v4, 0x0

    invoke-direct {p0, v4, v1}, Ldev/android/dynamicisland/settings/AnimationScreen;->preview(ZI)Landroid/widget/LinearLayout;

    move-result-object v1

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v7, v4, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 59
    sget v1, Ldev/android/dynamicisland/R$string;->anim_legacy:I

    const/4 v7, 0x1

    invoke-direct {p0, v7, v1}, Ldev/android/dynamicisland/settings/AnimationScreen;->preview(ZI)Landroid/widget/LinearLayout;

    move-result-object v1

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v4, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 61
    iget-object v1, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget v6, Ldev/android/dynamicisland/R$string;->anim_pick:I

    invoke-virtual {v2, v6}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ldev/android/dynamicisland/settings/OneUi;->note(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 63
    iget-object v1, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v1, v0}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 64
    sget v2, Ldev/android/dynamicisland/R$string;->anim_new:I

    sget v6, Ldev/android/dynamicisland/R$string;->anim_new_desc:I

    iget-boolean v9, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->pendingLegacy:Z

    xor-int/2addr v9, v7

    invoke-direct {p0, v1, v2, v6, v9}, Ldev/android/dynamicisland/settings/AnimationScreen;->choice(Landroid/widget/LinearLayout;IIZ)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 65
    sget v6, Ldev/android/dynamicisland/R$string;->anim_legacy:I

    sget v9, Ldev/android/dynamicisland/R$string;->anim_legacy_desc:I

    iget-boolean v10, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->pendingLegacy:Z

    invoke-direct {p0, v1, v6, v9, v10}, Ldev/android/dynamicisland/settings/AnimationScreen;->choice(Landroid/widget/LinearLayout;IIZ)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 66
    new-instance v6, Ldev/android/dynamicisland/settings/AnimationScreen$0;

    invoke-direct {v6, p0}, Ldev/android/dynamicisland/settings/AnimationScreen$0;-><init>(Ldev/android/dynamicisland/settings/AnimationScreen;)V

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 67
    new-instance v2, Ldev/android/dynamicisland/settings/AnimationScreen$1;

    invoke-direct {v2, p0}, Ldev/android/dynamicisland/settings/AnimationScreen$1;-><init>(Ldev/android/dynamicisland/settings/AnimationScreen;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 69
    iget-object v1, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget v6, Ldev/android/dynamicisland/R$string;->anim_apply:I

    invoke-virtual {v2, v6}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v3, v5}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v1

    .line 70
    const-string v2, "sans-serif-medium"

    invoke-static {v2, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 71
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 72
    iget-object v2, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v3, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v3, v3, Ldev/android/dynamicisland/settings/OneUi;->accent:I

    iget-object v5, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v6, 0x1c

    invoke-virtual {v5, v6}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v5

    invoke-virtual {v2, v3, v5}, Ldev/android/dynamicisland/settings/OneUi;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 73
    iget-boolean v2, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->pendingLegacy:Z

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/AnimationScreen;->savedLegacy()Z

    move-result v3

    if-eq v2, v3, :cond_e0

    move v4, v7

    .line 74
    :cond_e0
    if-eqz v4, :cond_e3

    goto :goto_e6

    :cond_e3
    const v8, 0x3ecccccd    # 0.4f

    :goto_e6
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setAlpha(F)V

    .line 75
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 76
    new-instance v2, Ldev/android/dynamicisland/settings/AnimationScreen$2;

    invoke-direct {v2, p0}, Ldev/android/dynamicisland/settings/AnimationScreen$2;-><init>(Ldev/android/dynamicisland/settings/AnimationScreen;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 77
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v3, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v4, 0xdc

    invoke-virtual {v3, v4}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v3

    iget-object v4, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v5, 0x36

    invoke-virtual {v4, v5}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 78
    iget-object v3, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v3, v6}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 79
    iput v7, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 80
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    iget-object v1, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget v3, Ldev/android/dynamicisland/R$string;->anim_after:I

    invoke-virtual {v2, v3}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ldev/android/dynamicisland/settings/OneUi;->note(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 82
    return-void
.end method

.method private preview(ZI)Landroid/widget/LinearLayout;
    .registers 8

    .line 100
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 101
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 102
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 103
    new-instance v1, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;

    invoke-direct {v1, p0, p1}, Ldev/android/dynamicisland/settings/AnimationScreen$Sketch;-><init>(Ldev/android/dynamicisland/settings/AnimationScreen;Z)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v3, 0x78

    invoke-virtual {v2, v3}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v2

    iget-object v3, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v4, 0xaa

    invoke-virtual {v3, v4}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v3

    invoke-direct {p1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 104
    iget-object p1, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v1, p2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    iget-object v1, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v1, v1, Ldev/android/dynamicisland/settings/OneUi;->accent:I

    const/16 v2, 0x11

    invoke-virtual {p1, p2, v2, v1}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p1

    .line 105
    iget-object p2, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v1, 0xe

    invoke-virtual {p2, v1}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result p2

    const/4 v1, 0x0

    invoke-virtual {p1, v1, p2, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 106
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 107
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    return-object v0
.end method

.method private save()V
    .registers 4

    .line 93
    iget-object v0, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "legacy_animation"

    iget-boolean v2, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->pendingLegacy:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 94
    iget-object v0, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget v1, Ldev/android/dynamicisland/R$string;->anim_applied:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 95
    iget-object v0, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->goBack()V

    .line 96
    return-void
.end method

.method private savedLegacy()Z
    .registers 4

    .line 37
    iget-object v0, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "legacy_animation"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private select(Z)V
    .registers 3

    .line 85
    iget-boolean v0, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->pendingLegacy:Z

    if-eq v0, p1, :cond_12

    .line 86
    iput-boolean p1, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->pendingLegacy:Z

    .line 87
    iget-object p1, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 88
    invoke-direct {p0}, Ldev/android/dynamicisland/settings/AnimationScreen;->page()V

    .line 90
    :cond_12
    return-void
.end method


# virtual methods
.method open()V
    .registers 2

    .line 42
    iget-boolean v0, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->opened:Z

    if-nez v0, :cond_d

    .line 43
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->opened:Z

    .line 44
    invoke-direct {p0}, Ldev/android/dynamicisland/settings/AnimationScreen;->savedLegacy()Z

    move-result v0

    iput-boolean v0, p0, Ldev/android/dynamicisland/settings/AnimationScreen;->pendingLegacy:Z

    .line 46
    :cond_d
    invoke-direct {p0}, Ldev/android/dynamicisland/settings/AnimationScreen;->page()V

    .line 47
    return-void
.end method
