.class public final Ldev/android/dynamicisland/island/model/IslandItem;
.super Ljava/lang/Object;
.source "IslandItem.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/island/model/IslandItem$Kind;,
        Ldev/android/dynamicisland/island/model/IslandItem$Trailing;,
        Ldev/android/dynamicisland/island/model/IslandItem$Action;
    }
.end annotation


# static fields
.field private static final SEQ:Ljava/util/concurrent/atomic/AtomicLong;


# instance fields
.field public accent:I

.field public actionBgColors:[I

.field public actionType:I

.field public final actions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem$Action;",
            ">;"
        }
    .end annotation
.end field

.field public appGlyph:Landroid/graphics/drawable/Drawable;

.field public appIcon:Landroid/graphics/drawable/Drawable;

.field public appName:Ljava/lang/CharSequence;

.field public art:Landroid/graphics/Bitmap;

.field public bigNumber:Z

.field public cardIcon:Landroid/graphics/drawable/Drawable;

.field public cardImage:Landroid/graphics/drawable/Drawable;

.field public cardImageIsImage:Z

.field public cardImageRound:Z

.field public chronoBase:J

.field public chronoCountDown:Z

.field public chronoMillis:Z

.field public chronoPosition:I

.field public contentIntent:Landroid/app/PendingIntent;

.field public cooldownMinutes:I

.field public description:Ljava/lang/CharSequence;

.field public detail:Ljava/lang/CharSequence;

.field public expiresAtUptime:J

.field public expiresAtWall:J

.field public icon:Landroid/graphics/drawable/Drawable;

.field public iconIsImage:Z

.field public isMedia:Z

.field public final key:Ljava/lang/String;

.field public kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

.field public leftImage:Landroid/graphics/drawable/Drawable;

.field public final mediaCustom:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem$Action;",
            ">;"
        }
    .end annotation
.end field

.field public mediaDuration:J

.field public mediaNext:Ljava/lang/Runnable;

.field public mediaOutput:Ljava/lang/CharSequence;

.field public mediaOutputBattery:I

.field public mediaOutputIcon:Landroid/graphics/drawable/Drawable;

.field public mediaPlayPause:Ljava/lang/Runnable;

.field public mediaPosition:J

.field public mediaPositionUpdateTime:J

.field public mediaPrev:Ljava/lang/Runnable;

.field public mediaSeek:Ljava/util/function/LongConsumer;

.field public mediaSpeed:F

.field public otpCode:Ljava/lang/String;

.field public packageName:Ljava/lang/String;

.field public peekMillis:J

.field public pillColor:I

.field public playing:Z

.field public postTime:J

.field public primaryActionIndex:I

.field public profileBadge:Landroid/graphics/drawable/Drawable;

.field public progress:F

.field public progressIndeterminate:Z

