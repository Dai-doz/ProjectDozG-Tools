.class public final Ldev/android/dynamicisland/island/window/StatusBarIconFader;
.super Ljava/lang/Object;
.source "StatusBarIconFader.java"


# static fields
.field private static final COVER_MARGIN_DP:F = 6.0f

.field private static final GROUP_IDS:[Ljava/lang/String;

.field private static final HYSTERESIS_DP:F = 4.0f

.field private static final IDS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final LEAF_IDS:[Ljava/lang/String;

.field private static final LIMIT_IDS:[Ljava/lang/String;

.field private static final NAMES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final PUSHED_GROUP_ID:Ljava/lang/String; = "notificationIcons"

.field private static final PUSH_MS:J = 0xdcL

.field private static final SYSTEM_UI:Ljava/lang/String; = "com.android.systemui"


# instance fields
.field private final candidates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final dateErasers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Ldev/android/dynamicisland/island/window/ClockDateEraser;",
            ">;"
        }
    .end annotation
.end field

.field private final density:F

.field private dirty:Z

.field private final fades:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Ldev/android/dynamicisland/island/window/IconAlphaFade;",
            ">;"
        }
    .end annotation
.end field

.field private final iconBounds:Landroid/graphics/RectF;

.field private final island:Landroid/graphics/RectF;

.field private islandActive:Z

.field private final layoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

.field private mobileLogged:Z

.field private overflowLimit:F

.field private pushTarget:F

.field private pushedRow:Landroid/view/ViewGroup;

.field private final screenPos:[I

.field private statusBar:Landroid/view/View;

.field private watched:Landroid/view/View;


# direct methods
.method public static synthetic $r8$lambda$GN0F014w9X7rc9igtZnA4JQOpog(Ldev/android/dynamicisland/island/window/StatusBarIconFader;)V
    .registers 1

    invoke-direct {p0}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->onStatusBarLayout()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 10

    .line 37
    const-string v0, "battery"

    const-string v1, "system_icons"

    const-string v2, "statusIcons"

    filled-new-array {v1, v2, v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->LIMIT_IDS:[Ljava/lang/String;

    .line 41
    const-string v8, "carrier_logo_container"

    const-string v9, "operator_name_frame"

    const-string v3, "clock"

    const-string v4, "battery"

    const-string v5, "networkSpeed"

    const-string v6, "knox_status_bar_custom_text_container"

    const-string v7, "user_switcher_container"

    filled-new-array/range {v3 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->LEAF_IDS:[Ljava/lang/String;

    .line 43
    const-string v0, "notificationIcons"

    filled-new-array {v0, v2, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->GROUP_IDS:[Ljava/lang/String;

    .line 45
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->IDS:Ljava/util/Map;

    .line 47
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->NAMES:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(F)V
    .registers 3

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->fades:Ljava/util/Map;

    .line 51
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->dateErasers:Ljava/util/Map;

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->candidates:Ljava/util/List;

    .line 54
    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->screenPos:[I

    .line 56
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->island:Landroid/graphics/RectF;

    .line 57
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->iconBounds:Landroid/graphics/RectF;

    .line 58
    new-instance v0, Ldev/android/dynamicisland/island/window/StatusBarIconFader$0;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/island/window/StatusBarIconFader$0;-><init>(Ldev/android/dynamicisland/island/window/StatusBarIconFader;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->layoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    .line 66
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->dirty:Z

    .line 71
    const v0, 0x7f7fffff    # Float.MAX_VALUE

    iput v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->overflowLimit:F

    .line 74
    iput p1, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->density:F

    .line 75
    return-void
.end method

.method private apply()V
    .registers 3

    .line 152
    :try_start_0
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->statusBar:Landroid/view/View;

    if-nez v0, :cond_5

    .line 153
    return-void

    .line 155
    :cond_5
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->dirty:Z

    if-eqz v0, :cond_c

    .line 156
    invoke-direct {p0}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->collect()V

    .line 158
    :cond_c
    invoke-direct {p0}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->updatePush()V

    .line 159
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->candidates:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 160
    invoke-direct {p0, v1}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->updateCandidate(Landroid/view/View;)V
    :try_end_24
    .catchall {:try_start_0 .. :try_end_24} :catchall_26

    .line 161
    goto :goto_15

    .line 165
    :cond_25
    goto :goto_2c

    .line 162
    :catchall_26
    move-exception v0

    .line 164
    const-string v1, "StatusBarIconFader.apply"

    invoke-static {v1, v0}, Ldev/android/dynamicisland/xposed/XLog;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 166
    :goto_2c
    return-void
.end method

.method private collect()V
    .registers 8

    .line 307
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->dirty:Z

    .line 308
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 309
    sget-object v2, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->LEAF_IDS:[Ljava/lang/String;

    array-length v3, v2

    move v4, v0

    :goto_c
    if-ge v4, v3, :cond_1e

    aget-object v5, v2, v4

    .line 310
    iget-object v6, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->statusBar:Landroid/view/View;

    invoke-static {v6, v5}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    .line 311
    if-eqz v5, :cond_1b

    .line 312
    invoke-interface {v1, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 309
    :cond_1b
    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    .line 315
    :cond_1e
    iget-object v2, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->statusBar:Landroid/view/View;

    const-string v3, "notificationIcons"

    invoke-static {v2, v3}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 316
    iget-object v3, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->pushedRow:Landroid/view/ViewGroup;

    if-eq v2, v3, :cond_37

    .line 317
    invoke-direct {p0}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->restoreRow()V

    .line 318
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_34

    check-cast v2, Landroid/view/ViewGroup;

    goto :goto_35

    :cond_34
    const/4 v2, 0x0

    :goto_35
    iput-object v2, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->pushedRow:Landroid/view/ViewGroup;

    .line 320
    :cond_37
    sget-object v2, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->GROUP_IDS:[Ljava/lang/String;

    array-length v3, v2

    :goto_3a
    if-ge v0, v3, :cond_50

    aget-object v4, v2, v0

    .line 321
    iget-object v5, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->statusBar:Landroid/view/View;

    invoke-static {v5, v4}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    .line 322
    instance-of v6, v5, Landroid/view/ViewGroup;

    if-eqz v6, :cond_4d

    .line 323
    check-cast v5, Landroid/view/ViewGroup;

    invoke-direct {p0, v4, v5, v1}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->collectGroupChildren(Ljava/lang/String;Landroid/view/ViewGroup;Ljava/util/Set;)V

    .line 320
    :cond_4d
    add-int/lit8 v0, v0, 0x1

    goto :goto_3a

    .line 326
    :cond_50
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->candidates:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_56
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 327
    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7a

    .line 328
    iget-object v3, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->fades:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/android/dynamicisland/island/window/IconAlphaFade;

    .line 329
    if-eqz v3, :cond_75

    .line 330
    invoke-virtual {v3}, Ldev/android/dynamicisland/island/window/IconAlphaFade;->cancel()V

    .line 332
    :cond_75
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Landroid/view/View;->setTransitionAlpha(F)V

    .line 334
    :cond_7a
    goto :goto_56

    .line 335
    :cond_7b
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->candidates:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 336
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->candidates:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 337
    return-void
.end method

.method private static collectGlyphs(Landroid/view/View;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 382
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_17

    .line 383
    check-cast p0, Landroid/view/ViewGroup;

    .line 384
    const/4 v0, 0x0

    :goto_7
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_25

    .line 385
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->collectGlyphs(Landroid/view/View;Ljava/util/List;)V

    .line 384
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 387
    :cond_17
    instance-of v0, p0, Landroid/widget/Space;

    if-nez v0, :cond_25

    invoke-interface {p1, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_25

    .line 388
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_26

    .line 387
    :cond_25
    nop

    .line 390
    :goto_26
    return-void
.end method

.method private collectGroupChildren(Ljava/lang/String;Landroid/view/ViewGroup;Ljava/util/Set;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/view/ViewGroup;",
            "Ljava/util/Set<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 340
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_49

    .line 341
    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 342
    invoke-static {v1}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->idName(Landroid/view/View;)Ljava/lang/String;

    move-result-object v2

    .line 344
    const-string v3, "statusIcons"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_46

    const-string v3, "battery"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20

    .line 345
    goto :goto_46

    .line 347
    :cond_20
    invoke-static {v1}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->isMobileGroup(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_35

    .line 349
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 350
    invoke-static {v1, v2}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->collectGlyphs(Landroid/view/View;Ljava/util/List;)V

    .line 351
    invoke-interface {p3, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 352
    invoke-direct {p0, v2}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->logMobileGlyphsOnce(Ljava/util/List;)V

    .line 353
    :cond_34
    goto :goto_46

    :cond_35
    const-string v3, "system_icons"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_43

    instance-of v3, v1, Landroid/view/ViewGroup;

    if-eqz v3, :cond_43

    if-nez v2, :cond_34

    .line 354
    :cond_43
    invoke-interface {p3, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 340
    :cond_46
    :goto_46
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 357
    :cond_49
    return-void
.end method

.method private static contentWidth(Landroid/view/ViewGroup;)F
    .registers 5

    .line 199
    nop

    .line 200
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_3
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_24

    .line 201
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 202
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_21

    .line 203
    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v3

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    add-int/2addr v3, v2

    int-to-float v2, v3

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 200
    :cond_21
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 206
    :cond_24
    return v0
.end method

.method private static dateStart(Landroid/view/View;)F
    .registers 6

    .line 285
    instance-of v0, p0, Landroid/widget/TextView;

    const/high16 v1, -0x40800000    # -1.0f

    if-eqz v0, :cond_62

    const-string v0, "clock"

    invoke-static {p0}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->idName(Landroid/view/View;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_62

    .line 288
    :cond_13
    check-cast p0, Landroid/widget/TextView;

    .line 289
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 290
    invoke-virtual {p0}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v2

    .line 291
    if-eqz v0, :cond_61

    if-eqz v2, :cond_61

    invoke-virtual {p0}, Landroid/widget/TextView;->getLayoutDirection()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_29

    goto :goto_61

    .line 294
    :cond_29
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 295
    const-string v3, "  "

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    .line 296
    if-lez v3, :cond_60

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, v3, :cond_40

    goto :goto_60

    .line 299
    :cond_40
    invoke-virtual {v2, v3}, Landroid/text/Layout;->getPrimaryHorizontal(I)F

    move-result v0

    invoke-virtual {p0}, Landroid/widget/TextView;->getCompoundPaddingLeft()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v0, v2

    invoke-virtual {p0}, Landroid/widget/TextView;->getScrollX()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v0, v2

    .line 300
    const/4 v2, 0x0

    cmpl-float v2, v0, v2

    if-lez v2, :cond_5f

    invoke-virtual {p0}, Landroid/widget/TextView;->getWidth()I

    move-result p0

    int-to-float p0, p0

    cmpg-float p0, v0, p0

    if-gez p0, :cond_5f

    move v1, v0

    :cond_5f
    return v1

    .line 297
    :cond_60
    :goto_60
    return v1

    .line 292
    :cond_61
    :goto_61
    return v1

    .line 286
    :cond_62
    :goto_62
    return v1
.end method

.method private static find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .registers 5

    .line 396
    sget-object v0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->IDS:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 397
    if-nez v0, :cond_1f

    .line 398
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    const-string v2, "com.android.systemui"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 399
    sget-object v1, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->IDS:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 401
    :cond_1f
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-nez p1, :cond_27

    const/4 p0, 0x0

    goto :goto_2f

    :cond_27
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    :goto_2f
    return-object p0
.end method

.method private static idName(Landroid/view/View;)Ljava/lang/String;
    .registers 5

    .line 405
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    .line 406
    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_9

    .line 407
    return-object v2

    .line 409
    :cond_9
    sget-object v1, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->NAMES:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    .line 410
    sget-object p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->NAMES:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 414
    :cond_22
    :try_start_22
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v2
    :try_end_2a
    .catchall {:try_start_22 .. :try_end_2a} :catchall_2b

    .line 417
    goto :goto_2d

    .line 415
    :catchall_2b
    move-exception p0

    .line 416
    nop

    .line 418
    :goto_2d
    sget-object p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->NAMES:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 419
    return-object v2
.end method

.method private static isMobileGroup(Landroid/view/View;)Z
    .registers 5

    .line 372
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 373
    return v1

    .line 375
    :cond_6
    invoke-static {p0}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->idName(Landroid/view/View;)Ljava/lang/String;

    move-result-object v0

    .line 376
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "StatusBarMobileView"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3a

    .line 377
    const-string v2, "mobile_group"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3a

    const-string v2, "mobile_combo"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3a

    .line 378
    const-string v0, "mobile_signal"

    invoke-static {p0, v0}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_3b

    const-string v0, "mobile_type"

    invoke-static {p0, v0}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_3b

    :cond_3a
    const/4 v1, 0x1

    .line 376
    :cond_3b
    return v1
.end method

.method private limitX()F
    .registers 9

    .line 210
    nop

    .line 211
    sget-object v0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->LIMIT_IDS:[Ljava/lang/String;

    array-length v1, v0

    const v2, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v3, 0x0

    move v4, v3

    :goto_9
    if-ge v4, v1, :cond_38

    aget-object v5, v0, v4

    .line 212
    iget-object v6, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->statusBar:Landroid/view/View;

    invoke-static {v6, v5}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    .line 213
    if-eqz v5, :cond_35

    invoke-virtual {v5}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v6

    if-eqz v6, :cond_35

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v6

    if-lez v6, :cond_35

    .line 214
    iget-object v6, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->screenPos:[I

    invoke-virtual {v5, v6}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 215
    iget-object v5, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->screenPos:[I

    aget v5, v5, v3

    int-to-float v5, v5

    iget v6, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->density:F

    const/high16 v7, 0x40c00000    # 6.0f

    mul-float/2addr v6, v7

    sub-float/2addr v5, v6

    invoke-static {v2, v5}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 211
    :cond_35
    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    .line 218
    :cond_38
    return v2
.end method

.method private logMobileGlyphsOnce(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 360
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->mobileLogged:Z

    if-eqz v0, :cond_5

    .line 361
    return-void

    .line 363
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->mobileLogged:Z

    .line 364
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 365
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_11
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 366
    invoke-static {v1}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->idName(Landroid/view/View;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 367
    goto :goto_11

    .line 368
    :cond_2b
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "independent mobile icons: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldev/android/dynamicisland/xposed/XLog;->i(Ljava/lang/String;)V

    .line 369
    return-void
.end method

.method private onStatusBarLayout()V
    .registers 2

    .line 146
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->dirty:Z

    .line 147
    invoke-direct {p0}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->apply()V

    .line 148
    return-void
.end method

.method private restoreRow()V
    .registers 3

    .line 137
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->pushedRow:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 138
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->pushedRow:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 139
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->pushedRow:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setTranslationX(F)V

    .line 141
    :cond_13
    iput v1, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->pushTarget:F

    .line 142
    const v0, 0x7f7fffff    # Float.MAX_VALUE

    iput v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->overflowLimit:F

    .line 143
    return-void
.end method

.method private updateCandidate(Landroid/view/View;)V
    .registers 16

    .line 224
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->fades:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/android/dynamicisland/island/window/IconAlphaFade;

    .line 225
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/window/IconAlphaFade;->isHiding()Z

    move-result v3

    if-eqz v3, :cond_14

    move v3, v1

    goto :goto_15

    :cond_14
    move v3, v2

    .line 226
    :goto_15
    iget v4, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->density:F

    const/high16 v5, 0x40c00000    # 6.0f

    mul-float/2addr v4, v5

    .line 227
    iget v5, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->density:F

    const/high16 v6, 0x40800000    # 4.0f

    mul-float/2addr v5, v6

    add-float/2addr v5, v4

    .line 229
    nop

    .line 230
    nop

    .line 231
    nop

    .line 232
    iget-boolean v6, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->islandActive:Z

    const/4 v7, 0x0

    if-eqz v6, :cond_127

    invoke-virtual {p1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v6

    if-eqz v6, :cond_127

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v6

    if-lez v6, :cond_127

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-nez v6, :cond_127

    .line 233
    iget-object v6, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->screenPos:[I

    invoke-virtual {p1, v6}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 234
    iget-object v6, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->iconBounds:Landroid/graphics/RectF;

    iget-object v8, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->screenPos:[I

    aget v8, v8, v2

    int-to-float v8, v8

    iget-object v9, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->screenPos:[I

    aget v9, v9, v1

    int-to-float v9, v9

    iget-object v10, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->screenPos:[I

    aget v10, v10, v2

    int-to-float v10, v10

    .line 235
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {p1}, Landroid/view/View;->getScaleX()F

    move-result v12

    mul-float/2addr v11, v12

    add-float/2addr v10, v11

    iget-object v11, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->screenPos:[I

    aget v11, v11, v1

    int-to-float v11, v11

    .line 236
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {p1}, Landroid/view/View;->getScaleY()F

    move-result v13

    mul-float/2addr v12, v13

    add-float/2addr v11, v12

    .line 234
    invoke-virtual {v6, v8, v9, v10, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 237
    if-eqz v3, :cond_72

    move v3, v5

    goto :goto_73

    :cond_72
    move v3, v4

    .line 238
    :goto_73
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    iget-object v8, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->pushedRow:Landroid/view/ViewGroup;

    if-ne v6, v8, :cond_7d

    move v6, v1

    goto :goto_7e

    :cond_7d
    move v6, v2

    .line 239
    :goto_7e
    iget-object v8, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->iconBounds:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->bottom:F

    iget-object v9, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->island:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->top:F

    cmpl-float v8, v8, v9

    if-lez v8, :cond_98

    iget-object v8, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->iconBounds:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    iget-object v9, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->island:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->bottom:F

    cmpg-float v8, v8, v9

    if-gez v8, :cond_98

    move v8, v1

    goto :goto_99

    :cond_98
    move v8, v2

    .line 240
    :goto_99
    invoke-static {p1}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->dateStart(Landroid/view/View;)F

    move-result v9

    .line 241
    cmpl-float v10, v9, v7

    if-lez v10, :cond_f3

    .line 243
    iget-object v6, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->iconBounds:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    invoke-virtual {p1}, Landroid/view/View;->getScaleX()F

    move-result v10

    mul-float/2addr v10, v9

    add-float/2addr v6, v10

    .line 244
    iget-object v10, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->dateErasers:Ljava/util/Map;

    invoke-interface {v10, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ldev/android/dynamicisland/island/window/ClockDateEraser;

    .line 245
    if-eqz v10, :cond_bc

    invoke-virtual {v10}, Ldev/android/dynamicisland/island/window/ClockDateEraser;->isHiding()Z

    move-result v10

    if-eqz v10, :cond_bc

    move v4, v5

    .line 246
    :cond_bc
    if-eqz v8, :cond_d6

    iget-object v5, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->iconBounds:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->right:F

    iget-object v10, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->island:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->left:F

    sub-float/2addr v10, v4

    cmpl-float v5, v5, v10

    if-lez v5, :cond_d6

    iget-object v5, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->island:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->right:F

    add-float/2addr v5, v4

    cmpg-float v4, v6, v5

    if-gez v4, :cond_d6

    move v4, v1

    goto :goto_d7

    :cond_d6
    move v4, v2

    .line 247
    :goto_d7
    if-nez v8, :cond_f0

    iget-object v5, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->island:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    sub-float/2addr v5, v3

    cmpl-float v5, v6, v5

    if-lez v5, :cond_f0

    iget-object v5, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->iconBounds:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    iget-object v6, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->island:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->right:F

    add-float/2addr v6, v3

    cmpg-float v3, v5, v6

    if-gez v3, :cond_f0

    goto :goto_f1

    :cond_f0
    move v1, v2

    .line 248
    :goto_f1
    move v2, v4

    goto :goto_12a

    :cond_f3
    if-eqz v6, :cond_108

    iget v4, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->pushTarget:F

    cmpl-float v4, v4, v7

    if-lez v4, :cond_108

    .line 249
    iget-object v3, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->iconBounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    iget v4, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->overflowLimit:F

    cmpl-float v3, v3, v4

    if-lez v3, :cond_106

    goto :goto_12a

    :cond_106
    move v1, v2

    goto :goto_12a

    .line 251
    :cond_108
    if-eqz v8, :cond_125

    iget-object v4, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->iconBounds:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    iget-object v5, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->island:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    sub-float/2addr v5, v3

    cmpl-float v4, v4, v5

    if-lez v4, :cond_125

    iget-object v4, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->iconBounds:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    iget-object v5, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->island:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->right:F

    add-float/2addr v5, v3

    cmpg-float v3, v4, v5

    if-gez v3, :cond_125

    goto :goto_12a

    :cond_125
    move v1, v2

    goto :goto_12a

    .line 255
    :cond_127
    const/high16 v9, -0x40800000    # -1.0f

    move v1, v2

    :goto_12a
    cmpl-float v3, v9, v7

    const/high16 v4, 0x3f800000    # 1.0f

    if-gtz v3, :cond_138

    iget-object v5, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->dateErasers:Ljava/util/Map;

    invoke-interface {v5, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_15e

    .line 256
    :cond_138
    iget-object v5, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->dateErasers:Ljava/util/Map;

    invoke-interface {v5, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldev/android/dynamicisland/island/window/ClockDateEraser;

    .line 257
    if-nez v5, :cond_14f

    .line 258
    new-instance v5, Ldev/android/dynamicisland/island/window/ClockDateEraser;

    move-object v6, p1

    check-cast v6, Landroid/widget/TextView;

    invoke-direct {v5, v6}, Ldev/android/dynamicisland/island/window/ClockDateEraser;-><init>(Landroid/widget/TextView;)V

    .line 259
    iget-object v6, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->dateErasers:Ljava/util/Map;

    invoke-interface {v6, p1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 261
    :cond_14f
    if-lez v3, :cond_154

    .line 262
    invoke-virtual {v5, v9}, Ldev/android/dynamicisland/island/window/ClockDateEraser;->setSplit(F)V

    .line 264
    :cond_154
    if-eqz v2, :cond_15a

    if-nez v1, :cond_15a

    move v2, v7

    goto :goto_15b

    :cond_15a
    move v2, v4

    :goto_15b
    invoke-virtual {v5, v2}, Ldev/android/dynamicisland/island/window/ClockDateEraser;->animateTo(F)V

    .line 267
    :cond_15e
    if-eqz v1, :cond_161

    goto :goto_162

    :cond_161
    move v7, v4

    .line 268
    :goto_162
    if-nez v0, :cond_173

    .line 269
    cmpl-float v0, v7, v4

    if-nez v0, :cond_169

    .line 272
    return-void

    .line 274
    :cond_169
    new-instance v0, Ldev/android/dynamicisland/island/window/IconAlphaFade;

    invoke-direct {v0, p1}, Ldev/android/dynamicisland/island/window/IconAlphaFade;-><init>(Landroid/view/View;)V

    .line 275
    iget-object v1, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->fades:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 277
    :cond_173
    invoke-virtual {v0, v7}, Ldev/android/dynamicisland/island/window/IconAlphaFade;->animateTo(F)V

    .line 278
    return-void
.end method

.method private updatePush()V
    .registers 10

    .line 175
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->pushedRow:Landroid/view/ViewGroup;

    .line 176
    const v1, 0x7f7fffff    # Float.MAX_VALUE

    if-eqz v0, :cond_a1

    invoke-virtual {v0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_a1

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v2

    if-nez v2, :cond_15

    goto/16 :goto_a1

    .line 180
    :cond_15
    iget-object v2, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->screenPos:[I

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getLocationOnScreen([I)V

    .line 181
    iget v2, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->density:F

    const/high16 v3, 0x40c00000    # 6.0f

    mul-float/2addr v2, v3

    .line 182
    iget-object v3, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->screenPos:[I

    const/4 v4, 0x0

    aget v3, v3, v4

    int-to-float v3, v3

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getTranslationX()F

    move-result v5

    sub-float/2addr v3, v5

    .line 183
    invoke-static {v0}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->contentWidth(Landroid/view/ViewGroup;)F

    move-result v5

    add-float/2addr v5, v3

    .line 184
    nop

    .line 185
    iget-boolean v6, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->islandActive:Z

    if-eqz v6, :cond_55

    iget-object v6, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->screenPos:[I

    const/4 v7, 0x1

    aget v6, v6, v7

    int-to-float v6, v6

    iget-object v8, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->island:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->bottom:F

    cmpg-float v6, v6, v8

    if-gez v6, :cond_55

    iget-object v6, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->screenPos:[I

    aget v6, v6, v7

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getHeight()I

    move-result v8

    add-int/2addr v6, v8

    int-to-float v6, v6

    iget-object v8, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->island:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    cmpl-float v6, v6, v8

    if-lez v6, :cond_55

    move v4, v7

    .line 186
    :cond_55
    const/4 v6, 0x0

    if-eqz v4, :cond_75

    iget-object v4, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->island:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    add-float/2addr v4, v2

    cmpl-float v4, v4, v3

    if-lez v4, :cond_75

    iget-object v4, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->island:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    sub-float/2addr v4, v2

    cmpg-float v4, v4, v5

    if-gez v4, :cond_75

    cmpl-float v4, v5, v3

    if-lez v4, :cond_75

    .line 187
    iget-object v4, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->island:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    add-float/2addr v4, v2

    sub-float/2addr v4, v3

    goto :goto_76

    .line 189
    :cond_75
    move v4, v6

    :goto_76
    iget v2, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->pushTarget:F

    cmpl-float v2, v4, v2

    if-eqz v2, :cond_96

    .line 190
    iput v4, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->pushTarget:F

    .line 191
    invoke-virtual {v0}, Landroid/view/ViewGroup;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 192
    invoke-virtual {v0}, Landroid/view/ViewGroup;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0xdc

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 194
    :cond_96
    cmpl-float v0, v4, v6

    if-lez v0, :cond_9e

    invoke-direct {p0}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->limitX()F

    move-result v1

    :cond_9e
    iput v1, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->overflowLimit:F

    .line 195
    return-void

    .line 177
    :cond_a1
    :goto_a1
    iput v1, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->overflowLimit:F

    .line 178
    return-void
.end method


# virtual methods
.method public attach(Landroid/view/View;)V
    .registers 3

    .line 79
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->statusBar:Landroid/view/View;

    if-ne v0, p1, :cond_5

    .line 80
    return-void

    .line 82
    :cond_5
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->detach()V

    .line 83
    iput-object p1, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->statusBar:Landroid/view/View;

    .line 84
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->mobileLogged:Z

    .line 85
    const-string v0, "status_bar_contents"

    invoke-static {p1, v0}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 86
    if-eqz v0, :cond_16

    move-object p1, v0

    :cond_16
    iput-object p1, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->watched:Landroid/view/View;

    .line 87
    iget-object p1, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->watched:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    iget-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->layoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 88
    const/4 p1, 0x1

    iput-boolean p1, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->dirty:Z

    .line 89
    return-void
.end method

.method public detach()V
    .registers 3

    .line 92
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->watched:Landroid/view/View;

    if-eqz v0, :cond_11

    .line 94
    :try_start_4
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->watched:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->layoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
    :try_end_f
    .catchall {:try_start_4 .. :try_end_f} :catchall_10

    .line 97
    goto :goto_11

    .line 95
    :catchall_10
    move-exception v0

    .line 99
    :cond_11
    :goto_11
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->resetAll()V

    .line 100
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->statusBar:Landroid/view/View;

    .line 101
    iput-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->watched:Landroid/view/View;

    .line 102
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->candidates:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 103
    return-void
.end method

.method resetAll()V
    .registers 4

    .line 124
    invoke-direct {p0}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->restoreRow()V

    .line 125
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->fades:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 126
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/android/dynamicisland/island/window/IconAlphaFade;

    invoke-virtual {v2}, Ldev/android/dynamicisland/island/window/IconAlphaFade;->cancel()V

    .line 127
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/View;->setTransitionAlpha(F)V

    .line 128
    goto :goto_d

    .line 129
    :cond_2e
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->fades:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 130
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->dateErasers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/window/ClockDateEraser;

    .line 131
    invoke-virtual {v1}, Ldev/android/dynamicisland/island/window/ClockDateEraser;->reset()V

    .line 132
    goto :goto_3d

    .line 133
    :cond_4d
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->dateErasers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 134
    return-void
.end method

.method public update(Landroid/graphics/RectF;Z)V
    .registers 4

    .line 112
    if-nez p2, :cond_b

    iget-boolean v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->islandActive:Z

    if-nez v0, :cond_b

    iget-boolean v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->dirty:Z

    if-nez v0, :cond_b

    .line 113
    return-void

    .line 115
    :cond_b
    iput-boolean p2, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->islandActive:Z

    .line 116
    if-eqz p2, :cond_14

    .line 117
    iget-object p2, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->island:Landroid/graphics/RectF;

    invoke-virtual {p2, p1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 119
    :cond_14
    invoke-direct {p0}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->apply()V

    .line 120
    return-void
.end method
