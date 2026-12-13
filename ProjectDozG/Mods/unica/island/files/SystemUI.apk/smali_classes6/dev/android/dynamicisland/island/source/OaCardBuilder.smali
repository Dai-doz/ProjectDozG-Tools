.class final Ldev/android/dynamicisland/island/source/OaCardBuilder;
.super Ljava/lang/Object;
.source "OaCardBuilder.java"


# static fields
.field private static final CLOCK_ON_SECONDARY_LINE:I = 0x2

.field private static final MAX_BUTTONS:I = 0x3

.field private static final STOPWATCH_PRUNE_SIZE:I = 0x10


# instance fields
.field private final built:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;"
        }
    .end annotation
.end field

.field private final icons:Ldev/android/dynamicisland/island/source/IconLoader;

.field private final progress:Ldev/android/dynamicisland/island/source/ProgressBinder;

.field private final stopwatchBases:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final views:Ldev/android/dynamicisland/island/source/OaViews;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/source/IconLoader;Ldev/android/dynamicisland/island/source/OaViews;Ldev/android/dynamicisland/island/source/ProgressBinder;)V
    .registers 5

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/OaCardBuilder;->built:Ljava/util/Map;

    .line 37
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/OaCardBuilder;->stopwatchBases:Ljava/util/Map;

    .line 40
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/OaCardBuilder;->icons:Ldev/android/dynamicisland/island/source/IconLoader;

    .line 41
    iput-object p2, p0, Ldev/android/dynamicisland/island/source/OaCardBuilder;->views:Ldev/android/dynamicisland/island/source/OaViews;

    .line 42
    iput-object p3, p0, Ldev/android/dynamicisland/island/source/OaCardBuilder;->progress:Ldev/android/dynamicisland/island/source/ProgressBinder;

    .line 43
    return-void
.end method

.method private adoptChipTeams(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/Object;)Ljava/lang/String;
    .registers 6

    .line 161
    invoke-virtual {p1}, Ldev/android/dynamicisland/island/model/IslandItem;->hasTeams()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 162
    return-object v1

    .line 164
    :cond_8
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaCardBuilder;->views:Ldev/android/dynamicisland/island/source/OaViews;

    const-string v2, "mExpandedChipView"

    invoke-static {p2, v2}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/RemoteViews;

    invoke-virtual {v0, p2}, Ldev/android/dynamicisland/island/source/OaViews;->readChip(Landroid/widget/RemoteViews;)Ldev/android/dynamicisland/island/source/OaViews$Chip;

    move-result-object p2

    .line 165
    if-nez p2, :cond_19

    .line 166
    return-object v1

    .line 168
    :cond_19
    iget-object v0, p2, Ldev/android/dynamicisland/island/source/OaViews$Chip;->left:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_25

    .line 169
    iget-object v0, p2, Ldev/android/dynamicisland/island/source/OaViews$Chip;->left:Landroid/graphics/drawable/Drawable;

    iput-object v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->leftImage:Landroid/graphics/drawable/Drawable;

    .line 170
    iget-object v0, p2, Ldev/android/dynamicisland/island/source/OaViews$Chip;->right:Landroid/graphics/drawable/Drawable;

    iput-object v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->rightImage:Landroid/graphics/drawable/Drawable;

    .line 172
    :cond_25
    iget-object p1, p2, Ldev/android/dynamicisland/island/source/OaViews$Chip;->text:Ljava/lang/String;

    return-object p1
.end method

