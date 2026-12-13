.class final Ldev/android/dynamicisland/settings/PositionScreen;
.super Ljava/lang/Object;
.source "PositionScreen.java"


# static fields
.field private static final HEARTBEAT_MS:J = 0x7d0L

.field private static final PREVIEW_FILE_MS:J = 0x1b58L


# instance fields
.field private final activity:Ldev/android/dynamicisland/settings/SettingsActivity;

.field private final handler:Landroid/os/Handler;

.field private final heartbeat:Ljava/lang/Runnable;

.field private final live:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final prefs:Landroid/content/SharedPreferences;

.field private running:Z

.field private sampleLong:Z

.field private final ui:Ldev/android/dynamicisland/settings/OneUi;


# direct methods
.method public static synthetic $r8$lambda$Fj57kW-tQiG5CNk1pf3dr25YGP8(Ldev/android/dynamicisland/settings/PositionScreen;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/PositionScreen;->lambda$open$0(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$IpMOCi5Ouo7GjWil72mUP9lgBpY(Ldev/android/dynamicisland/settings/PositionScreen;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/PositionScreen;->lambda$open$2(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NmO9qh33a2ioKg4DoJCbAdnm_3M(Ldev/android/dynamicisland/settings/PositionScreen;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/PositionScreen;->lambda$open$6(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Rxc-2EkGgr8egNTAKoTzkCMeM9s(Ldev/android/dynamicisland/settings/PositionScreen;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/PositionScreen;->lambda$open$7(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$TznBRAxNsYxNe_VlWd7ESkTXtxE(Ldev/android/dynamicisland/settings/PositionScreen;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/PositionScreen;->lambda$open$3(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$UqGj9CQw7QGol6cRHvZLMVRSaUo(Ldev/android/dynamicisland/settings/PositionScreen;Ljava/lang/Boolean;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/PositionScreen;->lambda$open$4(Ljava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_eSAnXxHYr4iI0ou4hSt63kWzb0(Ldev/android/dynamicisland/settings/PositionScreen;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/PositionScreen;->lambda$open$5(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$c1iMoYesB1p4JqhjXq5v1JSMLy4(Ldev/android/dynamicisland/settings/PositionScreen;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/PositionScreen;->lambda$open$8()V

    return-void
.end method

.method public static synthetic $r8$lambda$xsH8drq2nezeQ77VGb3iyI5hHVs(Ldev/android/dynamicisland/settings/PositionScreen;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/PositionScreen;->lambda$open$1(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgethandler(Ldev/android/dynamicisland/settings/PositionScreen;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/settings/PositionScreen;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlive(Ldev/android/dynamicisland/settings/PositionScreen;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/settings/PositionScreen;->live:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetprefs(Ldev/android/dynamicisland/settings/PositionScreen;)Landroid/content/SharedPreferences;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/settings/PositionScreen;->prefs:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputsampleLong(Ldev/android/dynamicisland/settings/PositionScreen;Z)V
    .registers 2

    iput-boolean p1, p0, Ldev/android/dynamicisland/settings/PositionScreen;->sampleLong:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mdescribe(Ldev/android/dynamicisland/settings/PositionScreen;Ljava/lang/String;I)Ljava/lang/String;
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/settings/PositionScreen;->describe(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mlimitWidth(Ldev/android/dynamicisland/settings/PositionScreen;Ljava/lang/String;I)I
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/settings/PositionScreen;->limitWidth(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msend(Ldev/android/dynamicisland/settings/PositionScreen;Z)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/PositionScreen;->send(Z)V

    return-void
.end method

.method constructor <init>(Ldev/android/dynamicisland/settings/SettingsActivity;Ldev/android/dynamicisland/settings/OneUi;Landroid/content/SharedPreferences;)V
    .registers 6

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Ldev/android/dynamicisland/settings/PositionScreen;->handler:Landroid/os/Handler;

    .line 27
    new-instance v0, Ldev/android/dynamicisland/settings/PositionScreen$1;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/settings/PositionScreen$1;-><init>(Ldev/android/dynamicisland/settings/PositionScreen;)V

    iput-object v0, p0, Ldev/android/dynamicisland/settings/PositionScreen;->heartbeat:Ljava/lang/Runnable;

    .line 39
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/settings/PositionScreen;->live:Ljava/util/Map;

    .line 42
    iput-object p1, p0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    .line 43
    iput-object p2, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    .line 44
    iput-object p3, p0, Ldev/android/dynamicisland/settings/PositionScreen;->prefs:Landroid/content/SharedPreferences;

    .line 45
    return-void
.end method

.method private anchor()I
    .registers 4

    .line 48
    iget-object v0, p0, Ldev/android/dynamicisland/settings/PositionScreen;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "pill_anchor"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private choice(Landroid/widget/LinearLayout;IIZ)Landroid/widget/LinearLayout;
    .registers 13

    .line 263
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x1

    const/16 v3, 0x16

    if-lez v0, :cond_3e

    .line 264
    new-instance v0, Landroid/view/View;

    iget-object v4, p0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v0, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 265
    iget-object v4, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v4, v4, Ldev/android/dynamicisland/settings/OneUi;->divider:I

    invoke-virtual {v0, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 266
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v5, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v5, v2}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-direct {v4, v1, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 267
    iget-object v5, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v6, 0x46

    invoke-virtual {v5, v6}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 268
    iget-object v5, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v5, v3}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 269
    invoke-virtual {p1, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 271
    :cond_3e
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v4, p0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v0, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 272
    const/16 v4, 0x30

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 273
    iget-object v4, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v4, v3}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v4

    iget-object v5, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v6, 0x10

    invoke-virtual {v5, v6}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v5

    iget-object v7, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v7, v3}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v3

    iget-object v7, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v7, v6}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v6

    invoke-virtual {v0, v4, v5, v3, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 274
    new-instance v3, Landroid/widget/RadioButton;

    iget-object v4, p0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v3, v4}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 275
    invoke-virtual {v3, p4}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 276
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/RadioButton;->setClickable(Z)V

    .line 277
    invoke-virtual {v3, v4}, Landroid/widget/RadioButton;->setFocusable(Z)V

    .line 278
    iget-object v5, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    if-eqz p4, :cond_7f

    iget p4, v5, Ldev/android/dynamicisland/settings/OneUi;->accent:I

    goto :goto_81

    :cond_7f
    iget p4, v5, Ldev/android/dynamicisland/settings/OneUi;->muted:I

    :goto_81
    invoke-static {p4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p4

    invoke-virtual {v3, p4}, Landroid/widget/RadioButton;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 279
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v5, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v6, 0x28

    invoke-virtual {v5, v6}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v5

    iget-object v7, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v7, v6}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v6

    invoke-direct {p4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 280
    new-instance p4, Landroid/widget/LinearLayout;

    iget-object v3, p0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {p4, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 281
    invoke-virtual {p4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 282
    iget-object v2, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v3, 0xe

    invoke-virtual {v2, v3}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v2

    invoke-virtual {p4, v2, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 283
    iget-object v2, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v5, p0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v5, p2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    iget-object v5, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v5, v5, Ldev/android/dynamicisland/settings/OneUi;->textColor:I

    const/16 v6, 0x12

    invoke-virtual {v2, p2, v6, v5}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p4, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 284
    iget-object p2, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v2, p3}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object p3

    iget-object v2, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v2, v2, Ldev/android/dynamicisland/settings/OneUi;->muted:I

    invoke-virtual {p2, p3, v3, v2}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p2

    .line 285
    iget-object p3, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/4 v2, 0x4

    invoke-virtual {p3, v2}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result p3

    invoke-virtual {p2, v4, p3, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 286
    invoke-virtual {p4, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 287
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x3f800000    # 1.0f

    const/4 v2, -0x2

    invoke-direct {p2, v4, v2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p4, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 288
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 289
    return-object v0
.end method

.method private describe(Ljava/lang/String;I)Ljava/lang/String;
    .registers 8

    .line 252
    const-string v0, "pill_h_pct"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "+"

    const-string v2, ""

    if-eqz v0, :cond_33

    .line 253
    if-nez p2, :cond_17

    iget-object p1, p0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget p2, Ldev/android/dynamicisland/R$string;->size_normal:I

    invoke-virtual {p1, p2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_32

    :cond_17
    if-lez p2, :cond_1a

    goto :goto_1b

    :cond_1a
    move-object v1, v2

    :goto_1b
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " %"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_32
    return-object p1

    .line 255
    :cond_33
    const-string v0, "pill_min_w_dp"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v3, " dp"

    const-string v4, "pill_max_w_dp"

    if-nez v0, :cond_65

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    goto :goto_65

    .line 259
    :cond_46
    if-nez p2, :cond_4b

    const-string p1, "0 dp"

    goto :goto_64

    :cond_4b
    if-lez p2, :cond_4e

    goto :goto_4f

    :cond_4e
    move-object v1, v2

    :goto_4f
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_64
    return-object p1

    .line 256
    :cond_65
    :goto_65
    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_6f

    const/16 p1, 0x64

    goto :goto_70

    :cond_6f
    move p1, v0

    :goto_70
    if-ge p2, p1, :cond_73

    goto :goto_74

    :cond_73
    const/4 v0, 0x0

    .line 257
    :goto_74
    if-eqz v0, :cond_7f

    iget-object p1, p0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget p2, Ldev/android/dynamicisland/R$string;->size_auto:I

    invoke-virtual {p1, p2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_90

    :cond_7f
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_90
    return-object p1
.end method

.method private holeMode()I
    .registers 4

    .line 127
    iget-object v0, p0, Ldev/android/dynamicisland/settings/PositionScreen;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "hole_mode"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private synthetic lambda$open$0(Landroid/view/View;)V
    .registers 2

    .line 69
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/PositionScreen;->pick(I)V

    return-void
.end method

.method private synthetic lambda$open$1(Landroid/view/View;)V
    .registers 2

    .line 70
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/PositionScreen;->pick(I)V

    return-void
.end method

.method private synthetic lambda$open$2(Landroid/view/View;)V
    .registers 2

    .line 71
    const/4 p1, 0x2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/PositionScreen;->pick(I)V

    return-void
.end method

.method private synthetic lambda$open$3(Landroid/view/View;)V
    .registers 2

    .line 72
    const/4 p1, 0x3

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/PositionScreen;->pick(I)V

    return-void
.end method

.method private synthetic lambda$open$4(Ljava/lang/Boolean;)V
    .registers 4

    .line 86
    iget-object v0, p0, Ldev/android/dynamicisland/settings/PositionScreen;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "pill_keep_width"

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 87
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/PositionScreen;->send(Z)V

    .line 88
    return-void
.end method

.method private synthetic lambda$open$5(Landroid/view/View;)V
    .registers 2

    .line 95
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/PositionScreen;->pickHole(I)V

    return-void
.end method

.method private synthetic lambda$open$6(Landroid/view/View;)V
    .registers 2

    .line 96
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/PositionScreen;->pickHole(I)V

    return-void
.end method

.method private synthetic lambda$open$7(Landroid/view/View;)V
    .registers 2

    .line 97
    const/4 p1, 0x2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/PositionScreen;->pickHole(I)V

    return-void
.end method

.method private synthetic lambda$open$8()V
    .registers 5

    .line 107
    iget-object v0, p0, Ldev/android/dynamicisland/settings/PositionScreen;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "pill_anchor"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 108
    const-string v1, "pill_x_dp"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "pill_y_dp"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 109
    const-string v1, "hole_mode"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "hole_d_dp"

    const/16 v3, 0x16

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 110
    const-string v1, "hole_x_dp"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "hole_y_dp"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 111
    const-string v1, "pill_h_pct"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "pill_min_w_dp"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 112
    const-string v1, "pill_max_w_dp"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "pill_keep_width"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 113
    invoke-direct {p0}, Ldev/android/dynamicisland/settings/PositionScreen;->rebuild()V

    .line 114
    return-void
.end method

.method private limitWidth(Ljava/lang/String;I)I
    .registers 8

    .line 240
    const-string v0, "pill_min_w_dp"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const/16 v3, 0x64

    const-string v4, "pill_max_w_dp"

    if-eqz v1, :cond_28

    .line 241
    iget-object p1, p0, Ldev/android/dynamicisland/settings/PositionScreen;->live:Ljava/util/Map;

    invoke-interface {p1, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_21

    iget-object p1, p0, Ldev/android/dynamicisland/settings/PositionScreen;->live:Ljava/util/Map;

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 242
    :cond_21
    if-lt v2, v3, :cond_27

    invoke-static {p2, v2}, Ljava/lang/Math;->min(II)I

    move-result p2

    :cond_27
    return p2

    .line 244
    :cond_28
    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_49

    if-lt p2, v3, :cond_49

    .line 245
    iget-object p1, p0, Ldev/android/dynamicisland/settings/PositionScreen;->live:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_44

    iget-object p1, p0, Ldev/android/dynamicisland/settings/PositionScreen;->live:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 246
    :cond_44
    invoke-static {p2, v2}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1

    .line 248
    :cond_49
    return p2
.end method

.method private pick(I)V
    .registers 4

    .line 119
    invoke-direct {p0}, Ldev/android/dynamicisland/settings/PositionScreen;->anchor()I

    move-result v0

    if-eq v0, p1, :cond_1c

    .line 120
    iget-object v0, p0, Ldev/android/dynamicisland/settings/PositionScreen;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "pill_anchor"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 121
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/PositionScreen;->send(Z)V

    .line 122
    invoke-direct {p0}, Ldev/android/dynamicisland/settings/PositionScreen;->rebuild()V

    .line 124
    :cond_1c
    return-void
.end method

.method private pickHole(I)V
    .registers 4

    .line 131
    invoke-direct {p0}, Ldev/android/dynamicisland/settings/PositionScreen;->holeMode()I

    move-result v0

    if-eq v0, p1, :cond_1c

    .line 132
    iget-object v0, p0, Ldev/android/dynamicisland/settings/PositionScreen;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "hole_mode"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 133
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/PositionScreen;->send(Z)V

    .line 134
    invoke-direct {p0}, Ldev/android/dynamicisland/settings/PositionScreen;->rebuild()V

    .line 136
    :cond_1c
    return-void
.end method

.method private rebuild()V
    .registers 2

    .line 139
    iget-object v0, p0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v0}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 140
    invoke-virtual {p0}, Ldev/android/dynamicisland/settings/PositionScreen;->open()V

    .line 141
    return-void
.end method

.method private send(Z)V
    .registers 16

    .line 155
    const-string v0, "hole_y_dp"

    const-string v1, "hole_x_dp"

    const-string v2, "hole_d_dp"

    const-string v3, "pill_keep_width"

    const-string v4, "pill_max_w_dp"

    const-string v5, "pill_min_w_dp"

    const-string v6, "pill_h_pct"

    const-string v7, "pill_y_dp"

    const-string v8, "pill_x_dp"

    iget-object v9, p0, Ldev/android/dynamicisland/settings/PositionScreen;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    if-eqz p1, :cond_22

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    const-wide/16 v12, 0x1b58

    add-long/2addr v10, v12

    goto :goto_24

    :cond_22
    const-wide/16 v10, 0x0

    :goto_24
    const-string v12, "pill_preview_until"

    invoke-interface {v9, v12, v10, v11}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-interface {v9}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 157
    :try_start_2d
    new-instance v9, Landroid/content/Intent;

    const-string v10, "dev.android.dynamicisland.action.PILL_PREVIEW"

    invoke-direct {v9, v10}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 158
    const-string v10, "com.android.systemui"

    invoke-virtual {v9, v10}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 159
    const-string v10, "pill_anchor"

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/PositionScreen;->anchor()I

    move-result v11

    invoke-virtual {v9, v10, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 160
    const/4 v10, 0x0

    invoke-direct {p0, v8, v10}, Ldev/android/dynamicisland/settings/PositionScreen;->value(Ljava/lang/String;I)I

    move-result v11

    invoke-virtual {v9, v8, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 161
    invoke-direct {p0, v7, v10}, Ldev/android/dynamicisland/settings/PositionScreen;->value(Ljava/lang/String;I)I

    move-result v8

    invoke-virtual {v9, v7, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 162
    invoke-direct {p0, v6, v10}, Ldev/android/dynamicisland/settings/PositionScreen;->value(Ljava/lang/String;I)I

    move-result v7

    invoke-virtual {v9, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 163
    invoke-direct {p0, v5, v10}, Ldev/android/dynamicisland/settings/PositionScreen;->value(Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {v9, v5, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 164
    invoke-direct {p0, v4, v10}, Ldev/android/dynamicisland/settings/PositionScreen;->value(Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {v9, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 165
    iget-object v4, p0, Ldev/android/dynamicisland/settings/PositionScreen;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4, v3, v10}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    invoke-virtual {v9, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 166
    const-string v3, "hole_mode"

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/PositionScreen;->holeMode()I

    move-result v4

    invoke-virtual {v9, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 167
    const/16 v3, 0x16

    invoke-direct {p0, v2, v3}, Ldev/android/dynamicisland/settings/PositionScreen;->value(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v9, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 168
    invoke-direct {p0, v1, v10}, Ldev/android/dynamicisland/settings/PositionScreen;->value(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v9, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 169
    invoke-direct {p0, v0, v10}, Ldev/android/dynamicisland/settings/PositionScreen;->value(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v9, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 170
    const-string v0, "sample_long"

    iget-boolean v1, p0, Ldev/android/dynamicisland/settings/PositionScreen;->sampleLong:Z

    invoke-virtual {v9, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 171
    const-string v0, "active"

    invoke-virtual {v9, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 173
    invoke-static {}, Landroid/app/BroadcastOptions;->makeBasic()Landroid/app/BroadcastOptions;

    move-result-object p1

    .line 174
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/app/BroadcastOptions;->setShareIdentityEnabled(Z)Landroid/app/BroadcastOptions;

    .line 175
    iget-object v0, p0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {p1}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, v9, v1, p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_ad
    .catch Ljava/lang/RuntimeException; {:try_start_2d .. :try_end_ad} :catch_ae

    .line 178
    goto :goto_af

    .line 176
    :catch_ae
    move-exception p1

    .line 179
    :goto_af
    return-void
.end method

.method private slider(Landroid/widget/LinearLayout;IIILjava/lang/String;I)V
    .registers 15

    .line 183
    iget-object v0, p0, Ldev/android/dynamicisland/settings/PositionScreen;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0, p5, p6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p6

    .line 184
    iget-object v0, p0, Ldev/android/dynamicisland/settings/PositionScreen;->live:Ljava/util/Map;

    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, p5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 185
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, -0x1

    const/16 v3, 0x16

    if-lez v0, :cond_4b

    .line 186
    new-instance v0, Landroid/view/View;

    iget-object v4, p0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v0, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 187
    iget-object v4, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v4, v4, Ldev/android/dynamicisland/settings/OneUi;->divider:I

    invoke-virtual {v0, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 188
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v5, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v5, v1}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-direct {v4, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 189
    iget-object v5, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v5, v3}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 190
    iget-object v5, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v5, v3}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 191
    invoke-virtual {p1, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 193
    :cond_4b
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v4, p0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v0, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 194
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 195
    iget-object v1, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v1, v3}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v1

    iget-object v4, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v5, 0x10

    invoke-virtual {v4, v5}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v4

    iget-object v6, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v6, v3}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v3

    iget-object v6, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 v7, 0xa

    invoke-virtual {v6, v7}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v6

    invoke-virtual {v0, v1, v4, v3, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 196
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, p0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 197
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 198
    iget-object v3, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v4, p0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v4, p2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    iget-object v4, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v4, v4, Ldev/android/dynamicisland/settings/OneUi;->textColor:I

    const/16 v5, 0x12

    invoke-virtual {v3, p2, v5, v4}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x2

    invoke-direct {v3, v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 199
    iget-object p2, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-direct {p0, p5, p6}, Ldev/android/dynamicisland/settings/PositionScreen;->describe(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget v4, v4, Ldev/android/dynamicisland/settings/OneUi;->accent:I

    const/16 v5, 0xf

    invoke-virtual {p2, v3, v5, v4}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p2

    .line 200
    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 201
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v2, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 202
    new-instance v1, Landroid/widget/SeekBar;

    iget-object v3, p0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-direct {v1, v3}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 203
    sub-int/2addr p4, p3

    invoke-virtual {v1, p4}, Landroid/widget/SeekBar;->setMax(I)V

    .line 204
    sub-int/2addr p6, p3

    invoke-virtual {v1, p6}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 205
    iget-object p4, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget p4, p4, Ldev/android/dynamicisland/settings/OneUi;->accent:I

    invoke-static {p4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p4

    invoke-virtual {v1, p4}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 206
    iget-object p4, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget p4, p4, Ldev/android/dynamicisland/settings/OneUi;->accent:I

    invoke-static {p4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p4

    invoke-virtual {v1, p4}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 207
    new-instance p4, Ldev/android/dynamicisland/settings/PositionScreen$2;

    invoke-direct {p4, p0, p3, p5, p2}, Ldev/android/dynamicisland/settings/PositionScreen$2;-><init>(Ldev/android/dynamicisland/settings/PositionScreen;ILjava/lang/String;Landroid/widget/TextView;)V

    invoke-virtual {v1, p4}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 234
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object p3, p0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    const/16 p4, 0x28

    invoke-virtual {p3, p4}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result p3

    invoke-direct {p2, v2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 235
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v2, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 236
    return-void
.end method

.method private value(Ljava/lang/String;I)I
    .registers 4

    .line 52
    iget-object v0, p0, Ldev/android/dynamicisland/settings/PositionScreen;->live:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 53
    if-eqz v0, :cond_f

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_15

    :cond_f
    iget-object v0, p0, Ldev/android/dynamicisland/settings/PositionScreen;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    :goto_15
    return p1
.end method


# virtual methods
.method open()V
    .registers 18

    .line 57
    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    invoke-virtual {v1}, Ldev/android/dynamicisland/settings/SettingsActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v7

    .line 58
    iget-object v1, v0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    iget-object v2, v0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget v3, Ldev/android/dynamicisland/R$string;->pos_title:I

    invoke-virtual {v2, v3}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->subPage(Ljava/lang/CharSequence;)V

    .line 60
    iget-object v1, v0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v2, v0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget v3, Ldev/android/dynamicisland/R$string;->pos_live:I

    invoke-virtual {v2, v3}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v7, v2}, Ldev/android/dynamicisland/settings/OneUi;->note(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 61
    iget-object v1, v0, Ldev/android/dynamicisland/settings/PositionScreen;->live:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 62
    iget-object v1, v0, Ldev/android/dynamicisland/settings/PositionScreen;->handler:Landroid/os/Handler;

    iget-object v2, v0, Ldev/android/dynamicisland/settings/PositionScreen;->heartbeat:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 63
    const/4 v8, 0x1

    iput-boolean v8, v0, Ldev/android/dynamicisland/settings/PositionScreen;->running:Z

    .line 64
    iget-object v1, v0, Ldev/android/dynamicisland/settings/PositionScreen;->heartbeat:Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 66
    iget-object v1, v0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v2, v0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget v3, Ldev/android/dynamicisland/R$string;->pos_where:I

    invoke-virtual {v2, v3}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v7, v2}, Ldev/android/dynamicisland/settings/OneUi;->category(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 67
    iget-object v1, v0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v1, v7}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 68
    invoke-direct {v0}, Ldev/android/dynamicisland/settings/PositionScreen;->anchor()I

    move-result v2

    .line 69
    sget v3, Ldev/android/dynamicisland/R$string;->pos_auto:I

    sget v4, Ldev/android/dynamicisland/R$string;->pos_auto_desc:I

    const/4 v9, 0x0

    if-nez v2, :cond_56

    move v5, v8

    goto :goto_57

    :cond_56
    move v5, v9

    :goto_57
    invoke-direct {v0, v1, v3, v4, v5}, Ldev/android/dynamicisland/settings/PositionScreen;->choice(Landroid/widget/LinearLayout;IIZ)Landroid/widget/LinearLayout;

    move-result-object v3

    new-instance v4, Ldev/android/dynamicisland/settings/PositionScreen$0;

    invoke-direct {v4, v0}, Ldev/android/dynamicisland/settings/PositionScreen$0;-><init>(Ldev/android/dynamicisland/settings/PositionScreen;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 70
    sget v3, Ldev/android/dynamicisland/R$string;->pos_center:I

    sget v4, Ldev/android/dynamicisland/R$string;->pos_center_desc:I

    if-ne v2, v8, :cond_6b

    move v5, v8

    goto :goto_6c

    :cond_6b
    move v5, v9

    :goto_6c
    invoke-direct {v0, v1, v3, v4, v5}, Ldev/android/dynamicisland/settings/PositionScreen;->choice(Landroid/widget/LinearLayout;IIZ)Landroid/widget/LinearLayout;

    move-result-object v3

    new-instance v4, Ldev/android/dynamicisland/settings/PositionScreen$3;

    invoke-direct {v4, v0}, Ldev/android/dynamicisland/settings/PositionScreen$3;-><init>(Ldev/android/dynamicisland/settings/PositionScreen;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 71
    sget v3, Ldev/android/dynamicisland/R$string;->pos_left:I

    sget v4, Ldev/android/dynamicisland/R$string;->pos_left_desc:I

    const/4 v10, 0x2

    if-ne v2, v10, :cond_81

    move v5, v8

    goto :goto_82

    :cond_81
    move v5, v9

    :goto_82
    invoke-direct {v0, v1, v3, v4, v5}, Ldev/android/dynamicisland/settings/PositionScreen;->choice(Landroid/widget/LinearLayout;IIZ)Landroid/widget/LinearLayout;

    move-result-object v3

    new-instance v4, Ldev/android/dynamicisland/settings/PositionScreen$4;

    invoke-direct {v4, v0}, Ldev/android/dynamicisland/settings/PositionScreen$4;-><init>(Ldev/android/dynamicisland/settings/PositionScreen;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    sget v3, Ldev/android/dynamicisland/R$string;->pos_right:I

    sget v4, Ldev/android/dynamicisland/R$string;->pos_right_desc:I

    const/4 v5, 0x3

    if-ne v2, v5, :cond_97

    move v2, v8

    goto :goto_98

    :cond_97
    move v2, v9

    :goto_98
    invoke-direct {v0, v1, v3, v4, v2}, Ldev/android/dynamicisland/settings/PositionScreen;->choice(Landroid/widget/LinearLayout;IIZ)Landroid/widget/LinearLayout;

    move-result-object v1

    new-instance v2, Ldev/android/dynamicisland/settings/PositionScreen$5;

    invoke-direct {v2, v0}, Ldev/android/dynamicisland/settings/PositionScreen$5;-><init>(Ldev/android/dynamicisland/settings/PositionScreen;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 74
    iget-object v1, v0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v2, v0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget v3, Ldev/android/dynamicisland/R$string;->pos_shift:I

    invoke-virtual {v2, v3}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v7, v2}, Ldev/android/dynamicisland/settings/OneUi;->category(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 75
    iget-object v1, v0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v1, v7}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 76
    sget v2, Ldev/android/dynamicisland/R$string;->pos_shift_x:I

    const-string v5, "pill_x_dp"

    const/4 v6, 0x0

    const/16 v3, -0xa0

    const/16 v4, 0xa0

    invoke-direct/range {v0 .. v6}, Ldev/android/dynamicisland/settings/PositionScreen;->slider(Landroid/widget/LinearLayout;IIILjava/lang/String;I)V

    .line 77
    sget v2, Ldev/android/dynamicisland/R$string;->pos_shift_y:I

    const-string v5, "pill_y_dp"

    const/16 v3, -0x10

    const/16 v4, 0x40

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Ldev/android/dynamicisland/settings/PositionScreen;->slider(Landroid/widget/LinearLayout;IIILjava/lang/String;I)V

    .line 79
    iget-object v1, v0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v2, v0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget v3, Ldev/android/dynamicisland/R$string;->size_title:I

    invoke-virtual {v2, v3}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v7, v2}, Ldev/android/dynamicisland/settings/OneUi;->category(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 80
    iget-object v1, v0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v1, v7}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 81
    sget v2, Ldev/android/dynamicisland/R$string;->size_height:I

    const-string v5, "pill_h_pct"

    const/16 v3, -0x14

    const/16 v4, 0x28

    invoke-direct/range {v0 .. v6}, Ldev/android/dynamicisland/settings/PositionScreen;->slider(Landroid/widget/LinearLayout;IIILjava/lang/String;I)V

    .line 82
    sget v2, Ldev/android/dynamicisland/R$string;->size_min:I

    const-string v5, "pill_min_w_dp"

    const/4 v3, 0x0

    const/16 v4, 0x1a4

    invoke-direct/range {v0 .. v6}, Ldev/android/dynamicisland/settings/PositionScreen;->slider(Landroid/widget/LinearLayout;IIILjava/lang/String;I)V

    .line 83
    sget v2, Ldev/android/dynamicisland/R$string;->size_max:I

    const-string v5, "pill_max_w_dp"

    invoke-direct/range {v0 .. v6}, Ldev/android/dynamicisland/settings/PositionScreen;->slider(Landroid/widget/LinearLayout;IIILjava/lang/String;I)V

    .line 84
    iget-object v11, v0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v2, v0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget v3, Ldev/android/dynamicisland/R$string;->size_keep:I

    invoke-virtual {v2, v3}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v13

    iget-object v2, v0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget v3, Ldev/android/dynamicisland/R$string;->size_keep_sum:I

    invoke-virtual {v2, v3}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v14

    iget-object v2, v0, Ldev/android/dynamicisland/settings/PositionScreen;->prefs:Landroid/content/SharedPreferences;

    .line 85
    const-string v3, "pill_keep_width"

    invoke-interface {v2, v3, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v15

    new-instance v2, Ldev/android/dynamicisland/settings/PositionScreen$6;

    invoke-direct {v2, v0}, Ldev/android/dynamicisland/settings/PositionScreen$6;-><init>(Ldev/android/dynamicisland/settings/PositionScreen;)V

    .line 84
    move-object v12, v1

    move-object/from16 v16, v2

    invoke-virtual/range {v11 .. v16}, Ldev/android/dynamicisland/settings/OneUi;->switchRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZLjava/util/function/Consumer;)Landroid/widget/Switch;

    .line 89
    iget-object v1, v0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v2, v0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget v3, Ldev/android/dynamicisland/R$string;->size_note:I

    invoke-virtual {v2, v3}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v7, v2}, Ldev/android/dynamicisland/settings/OneUi;->note(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 91
    iget-object v1, v0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v2, v0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget v3, Ldev/android/dynamicisland/R$string;->hole_title:I

    invoke-virtual {v2, v3}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v7, v2}, Ldev/android/dynamicisland/settings/OneUi;->category(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 92
    iget-object v1, v0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v2, v0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget v3, Ldev/android/dynamicisland/R$string;->hole_note:I

    invoke-virtual {v2, v3}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v7, v2}, Ldev/android/dynamicisland/settings/OneUi;->note(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 93
    iget-object v1, v0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v1, v7}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 94
    invoke-direct {v0}, Ldev/android/dynamicisland/settings/PositionScreen;->holeMode()I

    move-result v2

    .line 95
    sget v3, Ldev/android/dynamicisland/R$string;->hole_auto:I

    sget v4, Ldev/android/dynamicisland/R$string;->hole_auto_desc:I

    if-nez v2, :cond_15d

    move v5, v8

    goto :goto_15e

    :cond_15d
    move v5, v9

    :goto_15e
    invoke-direct {v0, v1, v3, v4, v5}, Ldev/android/dynamicisland/settings/PositionScreen;->choice(Landroid/widget/LinearLayout;IIZ)Landroid/widget/LinearLayout;

    move-result-object v3

    new-instance v4, Ldev/android/dynamicisland/settings/PositionScreen$7;

    invoke-direct {v4, v0}, Ldev/android/dynamicisland/settings/PositionScreen$7;-><init>(Ldev/android/dynamicisland/settings/PositionScreen;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 96
    sget v3, Ldev/android/dynamicisland/R$string;->hole_manual:I

    sget v4, Ldev/android/dynamicisland/R$string;->hole_manual_desc:I

    if-ne v2, v8, :cond_172

    move v5, v8

    goto :goto_173

    :cond_172
    move v5, v9

    :goto_173
    invoke-direct {v0, v1, v3, v4, v5}, Ldev/android/dynamicisland/settings/PositionScreen;->choice(Landroid/widget/LinearLayout;IIZ)Landroid/widget/LinearLayout;

    move-result-object v3

    new-instance v4, Ldev/android/dynamicisland/settings/PositionScreen$8;

    invoke-direct {v4, v0}, Ldev/android/dynamicisland/settings/PositionScreen$8;-><init>(Ldev/android/dynamicisland/settings/PositionScreen;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 97
    sget v3, Ldev/android/dynamicisland/R$string;->hole_none:I

    sget v4, Ldev/android/dynamicisland/R$string;->hole_none_desc:I

    if-ne v2, v10, :cond_186

    move v9, v8

    :cond_186
    invoke-direct {v0, v1, v3, v4, v9}, Ldev/android/dynamicisland/settings/PositionScreen;->choice(Landroid/widget/LinearLayout;IIZ)Landroid/widget/LinearLayout;

    move-result-object v1

    new-instance v3, Ldev/android/dynamicisland/settings/PositionScreen$9;

    invoke-direct {v3, v0}, Ldev/android/dynamicisland/settings/PositionScreen$9;-><init>(Ldev/android/dynamicisland/settings/PositionScreen;)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 98
    if-ne v2, v8, :cond_1bf

    .line 99
    iget-object v1, v0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v1, v7}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 100
    sget v2, Ldev/android/dynamicisland/R$string;->hole_size:I

    const-string v5, "hole_d_dp"

    const/16 v6, 0x16

    const/4 v3, 0x6

    const/16 v4, 0x3c

    invoke-direct/range {v0 .. v6}, Ldev/android/dynamicisland/settings/PositionScreen;->slider(Landroid/widget/LinearLayout;IIILjava/lang/String;I)V

    .line 101
    sget v2, Ldev/android/dynamicisland/R$string;->hole_x:I

    const-string v5, "hole_x_dp"

    const/4 v6, 0x0

    const/16 v3, -0xc8

    const/16 v4, 0xc8

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Ldev/android/dynamicisland/settings/PositionScreen;->slider(Landroid/widget/LinearLayout;IIILjava/lang/String;I)V

    .line 102
    sget v2, Ldev/android/dynamicisland/R$string;->hole_y:I

    const-string v5, "hole_y_dp"

    const/16 v3, -0x18

    const/16 v4, 0x30

    invoke-direct/range {v0 .. v6}, Ldev/android/dynamicisland/settings/PositionScreen;->slider(Landroid/widget/LinearLayout;IIILjava/lang/String;I)V

    .line 105
    :cond_1bf
    iget-object v1, v0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    invoke-virtual {v1, v7}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 106
    iget-object v2, v0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v3, v0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget v4, Ldev/android/dynamicisland/R$string;->pos_reset:I

    invoke-virtual {v3, v4}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget v5, Ldev/android/dynamicisland/R$string;->pos_reset_sum:I

    invoke-virtual {v4, v5}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ldev/android/dynamicisland/settings/PositionScreen$10;

    invoke-direct {v5, v0}, Ldev/android/dynamicisland/settings/PositionScreen$10;-><init>(Ldev/android/dynamicisland/settings/PositionScreen;)V

    invoke-virtual {v2, v1, v3, v4, v5}, Ldev/android/dynamicisland/settings/OneUi;->actionRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 115
    iget-object v1, v0, Ldev/android/dynamicisland/settings/PositionScreen;->ui:Ldev/android/dynamicisland/settings/OneUi;

    iget-object v0, v0, Ldev/android/dynamicisland/settings/PositionScreen;->activity:Ldev/android/dynamicisland/settings/SettingsActivity;

    sget v2, Ldev/android/dynamicisland/R$string;->pos_note:I

    invoke-virtual {v0, v2}, Ldev/android/dynamicisland/settings/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v7, v0}, Ldev/android/dynamicisland/settings/OneUi;->note(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V

    .line 116
    return-void
.end method

.method stop()V
    .registers 3

    .line 145
    iget-object v0, p0, Ldev/android/dynamicisland/settings/PositionScreen;->handler:Landroid/os/Handler;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/PositionScreen;->heartbeat:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 146
    iget-boolean v0, p0, Ldev/android/dynamicisland/settings/PositionScreen;->running:Z

    if-eqz v0, :cond_11

    .line 147
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/android/dynamicisland/settings/PositionScreen;->running:Z

    .line 148
    invoke-direct {p0, v0}, Ldev/android/dynamicisland/settings/PositionScreen;->send(Z)V

    .line 150
    :cond_11
    return-void
.end method
