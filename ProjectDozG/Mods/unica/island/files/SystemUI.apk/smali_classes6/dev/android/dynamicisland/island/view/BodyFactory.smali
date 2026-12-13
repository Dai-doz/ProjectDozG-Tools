.class final Ldev/android/dynamicisland/island/view/BodyFactory;
.super Ljava/lang/Object;
.source "BodyFactory.java"


# instance fields
.field private final remote:Ldev/android/dynamicisland/island/view/RemoteCards;

.field private final view:Ldev/android/dynamicisland/island/view/IslandView;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/view/RemoteCards;)V
    .registers 3

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Ldev/android/dynamicisland/island/view/BodyFactory;->view:Ldev/android/dynamicisland/island/view/IslandView;

    .line 20
    iput-object p2, p0, Ldev/android/dynamicisland/island/view/BodyFactory;->remote:Ldev/android/dynamicisland/island/view/RemoteCards;

    .line 21
    return-void
.end method

.method private static isTimerLike(Ldev/android/dynamicisland/island/model/IslandItem;)Z
    .registers 6

    .line 60
    iget-object v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->description:Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1b

    invoke-virtual {p0}, Ldev/android/dynamicisland/island/model/IslandItem;->hasSegments()Z

    move-result v0

    if-nez v0, :cond_1b

    iget-boolean v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->progressIndeterminate:Z

    if-nez v0, :cond_1b

    iget-object v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->subtitle:Ljava/lang/CharSequence;

    if-nez v0, :cond_1b

    iget v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->chronoPosition:I

    if-eqz v0, :cond_19

    goto :goto_1b

    :cond_19
    move v0, v1

    goto :goto_1c

    :cond_1b
    :goto_1b
    move v0, v2

    .line 62
    :goto_1c
    iget-object v3, p0, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    sget-object v4, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->CHRONOMETER:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    if-ne v3, v4, :cond_2d

    iget v3, p0, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    const/4 v4, 0x0

    cmpg-float v3, v3, v4

    if-gez v3, :cond_2d

    if-nez v0, :cond_2d

    move v0, v2

    goto :goto_2e

    :cond_2d
    move v0, v1

    .line 63
    :goto_2e
    iget-object v3, p0, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    sget-object v4, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->TIMER:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    if-eq v3, v4, :cond_46

    iget-object v3, p0, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    sget-object v4, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->RECORDING:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    if-eq v3, v4, :cond_46

    iget-object v3, p0, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    sget-object v4, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->CALL:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    if-eq v3, v4, :cond_46

    iget-boolean p0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->pulsingDot:Z

    if-nez p0, :cond_46

    if-eqz v0, :cond_47

    :cond_46
    move v1, v2

    :cond_47
    return v1
.end method


# virtual methods
.method create(Ldev/android/dynamicisland/island/model/IslandItem;FZ)Ldev/android/dynamicisland/island/view/card/CardBody;
    .registers 7

    .line 27
    iget-boolean v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->isMedia:Z

    if-eqz v0, :cond_c

    .line 28
    new-instance p3, Ldev/android/dynamicisland/island/view/card/MediaBody;

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/BodyFactory;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-direct {p3, v0, p1, p2}, Ldev/android/dynamicisland/island/view/card/MediaBody;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;F)V

    return-object p3

    .line 30
    :cond_c
    iget-object v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->sliderChange:Ljava/util/function/Consumer;

    if-eqz v0, :cond_18

    .line 31
    new-instance p3, Ldev/android/dynamicisland/island/view/card/SliderBody;

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/BodyFactory;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-direct {p3, v0, p1, p2}, Ldev/android/dynamicisland/island/view/card/SliderBody;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;F)V

    return-object p3

    .line 33
    :cond_18
    iget-boolean v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->bigNumber:Z

    if-eqz v0, :cond_24

    .line 34
    new-instance p3, Ldev/android/dynamicisland/island/view/card/TimerBody;

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/BodyFactory;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-direct {p3, v0, p1, p2}, Ldev/android/dynamicisland/island/view/card/TimerBody;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;F)V

    return-object p3

    .line 38
    :cond_24
    iget-object v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->kind:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    sget-object v1, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->PEEK:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    if-ne v0, v1, :cond_36

    iget-object v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->remoteView:Landroid/widget/RemoteViews;

    if-nez v0, :cond_36

    .line 39
    new-instance p3, Ldev/android/dynamicisland/island/view/card/ProgressBody;

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/BodyFactory;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-direct {p3, v0, p1, p2}, Ldev/android/dynamicisland/island/view/card/ProgressBody;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;F)V

    return-object p3

    .line 41
    :cond_36
    if-nez p3, :cond_65

    iget-object p3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->remoteView:Landroid/widget/RemoteViews;

    if-eqz p3, :cond_65

    iget-object p3, p0, Ldev/android/dynamicisland/island/view/BodyFactory;->remote:Ldev/android/dynamicisland/island/view/RemoteCards;

    invoke-virtual {p3}, Ldev/android/dynamicisland/island/view/RemoteCards;->available()Z

    move-result p3

    if-eqz p3, :cond_65

    .line 43
    :try_start_44
    new-instance p3, Ldev/android/dynamicisland/island/view/card/RemoteBody;

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/BodyFactory;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-direct {p3, v0, p1, p2}, Ldev/android/dynamicisland/island/view/card/RemoteBody;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;F)V
    :try_end_4b
    .catchall {:try_start_44 .. :try_end_4b} :catchall_4c

    return-object p3

    .line 44
    :catchall_4c
    move-exception p3

    .line 45
    iget-object v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RemoteViews card failed for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p3}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 48
    :cond_65
    invoke-static {p1}, Ldev/android/dynamicisland/island/view/BodyFactory;->isTimerLike(Ldev/android/dynamicisland/island/model/IslandItem;)Z

    move-result p3

    if-eqz p3, :cond_73

    .line 49
    new-instance p3, Ldev/android/dynamicisland/island/view/card/TimerBody;

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/BodyFactory;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-direct {p3, v0, p1, p2}, Ldev/android/dynamicisland/island/view/card/TimerBody;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;F)V

    return-object p3

    .line 52
    :cond_73
    :try_start_73
    new-instance p3, Ldev/android/dynamicisland/island/view/card/LiveBody;

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/BodyFactory;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-direct {p3, v0, p1, p2}, Ldev/android/dynamicisland/island/view/card/LiveBody;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;F)V
    :try_end_7a
    .catchall {:try_start_73 .. :try_end_7a} :catchall_7b

    return-object p3

    .line 53
    :catchall_7b
    move-exception p3

    .line 54
    iget-object v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "live card layout failed for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p3}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 55
    new-instance p3, Ldev/android/dynamicisland/island/view/card/TimerBody;

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/BodyFactory;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-direct {p3, v0, p1, p2}, Ldev/android/dynamicisland/island/view/card/TimerBody;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;F)V

    return-object p3
.end method
