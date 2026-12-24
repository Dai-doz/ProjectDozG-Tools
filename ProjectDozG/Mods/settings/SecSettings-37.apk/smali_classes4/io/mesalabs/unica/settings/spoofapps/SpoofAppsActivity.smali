.class public Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;
.super Landroid/app/Activity;
.source "SpoofAppsActivity.java"


# instance fields
.field private mBackgroundColor:I

.field private mCardColor:I

.field private mCodenameValue:Landroid/widget/TextView;

.field private mDividerColor:I

.field private mModelValue:Landroid/widget/TextView;

.field private mSecondaryTextColor:I

.field private mTextColor:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->getStringResource(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->showEditDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V

    return-void
.end method

.method private addDivider(Landroid/widget/LinearLayout;)V
    .locals 4

    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iget v1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->mDividerColor:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x1

    invoke-direct {p0, v2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x14

    invoke-direct {p0, v2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-direct {p0, v2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private addSelectedApplicationsRow(Landroid/widget/LinearLayout;)V
    .locals 6

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0x3c

    invoke-direct {p0, v2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/16 v2, 0x14

    invoke-direct {p0, v2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v4}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-direct {p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->getSelectableItemBackground()I

    move-result v2

    if-eqz v2, :cond_37

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    :cond_37
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "unica_selected_applications_title"

    const-string v4, "Selected Applications"

    invoke-direct {p0, v3, v4}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->getStringResource(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x2

    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {v2, v3, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    iget v3, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->mTextColor:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const-string v3, "ic_chevron_right_24dp"

    const v4, 0x1080022

    invoke-direct {p0, v3, v4}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->getDrawableResource(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x18

    invoke-direct {p0, v4}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v4}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$4;

    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$4;-><init>(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private addValueRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 9

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0x3c

    invoke-direct {p0, v2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v2

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/16 v2, 0x14

    invoke-direct {p0, v2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v4}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v4

    invoke-virtual {v6, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-direct {p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->getSelectableItemBackground()I

    move-result v2

    if-eqz v2, :cond_37

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    :cond_37
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x2

    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {v2, v3, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    iget v5, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->mTextColor:I

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, -0x2

    invoke-direct {v5, v0, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v3, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    iget v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->mSecondaryTextColor:I

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const v0, 0x800005

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$3;

    move-object v1, p0

    move-object v3, p3

    move-object v4, p4

    move v2, p5

    invoke-direct/range {v0 .. v5}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$3;-><init>(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;ZLjava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v5
.end method

.method private buildHeader()Landroid/view/View;
    .locals 9

    const-string v0, "unica_spoof_apps_title"

    const-string v1, "Spoof Apps"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->getStringResource(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v3, 0x38

    invoke-direct {p0, v3}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/4 v3, 0x4

    invoke-direct {p0, v3}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v3}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v5

    const/16 v6, 0xc

    invoke-direct {p0, v6}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v3}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v8

    invoke-virtual {v1, v4, v5, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v4, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->mBackgroundColor:I

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const-string v5, "ic_arrow_back"

    const v7, 0x1080025

    invoke-direct {p0, v5, v7}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->getDrawableResource(Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    sget-object v5, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-direct {p0, v6}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v6}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v6}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v6}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v6

    invoke-virtual {v4, v5, v7, v8, v6}, Landroid/widget/ImageView;->setPadding(IIII)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x30

    invoke-direct {p0, v6}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v6}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v6

    invoke-direct {v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$2;

    invoke-direct {v5, p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$2;-><init>(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x2

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-virtual {v5, v0, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    iget v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->mTextColor:I

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v0, v2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-direct {p0, v3}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v1
.end method

.method private dp(I)I
    .locals 1

    int-to-float p1, p1

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private getDrawableResource(Ljava/lang/String;I)I
    .locals 3

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_11

    move p2, p1

    :cond_11
    return p2
.end method

.method private getSelectableItemBackground()I
    .locals 4

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x101030e

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v1

    if-eqz v1, :cond_16

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    return v0

    :cond_16
    const/4 v0, 0x0

    return v0
.end method

.method private getStringResource(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_14

    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    :cond_14
    return-object p2
.end method

.method private refreshValues()V
    .locals 2

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->mModelValue:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->mModelValue:Landroid/widget/TextView;

    invoke-static {p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsStore;->getModel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_d
    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->mCodenameValue:Landroid/widget/TextView;

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->mCodenameValue:Landroid/widget/TextView;

    invoke-static {p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsStore;->getCodename(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1a
    return-void
.end method

.method private showEditDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V
    .locals 6

    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setSingleLine(Z)V

    invoke-static {p0, p2, p3}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsStore;->getValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setSelection(I)V

    iget v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->mTextColor:I

    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setTextColor(I)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x18

    invoke-direct {p0, v1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v1

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v4, v1, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$5;

    move-object v1, p0

    move-object v4, p2

    move-object v3, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$5;-><init>(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;Landroid/widget/EditText;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V

    const p2, 0x104000a

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/high16 p2, 0x1040000

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 16

    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {v0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->uiMode:I

    const/16 v6, 0x30

    and-int/2addr v1, v6

    const/16 v2, 0x20

    const/4 v7, 0x0

    const/4 v3, 0x1

    if-ne v1, v2, :cond_1a

    move v1, v3

    goto :goto_1b

    :cond_1a
    move v1, v7

    :goto_1b
    const/high16 v2, -0x1000000

    const/4 v8, -0x1

    if-eqz v1, :cond_22

    move v4, v2

    goto :goto_23

    :cond_22
    move v4, v8

    :goto_23
    iput v4, v0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->mBackgroundColor:I

    if-eqz v1, :cond_2b

    const v4, -0xe3e3e2

    goto :goto_2e

    :cond_2b
    const v4, -0xd0d09

    :goto_2e
    iput v4, v0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->mCardColor:I

    if-eqz v1, :cond_33

    move v2, v8

    :cond_33
    iput v2, v0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->mTextColor:I

    if-eqz v1, :cond_3b

    const v2, -0x5e5e5a

    goto :goto_3e

    :cond_3b
    const v2, -0x939390

    :goto_3e
    iput v2, v0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->mSecondaryTextColor:I

    if-eqz v1, :cond_46

    const v1, -0xd3d3d2

    goto :goto_49

    :cond_46
    const v1, -0x2e2e2a

    :goto_49
    iput v1, v0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->mDividerColor:I

    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget v1, v0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->mBackgroundColor:I

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->setFitsSystemWindows(Z)V

    invoke-direct {v0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->buildHeader()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v10, Landroid/widget/ScrollView;

    invoke-direct {v10, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v11, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x14

    invoke-direct {v0, v1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v1

    const/16 v12, 0xc

    invoke-direct {v0, v12}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v2

    const/16 v13, 0x18

    invoke-direct {v0, v13}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v4

    invoke-virtual {v11, v1, v2, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iget v3, v0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->mCardColor:I

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-direct {v0, v13}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const-string v2, "unica_spoof_model_title"

    const-string v3, "Spoof Model"

    invoke-direct {v0, v2, v3}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->getStringResource(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "unica_spoof_codename_title"

    const-string v4, "Spoof Codename"

    invoke-direct {v0, v3, v4}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->getStringResource(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v4, "SM-S938B"

    const/4 v5, 0x0

    const-string v3, "unica_spoof_model"

    invoke-direct/range {v0 .. v5}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->addValueRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->mModelValue:Landroid/widget/TextView;

    invoke-direct {v0, v1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->addDivider(Landroid/widget/LinearLayout;)V

    const-string v4, "pa3q"

    const/4 v5, 0x1

    const-string v3, "unica_spoof_codename"

    move-object v2, v14

    invoke-direct/range {v0 .. v5}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->addValueRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->mCodenameValue:Landroid/widget/TextView;

    invoke-direct {v0, v1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->addDivider(Landroid/widget/LinearLayout;)V

    invoke-direct {v0, v1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->addSelectedApplicationsRow(Landroid/widget/LinearLayout;)V

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0x10

    invoke-direct {v0, v4}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const-string v4, "unica_spoof_apps_footer"

    const-string v5, "To apply the changes, close and reopen the selected apps, or tap the 3-dot menu in Selected Application, and tap Apply Spoof Changes."

    invoke-direct {v0, v4, v5}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->getStringResource(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "unica_spoof_apps_title"

    const-string v6, "Spoof Apps"

    invoke-direct {v0, v5, v6}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->getStringResource(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const-string v14, "ic_info_outline_24dp"

    const v15, 0x108009b

    invoke-direct {v0, v14, v15}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->getDrawableResource(Ljava/lang/String;I)I

    move-result v14

    invoke-virtual {v6, v14}, Landroid/widget/ImageView;->setImageResource(I)V

    sget-object v14, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v14}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v13}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v15

    invoke-direct {v0, v13}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v13

    invoke-direct {v14, v15, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {v0, v12}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->dp(I)I

    move-result v12

    iput v12, v14, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v6, v14}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v12, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$1;

    invoke-direct {v12, v0, v5, v4}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$1;-><init>(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v6, v12}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v4, 0x2

    const/high16 v12, 0x41500000    # 13.0f

    invoke-virtual {v5, v4, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    iget v4, v0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->mSecondaryTextColor:I

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v4, 0x0

    const v12, 0x3f933333    # 1.15f

    invoke-virtual {v5, v4, v12}, Landroid/widget/TextView;->setLineSpacing(FF)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v4, v7, v3, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v11, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v10, v11}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v9}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->setContentView(Landroid/view/View;)V

    invoke-direct {v0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->refreshValues()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-direct {p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->refreshValues()V

    return-void
.end method
