.class final Ldev/android/dynamicisland/island/source/CallCardBuilder;
.super Ljava/lang/Object;
.source "CallCardBuilder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;
    }
.end annotation


# static fields
.field private static final GLYPH_END_CALL:I = 0x9

.field private static final GLYPH_SPEAKER:I = 0xa

.field private static final INCALLUI:Ljava/lang/String; = "com.samsung.android.incallui"

.field private static final SPEAKER_TOGGLE:Ljava/lang/String; = "com.samsung.rcs.intent.action.SPEAKER_TOGGLE"

.field private static final TELECOM_PACKAGES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final afterSpeakerToggle:Ljava/lang/Runnable;

.field private final ctx:Landroid/content/Context;

.field private final icons:Ldev/android/dynamicisland/island/source/IconLoader;

.field private final reader:Ldev/android/dynamicisland/island/source/OaReader;


# direct methods
.method public static synthetic $r8$lambda$q8ioQmmehoV9FZsMwiEzdBv6myY(Ldev/android/dynamicisland/island/source/CallCardBuilder;Landroid/app/PendingIntent;Z)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/island/source/CallCardBuilder;->lambda$addButtons$0(Landroid/app/PendingIntent;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$wNb7QfSRZvBFNmX7x9TMVaTbuCY(Ldev/android/dynamicisland/island/source/CallCardBuilder;ZLandroid/app/PendingIntent;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/island/source/CallCardBuilder;->lambda$addButtons$1(ZLandroid/app/PendingIntent;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 8

    .line 34
    new-instance v0, Ljava/util/HashSet;

    const-string v6, "com.android.dialer"

    const-string v7, "com.android.incallui"

    const-string v1, "com.samsung.android.incallui"

    const-string v2, "com.samsung.android.dialer"

    const-string v3, "com.android.server.telecom"

    const-string v4, "com.android.phone"

    const-string v5, "com.google.android.dialer"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Ldev/android/dynamicisland/island/source/CallCardBuilder;->TELECOM_PACKAGES:Ljava/util/Set;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ldev/android/dynamicisland/island/source/IconLoader;Ldev/android/dynamicisland/island/source/OaReader;Ljava/lang/Runnable;)V
    .registers 5

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder;->ctx:Landroid/content/Context;

    .line 52
    iput-object p2, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder;->icons:Ldev/android/dynamicisland/island/source/IconLoader;

    .line 53
    iput-object p3, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder;->reader:Ldev/android/dynamicisland/island/source/OaReader;

    .line 54
    iput-object p4, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder;->afterSpeakerToggle:Ljava/lang/Runnable;

    .line 55
    return-void
.end method

.method private addButtons(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/Object;Ljava/lang/String;)V
    .registers 16

    .line 159
    nop

    .line 160
    nop

    .line 161
    nop

    .line 162
    nop

    .line 163
    const/4 v0, 0x0

    if-nez p2, :cond_9

    move-object p2, v0

    goto :goto_f

    :cond_9
    const-string v1, "mActions"

    invoke-static {p2, v1}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    .line 164
    :goto_f
    instance-of v1, p2, Ljava/util/List;

    if-eqz v1, :cond_5e

    .line 165
    check-cast p2, Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    move-object v1, v0

    move-object v2, v1

    move-object v3, v2

    :cond_1c
    :goto_1c
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5c

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 166
    instance-of v5, v4, Landroid/app/Notification$Action;

    if-nez v5, :cond_2b

    .line 167
    goto :goto_1c

    .line 169
    :cond_2b
    check-cast v4, Landroid/app/Notification$Action;

    .line 170
    iget-object v5, v4, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    if-eqz v5, :cond_1c

    iget-object v5, v4, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    if-nez v5, :cond_36

    .line 171
    goto :goto_1c

    .line 173
    :cond_36
    if-nez v1, :cond_45

    .line 175
    iget-object v1, v4, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    .line 176
    iget-object v3, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder;->icons:Ldev/android/dynamicisland/island/source/IconLoader;

    invoke-virtual {v4}, Landroid/app/Notification$Action;->getIcon()Landroid/graphics/drawable/Icon;

    move-result-object v4

    invoke-virtual {v3, v4, p3}, Ldev/android/dynamicisland/island/source/IconLoader;->load(Landroid/graphics/drawable/Icon;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    goto :goto_5b

    .line 177
    :cond_45
    iget-object v5, v4, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    invoke-static {v5}, Ldev/android/dynamicisland/island/source/ActionWords;->isSpeaker(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_50

    .line 178
    iget-object v0, v4, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    goto :goto_5b

    .line 179
    :cond_50
    if-nez v2, :cond_5b

    iget-object v5, v4, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    invoke-static {v5}, Ldev/android/dynamicisland/island/source/ActionWords;->isMute(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_5b

    .line 180
    move-object v2, v4

    .line 182
    :cond_5b
    :goto_5b
    goto :goto_1c

    .line 165
    :cond_5c
    move-object v5, v3

    goto :goto_61

    .line 164
    :cond_5e
    move-object v1, v0

    move-object v2, v1

    move-object v5, v2

    .line 185
    :goto_61
    if-eqz p3, :cond_6e

    sget-object p2, Ldev/android/dynamicisland/island/source/CallCardBuilder;->TELECOM_PACKAGES:Ljava/util/Set;

    invoke-interface {p2, p3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6c

    goto :goto_6e

    :cond_6c
    const/4 p2, 0x0

    goto :goto_6f

    :cond_6e
    :goto_6e
    const/4 p2, 0x1

    .line 186
    :goto_6f
    iget-object v3, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder;->ctx:Landroid/content/Context;

    const-class v4, Landroid/media/AudioManager;

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/AudioManager;

    .line 187
    if-eqz v3, :cond_9e

    if-nez p2, :cond_7f

    if-eqz v0, :cond_9e

    .line 188
    :cond_7f
    nop

    .line 189
    new-instance v6, Ldev/android/dynamicisland/island/model/IslandItem$Action;

    new-instance v10, Ldev/android/dynamicisland/island/source/CallCardBuilder$0;

    invoke-direct {v10, p0, v0, p2}, Ldev/android/dynamicisland/island/source/CallCardBuilder$0;-><init>(Ldev/android/dynamicisland/island/source/CallCardBuilder;Landroid/app/PendingIntent;Z)V

    const/4 v11, 0x0

    const-string v7, "Speaker"

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v6 .. v11}, Ldev/android/dynamicisland/island/model/IslandItem$Action;-><init>(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Landroid/app/PendingIntent;Ljava/lang/Runnable;Z)V

    .line 190
    const/16 v0, 0xa

    iput v0, v6, Ldev/android/dynamicisland/island/model/IslandItem$Action;->glyph:I

    .line 191
    invoke-static {v3}, Ldev/android/dynamicisland/island/source/CallCardBuilder;->isSpeakerRoute(Landroid/media/AudioManager;)Z

    move-result v0

    iput-boolean v0, v6, Ldev/android/dynamicisland/island/model/IslandItem$Action;->active:Z

    .line 192
    iget-object v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 194
    :cond_9e
    if-eqz v2, :cond_ba

    .line 195
    iget-object v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    new-instance v6, Ldev/android/dynamicisland/island/model/IslandItem$Action;

    iget-object v7, v2, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    iget-object v3, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder;->icons:Ldev/android/dynamicisland/island/source/IconLoader;

    invoke-virtual {v2}, Landroid/app/Notification$Action;->getIcon()Landroid/graphics/drawable/Icon;

    move-result-object v4

    invoke-virtual {v3, v4, p3}, Ldev/android/dynamicisland/island/source/IconLoader;->load(Landroid/graphics/drawable/Icon;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    iget-object v9, v2, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v6 .. v11}, Ldev/android/dynamicisland/island/model/IslandItem$Action;-><init>(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Landroid/app/PendingIntent;Ljava/lang/Runnable;Z)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 197
    :cond_ba
    if-nez p2, :cond_be

    if-eqz v1, :cond_d8

    .line 198
    :cond_be
    nop

    .line 199
    new-instance v3, Ldev/android/dynamicisland/island/model/IslandItem$Action;

    new-instance v7, Ldev/android/dynamicisland/island/source/CallCardBuilder$1;

    invoke-direct {v7, p0, p2, v1}, Ldev/android/dynamicisland/island/source/CallCardBuilder$1;-><init>(Ldev/android/dynamicisland/island/source/CallCardBuilder;ZLandroid/app/PendingIntent;)V

    const/4 v8, 0x1

    const-string v4, "End call"

    const/4 v6, 0x0

    invoke-direct/range {v3 .. v8}, Ldev/android/dynamicisland/island/model/IslandItem$Action;-><init>(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Landroid/app/PendingIntent;Ljava/lang/Runnable;Z)V

    .line 200
    if-nez v5, :cond_d3

    .line 201
    const/16 p2, 0x9

    iput p2, v3, Ldev/android/dynamicisland/island/model/IslandItem$Action;->glyph:I

    .line 203
    :cond_d3
    iget-object p1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 205
    :cond_d8
    return-void
.end method

.method private card(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 7

    .line 90
    new-instance v0, Ldev/android/dynamicisland/island/model/IslandItem;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "call:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ldev/android/dynamicisland/island/model/IslandItem;-><init>(Ljava/lang/String;)V

    .line 91
    sget-object v1, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->CALL:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    iput-object v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    .line 92
    iput-object p3, v0, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    .line 93
    const v1, -0xcb38a7

    iput v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    .line 95
    const-string v1, "notificationIconView"

    invoke-static {p1, v1}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ldev/android/dynamicisland/island/source/CallCardBuilder;->copyOfShownIcon(Ljava/lang/Object;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 96
    if-eqz v1, :cond_31

    move-object v2, v1

    goto :goto_37

    :cond_31
    iget-object v2, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder;->icons:Ldev/android/dynamicisland/island/source/IconLoader;

    invoke-virtual {v2, p3}, Ldev/android/dynamicisland/island/source/IconLoader;->appIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    :goto_37
    iput-object v2, v0, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    .line 97
    const/4 v2, 0x1

    if-nez v1, :cond_3e

    move v1, v2

    goto :goto_3f

    :cond_3e
    const/4 v1, 0x0

    :goto_3f
    iput-boolean v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->iconIsImage:Z

    .line 98
    const-string v1, "appName"

    invoke-static {p1, v1}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->appName:Ljava/lang/CharSequence;

    .line 99
    iget-object v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->appName:Ljava/lang/CharSequence;

    if-nez v1, :cond_57

    if-eqz p3, :cond_57

    .line 100
    invoke-direct {p0, p3}, Ldev/android/dynamicisland/island/source/CallCardBuilder;->labelOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->appName:Ljava/lang/CharSequence;

    .line 102
    :cond_57
    iget-object v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->appName:Ljava/lang/CharSequence;

    iput-object v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    .line 103
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder;->icons:Ldev/android/dynamicisland/island/source/IconLoader;

    invoke-virtual {v1, p3}, Ldev/android/dynamicisland/island/source/IconLoader;->appIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->cardImage:Landroid/graphics/drawable/Drawable;

    .line 104
    iput-boolean v2, v0, Ldev/android/dynamicisland/island/model/IslandItem;->cardImageIsImage:Z

    .line 105
    const-string v1, "intent"

    invoke-static {p1, v1}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/PendingIntent;

    iput-object v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->contentIntent:Landroid/app/PendingIntent;

    .line 107
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder;->reader:Ldev/android/dynamicisland/island/source/OaReader;

    invoke-virtual {v1, p2}, Ldev/android/dynamicisland/island/source/OaReader;->nowBarOnly(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    .line 108
    if-eqz p2, :cond_9d

    .line 109
    const-string v1, "mPrimaryInfo"

    invoke-static {p2, v1}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 110
    invoke-static {v1}, Ldev/android/dynamicisland/island/source/OaCardBuilder;->hasText(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_87

    .line 111
    iput-object v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    .line 113
    :cond_87
    iget-object v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->appName:Ljava/lang/CharSequence;

    iput-object v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    .line 114
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder;->icons:Ldev/android/dynamicisland/island/source/IconLoader;

    const-string v2, "mNowbarIcon"

    invoke-static {p2, v2}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/Icon;

    invoke-virtual {v1, v2}, Ldev/android/dynamicisland/island/source/IconLoader;->load(Landroid/graphics/drawable/Icon;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 115
    if-eqz v1, :cond_9d

    .line 116
    iput-object v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->cardImage:Landroid/graphics/drawable/Drawable;

    .line 119
    :cond_9d
    invoke-direct {p0, v0, p2, p3}, Ldev/android/dynamicisland/island/source/CallCardBuilder;->addButtons(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/Object;Ljava/lang/String;)V

    .line 120
    invoke-static {v0, p1}, Ldev/android/dynamicisland/island/source/CallCardBuilder;->startClock(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/Object;)V

    .line 121
    const-wide p1, 0x7fffffffffffffffL

    iput-wide p1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    .line 122
    return-object v0
.end method

.method private static chipState(Ljava/lang/Object;Ljava/lang/Object;)Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;
    .registers 4

    .line 83
    const-string v0, "isOngoing"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Ldev/android/dynamicisland/xposed/Refl;->getBool(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_c

    .line 84
    sget-object p0, Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;->NONE:Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;

    return-object p0

    .line 86
    :cond_c
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v0, "hasOngoingCall"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Ldev/android/dynamicisland/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    sget-object p0, Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;->SHOWN:Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;

    goto :goto_21

    :cond_1f
    sget-object p0, Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;->APP_VISIBLE:Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;

    :goto_21
    return-object p0
.end method

.method private static copyOfShownIcon(Ljava/lang/Object;)Landroid/graphics/drawable/Drawable;
    .registers 3

    .line 141
    instance-of v0, p0, Landroid/widget/ImageView;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 142
    return-object v1

    .line 144
    :cond_6
    check-cast p0, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 145
    if-eqz p0, :cond_20

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v0

    if-eqz v0, :cond_20

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    :cond_20
    return-object v1
.end method

.method private endCall(ZLandroid/app/PendingIntent;)V
    .registers 4

    .line 218
    if-eqz p1, :cond_21

    .line 220
    :try_start_2
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder;->ctx:Landroid/content/Context;

    const-class v0, Landroid/telecom/TelecomManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telecom/TelecomManager;

    .line 221
    if-eqz p1, :cond_1a

    invoke-virtual {p1}, Landroid/telecom/TelecomManager;->endCall()Z

    move-result p1

    if-eqz p1, :cond_1a

    .line 222
    const-string p1, "call ended via telecom"

    invoke-static {p1}, Ldev/android/dynamicisland/xposed/XLog;->i(Ljava/lang/String;)V
    :try_end_19
    .catchall {:try_start_2 .. :try_end_19} :catchall_1b

    .line 223
    return-void

    .line 227
    :cond_1a
    goto :goto_21

    .line 225
    :catchall_1b
    move-exception p1

    .line 226
    const-string v0, "telecom endCall failed"

    invoke-static {v0, p1}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 229
    :cond_21
    :goto_21
    if-nez p2, :cond_24

    .line 230
    return-void

    .line 233
    :cond_24
    :try_start_24
    invoke-direct {p0, p2}, Ldev/android/dynamicisland/island/source/CallCardBuilder;->sendFromBackground(Landroid/app/PendingIntent;)V

    .line 234
    const-string p1, "call hang-up intent sent"

    invoke-static {p1}, Ldev/android/dynamicisland/xposed/XLog;->i(Ljava/lang/String;)V
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2d

    .line 237
    goto :goto_33

    .line 235
    :catchall_2d
    move-exception p1

    .line 236
    const-string p2, "hang-up intent failed"

    invoke-static {p2, p1}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 238
    :goto_33
    return-void
.end method

.method private static isSpeakerRoute(Landroid/media/AudioManager;)Z
    .registers 3

    .line 209
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/media/AudioManager;->getCommunicationDevice()Landroid/media/AudioDeviceInfo;

    move-result-object p0

    .line 210
    if-eqz p0, :cond_f

    invoke-virtual {p0}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result p0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_10

    const/4 v1, 0x2

    if-ne p0, v1, :cond_f

    const/4 v0, 0x1

    :cond_f
    return v0

    .line 211
    :catchall_10
    move-exception p0

    .line 212
    return v0
.end method

.method private labelOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 133
    :try_start_0
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 134
    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1
    :try_end_13
    .catchall {:try_start_0 .. :try_end_13} :catchall_14

    return-object p1

    .line 135
    :catchall_14
    move-exception v0

    .line 136
    return-object p1
.end method

.method private synthetic lambda$addButtons$0(Landroid/app/PendingIntent;Z)V
    .registers 3

    .line 189
    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/island/source/CallCardBuilder;->toggleSpeaker(Landroid/app/PendingIntent;Z)V

    return-void
.end method

.method private synthetic lambda$addButtons$1(ZLandroid/app/PendingIntent;)V
    .registers 3

    .line 199
    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/island/source/CallCardBuilder;->endCall(ZLandroid/app/PendingIntent;)V

    return-void
.end method

.method static packageOfKey(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 127
    const-string v0, "\\|"

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    .line 128
    array-length v0, p0

    const/4 v1, 0x1

    if-le v0, v1, :cond_16

    aget-object v0, p0, v1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_16

    aget-object p0, p0, v1

    goto :goto_17

    :cond_16
    const/4 p0, 0x0

    :goto_17
    return-object p0
.end method

.method private sendFromBackground(Landroid/app/PendingIntent;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/app/PendingIntent$CanceledException;
        }
    .end annotation

    .line 256
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    .line 257
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    .line 258
    iget-object v3, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder;->ctx:Landroid/content/Context;

    const/4 v8, 0x0

    invoke-virtual {v0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v9

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p1

    invoke-virtual/range {v2 .. v9}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;Landroid/app/PendingIntent$OnFinished;Landroid/os/Handler;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 259
    return-void
.end method

.method private static startClock(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/Object;)V
    .registers 6

    .line 149
    const-string v0, "callStartTime"

    invoke-static {p1, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 150
    instance-of v0, p1, Ljava/lang/Long;

    if-eqz v0, :cond_23

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_23

    .line 151
    sget-object v0, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->CHRONOMETER:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 152
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iput-wide v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->chronoBase:J

    .line 153
    const/4 p1, 0x0

    iput-boolean p1, p0, Ldev/android/dynamicisland/island/model/IslandItem;->chronoCountDown:Z

    .line 155
    :cond_23
    return-void
.end method

.method private toggleSpeaker(Landroid/app/PendingIntent;Z)V
    .registers 4

    .line 242
    if-eqz p2, :cond_1c

    .line 243
    :try_start_2
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder;->ctx:Landroid/content/Context;

    new-instance p2, Landroid/content/Intent;

    const-string v0, "com.samsung.rcs.intent.action.SPEAKER_TOGGLE"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "com.samsung.android.incallui"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 244
    const-string p1, "speaker toggled via incallui"

    invoke-static {p1}, Ldev/android/dynamicisland/xposed/XLog;->i(Ljava/lang/String;)V

    goto :goto_2d

    .line 249
    :catchall_1a
    move-exception p1

    goto :goto_27

    .line 245
    :cond_1c
    if-eqz p1, :cond_2d

    .line 246
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/source/CallCardBuilder;->sendFromBackground(Landroid/app/PendingIntent;)V

    .line 247
    const-string p1, "speaker toggled via call action"

    invoke-static {p1}, Ldev/android/dynamicisland/xposed/XLog;->i(Ljava/lang/String;)V
    :try_end_26
    .catchall {:try_start_2 .. :try_end_26} :catchall_1a

    goto :goto_2d

    .line 250
    :goto_27
    const-string p2, "speaker toggle failed"

    invoke-static {p2, p1}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2e

    .line 251
    :cond_2d
    :goto_2d
    nop

    .line 252
    :goto_2e
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder;->afterSpeakerToggle:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 253
    return-void
.end method


# virtual methods
.method collect(Ljava/lang/Object;Ljava/util/List;Ljava/util/Collection;Ljava/util/Set;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 59
    const/4 v0, 0x0

    if-nez p1, :cond_5

    move-object v1, v0

    goto :goto_b

    :cond_5
    const-string v1, "callNotificationInfo"

    invoke-static {p1, v1}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 60
    :goto_b
    if-nez v1, :cond_e

    goto :goto_16

    :cond_e
    const-string v0, "key"

    invoke-static {v1, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 61
    :goto_16
    if-nez v0, :cond_19

    .line 62
    return-void

    .line 64
    :cond_19
    const-string v2, "packageName"

    invoke-static {v1, v2}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 65
    if-nez v2, :cond_27

    .line 66
    invoke-static {v0}, Ldev/android/dynamicisland/island/source/CallCardBuilder;->packageOfKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 68
    :cond_27
    if-eqz v2, :cond_2c

    .line 69
    invoke-interface {p3, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 71
    :cond_2c
    invoke-static {p1, v1}, Ldev/android/dynamicisland/island/source/CallCardBuilder;->chipState(Ljava/lang/Object;Ljava/lang/Object;)Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;

    move-result-object p1

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;->ordinal()I

    move-result p1

    packed-switch p1, :pswitch_data_58

    .line 78
    :pswitch_37
    invoke-direct {p0, v1, v0, v2}, Ldev/android/dynamicisland/island/source/CallCardBuilder;->card(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 80
    return-void

    .line 75
    :pswitch_3f
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "call:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p4, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 76
    return-void

    .line 73
    :pswitch_56
    return-void

    nop

    :pswitch_data_58
    .packed-switch 0x0
        :pswitch_56
        :pswitch_37
        :pswitch_3f
    .end packed-switch
.end method
