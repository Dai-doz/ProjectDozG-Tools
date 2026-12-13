.class public final Ldev/android/dynamicisland/island/view/Card;
.super Ljava/lang/Object;
.source "Card.java"


# instance fields
.field blurOnAt:J

.field body:Ldev/android/dynamicisland/island/view/card/CardBody;

.field final bridge:Ldev/android/dynamicisland/island/graphics/LiquidBridge;

.field contentStart:J

.field final cy:Ldev/android/dynamicisland/island/graphics/Spring;

.field final dx:Ldev/android/dynamicisland/island/graphics/Spring;

.field final h:Ldev/android/dynamicisland/island/graphics/Spring;

.field item:Ldev/android/dynamicisland/island/model/IslandItem;

.field launched:Z

.field leaveAt:J

.field leaveFromH:F

.field leaveFromW:F

.field leaving:Z

.field order:I

.field startAt:J

.field targetCy:F

.field targetH:F

.field targetW:F

.field final w:Ldev/android/dynamicisland/island/graphics/Spring;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/view/card/CardBody;)V
    .registers 8

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ldev/android/dynamicisland/island/graphics/Spring;

    const/4 v1, 0x0

    const v2, 0x3ee66666    # 0.45f

    const/high16 v3, 0x3f400000    # 0.75f

    invoke-direct {v0, v1, v2, v3}, Ldev/android/dynamicisland/island/graphics/Spring;-><init>(FFF)V

    const v4, 0x3ecccccd    # 0.4f

    invoke-virtual {v0, v4}, Ldev/android/dynamicisland/island/graphics/Spring;->setValueThreshold(F)Ldev/android/dynamicisland/island/graphics/Spring;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Card;->cy:Ldev/android/dynamicisland/island/graphics/Spring;

    .line 29
    new-instance v0, Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-direct {v0, v1, v2, v3}, Ldev/android/dynamicisland/island/graphics/Spring;-><init>(FFF)V

    invoke-virtual {v0, v4}, Ldev/android/dynamicisland/island/graphics/Spring;->setValueThreshold(F)Ldev/android/dynamicisland/island/graphics/Spring;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Card;->w:Ldev/android/dynamicisland/island/graphics/Spring;

    .line 30
    new-instance v0, Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-direct {v0, v1, v2, v3}, Ldev/android/dynamicisland/island/graphics/Spring;-><init>(FFF)V

    invoke-virtual {v0, v4}, Ldev/android/dynamicisland/island/graphics/Spring;->setValueThreshold(F)Ldev/android/dynamicisland/island/graphics/Spring;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Card;->h:Ldev/android/dynamicisland/island/graphics/Spring;

    .line 32
    new-instance v0, Ldev/android/dynamicisland/island/graphics/Spring;

    const v2, 0x3ed70a3d    # 0.42f

    const/high16 v3, 0x3f000000    # 0.5f

    invoke-direct {v0, v1, v2, v3}, Ldev/android/dynamicisland/island/graphics/Spring;-><init>(FFF)V

    const v1, 0x3e99999a    # 0.3f

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/graphics/Spring;->setValueThreshold(F)Ldev/android/dynamicisland/island/graphics/Spring;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Card;->dx:Ldev/android/dynamicisland/island/graphics/Spring;

    .line 35
    new-instance v0, Ldev/android/dynamicisland/island/graphics/LiquidBridge;

    invoke-direct {v0}, Ldev/android/dynamicisland/island/graphics/LiquidBridge;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Card;->bridge:Ldev/android/dynamicisland/island/graphics/LiquidBridge;

    .line 38
    iput-object p1, p0, Ldev/android/dynamicisland/island/view/Card;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 39
    iput-object p2, p0, Ldev/android/dynamicisland/island/view/Card;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    .line 40
    return-void
.end method
