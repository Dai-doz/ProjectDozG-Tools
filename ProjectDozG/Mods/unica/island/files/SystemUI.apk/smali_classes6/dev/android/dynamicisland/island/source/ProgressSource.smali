.class public final Ldev/android/dynamicisland/island/source/ProgressSource;
.super Ljava/lang/Object;
.source "ProgressSource.java"


# static fields
.field private static final DEFAULT_ACCENT:I = -0xf57b01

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

.field private static final MAX_ITEMS:I = 0x2

.field private static final NOTIFY_INTERVAL_MS:J = 0x1f4L

.field private static final TASK_PREFIX:Ljava/lang/String; = "task:"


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

.field private lastNotify:J

.field private final main:Landroid/os/Handler;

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

.field private final tick:Ljava/lang/Runnable;


# direct methods
.method static bridge synthetic -$$Nest$fgetonChange(Ldev/android/dynamicisland/island/source/ProgressSource;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->onChange:Ljava/lang/Runnable;

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 37
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "com.android.systemui"

    const-string v2, "dev.android.dynamicisland"

    const-string v3, "android"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Ldev/android/dynamicisland/island/source/ProgressSource;->IGNORED:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .registers 5

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Ldev/android/dynamicisland/island/source/ProgressSource$1;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/island/source/ProgressSource$1;-><init>(Ldev/android/dynamicisland/island/source/ProgressSource;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->tick:Ljava/lang/Runnable;

    .line 50
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->items:Ljava/util/Map;

    .line 53
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->shownOriginals:Ljava/util/Set;

    .line 55
    new-instance v0, Ldev/android/dynamicisland/island/source/ProgressSource$0;

    invoke-direct {v0}, Ldev/android/dynamicisland/island/source/ProgressSource$0;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->onShownChanged:Ljava/lang/Runnable;

    .line 58
    new-instance v0, Ldev/android/dynamicisland/island/source/AppLook;

    invoke-direct {v0, p1}, Ldev/android/dynamicisland/island/source/AppLook;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->apps:Ldev/android/dynamicisland/island/source/AppLook;

    .line 59
    iput-object p2, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->main:Landroid/os/Handler;

    .line 60
    iput-object p3, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->onChange:Ljava/lang/Runnable;

    .line 61
    return-void
.end method

.method private static isSpecial(Landroid/app/Notification;Landroid/os/Bundle;)Z
    .registers 5

    .line 231
    const-string v0, "android.template"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 232
    const/4 v1, 0x1

    if-eqz v0, :cond_2a

    const-string v2, "$MediaStyle"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_29

    const-string v2, "$DecoratedMediaCustomViewStyle"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_29

    .line 233
    const-string v2, "$CallStyle"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_29

    const-string v2, "$ProgressStyle"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 234
    :cond_29
    return v1

    .line 236
    :cond_2a
    const-string v0, "android.mediaSession"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_71

    const-string v0, "call"

    iget-object v2, p0, Landroid/app/Notification;->category:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_71

    iget-object v0, p0, Landroid/app/Notification;->category:Ljava/lang/String;

    .line 237
    const-string v2, "transport"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_71

    const-string v0, "navigation"

    iget-object p0, p0, Landroid/app/Notification;->category:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_51

    goto :goto_71

    .line 240
    :cond_51
    invoke-virtual {p1}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_59
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_6f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 241
    const-string v0, "android.ongoingActivityNoti"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6e

    .line 242
    return v1

    .line 244
    :cond_6e
    goto :goto_59

    .line 245
    :cond_6f
    const/4 p0, 0x0

    return p0

    .line 238
    :cond_71
    :goto_71
    return v1
.end method

.method static synthetic lambda$new$0()V
    .registers 0

    .line 55
    return-void
.end method

.method private notifyChanged()V
    .registers 7

    .line 97
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 98
    iget-wide v2, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->lastNotify:J

    const-wide/16 v4, 0x1f4

    add-long/2addr v2, v4

    sub-long/2addr v2, v0

    .line 99
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-gtz v4, :cond_18

    .line 100
    iput-wide v0, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->lastNotify:J

    .line 101
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->onChange:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_29

    .line 103
    :cond_18
    iget-object v4, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->main:Landroid/os/Handler;

    iget-object v5, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->tick:Ljava/lang/Runnable;

    invoke-virtual {v4, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 104
    add-long/2addr v0, v2

    iput-wide v0, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->lastNotify:J

    .line 105
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->main:Landroid/os/Handler;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 107
    :goto_29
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

    .line 145
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->shownOriginals:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 146
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->shownOriginals:Ljava/util/Set;

    .line 147
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->onShownChanged:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 149
    :cond_f
    return-void
.end method


# virtual methods
.method build(Landroid/service/notification/StatusBarNotification;)Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 14

    .line 153
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v0

    .line 154
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 155
    const/4 v2, 0x0

    if-eqz v0, :cond_159

    sget-object v3, Ldev/android/dynamicisland/island/source/ProgressSource;->IGNORED:Ljava/util/Set;

    invoke-interface {v3, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_15

    goto/16 :goto_159

    .line 158
    :cond_15
    iget-object v3, v0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 159
    if-nez v3, :cond_1a

    .line 160
    return-object v2

    .line 162
    :cond_1a
    iget v4, v0, Landroid/app/Notification;->flags:I

    and-int/lit8 v4, v4, 0x42

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_24

    move v4, v6

    goto :goto_25

    :cond_24
    move v4, v5

    .line 163
    :goto_25
    if-eqz v4, :cond_158

    iget v4, v0, Landroid/app/Notification;->flags:I

    and-int/lit16 v4, v4, 0x200

    if-eqz v4, :cond_2f

    goto/16 :goto_158

    .line 166
    :cond_2f
    invoke-static {v0, v3}, Ldev/android/dynamicisland/island/source/ProgressSource;->isSpecial(Landroid/app/Notification;Landroid/os/Bundle;)Z

    move-result v4

    if-eqz v4, :cond_36

    .line 167
    return-object v2

    .line 169
    :cond_36
    const-string v4, "android.progressMax"

    invoke-virtual {v3, v4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 170
    const-string v7, "android.progress"

    invoke-virtual {v3, v7, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 171
    const-string v8, "android.progressIndeterminate"

    invoke-virtual {v3, v8, v5}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    .line 172
    if-lez v4, :cond_50

    if-ltz v7, :cond_50

    if-nez v8, :cond_50

    move v9, v6

    goto :goto_51

    :cond_50
    move v9, v5

    .line 173
    :goto_51
    if-eqz v9, :cond_62

    int-to-float v7, v7

    int-to-float v4, v4

    div-float/2addr v7, v4

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v7}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const/4 v7, 0x0

    invoke-static {v7, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    goto :goto_64

    :cond_62
    const/high16 v4, -0x40800000    # -1.0f

    .line 174
    :goto_64
    if-nez v9, :cond_8c

    .line 177
    invoke-static {}, Ldev/android/dynamicisland/island/rules/RuleStore;->current()Ldev/android/dynamicisland/island/rules/RuleDictionary;

    move-result-object v7

    iget-object v7, v7, Ldev/android/dynamicisland/island/rules/RuleDictionary;->blockedSourcePackages:Ljava/util/Set;

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v7, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7a

    const/4 v7, -0x1

    goto :goto_82

    .line 178
    :cond_7a
    invoke-static {v0}, Ldev/android/dynamicisland/island/detect/NotificationText;->joined(Landroid/app/Notification;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ldev/android/dynamicisland/island/detect/TextProgress;->detect(Ljava/lang/String;)I

    move-result v7

    .line 179
    :goto_82
    if-ltz v7, :cond_8c

    .line 180
    nop

    .line 181
    nop

    .line 182
    int-to-float v4, v7

    const/high16 v7, 0x42c80000    # 100.0f

    div-float/2addr v4, v7

    move v8, v5

    move v9, v6

    .line 185
    :cond_8c
    if-nez v9, :cond_9b

    if-eqz v8, :cond_9a

    const-string v7, "progress"

    iget-object v8, v0, Landroid/app/Notification;->category:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_9b

    .line 186
    :cond_9a
    return-object v2

    .line 188
    :cond_9b
    const-string v7, "android.title"

    invoke-virtual {v3, v7}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v7

    .line 189
    const-string v8, "android.text"

    invoke-virtual {v3, v8}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v8

    .line 190
    if-nez v8, :cond_af

    .line 191
    const-string v8, "android.subText"

    invoke-virtual {v3, v8}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v8

    .line 193
    :cond_af
    if-nez v7, :cond_b4

    if-nez v8, :cond_b4

    .line 194
    return-object v2

    .line 197
    :cond_b4
    new-instance v2, Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v3

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "task:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ldev/android/dynamicisland/island/model/IslandItem;-><init>(Ljava/lang/String;)V

    .line 198
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Ldev/android/dynamicisland/island/model/IslandItem;->sourceKey:Ljava/lang/String;

    .line 199
    sget-object v3, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->TASK:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    iput-object v3, v2, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    .line 200
    iput-object v1, v2, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    .line 201
    iget-object v3, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->apps:Ldev/android/dynamicisland/island/source/AppLook;

    invoke-virtual {v3, v1}, Ldev/android/dynamicisland/island/source/AppLook;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Ldev/android/dynamicisland/island/model/IslandItem;->appName:Ljava/lang/CharSequence;

    .line 202
    if-eqz v7, :cond_e7

    goto :goto_e9

    :cond_e7
    iget-object v7, v2, Ldev/android/dynamicisland/island/model/IslandItem;->appName:Ljava/lang/CharSequence;

    :goto_e9
    iput-object v7, v2, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    .line 203
    iput-object v8, v2, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    .line 204
    iget-object v3, v0, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    iput-object v3, v2, Ldev/android/dynamicisland/island/model/IslandItem;->contentIntent:Landroid/app/PendingIntent;

    .line 205
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v7

    iput-wide v7, v2, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    .line 206
    iget p1, v0, Landroid/app/Notification;->color:I

    if-eqz p1, :cond_102

    iget p1, v0, Landroid/app/Notification;->color:I

    invoke-static {p1}, Ldev/android/dynamicisland/island/graphics/Colors;->readableOnBlack(I)I

    move-result p1

    goto :goto_105

    :cond_102
    const p1, -0xf57b01

    :goto_105
    iput p1, v2, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    .line 207
    if-eqz v9, :cond_10c

    .line 208
    iput v4, v2, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    goto :goto_10e

    .line 210
    :cond_10c
    iput-boolean v6, v2, Ldev/android/dynamicisland/island/model/IslandItem;->progressIndeterminate:Z

    .line 212
    :goto_10e
    sget-object p1, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->PROGRESS_RING:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object p1, v2, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 213
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->apps:Ldev/android/dynamicisland/island/source/AppLook;

    invoke-virtual {p1, v1}, Ldev/android/dynamicisland/island/source/AppLook;->icon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 214
    iput-object p1, v2, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    .line 215
    iput-boolean v6, v2, Ldev/android/dynamicisland/island/model/IslandItem;->iconIsImage:Z

    .line 216
    iput-object p1, v2, Ldev/android/dynamicisland/island/model/IslandItem;->cardImage:Landroid/graphics/drawable/Drawable;

    .line 217
    iput-boolean v6, v2, Ldev/android/dynamicisland/island/model/IslandItem;->cardImageIsImage:Z

    .line 218
    iput v6, v2, Ldev/android/dynamicisland/island/model/IslandItem;->actionType:I

    .line 219
    iget-object p1, v0, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;

    if-eqz p1, :cond_157

    .line 220
    iget-object p1, v0, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;

    array-length v0, p1

    :goto_129
    if-ge v5, v0, :cond_157

    aget-object v1, p1, v5

    .line 221
    iget-object v3, v1, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    if-eqz v3, :cond_154

    iget-object v3, v1, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    if-eqz v3, :cond_154

    iget-object v3, v2, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x3

    if-ge v3, v4, :cond_154

    .line 222
    iget-object v3, v2, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    new-instance v6, Ldev/android/dynamicisland/island/model/IslandItem$Action;

    iget-object v7, v1, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    iget-object v9, v1, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    iget-object v1, v1, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    invoke-static {v1}, Ldev/android/dynamicisland/island/source/OaSource;->isDestructive(Ljava/lang/CharSequence;)Z

    move-result v11

    const/4 v8, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v6 .. v11}, Ldev/android/dynamicisland/island/model/IslandItem$Action;-><init>(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Landroid/app/PendingIntent;Ljava/lang/Runnable;Z)V

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 220
    :cond_154
    add-int/lit8 v5, v5, 0x1

    goto :goto_129

    .line 226
    :cond_157
    return-object v2

    .line 164
    :cond_158
    :goto_158
    return-object v2

    .line 156
    :cond_159
    :goto_159
    return-object v2
.end method

.method public collect(Ljava/util/List;Ljava/lang/String;)V
    .registers 10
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

    .line 111
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->items:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8a

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->progressNotifications()Z

    move-result v0

    if-nez v0, :cond_10

    goto/16 :goto_8a

    .line 115
    :cond_10
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 116
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_19
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 117
    iget-object v3, v2, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    const-string v4, "oa:"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_39

    .line 118
    iget-object v2, v2, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 120
    :cond_39
    goto :goto_19

    .line 121
    :cond_3a
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 122
    iget-object v2, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->items:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_49
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_86

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 123
    iget-object v4, v3, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    if-eqz v4, :cond_62

    iget-object v4, v3, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    invoke-virtual {v4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_62

    .line 124
    goto :goto_49

    .line 126
    :cond_62
    iget-object v4, v3, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    const-string v5, "task:"

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_75

    .line 127
    goto :goto_49

    .line 129
    :cond_75
    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 130
    iget-object v3, v3, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 131
    goto :goto_49

    .line 132
    :cond_86
    invoke-direct {p0, v1}, Ldev/android/dynamicisland/island/source/ProgressSource;->publishShown(Ljava/util/Set;)V

    .line 133
    return-void

    .line 112
    :cond_8a
    :goto_8a
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/source/ProgressSource;->publishShown(Ljava/util/Set;)V

    .line 113
    return-void
.end method

.method public isShownOnIsland(Ljava/lang/String;)Z
    .registers 3

    .line 137
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->shownOriginals:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public setOnShownChanged(Ljava/lang/Runnable;)V
    .registers 2

    .line 141
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->onShownChanged:Ljava/lang/Runnable;

    .line 142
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

    .line 250
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->items:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public update(Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/service/notification/StatusBarNotification;",
            ">;)V"
        }
    .end annotation

    .line 65
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 66
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 67
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_46

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/service/notification/StatusBarNotification;

    .line 68
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v3

    const/4 v4, 0x2

    if-lt v3, v4, :cond_22

    .line 69
    goto :goto_46

    .line 71
    :cond_22
    invoke-static {}, Ldev/android/dynamicisland/island/source/PromotedSource;->enabled()Z

    move-result v3

    if-eqz v3, :cond_30

    invoke-static {v2}, Ldev/android/dynamicisland/island/source/PromotedSource;->isPromoted(Landroid/service/notification/StatusBarNotification;)Z

    move-result v3

    if-eqz v3, :cond_30

    const/4 v3, 0x0

    goto :goto_34

    :cond_30
    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/island/source/ProgressSource;->build(Landroid/service/notification/StatusBarNotification;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v3

    .line 72
    :goto_34
    if-eqz v3, :cond_45

    invoke-virtual {v2}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_45

    .line 73
    iget-object v2, v3, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    :cond_45
    goto :goto_e

    .line 76
    :cond_46
    :goto_46
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result p1

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->items:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    const/4 v2, 0x1

    if-eq p1, v1, :cond_55

    move p1, v2

    goto :goto_56

    :cond_55
    const/4 p1, 0x0

    .line 77
    :goto_56
    if-nez p1, :cond_bc

    .line 78
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_60
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_bc

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 79
    iget-object v4, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->items:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/android/dynamicisland/island/model/IslandItem;

    .line 80
    if-eqz v4, :cond_ba

    iget v5, v4, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldev/android/dynamicisland/island/model/IslandItem;

    iget v6, v6, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    cmpl-float v5, v5, v6

    if-nez v5, :cond_ba

    iget-object v5, v4, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v6, v6, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_ba

    iget-object v4, v4, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    .line 81
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v3, v3, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b9

    goto :goto_ba

    .line 85
    :cond_b9
    goto :goto_60

    .line 82
    :cond_ba
    :goto_ba
    nop

    .line 83
    goto :goto_bd

    .line 87
    :cond_bc
    move v2, p1

    :goto_bd
    if-nez v2, :cond_c0

    .line 88
    return-void

    .line 90
    :cond_c0
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->items:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 91
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/ProgressSource;->items:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 92
    invoke-direct {p0}, Ldev/android/dynamicisland/island/source/ProgressSource;->notifyChanged()V

    .line 93
    return-void
.end method