.field public progressPointColors:[I

.field public progressPointPositions:[F

.field public progressSegmentColors:[I

.field public progressSegmentStarts:[F

.field public progressStyle:Z

.field public progressStyledByProgress:Z

.field public progressThumb:Landroid/graphics/drawable/Drawable;

.field public progressTrackColor:I

.field public pulsingDot:Z

.field public remoteView:Landroid/widget/RemoteViews;

.field public rightImage:Landroid/graphics/drawable/Drawable;

.field public secondaryIcon:Landroid/graphics/drawable/Drawable;

.field public final seq:J

.field public sliderChange:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field public sliderSteps:I

.field public sliderSubtitle:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "Ljava/lang/Float;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public sliderTrailing:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "Ljava/lang/Float;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public sliderValue:F

.field public sourceKey:Ljava/lang/String;

.field public stage:I

.field public subtitle:Ljava/lang/CharSequence;

.field public title:Ljava/lang/CharSequence;

.field public trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

.field public trailingText:Ljava/lang/CharSequence;

.field public transfer:Z

.field public userId:I

.field public whenMillis:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 22
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Ldev/android/dynamicisland/island/model/IslandItem;->SEQ:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 5

    .line 250
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    sget-object v0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->LIVE:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    iput-object v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    .line 31
    sget-object v0, Ldev/android/dynamicisland/island/model/IslandItem;->SEQ:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v0

    iput-wide v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->seq:J

    .line 43
    const/4 v0, -0x1

    iput v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->stage:I

    .line 97
    iput v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    .line 113
    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Ldev/android/dynamicisland/island/model/IslandItem;->sliderValue:F

    .line 121
    sget-object v2, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->NONE:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object v2, p0, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 123
    iput v1, p0, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    .line 155
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ldev/android/dynamicisland/island/model/IslandItem;->actions:Ljava/util/List;

    .line 157
    iput v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->actionType:I

    .line 161
    iput v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->primaryActionIndex:I

    .line 182
    const-wide/16 v1, -0x1

    iput-wide v1, p0, Ldev/android/dynamicisland/island/model/IslandItem;->mediaPosition:J

    .line 186
    iput-wide v1, p0, Ldev/android/dynamicisland/island/model/IslandItem;->mediaDuration:J

    .line 188
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Ldev/android/dynamicisland/island/model/IslandItem;->mediaSpeed:F

    .line 190
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ldev/android/dynamicisland/island/model/IslandItem;->mediaCustom:Ljava/util/List;

    .line 195
    iput v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->mediaOutputBattery:I

    .line 251
    iput-object p1, p0, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    .line 252
    return-void
.end method


# virtual methods
.method public currentMediaPosition(J)J
    .registers 9

    .line 264
    iget-wide v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->mediaPosition:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_b

    .line 265
    const-wide/16 p1, -0x1

    return-wide p1

    .line 267
    :cond_b
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->playing:Z

    .line 270
    iget-wide v4, p0, Ldev/android/dynamicisland/island/model/IslandItem;->mediaPosition:J

    .line 267
    if-nez v0, :cond_12

    .line 268
    return-wide v4

    .line 270
    :cond_12
    iget-wide v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->mediaPositionUpdateTime:J

    sub-long/2addr p1, v0

    long-to-float p1, p1

    iget p2, p0, Ldev/android/dynamicisland/island/model/IslandItem;->mediaSpeed:F

    mul-float/2addr p1, p2

    float-to-long p1, p1

    add-long/2addr v4, p1

    .line 271
    iget-wide p1, p0, Ldev/android/dynamicisland/island/model/IslandItem;->mediaDuration:J

    cmp-long p1, p1, v2

    if-lez p1, :cond_27

    .line 272
    iget-wide p1, p0, Ldev/android/dynamicisland/island/model/IslandItem;->mediaDuration:J

    invoke-static {v4, v5, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    .line 274
    :cond_27
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public hasChronometer()Z
    .registers 5

    .line 278
    iget-wide v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->chronoBase:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public hasSegments()Z
    .registers 3

    .line 282
    iget-object v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->progressSegmentColors:[I

    if-eqz v0, :cond_17

    iget-object v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->progressSegmentColors:[I

    array-length v0, v0

    if-lez v0, :cond_17

    iget-object v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->progressSegmentStarts:[F

    if-eqz v0, :cond_17

    iget-object v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->progressSegmentStarts:[F

    array-length v0, v0

    iget-object v1, p0, Ldev/android/dynamicisland/island/model/IslandItem;->progressSegmentColors:[I

    array-length v1, v1

    if-ne v0, v1, :cond_17

    const/4 v0, 0x1

    goto :goto_18

    :cond_17
    const/4 v0, 0x0

    :goto_18
    return v0
.end method

.method public hasTeams()Z
    .registers 2

    .line 255
    iget-object v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->leftImage:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_a

    iget-object v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->rightImage:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public priority()I
    .registers 2

    .line 259
    iget-object v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    iget v0, v0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->priority:I

    return v0
.end method

.method public sameCompactLook(Ldev/android/dynamicisland/island/model/IslandItem;)Z
    .registers 4

    .line 288
    if-eqz p1, :cond_3e

    iget-object v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    iget-object v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    iget-object v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iget-object v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    if-ne v0, v1, :cond_3e

    iget v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    iget v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    if-eq v0, v1, :cond_20

    iget-boolean v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->isMedia:Z

    if-eqz v0, :cond_3e

    iget-boolean v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->isMedia:Z

    if-eqz v0, :cond_3e

    :cond_20
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->iconIsImage:Z

    iget-boolean v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->iconIsImage:Z

    if-ne v0, v1, :cond_3e

    iget-boolean v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->pulsingDot:Z

    iget-boolean v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->pulsingDot:Z

    if-ne v0, v1, :cond_3e

    iget v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->pillColor:I

    iget v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->pillColor:I

    if-ne v0, v1, :cond_3e

    invoke-virtual {p0}, Ldev/android/dynamicisland/island/model/IslandItem;->hasTeams()Z

    move-result v0

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/model/IslandItem;->hasTeams()Z

    move-result p1

    if-ne v0, p1, :cond_3e

    const/4 p1, 0x1

    goto :goto_3f

    :cond_3e
    const/4 p1, 0x0

    :goto_3f
    return p1
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    .line 293
    iget-object v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->key:Ljava/lang/String;

    iget-object v1, p0, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "IslandItem{"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
