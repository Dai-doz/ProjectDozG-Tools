.class final Ldev/android/dynamicisland/island/view/ShadeCards;
.super Ljava/lang/Object;
.source "ShadeCards.java"


# static fields
.field private static final SETTLED_ELAPSED_MS:J = 0x122L


# instance fields
.field private body:Ldev/android/dynamicisland/island/view/card/CardBody;

.field private item:Ldev/android/dynamicisland/island/model/IslandItem;

.field private final painter:Ldev/android/dynamicisland/island/view/StackPainter;

.field private final view:Ldev/android/dynamicisland/island/view/IslandView;

.field private width:F


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/view/StackPainter;)V
    .registers 3

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Ldev/android/dynamicisland/island/view/ShadeCards;->view:Ldev/android/dynamicisland/island/view/IslandView;

    .line 26
    iput-object p2, p0, Ldev/android/dynamicisland/island/view/ShadeCards;->painter:Ldev/android/dynamicisland/island/view/StackPainter;

    .line 27
    return-void
.end method

.method private bodyFor(Ldev/android/dynamicisland/island/model/IslandItem;F)Ldev/android/dynamicisland/island/view/card/CardBody;
    .registers 5

    .line 35
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/ShadeCards;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/IslandView;->followFont()V

    .line 36
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/ShadeCards;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    if-eqz v0, :cond_13

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/ShadeCards;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    if-ne v0, p1, :cond_13

    iget v0, p0, Ldev/android/dynamicisland/island/view/ShadeCards;->width:F

    cmpl-float v0, v0, p2

    if-eqz v0, :cond_24

    .line 37
    :cond_13
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/ShadeCards;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/IslandView;->bodies()Ldev/android/dynamicisland/island/view/BodyFactory;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, p1, p2, v1}, Ldev/android/dynamicisland/island/view/BodyFactory;->create(Ldev/android/dynamicisland/island/model/IslandItem;FZ)Ldev/android/dynamicisland/island/view/card/CardBody;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/ShadeCards;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    .line 38
    iput-object p1, p0, Ldev/android/dynamicisland/island/view/ShadeCards;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 39
    iput p2, p0, Ldev/android/dynamicisland/island/view/ShadeCards;->width:F

    .line 41
    :cond_24
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/ShadeCards;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    return-object p1
.end method


# virtual methods
.method buttonDown(Ldev/android/dynamicisland/island/model/IslandItem;FFF)Z
    .registers 5

    .line 60
    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/island/view/ShadeCards;->bodyFor(Ldev/android/dynamicisland/island/model/IslandItem;F)Ldev/android/dynamicisland/island/view/card/CardBody;

    move-result-object p2

    invoke-virtual {p2, p3, p4}, Ldev/android/dynamicisland/island/view/card/CardBody;->hit(FF)Ldev/android/dynamicisland/island/view/card/Btn;

    move-result-object p2

    .line 61
    if-eqz p2, :cond_13

    .line 62
    iget-object p3, p0, Ldev/android/dynamicisland/island/view/ShadeCards;->view:Ldev/android/dynamicisland/island/view/IslandView;

    invoke-virtual {p3}, Ldev/android/dynamicisland/island/view/IslandView;->buttons()Ldev/android/dynamicisland/island/view/ButtonPress;

    move-result-object p3

    invoke-virtual {p3, p2, p1}, Ldev/android/dynamicisland/island/view/ButtonPress;->press(Ldev/android/dynamicisland/island/view/card/Btn;Ldev/android/dynamicisland/island/model/IslandItem;)V

    .line 64
    :cond_13
    if-eqz p2, :cond_17

    const/4 p1, 0x1

    goto :goto_18

    :cond_17
    const/4 p1, 0x0

    :goto_18
    return p1
.end method

