.class public Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;
.super Landroid/app/Activity;
.source "SpoofAppsPickerActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;,
        Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;,
        Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$RowHolder;
    }
.end annotation


# instance fields
.field private mAdapter:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;

.field private final mAllApps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;",
            ">;"
        }
    .end annotation
.end field

.field private mBackgroundColor:I

.field private mCheckedDrawable:I

.field private mDividerColor:I

.field private final mFilteredApps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;",
            ">;"
        }
    .end annotation
.end field

.field private mListView:Landroid/widget/ListView;

.field private mSearchButton:Landroid/view/View;

.field private mSearchContainer:Landroid/view/View;

.field private mSearchInput:Landroid/widget/EditText;

.field private mSecondaryTextColor:I

.field private mSelectableBackground:I

.field private mSelectedPackages:Ljava/util/LinkedHashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mTextColor:I

.field private mUncheckedDrawable:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mAllApps:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mFilteredApps:Ljava/util/List;

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mSelectedPackages:Ljava/util/LinkedHashSet;

    return-void
.end method

.method static synthetic access$100(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)V
    .locals 0

    invoke-direct {p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->toggleSearch()V

    return-void
.end method

.method static synthetic access$1100(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)Ljava/util/LinkedHashSet;
    .locals 0

    iget-object p0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mSelectedPackages:Ljava/util/LinkedHashSet;

    return-object p0
.end method

.method static synthetic access$1200(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)I
    .locals 0

    iget p0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mCheckedDrawable:I

    return p0
.end method

.method static synthetic access$1300(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)I
    .locals 0

    iget p0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mUncheckedDrawable:I

    return p0
.end method

.method static synthetic access$200(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->showOverflowMenu(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$300(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->applyFilter(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)V
    .locals 0

    invoke-direct {p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->applySpoofChanges()V

    return-void
.end method

.method static synthetic access$500(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mFilteredApps:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$600(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;I)I
    .locals 0

    invoke-direct {p0, p1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$700(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)I
    .locals 0

    iget p0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mSelectableBackground:I

    return p0
.end method

.method static synthetic access$800(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)I
    .locals 0

    iget p0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mTextColor:I

    return p0
.end method

.method static synthetic access$900(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)I
    .locals 0

    iget p0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mSecondaryTextColor:I

    return p0
.end method

.method private applyFilter(Ljava/lang/String;)V
    .locals 4

    if-nez p1, :cond_5

    const-string p1, ""

    goto :goto_f

    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    :goto_f
    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mFilteredApps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_22

    iget-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mFilteredApps:Ljava/util/List;

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mAllApps:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_56

    :cond_22
    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mAllApps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_28
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_56

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;

    iget-object v2, v1, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;->label:Ljava/lang/String;

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_50

    iget-object v2, v1, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;->packageName:Ljava/lang/String;

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_55

    :cond_50
    iget-object v2, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mFilteredApps:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_55
    goto :goto_28

    :cond_56
    :goto_56
    iget-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mAdapter:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;

    if-eqz p1, :cond_5f

    iget-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mAdapter:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;

    invoke-virtual {p1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->notifyDataSetChanged()V

    :cond_5f
    return-void
.end method

.method private applySpoofChanges()V
    .locals 9

    const-string v0, "forceStopPackage"

    const/4 v1, 0x0

    :try_start_3
    const-string v2, "activity"

    invoke-virtual {p0, v2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager;
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_79

    nop

    :try_start_c
    const-class v3, Landroid/app/ActivityManager;

    const-class v4, Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3
    :try_end_18
    .catchall {:try_start_c .. :try_end_18} :catchall_19

    goto :goto_1b

    :catchall_19
    move-exception v3

    const/4 v3, 0x0

    :goto_1b
    if-nez v3, :cond_2b

    :try_start_1d
    const-class v4, Landroid/app/ActivityManager;

    const-class v5, Ljava/lang/String;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v4, v0, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3
    :try_end_29
    .catchall {:try_start_1d .. :try_end_29} :catchall_2a

    goto :goto_2b

    :catchall_2a
    move-exception v0

    :cond_2b
    :goto_2b
    const/4 v0, 0x1

    if-eqz v3, :cond_33

    :try_start_2e
    invoke-virtual {v3, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_32

    goto :goto_33

    :catchall_32
    move-exception v4

    :cond_33
    :goto_33
    :try_start_33
    new-instance v4, Ljava/util/ArrayList;

    iget-object v5, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mSelectedPackages:Ljava/util/LinkedHashSet;

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3e
    :goto_3e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_78

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_3e

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6
    :try_end_50
    .catchall {:try_start_33 .. :try_end_50} :catchall_79

    if-nez v6, :cond_53

    goto :goto_3e

    :cond_53
    nop

    if-eqz v2, :cond_63

    if-eqz v3, :cond_63

    :try_start_58
    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v3, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5f
    .catchall {:try_start_58 .. :try_end_5f} :catchall_62

    nop

    move v6, v0

    goto :goto_64

    :catchall_62
    move-exception v6

    :cond_63
    move v6, v1

    :goto_64
    if-nez v6, :cond_77

    :try_start_66
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v6

    const-string v7, "am"

    const-string v8, "force-stop"

    filled-new-array {v7, v8, v5}, [Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;
    :try_end_75
    .catchall {:try_start_66 .. :try_end_75} :catchall_76

    goto :goto_77

    :catchall_76
    move-exception v5

    :cond_77
    :goto_77
    goto :goto_3e

    :cond_78
    goto :goto_7a

    :catchall_79
    move-exception v0

    :goto_7a
    nop

    const-string v0, "unica_apply_spoof_changes"

    const-string v2, "Apply Spoof Changes"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->getStringResource(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private buildHeader()Landroid/view/View;
    .locals 10

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0x38

    invoke-direct {p0, v2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v3, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mBackgroundColor:I

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const-string v4, "ic_arrow_back"

    const v5, 0x1080025

    invoke-direct {p0, v4, v5}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->getDrawableResource(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v4}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v4}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v4}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v8

    invoke-virtual {v3, v5, v6, v7, v8}, Landroid/widget/ImageView;->setPadding(IIII)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x30

    invoke-direct {p0, v6}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v6}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v8

    invoke-direct {v5, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$1;

    invoke-direct {v5, p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$1;-><init>(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)V

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v7, "unica_selected_applications_title"

    const-string v8, "Selected Applications"

    invoke-direct {p0, v7, v8}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->getStringResource(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v7, 0x2

    const/high16 v8, 0x41a00000    # 20.0f

    invoke-virtual {v5, v7, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    iget v7, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mTextColor:I

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v1, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-direct {p0, v2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v1

    iput v1, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const-string v2, "ic_homepage_search"

    const v7, 0x108004f

    invoke-direct {p0, v2, v7}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->getDrawableResource(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-direct {p0, v4}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v4}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v4}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v4}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v9

    invoke-virtual {v1, v2, v7, v8, v9}, Landroid/widget/ImageView;->setPadding(IIII)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v6}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v6}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v8

    invoke-direct {v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$2;

    invoke-direct {v2, p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$2;-><init>(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iput-object v1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mSearchButton:Landroid/view/View;

    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const-string v7, "ic_more"

    const v8, 0x1080045

    invoke-direct {p0, v7, v8}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->getDrawableResource(Ljava/lang/String;I)I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/widget/ImageView;->setImageResource(I)V

    sget-object v7, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-direct {p0, v4}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v4}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v4}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v4}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v4

    invoke-virtual {v2, v7, v8, v9, v4}, Landroid/widget/ImageView;->setPadding(IIII)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v6}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v6}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v6

    invoke-direct {v4, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$3;

    invoke-direct {v4, p0, v2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$3;-><init>(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;Landroid/widget/ImageView;)V

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private buildSearchContainer()Landroid/view/View;
    .locals 7

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget v2, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mBackgroundColor:I

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/16 v2, 0x14

    invoke-direct {p0, v2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v2

    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v0, v3, v6, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mSearchInput:Landroid/widget/EditText;

    iget-object v2, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mSearchInput:Landroid/widget/EditText;

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    iget-object v2, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mSearchInput:Landroid/widget/EditText;

    const v3, 0x104000c

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHint(I)V

    iget-object v2, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mSearchInput:Landroid/widget/EditText;

    const/4 v3, 0x2

    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {v2, v3, v4}, Landroid/widget/EditText;->setTextSize(IF)V

    iget-object v2, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mSearchInput:Landroid/widget/EditText;

    iget v3, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mTextColor:I

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setTextColor(I)V

    iget-object v2, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mSearchInput:Landroid/widget/EditText;

    iget v3, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mSecondaryTextColor:I

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHintTextColor(I)V

    iget-object v2, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mSearchInput:Landroid/widget/EditText;

    new-instance v3, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$4;

    invoke-direct {v3, p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$4;-><init>(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    iget-object v2, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mSearchInput:Landroid/widget/EditText;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iget v3, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mDividerColor:I

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->dp(I)I

    move-result v1

    invoke-direct {v3, v5, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mSearchContainer:Landroid/view/View;

    return-object v0
.end method

.method private dp(I)I
    .locals 1

    int-to-float p1, p1

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->getResources()Landroid/content/res/Resources;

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

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_11

    move p2, p1

    :cond_11
    return p2
.end method

.method private getStringResource(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_14

    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    :cond_14
    return-object p2
.end method

.method private loadApplications()V
    .locals 6

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    nop

    :try_start_6
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_13
    :goto_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_55

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ApplicationInfo;

    if-eqz v2, :cond_13

    iget-object v3, v2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;
    :try_end_23
    .catchall {:try_start_6 .. :try_end_23} :catchall_56

    if-nez v3, :cond_26

    goto :goto_13

    :cond_26
    nop

    const/4 v3, 0x0

    :try_start_28
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v4

    if-eqz v4, :cond_3c

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-lez v5, :cond_3c

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_3c
    .catchall {:try_start_28 .. :try_end_3c} :catchall_3d

    :cond_3c
    goto :goto_3e

    :catchall_3d
    move-exception v4

    :goto_3e
    if-eqz v3, :cond_46

    :try_start_40
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_48

    :cond_46
    iget-object v3, v2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    :cond_48
    iget-object v4, v2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    new-instance v5, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-direct {v5, v3, v2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_54
    .catchall {:try_start_40 .. :try_end_54} :catchall_56

    goto :goto_13

    :cond_55
    goto :goto_57

    :catchall_56
    move-exception v1

    :goto_57
    iget-object v1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mAllApps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    iget-object v1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mAllApps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-static {}, Ljava/text/Collator;->getInstance()Ljava/text/Collator;

    move-result-object v0

    iget-object v1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mAllApps:Ljava/util/List;

    new-instance v2, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$5;

    invoke-direct {v2, p0, v0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$5;-><init>(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;Ljava/text/Collator;)V

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mFilteredApps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mFilteredApps:Ljava/util/List;

    iget-object v1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mAllApps:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method private showOverflowMenu(Landroid/view/View;)V
    .locals 4

    new-instance v0, Landroid/widget/PopupMenu;

    invoke-direct {v0, p0, p1}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p1

    const-string v1, "unica_apply_spoof_changes"

    const-string v2, "Apply Spoof Changes"

    invoke-direct {p0, v1, v2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->getStringResource(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-interface {p1, v2, v3, v2, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    new-instance p1, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$6;

    invoke-direct {p1, p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$6;-><init>(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)V

    invoke-virtual {v0, p1}, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V

    invoke-virtual {v0}, Landroid/widget/PopupMenu;->show()V

    return-void
.end method

.method private toggleSearch()V
    .locals 3

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mSearchContainer:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_1a

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mSearchContainer:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mSearchInput:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-direct {p0, v1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->applyFilter(Ljava/lang/String;)V

    goto :goto_2d

    :cond_1a
    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mSearchContainer:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mSearchInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mSearchInput:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-direct {p0, v1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->applyFilter(Ljava/lang/String;)V

    :goto_2d
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p1, p1, 0x30

    const/16 v0, 0x20

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p1, v0, :cond_17

    move p1, v2

    goto :goto_18

    :cond_17
    move p1, v1

    :goto_18
    const/high16 v0, -0x1000000

    const/4 v3, -0x1

    if-eqz p1, :cond_1f

    move v4, v0

    goto :goto_20

    :cond_1f
    move v4, v3

    :goto_20
    iput v4, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mBackgroundColor:I

    if-eqz p1, :cond_25

    move v0, v3

    :cond_25
    iput v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mTextColor:I

    if-eqz p1, :cond_2d

    const v0, -0x5e5e5a

    goto :goto_30

    :cond_2d
    const v0, -0x939390

    :goto_30
    iput v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mSecondaryTextColor:I

    if-eqz p1, :cond_38

    const p1, -0xd3d3d2

    goto :goto_3b

    :cond_38
    const p1, -0x2e2e2a

    :goto_3b
    iput p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mDividerColor:I

    const-string p1, "ic_check_circle_filled_24dp"

    const v0, 0x1080010

    invoke-direct {p0, p1, v0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->getDrawableResource(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mCheckedDrawable:I

    const-string p1, "ic_circle_outline_24dp"

    const v0, 0x108000f

    invoke-direct {p0, p1, v0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->getDrawableResource(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mUncheckedDrawable:I

    new-instance p1, Landroid/util/TypedValue;

    invoke-direct {p1}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    const v4, 0x101030e

    invoke-virtual {v0, v4, p1, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v0

    if-eqz v0, :cond_69

    iget p1, p1, Landroid/util/TypedValue;->resourceId:I

    iput p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mSelectableBackground:I

    :cond_69
    invoke-static {p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsStore;->getSelectedPackages(Landroid/content/Context;)Ljava/util/LinkedHashSet;

    move-result-object p1

    iput-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mSelectedPackages:Ljava/util/LinkedHashSet;

    invoke-direct {p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->loadApplications()V

    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mBackgroundColor:I

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setFitsSystemWindows(Z)V

    invoke-direct {p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->buildHeader()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {p0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->buildSearchContainer()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/ListView;

    invoke-direct {v0, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mListView:Landroid/widget/ListView;

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mListView:Landroid/widget/ListView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mListView:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDividerHeight(I)V

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mListView:Landroid/widget/ListView;

    iget v4, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mBackgroundColor:I

    invoke-virtual {v0, v4}, Landroid/widget/ListView;->setBackgroundColor(I)V

    new-instance v0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;

    invoke-direct {v0, p0, v2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;-><init>(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$1;)V

    iput-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mAdapter:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mListView:Landroid/widget/ListView;

    iget-object v2, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mAdapter:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->mListView:Landroid/widget/ListView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->setContentView(Landroid/view/View;)V

    return-void
.end method
