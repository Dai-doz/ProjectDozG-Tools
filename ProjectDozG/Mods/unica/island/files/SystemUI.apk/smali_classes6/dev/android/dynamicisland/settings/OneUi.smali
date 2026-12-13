.class final Ldev/android/dynamicisland/settings/OneUi;
.super Ljava/lang/Object;
.source "OneUi.java"


# instance fields
.field final accent:I

.field final background:I

.field final cardColor:I

.field private final ctx:Landroid/content/Context;

.field final dark:Z

.field private final density:F

.field final divider:I

.field final good:I

.field final muted:I

.field final textColor:I

.field final warn:I


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 7

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Ldev/android/dynamicisland/settings/OneUi;->ctx:Landroid/content/Context;

    .line 45
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Ldev/android/dynamicisland/settings/OneUi;->density:F

    .line 46
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_25

    move v0, v2

    goto :goto_26

    :cond_25
    move v0, v3

    :goto_26
    iput-boolean v0, p0, Ldev/android/dynamicisland/settings/OneUi;->dark:Z

    .line 47
    iget-boolean v0, p0, Ldev/android/dynamicisland/settings/OneUi;->dark:Z

    if-eqz v0, :cond_2f

    const/high16 v0, -0x1000000

    goto :goto_32

    :cond_2f
    const v0, -0xc0c0a

    :goto_32
    iput v0, p0, Ldev/android/dynamicisland/settings/OneUi;->background:I

    .line 48
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "unica_settings_bg_transparency_enabled"

    invoke-static {v0, v1, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_41

    move v3, v2

    .line 49
    :cond_41
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "unica_settings_bg_transparency_level"

    const/16 v4, 0x46

    invoke-static {v0, v1, v4}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/16 v1, 0x64

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 50
    const/16 v4, 0xff

    if-eqz v3, :cond_65

    sub-int/2addr v1, v0

    mul-int/2addr v1, v4

    int-to-float v0, v1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 51
    :cond_65
    iget-boolean v0, p0, Ldev/android/dynamicisland/settings/OneUi;->dark:Z

    if-eqz v0, :cond_6d

    const v0, 0x171719

    goto :goto_70

    :cond_6d
    const v0, 0xffffff

    :goto_70
    shl-int/lit8 v1, v4, 0x18

    or-int/2addr v0, v1

    iput v0, p0, Ldev/android/dynamicisland/settings/OneUi;->cardColor:I

    .line 52
    iget-boolean v0, p0, Ldev/android/dynamicisland/settings/OneUi;->dark:Z

    if-eqz v0, :cond_7d

    const v0, -0x50506

    goto :goto_80

    :cond_7d
    const v0, -0xeeeeec

    :goto_80
    iput v0, p0, Ldev/android/dynamicisland/settings/OneUi;->textColor:I

    .line 53
    iget-boolean v0, p0, Ldev/android/dynamicisland/settings/OneUi;->dark:Z

    if-eqz v0, :cond_8a

    const v0, -0x65655e

    goto :goto_8d

    :cond_8a
    const v0, -0x8a8a83

    :goto_8d
    iput v0, p0, Ldev/android/dynamicisland/settings/OneUi;->muted:I

    .line 54
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 55
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v3, 0x1010435

    invoke-virtual {v1, v3, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 56
    iget v1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz v1, :cond_a9

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getColor(I)I

    move-result p1

    goto :goto_ab

    :cond_a9
    iget p1, v0, Landroid/util/TypedValue;->data:I

    :goto_ab
    iput p1, p0, Ldev/android/dynamicisland/settings/OneUi;->accent:I

    .line 57
    iget-boolean p1, p0, Ldev/android/dynamicisland/settings/OneUi;->dark:Z

    if-eqz p1, :cond_b5

    const p1, -0xd9d9d6    # -2.2085E38f

    goto :goto_b8

    :cond_b5
    const p1, -0x131310

    :goto_b8
    iput p1, p0, Ldev/android/dynamicisland/settings/OneUi;->divider:I

    .line 58
    iget-boolean p1, p0, Ldev/android/dynamicisland/settings/OneUi;->dark:Z

    if-eqz p1, :cond_c2

    const p1, -0xb02e75

    goto :goto_c5

    :cond_c2
    const p1, -0xe561a6

    :goto_c5
    iput p1, p0, Ldev/android/dynamicisland/settings/OneUi;->good:I

    .line 59
    iget-boolean p1, p0, Ldev/android/dynamicisland/settings/OneUi;->dark:Z

    if-eqz p1, :cond_ce

    const/16 p1, -0x4bb1

    goto :goto_d1

    :cond_ce
    const p1, -0x268600

    :goto_d1
    iput p1, p0, Ldev/android/dynamicisland/settings/OneUi;->warn:I

    .line 60
    return-void
.end method

.method private box(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/Runnable;Z)Landroid/widget/LinearLayout;
    .registers 13

    .line 182
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/OneUi;->separator(Landroid/widget/LinearLayout;)V

    .line 183
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/OneUi;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 184
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 185
    const/16 v2, 0x16

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v2

    const/16 v3, 0xe

    invoke-virtual {p0, v3}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v4

    invoke-virtual {p0, v1}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v1

    invoke-virtual {p0, v3}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v5

    invoke-virtual {v0, v2, v4, v1, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 186
    const/16 v1, 0x40

    invoke-virtual {p0, v1}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 187
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/OneUi;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 188
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 189
    const/16 v2, 0x11

    iget v4, p0, Ldev/android/dynamicisland/settings/OneUi;->textColor:I

    invoke-virtual {p0, p2, v2, v4}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 190
    if-nez p3, :cond_4a

    const-string p2, ""

    goto :goto_4b

    :cond_4a
    move-object p2, p3

    :goto_4b
    invoke-virtual {p0, p2, v3, p4}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p2

    .line 191
    const/4 p4, 0x2

    invoke-virtual {p0, p4}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result p4

    const/16 v2, 0x8

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p2, v4, p4, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 192
    const/4 p4, 0x5

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 193
    sget-object p4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 194
    if-eqz p3, :cond_6f

    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result p3

    if-nez p3, :cond_72

    .line 195
    :cond_6f
    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 197
    :cond_72
    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 198
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x3f800000    # 1.0f

    const/4 p4, -0x2

    invoke-direct {p2, v4, p4, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 199
    if-eqz p6, :cond_8f

    .line 200
    const/16 p2, 0x1a

    iget p3, p0, Ldev/android/dynamicisland/settings/OneUi;->muted:I

    const-string p6, "\u203a"

    invoke-virtual {p0, p6, p2, p3}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p2

    .line 201
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 203
    :cond_8f
    if-eqz p5, :cond_a0

    .line 204
    invoke-direct {p0}, Ldev/android/dynamicisland/settings/OneUi;->ripple()Landroid/graphics/drawable/RippleDrawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 205
    new-instance p2, Ldev/android/dynamicisland/settings/OneUi$1;

    invoke-direct {p2, p5}, Ldev/android/dynamicisland/settings/OneUi$1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 207
    :cond_a0
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    return-object v0
.end method

.method static clear(Landroid/widget/LinearLayout;)V
    .registers 1

    .line 293
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 294
    return-void
.end method

.method static synthetic lambda$backButton$0(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 108
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$box$1(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 205
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$ruleRow$3(Ljava/util/function/Consumer;Landroid/widget/CompoundButton;Z)V
    .registers 3

    .line 255
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$switchRow$2(Landroid/widget/Switch;Ljava/util/List;Landroid/view/View;)V
    .registers 4

    .line 225
    invoke-virtual {p0}, Landroid/widget/Switch;->isChecked()Z

    move-result p2

    xor-int/lit8 p2, p2, 0x1

    invoke-virtual {p0, p2}, Landroid/widget/Switch;->setChecked(Z)V

    .line 226
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_25

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/function/Consumer;

    .line 227
    invoke-virtual {p0}, Landroid/widget/Switch;->isChecked()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 228
    goto :goto_d

    .line 229
    :cond_25
    return-void
.end method

.method static listen(Landroid/widget/Switch;Ljava/util/function/Consumer;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/Switch;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 236
    invoke-virtual {p0}, Landroid/widget/Switch;->getTag()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 237
    return-void
.end method

.method private ripple()Landroid/graphics/drawable/RippleDrawable;
    .registers 5

    .line 84
    new-instance v0, Landroid/graphics/drawable/RippleDrawable;

    const v1, 0x1f808080

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    const/4 v2, -0x1

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Ldev/android/dynamicisland/settings/OneUi;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3, v2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method static rowOf(Landroid/widget/Switch;)Landroid/view/View;
    .registers 1

    .line 298
    invoke-virtual {p0}, Landroid/widget/Switch;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    return-object p0
.end method

.method private separator(Landroid/widget/LinearLayout;)V
    .registers 6

    .line 169
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-nez v0, :cond_7

    .line 170
    return-void

    .line 172
    :cond_7
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/OneUi;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 173
    iget v1, p0, Ldev/android/dynamicisland/settings/OneUi;->divider:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 174
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 175
    const/16 v2, 0x16

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 176
    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 177
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    return-void
.end method

.method static varargs setDependentsEnabled(Z[Landroid/view/View;)V
    .registers 6

    .line 321
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_17

    aget-object v2, p1, v1

    .line 322
    if-eqz p0, :cond_b

    const/high16 v3, 0x3f800000    # 1.0f

    goto :goto_e

    :cond_b
    const v3, 0x3ecccccd    # 0.4f

    :goto_e
    invoke-virtual {v2, v3}, Landroid/view/View;->setAlpha(F)V

    .line 323
    invoke-static {v2, p0}, Ldev/android/dynamicisland/settings/OneUi;->setEnabledDeep(Landroid/view/View;Z)V

    .line 321
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 325
    :cond_17
    return-void
.end method

.method private static setEnabledDeep(Landroid/view/View;Z)V
    .registers 4

    .line 328
    invoke-virtual {p0, p1}, Landroid/view/View;->setEnabled(Z)V

    .line 329
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1a

    .line 330
    check-cast p0, Landroid/view/ViewGroup;

    .line 331
    const/4 v0, 0x0

    :goto_a
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1a

    .line 332
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Ldev/android/dynamicisland/settings/OneUi;->setEnabledDeep(Landroid/view/View;Z)V

    .line 331
    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    .line 335
    :cond_1a
    return-void
.end method


# virtual methods
.method actionRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .registers 12

    .line 315
    iget v4, p0, Ldev/android/dynamicisland/settings/OneUi;->muted:I

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v6}, Ldev/android/dynamicisland/settings/OneUi;->box(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/Runnable;Z)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 316
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    return-object p1
.end method

.method backButton(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .registers 7

    .line 104
    const/16 v0, 0x22

    iget v1, p0, Ldev/android/dynamicisland/settings/OneUi;->textColor:I

    const-string v2, "\u2039"

    invoke-virtual {p0, v2, v0, v1}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v0

    .line 105
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 106
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 107
    invoke-direct {p0}, Ldev/android/dynamicisland/settings/OneUi;->ripple()Landroid/graphics/drawable/RippleDrawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 108
    new-instance p2, Ldev/android/dynamicisland/settings/OneUi$3;

    invoke-direct {p2, p3}, Ldev/android/dynamicisland/settings/OneUi$3;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 109
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 p3, 0x30

    invoke-virtual {p0, p3}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v1

    invoke-virtual {p0, p3}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result p3

    invoke-direct {p2, v1, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 110
    const/16 p3, 0x8

    invoke-virtual {p0, p3}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 111
    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 112
    return-object v0
.end method

.method card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    .registers 6

    .line 151
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/OneUi;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 152
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 153
    iget v2, p0, Ldev/android/dynamicisland/settings/OneUi;->cardColor:I

    const/16 v3, 0x1a

    invoke-virtual {p0, v3}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v3

    invoke-virtual {p0, v2, v3}, Ldev/android/dynamicisland/settings/OneUi;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 154
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClipToOutline(Z)V

    .line 155
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 156
    const/16 v2, 0xa

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 157
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 158
    return-object v0
.end method

.method category(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V
    .registers 7

    .line 144
    const/16 v0, 0xe

    iget v1, p0, Ldev/android/dynamicisland/settings/OneUi;->accent:I

    invoke-virtual {p0, p2, v0, v1}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p2

    .line 145
    const-string v0, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 146
    const/16 v0, 0x16

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v0

    const/16 v2, 0x1a

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v2

    const/4 v3, 0x2

    invoke-virtual {p0, v3}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v3

    invoke-virtual {p2, v0, v2, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 147
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 148
    return-void
.end method

.method dp(I)I
    .registers 3

    .line 63
    int-to-float p1, p1

    iget v0, p0, Ldev/android/dynamicisland/settings/OneUi;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method hero(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    .registers 11

    .line 117
    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/settings/OneUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 118
    const/16 v0, 0x14

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v1

    const/16 v2, 0x12

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v3

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v4

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v5

    invoke-virtual {p1, v1, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 119
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, p0, Ldev/android/dynamicisland/settings/OneUi;->ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 120
    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 121
    new-instance v3, Landroid/view/View;

    iget-object v4, p0, Ldev/android/dynamicisland/settings/OneUi;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 122
    iget v4, p0, Ldev/android/dynamicisland/settings/OneUi;->muted:I

    const/4 v5, 0x6

    invoke-virtual {p0, v5}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v6

    invoke-virtual {p0, v4, v6}, Ldev/android/dynamicisland/settings/OneUi;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 123
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0xa

    invoke-virtual {p0, v6}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v7

    invoke-virtual {p0, v6}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v8

    invoke-direct {v4, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    iget v3, p0, Ldev/android/dynamicisland/settings/OneUi;->textColor:I

    const-string v4, ""

    invoke-virtual {p0, v4, v2, v3}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v2

    .line 125
    const-string v3, "sans-serif-medium"

    const/4 v7, 0x0

    invoke-static {v3, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 126
    invoke-virtual {p0, v6}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v3

    invoke-virtual {v2, v3, v7, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 127
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 128
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 129
    const/16 v1, 0xd

    iget v2, p0, Ldev/android/dynamicisland/settings/OneUi;->muted:I

    invoke-virtual {p0, v4, v1, v2}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v1

    .line 130
    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v0

    invoke-virtual {p0, v5}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v2

    invoke-virtual {v1, v0, v2, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 131
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 132
    return-object p1
.end method

.method inputRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZ)Landroid/widget/EditText;
    .registers 12

    .line 262
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/settings/OneUi;->separator(Landroid/widget/LinearLayout;)V

    .line 263
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/OneUi;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 264
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 265
    const/16 v1, 0x16

    invoke-virtual {p0, v1}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v2

    const/16 v3, 0xe

    invoke-virtual {p0, v3}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v4

    invoke-virtual {p0, v1}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v1

    invoke-virtual {p0, v3}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v5

    invoke-virtual {v0, v2, v4, v1, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 266
    const/16 v1, 0x40

    invoke-virtual {p0, v1}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 267
    iget v1, p0, Ldev/android/dynamicisland/settings/OneUi;->accent:I

    invoke-virtual {p0, p2, v3, v1}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p2

    .line 268
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 269
    new-instance p2, Landroid/widget/EditText;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/OneUi;->ctx:Landroid/content/Context;

    invoke-direct {p2, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 270
    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 271
    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p2, v2, v1, v2, v2}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 272
    const/high16 v1, 0x41880000    # 17.0f

    invoke-virtual {p2, v1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 273
    iget v1, p0, Ldev/android/dynamicisland/settings/OneUi;->textColor:I

    invoke-virtual {p2, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 274
    iget v1, p0, Ldev/android/dynamicisland/settings/OneUi;->muted:I

    invoke-virtual {p2, v1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 275
    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 276
    xor-int/lit8 p3, p4, 0x1

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 277
    nop

    .line 278
    if-eqz p4, :cond_67

    const/high16 v2, 0x20000

    :cond_67
    const p3, 0x80001

    or-int/2addr p3, v2

    .line 277
    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setInputType(I)V

    .line 279
    if-eqz p4, :cond_79

    .line 280
    const/4 p3, 0x2

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setMinLines(I)V

    .line 281
    const/16 p3, 0x30

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setGravity(I)V

    .line 283
    :cond_79
    if-eqz p5, :cond_80

    .line 284
    sget-object p3, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 286
    :cond_80
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p4, -0x1

    const/4 p5, -0x2

    invoke-direct {p3, p4, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 287
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, p4, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 288
    return-object p2
.end method

.method linkRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .registers 12

    .line 309
    iget v4, p0, Ldev/android/dynamicisland/settings/OneUi;->muted:I

    const/4 v6, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v6}, Ldev/android/dynamicisland/settings/OneUi;->box(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/Runnable;Z)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 310
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    return-object p1
.end method

.method note(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;)V
    .registers 7

    .line 162
    const/16 v0, 0xd

    iget v1, p0, Ldev/android/dynamicisland/settings/OneUi;->muted:I

    invoke-virtual {p0, p2, v0, v1}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p2

    .line 163
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p2, v0, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 164
    const/16 v0, 0x16

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v1

    const/16 v2, 0xa

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v2

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v0

    const/4 v3, 0x0

    invoke-virtual {p2, v1, v2, v0, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 165
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 166
    return-void
.end method

.method round(II)Landroid/graphics/drawable/GradientDrawable;
    .registers 4

    .line 77
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 78
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 79
    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 80
    return-object v0
.end method

.method ruleRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZLjava/util/function/Consumer;Ljava/lang/Runnable;)Landroid/widget/Switch;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/CharSequence;",
            "Z",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;",
            "Ljava/lang/Runnable;",
            ")",
            "Landroid/widget/Switch;"
        }
    .end annotation

    .line 245
    iget v4, p0, Ldev/android/dynamicisland/settings/OneUi;->muted:I

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p6

    invoke-direct/range {v0 .. v6}, Ldev/android/dynamicisland/settings/OneUi;->box(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/Runnable;Z)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 246
    new-instance p2, Landroid/view/View;

    iget-object p3, p0, Ldev/android/dynamicisland/settings/OneUi;->ctx:Landroid/content/Context;

    invoke-direct {p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 247
    iget p3, p0, Ldev/android/dynamicisland/settings/OneUi;->divider:I

    invoke-virtual {p2, p3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 248
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p6, 0x1

    invoke-virtual {p0, p6}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    invoke-static {p6, v0}, Ljava/lang/Math;->max(II)I

    move-result p6

    const/16 v0, 0x20

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v0

    invoke-direct {p3, p6, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 249
    const/4 p6, 0x4

    invoke-virtual {p0, p6}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result p6

    iput p6, p3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 250
    const/16 p6, 0xc

    invoke-virtual {p0, p6}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result p6

    iput p6, p3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 251
    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 252
    new-instance p2, Landroid/widget/Switch;

    iget-object p3, p0, Ldev/android/dynamicisland/settings/OneUi;->ctx:Landroid/content/Context;

    invoke-direct {p2, p3}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 253
    invoke-virtual {p2, v2}, Landroid/widget/Switch;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 254
    invoke-virtual {p2, p4}, Landroid/widget/Switch;->setChecked(Z)V

    .line 255
    new-instance p3, Ldev/android/dynamicisland/settings/OneUi$2;

    invoke-direct {p3, p5}, Ldev/android/dynamicisland/settings/OneUi$2;-><init>(Ljava/util/function/Consumer;)V

    invoke-virtual {p2, p3}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 256
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 257
    return-object p2
.end method

.method setHero(Landroid/widget/LinearLayout;ZLjava/lang/CharSequence;Ljava/lang/CharSequence;)V
    .registers 8

    .line 136
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 137
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz p2, :cond_10

    iget p2, p0, Ldev/android/dynamicisland/settings/OneUi;->good:I

    goto :goto_12

    :cond_10
    iget p2, p0, Ldev/android/dynamicisland/settings/OneUi;->warn:I

    :goto_12
    const/4 v2, 0x6

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v2

    invoke-virtual {p0, p2, v2}, Ldev/android/dynamicisland/settings/OneUi;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 138
    const/4 p2, 0x1

    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 139
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 140
    return-void
.end method

.method switchRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZLjava/util/function/Consumer;)Landroid/widget/Switch;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/CharSequence;",
            "Z",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)",
            "Landroid/widget/Switch;"
        }
    .end annotation

    .line 213
    iget v4, p0, Ldev/android/dynamicisland/settings/OneUi;->muted:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v6}, Ldev/android/dynamicisland/settings/OneUi;->box(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/Runnable;Z)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 214
    new-instance p2, Landroid/widget/Switch;

    iget-object p3, p0, Ldev/android/dynamicisland/settings/OneUi;->ctx:Landroid/content/Context;

    invoke-direct {p2, p3}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 215
    invoke-virtual {p2, v2}, Landroid/widget/Switch;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 216
    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/widget/Switch;->setClickable(Z)V

    .line 217
    invoke-virtual {p2, p3}, Landroid/widget/Switch;->setFocusable(Z)V

    .line 218
    invoke-virtual {p2, p4}, Landroid/widget/Switch;->setChecked(Z)V

    .line 219
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 220
    invoke-direct {p0}, Ldev/android/dynamicisland/settings/OneUi;->ripple()Landroid/graphics/drawable/RippleDrawable;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 221
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    .line 222
    invoke-interface {p3, p5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 223
    invoke-virtual {p2, p3}, Landroid/widget/Switch;->setTag(Ljava/lang/Object;)V

    .line 224
    new-instance p4, Ldev/android/dynamicisland/settings/OneUi$0;

    invoke-direct {p4, p2, p3}, Ldev/android/dynamicisland/settings/OneUi$0;-><init>(Landroid/widget/Switch;Ljava/util/List;)V

    invoke-virtual {p1, p4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 230
    return-object p2
.end method

.method text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;
    .registers 6

    .line 67
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/OneUi;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 68
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 70
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 72
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLineBreakWordStyle(I)V

    .line 73
    return-object v0
.end method

.method title(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V
    .registers 11

    .line 89
    iget v0, p0, Ldev/android/dynamicisland/settings/OneUi;->textColor:I

    const/16 v1, 0x20

    invoke-virtual {p0, p2, v1, v0}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p2

    .line 90
    const/16 v0, 0x11

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 91
    invoke-virtual {p0, p4}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result p4

    const/4 v2, 0x6

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p2, v3, p4, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 92
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v4, -0x2

    invoke-direct {p4, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    if-nez p3, :cond_29

    const-string p2, ""

    goto :goto_2a

    :cond_29
    move-object p2, p3

    :goto_2a
    const/16 p4, 0xe

    iget v5, p0, Ldev/android/dynamicisland/settings/OneUi;->muted:I

    invoke-virtual {p0, p2, p4, v5}, Ldev/android/dynamicisland/settings/OneUi;->text(Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p2

    .line 94
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 95
    const/16 p4, 0x18

    invoke-virtual {p0, p4}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v0

    invoke-virtual {p0, p4}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result p4

    if-nez p3, :cond_43

    const/16 v1, 0xc

    :cond_43
    invoke-virtual {p0, v1}, Ldev/android/dynamicisland/settings/OneUi;->dp(I)I

    move-result v1

    invoke-virtual {p2, v0, v3, p4, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 96
    if-nez p3, :cond_51

    .line 97
    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 99
    :cond_51
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    return-void
.end method

.method valueRow(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .registers 12

    .line 303
    iget v4, p0, Ldev/android/dynamicisland/settings/OneUi;->accent:I

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v6}, Ldev/android/dynamicisland/settings/OneUi;->box(Landroid/widget/LinearLayout;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/Runnable;Z)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 304
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    return-object p1
.end method