.method private static bindButtonColors(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/Object;)V
    .registers 7

    .line 279
    const-string v0, "mActionBgColors"

    invoke-static {p1, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Ljava/util/List;

    if-nez v1, :cond_b

    .line 280
    return-void

    .line 282
    :cond_b
    invoke-static {p1, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 283
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [I

    iput-object v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->actionBgColors:[I

    .line 284
    const/4 v0, 0x0

    move v1, v0

    :goto_1b
    iget-object v2, p0, Ldev/android/dynamicisland/island/model/IslandItem;->actionBgColors:[I

    array-length v2, v2

    if-ge v1, v2, :cond_37

    .line 285
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 286
    iget-object v3, p0, Ldev/android/dynamicisland/island/model/IslandItem;->actionBgColors:[I

    instance-of v4, v2, Ljava/lang/Integer;

    if-eqz v4, :cond_31

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_32

    :cond_31
    move v2, v0

    :goto_32
    aput v2, v3, v1

    .line 284
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    .line 288
    :cond_37
    return-void
.end method

.method private bindButtons(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/Object;Ljava/lang/String;)V
    .registers 12

    .line 291
    const-string v0, "mActions"

    invoke-static {p2, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    .line 292
    instance-of v0, p2, Ljava/util/List;

    if-nez v0, :cond_b

    .line 293
    return-void

    .line 295
    :cond_b
    check-cast p2, Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_11
    :goto_11
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_55

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 296
    instance-of v1, v0, Landroid/app/Notification$Action;

    if-nez v1, :cond_20

    .line 297
    goto :goto_11

    .line 299
    :cond_20
    check-cast v0, Landroid/app/Notification$Action;

    .line 300
    iget-object v1, v0, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    if-eqz v1, :cond_11

    iget-object v1, v0, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    if-nez v1, :cond_2b

    .line 301
    goto :goto_11

    .line 303
    :cond_2b
    iget-object v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    new-instance v2, Ldev/android/dynamicisland/island/model/IslandItem$Action;

    iget-object v3, v0, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    iget-object v4, p0, Ldev/android/dynamicisland/island/source/OaCardBuilder;->icons:Ldev/android/dynamicisland/island/source/IconLoader;

    invoke-virtual {v0}, Landroid/app/Notification$Action;->getIcon()Landroid/graphics/drawable/Icon;

    move-result-object v5

    invoke-virtual {v4, v5, p3}, Ldev/android/dynamicisland/island/source/IconLoader;->load(Landroid/graphics/drawable/Icon;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    iget-object v5, v0, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    iget-object v0, v0, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    .line 304
    invoke-static {v0}, Ldev/android/dynamicisland/island/source/ActionWords;->isDestructive(Ljava/lang/CharSequence;)Z

    move-result v7

    const/4 v6, 0x0

    invoke-direct/range {v2 .. v7}, Ldev/android/dynamicisland/island/model/IslandItem$Action;-><init>(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Landroid/app/PendingIntent;Ljava/lang/Runnable;Z)V

    .line 303
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 305
    iget-object v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_54

    .line 306
    goto :goto_55

    .line 308
    :cond_54
    goto :goto_11

    .line 309
    :cond_55
    :goto_55
    return-void
.end method

.method private bindDescription(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 226
    const-string v0, "mDescription"

    invoke-static {p2, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 227
    instance-of v1, v0, Ljava/lang/CharSequence;

    if-eqz v1, :cond_23

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_23

    .line 228
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->description:Ljava/lang/CharSequence;

    .line 229
    return-void

    .line 232
    :cond_23
    if-eqz p3, :cond_31

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_31

    const/4 p3, 0x1

    goto :goto_32

    :cond_31
    const/4 p3, 0x0

    .line 233
    :goto_32
    if-nez p3, :cond_3f

    iget p3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->chronoPosition:I

    const/4 v0, 0x2

    if-ne p3, v0, :cond_4f

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/model/IslandItem;->hasChronometer()Z

    move-result p3

    if-eqz p3, :cond_4f

    .line 234
    :cond_3f
    iget-object p3, p0, Ldev/android/dynamicisland/island/source/OaCardBuilder;->icons:Ldev/android/dynamicisland/island/source/IconLoader;

    const-string v0, "mSecondaryInfoIcon"

    invoke-static {p2, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/drawable/Icon;

    invoke-virtual {p3, p2, p4}, Ldev/android/dynamicisland/island/source/IconLoader;->load(Landroid/graphics/drawable/Icon;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->secondaryIcon:Landroid/graphics/drawable/Drawable;

    .line 236
    :cond_4f
    return-void
.end method

.method private bindImages(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/Object;Landroid/app/Notification;Ljava/lang/String;)V
    .registers 7

    .line 240
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaCardBuilder;->icons:Ldev/android/dynamicisland/island/source/IconLoader;

    const-string v1, "mAppIcon"

    invoke-static {p2, v1}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/drawable/Icon;

    invoke-virtual {v0, p2}, Ldev/android/dynamicisland/island/source/IconLoader;->load(Landroid/graphics/drawable/Icon;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 241
    if-nez p2, :cond_16

    .line 242
    iget-object p2, p0, Ldev/android/dynamicisland/island/source/OaCardBuilder;->icons:Ldev/android/dynamicisland/island/source/IconLoader;

    invoke-virtual {p2, p4}, Ldev/android/dynamicisland/island/source/IconLoader;->appIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 244
    :cond_16
    iput-object p2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->cardImage:Landroid/graphics/drawable/Drawable;

    .line 245
    iget-boolean v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->progressStyle:Z

    if-eqz v0, :cond_32

    if-eqz p3, :cond_32

    invoke-virtual {p3}, Landroid/app/Notification;->getLargeIcon()Landroid/graphics/drawable/Icon;

    move-result-object v0

    if-eqz v0, :cond_32

    .line 246
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaCardBuilder;->icons:Ldev/android/dynamicisland/island/source/IconLoader;

    invoke-virtual {p3}, Landroid/app/Notification;->getLargeIcon()Landroid/graphics/drawable/Icon;

    move-result-object v1

    invoke-virtual {v0, v1, p4}, Ldev/android/dynamicisland/island/source/IconLoader;->load(Landroid/graphics/drawable/Icon;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 247
    if-eqz v0, :cond_32

    .line 248
    iput-object v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->cardImage:Landroid/graphics/drawable/Drawable;

    .line 251
    :cond_32
    const/4 v0, 0x1

    iput-boolean v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->cardImageIsImage:Z

    .line 252
    iget-object v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    if-nez v1, :cond_3d

    .line 253
    iput-object p2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    .line 254
    iput-boolean v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->iconIsImage:Z

    .line 256
    :cond_3d
    iget-object p2, p0, Ldev/android/dynamicisland/island/source/OaCardBuilder;->icons:Ldev/android/dynamicisland/island/source/IconLoader;

    invoke-virtual {p2, p4, p3}, Ldev/android/dynamicisland/island/source/IconLoader;->mirroredAppIcon(Ljava/lang/String;Landroid/app/Notification;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->cardIcon:Landroid/graphics/drawable/Drawable;

    .line 257
    iget-object p2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->cardIcon:Landroid/graphics/drawable/Drawable;

    if-eqz p2, :cond_71

    .line 258
    iget-object p2, p3, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 259
    const-string p4, "android.title"

    invoke-virtual {p2, p4}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p2

    iget-object p3, p3, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string p4, "android.subText"

    invoke-virtual {p3, p4}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p3

    .line 258
    invoke-static {p2, p3}, Ldev/android/dynamicisland/xposed/hooks/HideDuplicated;->originalSubText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p2

    .line 260
    if-eqz p2, :cond_71

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p3

    iget-object p4, p1, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    invoke-static {p4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_71

    .line 261
    iput-object p2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->detail:Ljava/lang/CharSequence;

    .line 264
    :cond_71
    return-void
.end method

.method private bindPillIcon(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/Object;Landroid/app/Notification;Ljava/lang/String;)V
    .registers 7

    .line 142
    const-string v0, "mChipIcon"

    invoke-static {p2, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Icon;

    .line 143
    if-nez v0, :cond_12

    .line 144
    const-string v0, "mCardIcon"

    invoke-static {p2, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Icon;

    .line 146
    :cond_12
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/OaCardBuilder;->icons:Ldev/android/dynamicisland/island/source/IconLoader;

    invoke-virtual {v1, v0, p4}, Ldev/android/dynamicisland/island/source/IconLoader;->load(Landroid/graphics/drawable/Icon;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p4

    iput-object p4, p1, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    .line 148
    const-string p4, "mChipBackground"

    const/4 v0, 0x0

    invoke-static {p2, p4, v0}, Ldev/android/dynamicisland/xposed/Refl;->getInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result p4

    .line 149
    if-nez p4, :cond_34

    .line 150
    const-string p4, "mCardIconBg"

    invoke-static {p2, p4}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    .line 151
    instance-of p4, p2, Ljava/lang/Integer;

    if-eqz p4, :cond_33

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :cond_33
    move p4, v0

    .line 153
    :cond_34
    if-nez p4, :cond_3a

    if-eqz p3, :cond_3a

    .line 154
    iget p4, p3, Landroid/app/Notification;->color:I

    .line 156
    :cond_3a
    if-nez p4, :cond_3e

    const/4 p2, -0x1

    goto :goto_42

    :cond_3e
    invoke-static {p4}, Ldev/android/dynamicisland/island/graphics/Colors;->readableOnBlack(I)I

    move-result p2

    :goto_42
    iput p2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    .line 157
    return-void
.end method

.method private bindTrailing(Ldev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/source/OaActivity;Ldev/android/dynamicisland/island/source/OaViews$Chrono;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
    .registers 13

    .line 178
    iget-object v0, p2, Ldev/android/dynamicisland/island/source/OaActivity;->notification:Landroid/app/Notification;

    .line 179
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p3, :cond_e

    invoke-virtual {p3}, Ldev/android/dynamicisland/island/source/OaViews$Chrono;->isFrozen()Z

    move-result v3

    if-eqz v3, :cond_e

    move v3, v1

    goto :goto_f

    :cond_e
    move v3, v2

    .line 180
    :goto_f
    if-eqz p3, :cond_44

    if-nez v3, :cond_44

    .line 182
    iget-wide v4, p3, Ldev/android/dynamicisland/island/source/OaViews$Chrono;->base:J

    iput-wide v4, p1, Ldev/android/dynamicisland/island/model/IslandItem;->chronoBase:J

    .line 183
    iget-boolean v4, p3, Ldev/android/dynamicisland/island/source/OaViews$Chrono;->countDown:Z

    iput-boolean v4, p1, Ldev/android/dynamicisland/island/model/IslandItem;->chronoCountDown:Z

    .line 184
    iget-object v4, p2, Ldev/android/dynamicisland/island/source/OaActivity;->data:Ljava/lang/Object;

    const-string v5, "mChronometerPosition"

    invoke-static {v4, v5, v2}, Ldev/android/dynamicisland/xposed/Refl;->getObjectInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v4

    iput v4, p1, Ldev/android/dynamicisland/island/model/IslandItem;->chronoPosition:I

    .line 185
    iget-boolean v4, p1, Ldev/android/dynamicisland/island/model/IslandItem;->chronoCountDown:Z

    if-nez v4, :cond_30

    invoke-static {v0}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->isStopwatch(Landroid/app/Notification;)Z

    move-result v4

    if-eqz v4, :cond_30

    goto :goto_31

    :cond_30
    move v1, v2

    :goto_31
    iput-boolean v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->chronoMillis:Z

    .line 186
    iget-boolean v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->chronoMillis:Z

    if-eqz v1, :cond_44

    .line 187
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/OaCardBuilder;->stopwatchBases:Ljava/util/Map;

    iget-object v2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    iget-wide v4, p1, Ldev/android/dynamicisland/island/model/IslandItem;->chronoBase:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v1, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 190
    :cond_44
    invoke-static {p4}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->hasText(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4e

    .line 191
    invoke-static {p1, p4}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->showText(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/CharSequence;)V

    goto :goto_9b

    .line 192
    :cond_4e
    invoke-static {p5}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->hasText(Ljava/lang/CharSequence;)Z

    move-result p4

    if-eqz p4, :cond_58

    .line 193
    invoke-static {p1, p5}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->showText(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/CharSequence;)V

    goto :goto_9b

    .line 194
    :cond_58
    if-eqz v3, :cond_66

    .line 196
    iget-object p4, p1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    iget-object p2, p2, Ldev/android/dynamicisland/island/source/OaActivity;->sbn:Landroid/service/notification/StatusBarNotification;

    invoke-direct {p0, p4, v0, p2, p3}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->frozenClockText(Ljava/lang/String;Landroid/app/Notification;Landroid/service/notification/StatusBarNotification;Ldev/android/dynamicisland/island/source/OaViews$Chrono;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-static {p1, p2}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->showText(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/CharSequence;)V

    goto :goto_9b

    .line 197
    :cond_66
    if-eqz p3, :cond_6d

    .line 198
    sget-object p2, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->CHRONOMETER:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object p2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    goto :goto_9b

    .line 199
    :cond_6d
    invoke-static {p6}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->hasText(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_77

    .line 200
    invoke-static {p1, p6}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->showText(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/CharSequence;)V

    goto :goto_9b

    .line 201
    :cond_77
    iget p3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    const/4 p4, 0x0

    cmpl-float p3, p3, p4

    if-gez p3, :cond_97

    iget-boolean p3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->progressIndeterminate:Z

    if-eqz p3, :cond_83

    goto :goto_97

    .line 204
    :cond_83
    iget-object p2, p2, Ldev/android/dynamicisland/island/source/OaActivity;->data:Ljava/lang/Object;

    const-string p3, "mPrimaryInfo"

    invoke-static {p2, p3}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 205
    invoke-static {p2}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->hasText(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_9b

    .line 206
    invoke-static {p1, p2}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->showText(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/CharSequence;)V

    goto :goto_9b

    .line 202
    :cond_97
    :goto_97
    sget-object p2, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->PROGRESS_RING:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object p2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 209
    :cond_9b
    :goto_9b
    return-void
.end method

.method private build(Ldev/android/dynamicisland/island/source/OaActivity;)Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 13

    .line 81
    iget-object v0, p1, Ldev/android/dynamicisland/island/source/OaActivity;->data:Ljava/lang/Object;

    .line 82
    iget-object v1, p1, Ldev/android/dynamicisland/island/source/OaActivity;->notification:Landroid/app/Notification;

    .line 83
    iget-object v2, p1, Ldev/android/dynamicisland/island/source/OaActivity;->pkg:Ljava/lang/String;

    .line 84
    if-eqz v1, :cond_b

    iget-object v3, v1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    goto :goto_10

    :cond_b
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 86
    :goto_10
    new-instance v5, Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v4, p1, Ldev/android/dynamicisland/island/source/OaActivity;->key:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "oa:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v4}, Ldev/android/dynamicisland/island/model/IslandItem;-><init>(Ljava/lang/String;)V

    .line 87
    iput-object v2, v5, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    .line 88
    const-string v4, "mUserId"

    const/4 v6, 0x0

    invoke-static {v0, v4, v6}, Ldev/android/dynamicisland/xposed/Refl;->getInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v4

    iput v4, v5, Ldev/android/dynamicisland/island/model/IslandItem;->userId:I

    .line 89
    invoke-static {v1}, Ldev/android/dynamicisland/island/source/OaActivity;->isProgressStyle(Landroid/app/Notification;)Z

    move-result v4

    iput-boolean v4, v5, Ldev/android/dynamicisland/island/model/IslandItem;->progressStyle:Z

    .line 90
    invoke-static {v1, v2}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->kindOf(Landroid/app/Notification;Ljava/lang/String;)Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    move-result-object v4

    iput-object v4, v5, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    .line 91
    if-eqz v1, :cond_61

    const-string v4, "progress"

    iget-object v7, v1, Landroid/app/Notification;->category:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5f

    iget-object v4, v5, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    sget-object v7, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->LIVE:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    if-ne v4, v7, :cond_61

    iget-boolean v4, v5, Ldev/android/dynamicisland/island/model/IslandItem;->progressStyle:Z

    if-nez v4, :cond_61

    .line 92
    const-string v4, "android.progressMax"

    invoke-virtual {v3, v4, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    if-lez v4, :cond_61

    :cond_5f
    const/4 v4, 0x1

    goto :goto_62

    :cond_61
    move v4, v6

    :goto_62
    iput-boolean v4, v5, Ldev/android/dynamicisland/island/model/IslandItem;->transfer:Z

    .line 93
    invoke-direct {p0, v5, v0, v1, v2}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->bindPillIcon(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/Object;Landroid/app/Notification;Ljava/lang/String;)V

    .line 94
    iget-object v4, p0, Ldev/android/dynamicisland/island/source/OaCardBuilder;->icons:Ldev/android/dynamicisland/island/source/IconLoader;

    const-string v7, "mFirstIcon"

    invoke-static {v0, v7}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/drawable/Icon;

    invoke-virtual {v4, v7, v2}, Ldev/android/dynamicisland/island/source/IconLoader;->load(Landroid/graphics/drawable/Icon;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    iput-object v4, v5, Ldev/android/dynamicisland/island/model/IslandItem;->leftImage:Landroid/graphics/drawable/Drawable;

    .line 95
    iget-object v4, p0, Ldev/android/dynamicisland/island/source/OaCardBuilder;->icons:Ldev/android/dynamicisland/island/source/IconLoader;

    const-string v7, "mSecondIcon"

    invoke-static {v0, v7}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/drawable/Icon;

    invoke-virtual {v4, v7, v2}, Ldev/android/dynamicisland/island/source/IconLoader;->load(Landroid/graphics/drawable/Icon;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    iput-object v4, v5, Ldev/android/dynamicisland/island/model/IslandItem;->rightImage:Landroid/graphics/drawable/Drawable;

    .line 96
    invoke-direct {p0, v5, v0}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->adoptChipTeams(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    .line 97
    iput v6, v5, Ldev/android/dynamicisland/island/model/IslandItem;->pillColor:I

    .line 99
    iget-object v4, p0, Ldev/android/dynamicisland/island/source/OaCardBuilder;->views:Ldev/android/dynamicisland/island/source/OaViews;

    invoke-virtual {v4, v0, v1}, Ldev/android/dynamicisland/island/source/OaViews;->readChrono(Ljava/lang/Object;Landroid/app/Notification;)Ldev/android/dynamicisland/island/source/OaViews$Chrono;

    move-result-object v7

    .line 100
    iget-object v4, p0, Ldev/android/dynamicisland/island/source/OaCardBuilder;->progress:Ldev/android/dynamicisland/island/source/ProgressBinder;

    invoke-virtual {v4, v5, v0, v3, v2}, Ldev/android/dynamicisland/island/source/ProgressBinder;->bindBar(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/Object;Landroid/os/Bundle;Ljava/lang/String;)V

    .line 101
    const-string v4, "mExpandedChipText"

    invoke-static {v0, v4}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    move-object v9, v4

    check-cast v9, Ljava/lang/CharSequence;

    .line 102
    const-string v4, "android.shortCriticalText"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v10

    .line 101
    move-object v4, p0

    move-object v6, p1

    invoke-direct/range {v4 .. v10}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->bindTrailing(Ldev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/source/OaActivity;Ldev/android/dynamicisland/island/source/OaViews$Chrono;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    .line 104
    const-string p1, "mAppName"

    invoke-static {v0, p1}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, v5, Ldev/android/dynamicisland/island/model/IslandItem;->appName:Ljava/lang/CharSequence;

    .line 105
    const-string p1, "mPrimaryInfo"

    invoke-static {v0, p1}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const-string v4, "mNowbarPrimaryInfo"

    invoke-static {v0, v4}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 106
    const-string v7, "android.title"

    invoke-static {v3, v7}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->text(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 105
    invoke-static {p1, v4, v8}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->firstFilled(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 107
    const-string v4, "mSecondaryInfo"

    invoke-static {v0, v4}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const-string v8, "mNowbarSecondaryInfo"

    invoke-static {v0, v8}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 108
    const-string v9, "android.text"

    invoke-static {v3, v9}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->text(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 107
    invoke-static {v4, v8, v10}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->firstFilled(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 109
    iput-object p1, v5, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    .line 110
    iput-object v4, v5, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    .line 111
    iget-boolean p1, v5, Ldev/android/dynamicisland/island/model/IslandItem;->progressStyle:Z

    if-eqz p1, :cond_10f

    .line 113
    invoke-virtual {v3, v7}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    .line 114
    invoke-virtual {v3, v9}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v7

    .line 115
    invoke-static {p1}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->hasText(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_102

    .line 116
    iput-object p1, v5, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    .line 118
    :cond_102
    invoke-static {v7}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->hasText(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_10a

    .line 119
    iput-object v7, v5, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    .line 121
    :cond_10a
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/OaCardBuilder;->progress:Ldev/android/dynamicisland/island/source/ProgressBinder;

    invoke-virtual {p1, v5, v3, v2}, Ldev/android/dynamicisland/island/source/ProgressBinder;->bindStyle(Ldev/android/dynamicisland/island/model/IslandItem;Landroid/os/Bundle;Ljava/lang/String;)V

    .line 124
    :cond_10f
    invoke-direct {p0, v5, v0, v4, v2}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->bindDescription(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    const-string p1, "mWhen"

    invoke-static {v0, p1}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 126
    instance-of v3, p1, Ljava/lang/Long;

    if-eqz v3, :cond_12e

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    const-wide/16 v7, 0x0

    cmp-long v3, v3, v7

    if-lez v3, :cond_12e

    .line 127
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    iput-wide v3, v5, Ldev/android/dynamicisland/island/model/IslandItem;->whenMillis:J

    .line 129
    :cond_12e
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/OaCardBuilder;->icons:Ldev/android/dynamicisland/island/source/IconLoader;

    iget v3, v5, Ldev/android/dynamicisland/island/model/IslandItem;->userId:I

    invoke-virtual {p1, v3}, Ldev/android/dynamicisland/island/source/IconLoader;->profileBadge(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, v5, Ldev/android/dynamicisland/island/model/IslandItem;->profileBadge:Landroid/graphics/drawable/Drawable;

    .line 130
    invoke-direct {p0, v5, v0, v1, v2}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->bindImages(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/Object;Landroid/app/Notification;Ljava/lang/String;)V

    .line 131
    iget-object p1, v6, Ldev/android/dynamicisland/island/source/OaActivity;->pendingIntent:Landroid/app/PendingIntent;

    iput-object p1, v5, Ldev/android/dynamicisland/island/model/IslandItem;->contentIntent:Landroid/app/PendingIntent;

    .line 132
    invoke-static {v0, v1}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->expandedView(Ljava/lang/Object;Landroid/app/Notification;)Landroid/widget/RemoteViews;

    move-result-object p1

    iput-object p1, v5, Ldev/android/dynamicisland/island/model/IslandItem;->remoteView:Landroid/widget/RemoteViews;

    .line 133
    const-string p1, "mActionType"

    const/4 v1, -0x1

    invoke-static {v0, p1, v1}, Ldev/android/dynamicisland/xposed/Refl;->getObjectInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result p1

    iput p1, v5, Ldev/android/dynamicisland/island/model/IslandItem;->actionType:I

    .line 134
    const-string p1, "mPrimaryActionIndex"

    invoke-static {v0, p1, v1}, Ldev/android/dynamicisland/xposed/Refl;->getObjectInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result p1

    iput p1, v5, Ldev/android/dynamicisland/island/model/IslandItem;->primaryActionIndex:I

    .line 135
    invoke-static {v5, v0}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->bindButtonColors(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/Object;)V

    .line 136
    invoke-direct {p0, v5, v0, v2}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->bindButtons(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/Object;Ljava/lang/String;)V

    .line 137
    return-object v5
.end method

.method private static expandedView(Ljava/lang/Object;Landroid/app/Notification;)Landroid/widget/RemoteViews;
    .registers 3

    .line 268
    const-string v0, "mCustomExpandedCardView"

    invoke-static {p0, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/RemoteViews;

    .line 269
    if-nez v0, :cond_13

    .line 270
    const-string v0, "mNowbarExpandRemoteView"

    invoke-static {p0, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Landroid/widget/RemoteViews;

    .line 272
    :cond_13
    if-nez v0, :cond_21

    if-eqz p1, :cond_21

    .line 273
    iget-object p0, p1, Landroid/app/Notification;->bigContentView:Landroid/widget/RemoteViews;

    if-eqz p0, :cond_1e

    iget-object p0, p1, Landroid/app/Notification;->bigContentView:Landroid/widget/RemoteViews;

    goto :goto_20

    :cond_1e
    iget-object p0, p1, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    :goto_20
    move-object v0, p0

    .line 275
    :cond_21
    return-object v0
.end method

.method private static firstFilled(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 321
    invoke-static {p0}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->hasText(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 322
    return-object p0

    .line 324
    :cond_7
    invoke-static {p1}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->hasText(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_e

    goto :goto_f

    :cond_e
    move-object p1, p2

    :goto_f
    return-object p1
.end method

.method private frozenClockText(Ljava/lang/String;Landroid/app/Notification;Landroid/service/notification/StatusBarNotification;Ldev/android/dynamicisland/island/source/OaViews$Chrono;)Ljava/lang/CharSequence;
    .registers 9

    .line 218
    invoke-static {p2}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->isStopwatch(Landroid/app/Notification;)Z

    move-result p2

    if-eqz p2, :cond_f

    iget-object p2, p0, Ldev/android/dynamicisland/island/source/OaCardBuilder;->stopwatchBases:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    goto :goto_10

    :cond_f
    const/4 p1, 0x0

    .line 219
    :goto_10
    if-eqz p1, :cond_2e

    if-eqz p3, :cond_2e

    invoke-virtual {p3}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v0

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    cmp-long p2, v0, v2

    if-ltz p2, :cond_2e

    .line 220
    invoke-virtual {p3}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide p2

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    sub-long/2addr p2, v0

    invoke-static {p2, p3}, Ldev/android/dynamicisland/island/view/IslandView;->formatTimeCentis(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 222
    :cond_2e
    iget-object p1, p4, Ldev/android/dynamicisland/island/source/OaViews$Chrono;->frozenText:Ljava/lang/CharSequence;

    return-object p1
.end method

.method static hasText(Ljava/lang/CharSequence;)Z
    .registers 1

    .line 333
    if-eqz p0, :cond_a

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result p0

    if-lez p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method private static isStopwatch(Landroid/app/Notification;)Z
    .registers 4

    .line 312
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 313
    return v0

    .line 315
    :cond_4
    invoke-virtual {p0}, Landroid/app/Notification;->getChannelId()Ljava/lang/String;

    move-result-object v1

    .line 316
    iget-object p0, p0, Landroid/app/Notification;->category:Ljava/lang/String;

    const-string v2, "stopwatch"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1a

    if-eqz v1, :cond_1b

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1b

    :cond_1a
    const/4 v0, 0x1

    :cond_1b
    return v0
.end method

.method static kindOf(Landroid/app/Notification;Ljava/lang/String;)Ldev/android/dynamicisland/island/model/IslandItem$Kind;
    .registers 3

    .line 67
    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_6

    :cond_4
    iget-object p0, p0, Landroid/app/Notification;->category:Ljava/lang/String;

    .line 68
    :goto_6
    const-string v0, "navigation"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 69
    sget-object p0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->NAVIGATION:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    return-object p0

    .line 71
    :cond_11
    const-string v0, "stopwatch"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "alarm"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "com.sec.android.app.clockpackage"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    goto :goto_43

    .line 74
    :cond_2a
    const-string v0, "com.sec.android.app.voicenote"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_35

    .line 75
    sget-object p0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->RECORDING:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    return-object p0

    .line 77
    :cond_35
    const-string p1, "call"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_40

    sget-object p0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->CALL:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    goto :goto_42

    :cond_40
    sget-object p0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->LIVE:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    :goto_42
    return-object p0

    .line 72
    :cond_43
    :goto_43
    sget-object p0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->TIMER:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    return-object p0
.end method

.method private static showText(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/CharSequence;)V
    .registers 3

    .line 212
    sget-object v0, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->TEXT:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 213
    iput-object p1, p0, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    .line 214
    return-void
.end method

.method private static text(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 328
    invoke-virtual {p0, p1}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p0

    .line 329
    if-nez p0, :cond_8

    const/4 p0, 0x0

    goto :goto_c

    :cond_8
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_c
    return-object p0
.end method


# virtual methods
.method cardFor(Ldev/android/dynamicisland/island/source/OaActivity;)Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 4

    .line 47
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaCardBuilder;->built:Ljava/util/Map;

    iget-object v1, p1, Ldev/android/dynamicisland/island/source/OaActivity;->data:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 48
    if-nez v0, :cond_17

    .line 49
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->build(Ldev/android/dynamicisland/island/source/OaActivity;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v0

    .line 50
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/OaCardBuilder;->built:Ljava/util/Map;

    iget-object p1, p1, Ldev/android/dynamicisland/island/source/OaActivity;->data:Ljava/lang/Object;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    :cond_17
    return-object v0
.end method

.method pruneStopwatches(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;)V"
        }
    .end annotation

    .line 57
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaCardBuilder;->stopwatchBases:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    const/16 v1, 0x10

    if-le v0, v1, :cond_2e

    .line 58
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 59
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_13
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 60
    iget-object v1, v1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 61
    goto :goto_13

    .line 62
    :cond_25
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/OaCardBuilder;->stopwatchBases:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 64
    :cond_2e
    return-void
.end method