.method draw(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/model/IslandItem;F)V
    .registers 12

    .line 49
    invoke-direct {p0, p2, p3}, Ldev/android/dynamicisland/island/view/ShadeCards;->bodyFor(Ldev/android/dynamicisland/island/model/IslandItem;F)Ldev/android/dynamicisland/island/view/card/CardBody;

    move-result-object v1

    .line 50
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/ShadeCards;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object p2, p2, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    iget p3, v1, Ldev/android/dynamicisland/island/view/card/CardBody;->w:F

    iget v0, v1, Ldev/android/dynamicisland/island/view/card/CardBody;->h:F

    const/4 v2, 0x0

    invoke-virtual {p2, v2, v2, p3, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 51
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/ShadeCards;->painter:Ldev/android/dynamicisland/island/view/StackPainter;

    iget-object p3, p0, Ldev/android/dynamicisland/island/view/ShadeCards;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object p3, p3, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p2, v1, p1, p3, v0}, Ldev/android/dynamicisland/island/view/StackPainter;->drawBackground(Ldev/android/dynamicisland/island/view/card/CardBody;Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V

    .line 52
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/ShadeCards;->painter:Ldev/android/dynamicisland/island/view/StackPainter;

    const/high16 v5, 0x3f800000    # 1.0f

    const-wide/16 v6, 0x122

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    invoke-virtual/range {v0 .. v7}, Ldev/android/dynamicisland/island/view/StackPainter;->drawBody(Ldev/android/dynamicisland/island/view/card/CardBody;Landroid/graphics/Canvas;FFFJ)V

    .line 53
    return-void
.end method

.method forget()V
    .registers 2

    .line 31
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/ShadeCards;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    .line 32
    return-void
.end method

.method hasButtonAt(Ldev/android/dynamicisland/island/model/IslandItem;FFF)Z
    .registers 5

    .line 56
    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/island/view/ShadeCards;->bodyFor(Ldev/android/dynamicisland/island/model/IslandItem;F)Ldev/android/dynamicisland/island/view/card/CardBody;

    move-result-object p1

    invoke-virtual {p1, p3, p4}, Ldev/android/dynamicisland/island/view/card/CardBody;->hit(FF)Ldev/android/dynamicisland/island/view/card/Btn;

    move-result-object p1

    if-eqz p1, :cond_c

    const/4 p1, 0x1

    goto :goto_d

    :cond_c
    const/4 p1, 0x0

    :goto_d
    return p1
.end method

.method heightOf(Ldev/android/dynamicisland/island/model/IslandItem;F)F
    .registers 3

    .line 45
    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/island/view/ShadeCards;->bodyFor(Ldev/android/dynamicisland/island/model/IslandItem;F)Ldev/android/dynamicisland/island/view/card/CardBody;

    move-result-object p1

    iget p1, p1, Ldev/android/dynamicisland/island/view/card/CardBody;->h:F

    return p1
.end method

.method seekEnd(Z)V
    .registers 6

    .line 84
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/ShadeCards;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->seekBody:Ldev/android/dynamicisland/island/view/card/MediaBody;

    .line 85
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/ShadeCards;->view:Ldev/android/dynamicisland/island/view/IslandView;

    const/4 v2, 0x0

    iput-object v2, v1, Ldev/android/dynamicisland/island/view/IslandView;->seekBody:Ldev/android/dynamicisland/island/view/card/MediaBody;

    .line 86
    if-eqz p1, :cond_25

    if-eqz v0, :cond_25

    iget-object p1, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object p1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->mediaSeek:Ljava/util/function/LongConsumer;

    if-eqz p1, :cond_25

    .line 87
    iget-object p1, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object p1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->mediaSeek:Ljava/util/function/LongConsumer;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/ShadeCards;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->seekFraction:F

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/card/MediaBody;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-wide v2, v0, Ldev/android/dynamicisland/island/model/IslandItem;->mediaDuration:J

    long-to-float v0, v2

    mul-float/2addr v1, v0

    float-to-long v0, v1

    invoke-interface {p1, v0, v1}, Ljava/util/function/LongConsumer;->accept(J)V

    .line 89
    :cond_25
    return-void
.end method

.method seekMove(F)V
    .registers 4

    .line 78
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/ShadeCards;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/IslandView;->seekBody:Ldev/android/dynamicisland/island/view/card/MediaBody;

    if-eqz v0, :cond_12

    .line 79
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/ShadeCards;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/ShadeCards;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/IslandView;->seekBody:Ldev/android/dynamicisland/island/view/card/MediaBody;

    invoke-virtual {v1, p1}, Ldev/android/dynamicisland/island/view/card/MediaBody;->fractionAt(F)F

    move-result p1

    iput p1, v0, Ldev/android/dynamicisland/island/view/IslandView;->seekFraction:F

    .line 81
    :cond_12
    return-void
.end method

.method seekStart(Ldev/android/dynamicisland/island/model/IslandItem;FFF)Z
    .registers 5

    .line 68
    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/island/view/ShadeCards;->bodyFor(Ldev/android/dynamicisland/island/model/IslandItem;F)Ldev/android/dynamicisland/island/view/card/CardBody;

    move-result-object p1

    .line 69
    instance-of p2, p1, Ldev/android/dynamicisland/island/view/card/MediaBody;

    if-eqz p2, :cond_23

    check-cast p1, Ldev/android/dynamicisland/island/view/card/MediaBody;

    invoke-virtual {p1, p3, p4}, Ldev/android/dynamicisland/island/view/card/MediaBody;->onSeekBar(FF)Z

    move-result p2

    if-nez p2, :cond_11

    goto :goto_23

    .line 72
    :cond_11
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/ShadeCards;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iput-object p1, p2, Ldev/android/dynamicisland/island/view/IslandView;->seekBody:Ldev/android/dynamicisland/island/view/card/MediaBody;

    .line 73
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/ShadeCards;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object p2, p0, Ldev/android/dynamicisland/island/view/ShadeCards;->view:Ldev/android/dynamicisland/island/view/IslandView;

    iget-object p2, p2, Ldev/android/dynamicisland/island/view/IslandView;->seekBody:Ldev/android/dynamicisland/island/view/card/MediaBody;

    invoke-virtual {p2, p3}, Ldev/android/dynamicisland/island/view/card/MediaBody;->fractionAt(F)F

    move-result p2

    iput p2, p1, Ldev/android/dynamicisland/island/view/IslandView;->seekFraction:F

    .line 74
    const/4 p1, 0x1

    return p1

    .line 70
    :cond_23
    :goto_23
    const/4 p1, 0x0

    return p1
.end method

.method tap(Ldev/android/dynamicisland/island/model/IslandItem;FFF)Z
    .registers 6

    .line 93
    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/island/view/ShadeCards;->bodyFor(Ldev/android/dynamicisland/island/model/IslandItem;F)Ldev/android/dynamicisland/island/view/card/CardBody;

    move-result-object p2

    invoke-virtual {p2, p3, p4}, Ldev/android/dynamicisland/island/view/card/CardBody;->hit(FF)Ldev/android/dynamicisland/island/view/card/Btn;

    move-result-object p2

    .line 94
    const/4 p3, 0x0

    if-nez p2, :cond_c

    .line 95
    return p3

    .line 97
    :cond_c
    iget-object p4, p2, Ldev/android/dynamicisland/island/view/card/Btn;->run:Ljava/lang/Runnable;

    const/4 v0, 0x1

    if-eqz p4, :cond_17

    .line 98
    iget-object p1, p2, Ldev/android/dynamicisland/island/view/card/Btn;->run:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 99
    return v0

    .line 101
    :cond_17
    iget-object p4, p2, Ldev/android/dynamicisland/island/view/card/Btn;->action:Ldev/android/dynamicisland/island/model/IslandItem$Action;

    if-nez p4, :cond_1c

    .line 102
    return v0

    .line 104
    :cond_1c
    invoke-static {}, Ldev/android/dynamicisland/island/IslandController;->get()Ldev/android/dynamicisland/island/IslandController;

    move-result-object p4

    .line 105
    if-nez p4, :cond_23

    .line 106
    return p3

    .line 108
    :cond_23
    iget-object p2, p2, Ldev/android/dynamicisland/island/view/card/Btn;->action:Ldev/android/dynamicisland/island/model/IslandItem$Action;

    invoke-virtual {p4, p1, p2}, Ldev/android/dynamicisland/island/IslandController;->onItemAction(Ldev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/model/IslandItem$Action;)V

    .line 109
    return v0
.end method
