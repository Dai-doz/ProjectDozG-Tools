.class final Ldev/android/dynamicisland/island/source/MediaSource$Session;
.super Landroid/media/session/MediaController$Callback;
.source "MediaSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/island/source/MediaSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Session"
.end annotation


# instance fields
.field private accent:I

.field private accentArt:Landroid/graphics/Bitmap;

.field card:Ldev/android/dynamicisland/island/model/IslandItem;

.field final controller:Landroid/media/session/MediaController;

.field lastActive:J

.field meta:Landroid/media/MediaMetadata;

.field state:Landroid/media/session/PlaybackState;

.field final synthetic this$0:Ldev/android/dynamicisland/island/source/MediaSource;


# direct methods
.method public static synthetic $r8$lambda$NjMhHdsqyD5usipOsPDx6yGECKk(Ldev/android/dynamicisland/island/source/MediaSource$Session;Landroid/media/session/MediaController$TransportControls;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->lambda$bindPlayback$0(Landroid/media/session/MediaController$TransportControls;)V

    return-void
.end method

.method constructor <init>(Ldev/android/dynamicisland/island/source/MediaSource;Landroid/media/session/MediaController;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 262
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->this$0:Ldev/android/dynamicisland/island/source/MediaSource;

    invoke-direct {p0}, Landroid/media/session/MediaController$Callback;-><init>()V

    .line 260
    const/4 v0, -0x1

    iput v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->accent:I

    .line 263
    iput-object p2, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->controller:Landroid/media/session/MediaController;

    .line 264
    invoke-virtual {p2}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->state:Landroid/media/session/PlaybackState;

    .line 265
    invoke-virtual {p2}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->meta:Landroid/media/MediaMetadata;

    .line 266
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 267
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->lastActive:J

    .line 269
    :cond_22
    invoke-static {p1}, Ldev/android/dynamicisland/island/source/MediaSource;->-$$Nest$fgetmain(Ldev/android/dynamicisland/island/source/MediaSource;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p2, p0, p1}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V

    .line 270
    return-void
.end method

.method private bindCustomActions(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/String;)V
    .registers 13

    .line 453
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->state:Landroid/media/session/PlaybackState;

    if-eqz v0, :cond_5e

    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->state:Landroid/media/session/PlaybackState;

    invoke-virtual {v0}, Landroid/media/session/PlaybackState;->getCustomActions()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_d

    goto :goto_5e

    .line 456
    :cond_d
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v1

    .line 457
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->state:Landroid/media/session/PlaybackState;

    invoke-virtual {v0}, Landroid/media/session/PlaybackState;->getCustomActions()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/media/session/PlaybackState$CustomAction;

    .line 460
    :try_start_2a
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->this$0:Ldev/android/dynamicisland/island/source/MediaSource;

    invoke-static {v0}, Ldev/android/dynamicisland/island/source/MediaSource;->-$$Nest$fgetassets(Ldev/android/dynamicisland/island/source/MediaSource;)Ldev/android/dynamicisland/island/source/AppAssets;

    move-result-object v0

    invoke-virtual {v3}, Landroid/media/session/PlaybackState$CustomAction;->getIcon()I

    move-result v4

    invoke-virtual {v0, p2, v4}, Ldev/android/dynamicisland/island/source/AppAssets;->actionIcon(Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_38
    .catchall {:try_start_2a .. :try_end_38} :catchall_3a

    .line 463
    move-object v6, v0

    goto :goto_3d

    .line 461
    :catchall_3a
    move-exception v0

    .line 462
    const/4 v0, 0x0

    move-object v6, v0

    .line 464
    :goto_3d
    iget-object v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->mediaCustom:Ljava/util/List;

    new-instance v4, Ldev/android/dynamicisland/island/model/IslandItem$Action;

    invoke-virtual {v3}, Landroid/media/session/PlaybackState$CustomAction;->getName()Ljava/lang/CharSequence;

    move-result-object v5

    new-instance v8, Ldev/android/dynamicisland/island/source/MediaSource$Session$4;

    invoke-direct {v8, v1, v3}, Ldev/android/dynamicisland/island/source/MediaSource$Session$4;-><init>(Landroid/media/session/MediaController$TransportControls;Landroid/media/session/PlaybackState$CustomAction;)V

    const/4 v9, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v4 .. v9}, Ldev/android/dynamicisland/island/model/IslandItem$Action;-><init>(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Landroid/app/PendingIntent;Ljava/lang/Runnable;Z)V

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 466
    iget-object v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->mediaCustom:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_5c

    .line 467
    goto :goto_5d

    .line 469
    :cond_5c
    goto :goto_1d

    .line 470
    :cond_5d
    :goto_5d
    return-void

    .line 454
    :cond_5e
    :goto_5e
    return-void
.end method

.method private bindImages(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 384
    nop

    .line 385
    const-string v0, "android.media.metadata.ART"

    const-string v1, "android.media.metadata.DISPLAY_ICON"

    const-string v2, "android.media.metadata.ALBUM_ART"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_d
    const/4 v3, 0x3

    if-ge v2, v3, :cond_1e

    aget-object v1, v0, v2

    .line 387
    iget-object v3, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->meta:Landroid/media/MediaMetadata;

    invoke-virtual {v3, v1}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 388
    if-eqz v1, :cond_1b

    .line 389
    goto :goto_1e

    .line 385
    :cond_1b
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 392
    :cond_1e
    :goto_1e
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->this$0:Ldev/android/dynamicisland/island/source/MediaSource;

    invoke-virtual {v0, p2, v1, p3}, Ldev/android/dynamicisland/island/source/MediaSource;->resolveArt(Ljava/lang/String;Landroid/graphics/Bitmap;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p3

    .line 393
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->accentArt:Landroid/graphics/Bitmap;

    if-eq p3, v0, :cond_4a

    .line 394
    iput-object p3, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->accentArt:Landroid/graphics/Bitmap;

    .line 395
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->this$0:Ldev/android/dynamicisland/island/source/MediaSource;

    invoke-static {v0}, Ldev/android/dynamicisland/island/source/MediaSource;->-$$Nest$fgetcovers(Ldev/android/dynamicisland/island/source/MediaSource;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/android/dynamicisland/island/source/MediaSource$Cover;

    .line 396
    if-nez p3, :cond_3a

    const/4 v0, -0x1

    goto :goto_48

    :cond_3a
    if-eqz v0, :cond_44

    iget-object v1, v0, Ldev/android/dynamicisland/island/source/MediaSource$Cover;->art:Landroid/graphics/Bitmap;

    if-eq v1, p3, :cond_41

    goto :goto_44

    :cond_41
    iget v0, v0, Ldev/android/dynamicisland/island/source/MediaSource$Cover;->accent:I

    goto :goto_48

    :cond_44
    :goto_44
    invoke-static {p3}, Ldev/android/dynamicisland/island/source/CoverAccent;->of(Landroid/graphics/Bitmap;)I

    move-result v0

    :goto_48
    iput v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->accent:I

    .line 398
    :cond_4a
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->this$0:Ldev/android/dynamicisland/island/source/MediaSource;

    invoke-static {v0}, Ldev/android/dynamicisland/island/source/MediaSource;->-$$Nest$fgetassets(Ldev/android/dynamicisland/island/source/MediaSource;)Ldev/android/dynamicisland/island/source/AppAssets;

    move-result-object v0

    invoke-virtual {v0, p2}, Ldev/android/dynamicisland/island/source/AppAssets;->icon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 399
    iput-object p3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->art:Landroid/graphics/Bitmap;

    .line 400
    if-eqz p3, :cond_7b

    .line 401
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->this$0:Ldev/android/dynamicisland/island/source/MediaSource;

    invoke-static {v1}, Ldev/android/dynamicisland/island/source/MediaSource;->-$$Nest$fgetctx(Ldev/android/dynamicisland/island/source/MediaSource;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1, p3}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iput-object v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    .line 402
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->this$0:Ldev/android/dynamicisland/island/source/MediaSource;

    invoke-static {v1}, Ldev/android/dynamicisland/island/source/MediaSource;->-$$Nest$fgetctx(Ldev/android/dynamicisland/island/source/MediaSource;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1, p3}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iput-object v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->cardImage:Landroid/graphics/drawable/Drawable;

    goto :goto_7f

    .line 404
    :cond_7b
    iput-object p2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->icon:Landroid/graphics/drawable/Drawable;

    .line 405
    iput-object p2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->cardImage:Landroid/graphics/drawable/Drawable;

    .line 407
    :goto_7f
    const/4 p3, 0x1

    iput-boolean p3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->iconIsImage:Z

    .line 408
    iput-boolean p3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->cardImageIsImage:Z

    .line 409
    iget p3, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->accent:I

    iput p3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    .line 410
    iput-object p2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->appIcon:Landroid/graphics/drawable/Drawable;

    .line 411
    instance-of p3, p2, Landroid/graphics/drawable/AdaptiveIconDrawable;

    if-eqz p3, :cond_9c

    .line 412
    check-cast p2, Landroid/graphics/drawable/AdaptiveIconDrawable;

    invoke-virtual {p2}, Landroid/graphics/drawable/AdaptiveIconDrawable;->getMonochrome()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 413
    if-eqz p2, :cond_9c

    .line 414
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->appGlyph:Landroid/graphics/drawable/Drawable;

    .line 417
    :cond_9c
    return-void
.end method

.method private bindOutput(Ldev/android/dynamicisland/island/model/IslandItem;)V
    .registers 4

    .line 420
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->this$0:Ldev/android/dynamicisland/island/source/MediaSource;

    invoke-static {v0}, Ldev/android/dynamicisland/island/source/MediaSource;->-$$Nest$fgetoutput(Ldev/android/dynamicisland/island/source/MediaSource;)Ldev/android/dynamicisland/island/source/OutputSource;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 v0, 0x0

    goto :goto_14

    :cond_a
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->this$0:Ldev/android/dynamicisland/island/source/MediaSource;

    invoke-static {v0}, Ldev/android/dynamicisland/island/source/MediaSource;->-$$Nest$fgetoutput(Ldev/android/dynamicisland/island/source/MediaSource;)Ldev/android/dynamicisland/island/source/OutputSource;

    move-result-object v0

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/source/OutputSource;->current()Ldev/android/dynamicisland/island/source/OutputSource$Output;

    move-result-object v0

    .line 421
    :goto_14
    if-eqz v0, :cond_2a

    iget-object v1, v0, Ldev/android/dynamicisland/island/source/OutputSource$Output;->name:Ljava/lang/String;

    if-eqz v1, :cond_2a

    .line 422
    iget-object v1, v0, Ldev/android/dynamicisland/island/source/OutputSource$Output;->name:Ljava/lang/String;

    iput-object v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->mediaOutput:Ljava/lang/CharSequence;

    .line 423
    iget-object v1, v0, Ldev/android/dynamicisland/island/source/OutputSource$Output;->icon:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    invoke-static {v1}, Ldev/android/dynamicisland/island/graphics/GlyphIcon;->of(Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;)Ldev/android/dynamicisland/island/graphics/GlyphIcon;

    move-result-object v1

    iput-object v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->mediaOutputIcon:Landroid/graphics/drawable/Drawable;

    .line 424
    iget v0, v0, Ldev/android/dynamicisland/island/source/OutputSource$Output;->battery:I

    iput v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->mediaOutputBattery:I

    .line 426
    :cond_2a
    return-void
.end method

.method private bindPlayback(Ldev/android/dynamicisland/island/model/IslandItem;)V
    .registers 10

    .line 429
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->meta:Landroid/media/MediaMetadata;

    const-string v1, "android.media.metadata.DURATION"

    invoke-virtual {v0, v1}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    .line 430
    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_f

    goto :goto_11

    :cond_f
    const-wide/16 v0, -0x1

    :goto_11
    iput-wide v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->mediaDuration:J

    .line 431
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    .line 432
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ldev/android/dynamicisland/island/source/MediaSource$Session$0;

    invoke-direct {v1, v0}, Ldev/android/dynamicisland/island/source/MediaSource$Session$0;-><init>(Landroid/media/session/MediaController$TransportControls;)V

    iput-object v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->mediaPrev:Ljava/lang/Runnable;

    .line 433
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ldev/android/dynamicisland/island/source/MediaSource$Session$1;

    invoke-direct {v1, v0}, Ldev/android/dynamicisland/island/source/MediaSource$Session$1;-><init>(Landroid/media/session/MediaController$TransportControls;)V

    iput-object v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->mediaNext:Ljava/lang/Runnable;

    .line 434
    new-instance v1, Ldev/android/dynamicisland/island/source/MediaSource$Session$2;

    invoke-direct {v1, p0, v0}, Ldev/android/dynamicisland/island/source/MediaSource$Session$2;-><init>(Ldev/android/dynamicisland/island/source/MediaSource$Session;Landroid/media/session/MediaController$TransportControls;)V

    iput-object v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->mediaPlayPause:Ljava/lang/Runnable;

    .line 441
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->state:Landroid/media/session/PlaybackState;

    if-nez v1, :cond_39

    .line 442
    return-void

    .line 444
    :cond_39
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->state:Landroid/media/session/PlaybackState;

    invoke-virtual {v1}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v4

    iput-wide v4, p1, Ldev/android/dynamicisland/island/model/IslandItem;->mediaPosition:J

    .line 445
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->state:Landroid/media/session/PlaybackState;

    invoke-virtual {v1}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v4

    iput-wide v4, p1, Ldev/android/dynamicisland/island/model/IslandItem;->mediaPositionUpdateTime:J

    .line 446
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->state:Landroid/media/session/PlaybackState;

    invoke-virtual {v1}, Landroid/media/session/PlaybackState;->getPlaybackSpeed()F

    move-result v1

    const/4 v4, 0x0

    cmpl-float v1, v1, v4

    if-nez v1, :cond_57

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_5d

    :cond_57
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->state:Landroid/media/session/PlaybackState;

    invoke-virtual {v1}, Landroid/media/session/PlaybackState;->getPlaybackSpeed()F

    move-result v1

    :goto_5d
    iput v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->mediaSpeed:F

    .line 447
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->state:Landroid/media/session/PlaybackState;

    invoke-virtual {v1}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v4

    const-wide/16 v6, 0x100

    and-long/2addr v4, v6

    cmp-long v1, v4, v2

    if-eqz v1, :cond_76

    .line 448
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ldev/android/dynamicisland/island/source/MediaSource$Session$3;

    invoke-direct {v1, v0}, Ldev/android/dynamicisland/island/source/MediaSource$Session$3;-><init>(Landroid/media/session/MediaController$TransportControls;)V

    iput-object v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->mediaSeek:Ljava/util/function/LongConsumer;

    .line 450
    :cond_76
    return-void
.end method

.method private buildCard()Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 7

    .line 350
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 351
    new-instance v1, Ldev/android/dynamicisland/island/model/IslandItem;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "media:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ldev/android/dynamicisland/island/model/IslandItem;-><init>(Ljava/lang/String;)V

    .line 352
    sget-object v2, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->MEDIA:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    iput-object v2, v1, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    .line 353
    const/4 v2, 0x1

    iput-boolean v2, v1, Ldev/android/dynamicisland/island/model/IslandItem;->isMedia:Z

    .line 354
    iput-object v0, v1, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    .line 355
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->isPlaying()Z

    move-result v2

    iput-boolean v2, v1, Ldev/android/dynamicisland/island/model/IslandItem;->playing:Z

    .line 356
    iget-object v2, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->this$0:Ldev/android/dynamicisland/island/source/MediaSource;

    invoke-static {v2}, Ldev/android/dynamicisland/island/source/MediaSource;->-$$Nest$fgetassets(Ldev/android/dynamicisland/island/source/MediaSource;)Ldev/android/dynamicisland/island/source/AppAssets;

    move-result-object v2

    invoke-virtual {v2, v0}, Ldev/android/dynamicisland/island/source/AppAssets;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Ldev/android/dynamicisland/island/model/IslandItem;->appName:Ljava/lang/CharSequence;

    .line 357
    sget-object v2, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->WAVEFORM:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    iput-object v2, v1, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 358
    iget-wide v2, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->lastActive:J

    iput-wide v2, v1, Ldev/android/dynamicisland/island/model/IslandItem;->postTime:J

    .line 359
    iget-object v2, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getSessionActivity()Landroid/app/PendingIntent;

    move-result-object v2

    iput-object v2, v1, Ldev/android/dynamicisland/island/model/IslandItem;->contentIntent:Landroid/app/PendingIntent;

    .line 361
    const-string v2, "android.media.metadata.TITLE"

    const-string v3, "android.media.metadata.DISPLAY_TITLE"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->firstText([Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v2

    .line 362
    const-string v3, "android.media.metadata.ALBUM_ARTIST"

    const-string v4, "android.media.metadata.DISPLAY_SUBTITLE"

    const-string v5, "android.media.metadata.ARTIST"

    filled-new-array {v5, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->firstText([Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v3

    .line 364
    iput-object v2, v1, Ldev/android/dynamicisland/island/model/IslandItem;->title:Ljava/lang/CharSequence;

    .line 365
    iput-object v3, v1, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    .line 366
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "|"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v0, v2}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->bindImages(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/String;Ljava/lang/String;)V

    .line 367
    invoke-direct {p0, v1}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->bindOutput(Ldev/android/dynamicisland/island/model/IslandItem;)V

    .line 368
    invoke-direct {p0, v1}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->bindPlayback(Ldev/android/dynamicisland/island/model/IslandItem;)V

    .line 369
    invoke-direct {p0, v1, v0}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->bindCustomActions(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/String;)V

    .line 370
    return-object v1
.end method

.method private varargs firstText([Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 6

    .line 374
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_12

    aget-object v2, p1, v1

    .line 375
    iget-object v3, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->meta:Landroid/media/MediaMetadata;

    invoke-virtual {v3, v2}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v2

    .line 376
    if-eqz v2, :cond_f

    .line 377
    return-object v2

    .line 374
    :cond_f
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 380
    :cond_12
    const/4 p1, 0x0

    return-object p1
.end method

.method static synthetic lambda$bindCustomActions$1(Landroid/media/session/MediaController$TransportControls;Landroid/media/session/PlaybackState$CustomAction;)V
    .registers 3

    .line 465
    invoke-virtual {p1}, Landroid/media/session/PlaybackState$CustomAction;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Landroid/media/session/PlaybackState$CustomAction;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Landroid/media/session/MediaController$TransportControls;->sendCustomAction(Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method private synthetic lambda$bindPlayback$0(Landroid/media/session/MediaController$TransportControls;)V
    .registers 3

    .line 435
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 436
    invoke-virtual {p1}, Landroid/media/session/MediaController$TransportControls;->pause()V

    goto :goto_d

    .line 438
    :cond_a
    invoke-virtual {p1}, Landroid/media/session/MediaController$TransportControls;->play()V

    .line 440
    :goto_d
    return-void
.end method


# virtual methods
.method card()Ldev/android/dynamicisland/island/model/IslandItem;
    .registers 2

    .line 343
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->card:Ldev/android/dynamicisland/island/model/IslandItem;

    if-nez v0, :cond_a

    .line 344
    invoke-direct {p0}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->buildCard()Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->card:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 346
    :cond_a
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->card:Ldev/android/dynamicisland/island/model/IslandItem;

    return-object v0
.end method

.method hasContent()Z
    .registers 3

    .line 309
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->meta:Landroid/media/MediaMetadata;

    if-eqz v0, :cond_1a

    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->meta:Landroid/media/MediaMetadata;

    const-string v1, "android.media.metadata.TITLE"

    invoke-virtual {v0, v1}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_18

    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->meta:Landroid/media/MediaMetadata;

    .line 310
    const-string v1, "android.media.metadata.DISPLAY_TITLE"

    invoke-virtual {v0, v1}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1a

    :cond_18
    const/4 v0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    .line 309
    :goto_1b
    return v0
.end method

.method isPlaying()Z
    .registers 3

    .line 291
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->state:Landroid/media/session/PlaybackState;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 292
    return v1

    .line 294
    :cond_6
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->state:Landroid/media/session/PlaybackState;

    invoke-virtual {v0}, Landroid/media/session/PlaybackState;->getState()I

    move-result v0

    packed-switch v0, :pswitch_data_12

    .line 304
    :pswitch_f
    return v1

    .line 302
    :pswitch_10
    const/4 v0, 0x1

    return v0

    :pswitch_data_12
    .packed-switch 0x3
        :pswitch_10
        :pswitch_10
        :pswitch_10
        :pswitch_10
        :pswitch_f
        :pswitch_f
        :pswitch_10
        :pswitch_10
        :pswitch_10
    .end packed-switch
.end method

.method public onMetadataChanged(Landroid/media/MediaMetadata;)V
    .registers 2

    .line 326
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->meta:Landroid/media/MediaMetadata;

    .line 327
    const/4 p1, 0x0

    iput-object p1, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->card:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 328
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->this$0:Ldev/android/dynamicisland/island/source/MediaSource;

    invoke-static {p1}, Ldev/android/dynamicisland/island/source/MediaSource;->-$$Nest$fgetonChange(Ldev/android/dynamicisland/island/source/MediaSource;)Ljava/lang/Runnable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 329
    return-void
.end method

.method public onPlaybackStateChanged(Landroid/media/session/PlaybackState;)V
    .registers 4

    .line 315
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->isPlaying()Z

    move-result v0

    .line 316
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->state:Landroid/media/session/PlaybackState;

    .line 317
    if-nez v0, :cond_e

    invoke-virtual {p0}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_14

    .line 318
    :cond_e
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->lastActive:J

    .line 320
    :cond_14
    const/4 p1, 0x0

    iput-object p1, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->card:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 321
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->this$0:Ldev/android/dynamicisland/island/source/MediaSource;

    invoke-static {p1}, Ldev/android/dynamicisland/island/source/MediaSource;->-$$Nest$fgetonChange(Ldev/android/dynamicisland/island/source/MediaSource;)Ljava/lang/Runnable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 322
    return-void
.end method

.method public onSessionDestroyed()V
    .registers 3

    .line 333
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->this$0:Ldev/android/dynamicisland/island/source/MediaSource;

    invoke-static {v0}, Ldev/android/dynamicisland/island/source/MediaSource;->-$$Nest$fgetsessions(Ldev/android/dynamicisland/island/source/MediaSource;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 334
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->retire()V

    .line 336
    :cond_15
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->release()V

    .line 337
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->this$0:Ldev/android/dynamicisland/island/source/MediaSource;

    invoke-static {v0}, Ldev/android/dynamicisland/island/source/MediaSource;->-$$Nest$mforgetGonePlayers(Ldev/android/dynamicisland/island/source/MediaSource;)V

    .line 338
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->this$0:Ldev/android/dynamicisland/island/source/MediaSource;

    invoke-static {v0}, Ldev/android/dynamicisland/island/source/MediaSource;->-$$Nest$fgetonChange(Ldev/android/dynamicisland/island/source/MediaSource;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 339
    return-void
.end method

.method release()V
    .registers 2

    .line 284
    :try_start_0
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0, p0}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 287
    goto :goto_7

    .line 285
    :catchall_6
    move-exception v0

    .line 288
    :goto_7
    return-void
.end method

.method retire()V
    .registers 4

    .line 274
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->hasContent()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 275
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->card()Ldev/android/dynamicisland/island/model/IslandItem;

    move-result-object v0

    .line 276
    const/4 v1, 0x0

    iput-boolean v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->playing:Z

    .line 277
    iget-object v1, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->this$0:Ldev/android/dynamicisland/island/source/MediaSource;

    invoke-static {v1}, Ldev/android/dynamicisland/island/source/MediaSource;->-$$Nest$fgetretired(Ldev/android/dynamicisland/island/source/MediaSource;)Ljava/util/Map;

    move-result-object v1

    iget-object v2, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 279
    :cond_1c
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->release()V

    .line 280
    return-void
.end method
