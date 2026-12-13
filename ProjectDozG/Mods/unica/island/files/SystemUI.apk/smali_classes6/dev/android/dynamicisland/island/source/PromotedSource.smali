.class public final Ldev/android/dynamicisland/island/source/PromotedSource;
.super Ljava/lang/Object;
.source "PromotedSource.java"


# static fields
.field private static final DEFAULT_ACCENT:I = -0xf57b01

.field private static final EXTRA_REQUEST_PROMOTED:Ljava/lang/String; = "android.requestPromotedOngoing"

.field private static final EXTRA_SHORT_CRITICAL_TEXT:Ljava/lang/String; = "android.shortCriticalText"

.field private static final IGNORED:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAX_ACTIONS:I = 0x3

.field private static final MAX_ITEMS:I = 0x3

.field private static final PREFIX:Ljava/lang/String; = "live:"

.field private static volatile enabled:Z


# instance fields
.field private final apps:Ldev/android/dynamicisland/island/source/AppLook;

.field private final items:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;"
        }
    .end annotation
.end field

.field private final onChange:Ljava/lang/Runnable;

.field private onShownChanged:Ljava/lang/Runnable;

.field private volatile shownOriginals:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 33
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "com.android.systemui"

    const-string v2, "dev.android.dynamicisland"

    const-string v3, "android"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Ldev/android/dynamicisland/island/source/PromotedSource;->IGNORED:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .registers 4

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    new-instance p2, Ljava/util/LinkedHashMap;

    invoke-direct {p2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p2, p0, Ldev/android/dynamicisland/island/source/PromotedSource;->items:Ljava/util/Map;

    .line 42
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p2

    iput-object p2, p0, Ldev/android/dynamicisland/island/source/PromotedSource;->shownOriginals:Ljava/util/Set;

    .line 43
    new-instance p2, Ldev/android/dynamicisland/island/source/PromotedSource$0;

    invoke-direct {p2}, Ldev/android/dynamicisland/island/source/PromotedSource$0;-><init>()V

    iput-object p2, p0, Ldev/android/dynamicisland/island/source/PromotedSource;->onShownChanged:Ljava/lang/Runnable;

    .line 46
    new-instance p2, Ldev/android/dynamicisland/island/source/AppLook;

    invoke-direct {p2, p1}, Ldev/android/dynamicisland/island/source/AppLook;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Ldev/android/dynamicisland/island/source/PromotedSource;->apps:Ldev/android/dynamicisland/island/source/AppLook;

    .line 47
    iput-object p3, p0, Ldev/android/dynamicisland/island/source/PromotedSource;->onChange:Ljava/lang/Runnable;

    .line 48
    return-void
.end method

.method private build(Landroid/service/notification/StatusBarNotification;)Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 15

    .line 145
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v0

    .line 146
    iget-object v1, v0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 147
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 148
    const-string v3, "android.title"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v3

    .line 149
    const-string v4, "android.text"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v4

    .line 150
    if-nez v4, :cond_1e

    .line 151
    const-string v4, "android.subText"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v4

    .line 153
    :cond_1e
    const-string v5, "android.shortCriticalText"

    invoke-virtual {v1, v5}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v5

    .line 154
    if-nez v3, :cond_2c

    if-nez v4, :cond_2c

    if-nez v5, :cond_2c

    .line 155
    const/4 p1, 0x0

    return-object p1

    .line 157
    :cond_2c
    new-instance v6, Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "live:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ldev/android/dynamicisland/island/model/IslandItem;-><init>(Ljava/lang/String;)V

    .line 158
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Ldev/android/dynamicisland/island/model/IslandItem;->sourceKey:Ljava/lang/String;

    .line 159
    sget-object v7, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->LIVE:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    iput-object v7, v6, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    .line 160
    iput-object v2, v6, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    .line 161
    iget-object v7, p0, Ldev/android/dynamicisland/island/source/PromotedSource;->apps:Ldev/android/dynamicisland/island/source/AppLook;

    invoke-virtual {v7, v2}, Ldev/android/dynamicisland/island/source/AppLook;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Ldev/android/dynamicisland/island/model/IslandItem;->appName:Ljava/lang/CharSequence;

    .line 162
    if-eqz v3, :cond_5f

    goto :goto_61

    :cond_5f
    iget-object v3, v6, Ldev/android/dynamicisland/island/model/IslandItem;->appName:Ljava/lang/CharSequence;

    :goto_61
    iput-object v3, v6, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    .line 163
    iput-object v4, v6, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    .line 164
    iget-object v3, v0, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    iput-object v3, v6, Ldev/android/dynamicisland/island/model/IslandItem;->contentIntent:Landroid/app/PendingIntent;

    .line 165
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v3

    iput-wide v3, v6, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    .line 166
    iget p1, v0, Landroid/app/Notification;->color:I

    if-eqz p1, :cond_7a

    iget p1, v0, Landroid/app/Notification;->color:I

    invoke-static {p1}, Ldev/android/dynamicisland/island/graphics/Colors;->readableOnBlack(I)I

    move-result p1

    goto :goto_7d

    :cond_7a
    const p1, -0xf57b01

    :goto_7d
    iput p1, v6, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    .line 167
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/PromotedSource;->apps:Ldev/android/dynamicisland/island/source/AppLook;

    invoke-virtual {p1, v2}, Ldev/android/dynamicisland/island/source/AppLook;->icon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 168
    iput-object p1, v6, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    .line 169
    const/4 v2, 0x1

    iput-boolean v2, v6, Ldev/android/dynamicisland/island/model/IslandItem;->iconIsImage:Z

    .line 170
    iput-object p1, v6, Ldev/android/dynamicisland/island/model/IslandItem;->cardImage:Landroid/graphics/drawable/Drawable;

    .line 171
    iput-boolean v2, v6, Ldev/android/dynamicisland/island/model/IslandItem;->cardImageIsImage:Z

    .line 172
    iput v2, v6, Ldev/android/dynamicisland/island/model/IslandItem;->actionType:I

    .line 173
    const-string p1, "android.progressMax"

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 174
    const-string v3, "android.progress"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 175
    const/4 v4, 0x0

    if-lez p1, :cond_b7

    const-string v7, "android.progressIndeterminate"

    invoke-virtual {v1, v7, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-nez v7, :cond_b7

    .line 176
    int-to-float v3, v3

    int-to-float p1, p1

    div-float/2addr v3, p1

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1, v3}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v4, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, v6, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    .line 178
    :cond_b7
    const-string p1, "android.showChronometer"

    invoke-virtual {v1, p1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_d8

    iget-wide v7, v0, Landroid/app/Notification;->when:J

    const-wide/16 v9, 0x0

    cmp-long p1, v7, v9

    if-lez p1, :cond_d8

    .line 179
    sget-object p1, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->CHRONOMETER:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object p1, v6, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 180
    iget-wide v3, v0, Landroid/app/Notification;->when:J

    iput-wide v3, v6, Ldev/android/dynamicisland/island/model/IslandItem;->chronoBase:J

    .line 181
    const-string p1, "android.chronometerCountDown"

    invoke-virtual {v1, p1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, v6, Ldev/android/dynamicisland/island/model/IslandItem;->chronoCountDown:Z

    goto :goto_eb

    .line 182
    :cond_d8
    if-eqz v5, :cond_e1

    .line 183
    sget-object p1, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->TEXT:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object p1, v6, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 184
    iput-object v5, v6, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    goto :goto_eb

    .line 185
    :cond_e1
    iget p1, v6, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    cmpl-float p1, p1, v4

    if-ltz p1, :cond_eb

    .line 186
    sget-object p1, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->PROGRESS_RING:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object p1, v6, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 188
    :cond_eb
    :goto_eb
    iget-object p1, v0, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;

    if-eqz p1, :cond_120

    .line 189
    iget-object p1, v0, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;

    array-length v0, p1

    :goto_f2
    if-ge v2, v0, :cond_120

    aget-object v1, p1, v2

    .line 190
    iget-object v3, v1, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    if-eqz v3, :cond_11d

    iget-object v3, v1, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    if-eqz v3, :cond_11d

    iget-object v3, v6, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x3

    if-ge v3, v4, :cond_11d

    .line 191
    iget-object v3, v6, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    new-instance v7, Ldev/android/dynamicisland/island/model/IslandItem$Action;

    iget-object v8, v1, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    iget-object v10, v1, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    iget-object v1, v1, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    invoke-static {v1}, Ldev/android/dynamicisland/island/source/OaSource;->isDestructive(Ljava/lang/CharSequence;)Z

    move-result v12

    const/4 v9, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v7 .. v12}, Ldev/android/dynamicisland/island/model/IslandItem$Action;-><init>(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Landroid/app/PendingIntent;Ljava/lang/Runnable;Z)V

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 189
    :cond_11d
    add-int/lit8 v2, v2, 0x1

    goto :goto_f2

    .line 195
    :cond_120
    return-object v6
.end method

.method public static enabled()Z
    .registers 1

    .line 55
    sget-boolean v0, Ldev/android/dynamicisland/island/source/PromotedSource;->enabled:Z

    return v0
.end method

.method public static isPromoted(Landroid/service/notification/StatusBarNotification;)Z
    .registers 4

    .line 60
    if-nez p0, :cond_4

    const/4 v0, 0x0

    goto :goto_8

    :cond_4
    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v0

    .line 61
    :goto_8
    const/4 v1, 0x0

    if-eqz v0, :cond_78

    iget-object v2, v0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    if-eqz v2, :cond_78

    sget-object v2, Ldev/android/dynamicisland/island/source/PromotedSource;->IGNORED:Ljava/util/Set;

    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v2, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1c

    goto :goto_78

    .line 64
    :cond_1c
    iget p0, v0, Landroid/app/Notification;->flags:I

    and-int/lit16 p0, p0, 0x200

    if-eqz p0, :cond_23

    .line 65
    return v1

    .line 67
    :cond_23
    iget-object p0, v0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v2, "android.template"

    invoke-virtual {p0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 68
    if-eqz p0, :cond_46

    const-string v2, "$MediaStyle"

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_45

    const-string v2, "$CallStyle"

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_45

    .line 69
    const-string v2, "$DecoratedMediaCustomViewStyle"

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_46

    .line 70
    :cond_45
    return v1

    .line 72
    :cond_46
    const-string p0, "call"

    iget-object v2, v0, Landroid/app/Notification;->category:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_77

    iget-object p0, v0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v2, "android.mediaSession"

    invoke-virtual {p0, v2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_5b

    goto :goto_77

    .line 75
    :cond_5b
    const-string p0, "isPromotedOngoing"

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, p0, v2}, Ldev/android/dynamicisland/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 76
    instance-of v2, p0, Ljava/lang/Boolean;

    if-eqz v2, :cond_6e

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    goto :goto_76

    :cond_6e
    iget-object p0, v0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v0, "android.requestPromotedOngoing"

    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    :goto_76
    return p0

    .line 73
    :cond_77
    :goto_77
    return v1

    .line 62
    :cond_78
    :goto_78
    return v1
.end method

.method static synthetic lambda$new$0()V
    .registers 0

    .line 43
    return-void
.end method

.method private publishShown(Ljava/util/Set;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 138
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PromotedSource;->shownOriginals:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 139
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/PromotedSource;->shownOriginals:Ljava/util/Set;

    .line 140
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/PromotedSource;->onShownChanged:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 142
    :cond_f
    return-void
.end method

.method public static setEnabled(Z)V
    .registers 1

    .line 51
    sput-boolean p0, Ldev/android/dynamicisland/island/source/PromotedSource;->enabled:Z

    .line 52
    return-void
.end method


# virtual methods
.method public collect(Ljava/util/List;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 113
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PromotedSource;->items:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_44

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->progressNotifications()Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_44

    .line 117
    :cond_f
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 118
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/PromotedSource;->items:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_40

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 119
    iget-object v3, v2, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    if-eqz v3, :cond_37

    iget-object v3, v2, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_37

    .line 120
    goto :goto_1e

    .line 122
    :cond_37
    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 123
    iget-object v2, v2, Ldev/android/dynamicisland/island/model/IslandItem;->sourceKey:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 124
    goto :goto_1e

    .line 125
    :cond_40
    invoke-direct {p0, v0}, Ldev/android/dynamicisland/island/source/PromotedSource;->publishShown(Ljava/util/Set;)V

    .line 126
    return-void

    .line 114
    :cond_44
    :goto_44
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/source/PromotedSource;->publishShown(Ljava/util/Set;)V

    .line 115
    return-void
.end method

.method public isShownOnIsland(Ljava/lang/String;)Z
    .registers 3

    .line 130
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PromotedSource;->shownOriginals:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public setOnShownChanged(Ljava/lang/Runnable;)V
    .registers 2

    .line 134
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/PromotedSource;->onShownChanged:Ljava/lang/Runnable;

    .line 135
    return-void
.end method

.method snapshot()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;"
        }
    .end annotation

    .line 200
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/PromotedSource;->items:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public update(Ljava/util/List;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/service/notification/StatusBarNotification;",
            ">;)V"
        }
    .end annotation

    .line 81
    sget-boolean v0, Ldev/android/dynamicisland/island/source/PromotedSource;->enabled:Z

    if-nez v0, :cond_5

    .line 82
    return-void

    .line 84
    :cond_5
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 85
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/service/notification/StatusBarNotification;

    .line 86
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v2

    const/4 v3, 0x3

    if-lt v2, v3, :cond_22

    .line 87
    goto :goto_36

    .line 89
    :cond_22
    invoke-static {v1}, Ldev/android/dynamicisland/island/source/PromotedSource;->isPromoted(Landroid/service/notification/StatusBarNotification;)Z

    move-result v2

    if-eqz v2, :cond_2d

    invoke-direct {p0, v1}, Ldev/android/dynamicisland/island/source/PromotedSource;->build(Landroid/service/notification/StatusBarNotification;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v1

    goto :goto_2e

    :cond_2d
    const/4 v1, 0x0

    .line 90
    :goto_2e
    if-eqz v1, :cond_35

    .line 91
    iget-object v2, v1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    :cond_35
    goto :goto_e

    .line 94
    :cond_36
    :goto_36
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result p1

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/PromotedSource;->items:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    const/4 v2, 0x1

    if-eq p1, v1, :cond_45

    move p1, v2

    goto :goto_46

    :cond_45
    const/4 p1, 0x0

    .line 95
    :goto_46
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 96
    iget-object v4, p0, Ldev/android/dynamicisland/island/source/PromotedSource;->items:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 97
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 98
    if-eqz v4, :cond_b4

    iget v5, v4, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    iget v6, v3, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    cmpl-float v5, v5, v6

    if-nez v5, :cond_b4

    iget-wide v5, v4, Ldev/android/dynamicisland/island/model/IslandItem;->chronoBase:J

    iget-wide v7, v3, Ldev/android/dynamicisland/island/model/IslandItem;->chronoBase:J

    cmp-long v5, v5, v7

    if-nez v5, :cond_b4

    iget-object v5, v4, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    .line 99
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v3, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b4

    iget-object v5, v4, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    .line 100
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v3, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b4

    iget-object v4, v4, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    .line 101
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    iget-object v3, v3, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b5

    .line 102
    :cond_b4
    move p1, v2

    .line 104
    :cond_b5
    goto :goto_4e

    .line 105
    :cond_b6
    if-eqz p1, :cond_c7

    .line 106
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/PromotedSource;->items:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 107
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/PromotedSource;->items:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 108
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/PromotedSource;->onChange:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 110
    :cond_c7
    return-void
.end method
