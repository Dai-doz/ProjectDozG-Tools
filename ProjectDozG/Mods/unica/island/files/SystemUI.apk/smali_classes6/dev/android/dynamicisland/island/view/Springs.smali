.class final Ldev/android/dynamicisland/island/view/Springs;
.super Ljava/lang/Object;
.source "Springs.java"


# instance fields
.field private final all:[Ldev/android/dynamicisland/island/graphics/Spring;

.field final height:Ldev/android/dynamicisland/island/graphics/Spring;

.field final offsetX:Ldev/android/dynamicisland/island/graphics/Spring;

.field final outlineFade:Ldev/android/dynamicisland/island/graphics/Spring;

.field final pillBlob:Ldev/android/dynamicisland/island/graphics/Spring;

.field final press:Ldev/android/dynamicisland/island/graphics/Spring;

.field final pulse:Ldev/android/dynamicisland/island/graphics/Spring;

.field final split:Ldev/android/dynamicisland/island/graphics/Spring;

.field final stackDx:Ldev/android/dynamicisland/island/graphics/Spring;

.field final stackDy:Ldev/android/dynamicisland/island/graphics/Spring;

.field final suppress:Ldev/android/dynamicisland/island/graphics/Spring;

.field final visibility:Ldev/android/dynamicisland/island/graphics/Spring;

.field final width:Ldev/android/dynamicisland/island/graphics/Spring;


# direct methods
.method constructor <init>()V
    .registers 10

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    new-instance v0, Ldev/android/dynamicisland/island/graphics/Spring;

    const/4 v1, 0x0

    const v2, 0x3ecccccd    # 0.4f

    const v3, 0x3f4ccccd    # 0.8f

    invoke-direct {v0, v1, v2, v3}, Ldev/android/dynamicisland/island/graphics/Spring;-><init>(FFF)V

    invoke-virtual {v0, v2}, Ldev/android/dynamicisland/island/graphics/Spring;->setValueThreshold(F)Ldev/android/dynamicisland/island/graphics/Spring;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Springs;->width:Ldev/android/dynamicisland/island/graphics/Spring;

    .line 8
    new-instance v0, Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-direct {v0, v1, v2, v3}, Ldev/android/dynamicisland/island/graphics/Spring;-><init>(FFF)V

    invoke-virtual {v0, v2}, Ldev/android/dynamicisland/island/graphics/Spring;->setValueThreshold(F)Ldev/android/dynamicisland/island/graphics/Spring;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Springs;->height:Ldev/android/dynamicisland/island/graphics/Spring;

    .line 9
    new-instance v0, Ldev/android/dynamicisland/island/graphics/Spring;

    const v2, 0x3e4ccccd    # 0.2f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3}, Ldev/android/dynamicisland/island/graphics/Spring;-><init>(FFF)V

    const v4, 0x3b03126f    # 0.002f

    invoke-virtual {v0, v4}, Ldev/android/dynamicisland/island/graphics/Spring;->setValueThreshold(F)Ldev/android/dynamicisland/island/graphics/Spring;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Springs;->visibility:Ldev/android/dynamicisland/island/graphics/Spring;

    .line 11
    new-instance v0, Ldev/android/dynamicisland/island/graphics/Spring;

    const/high16 v5, 0x3e800000    # 0.25f

    invoke-direct {v0, v3, v5, v3}, Ldev/android/dynamicisland/island/graphics/Spring;-><init>(FFF)V

    invoke-virtual {v0, v4}, Ldev/android/dynamicisland/island/graphics/Spring;->setValueThreshold(F)Ldev/android/dynamicisland/island/graphics/Spring;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Springs;->suppress:Ldev/android/dynamicisland/island/graphics/Spring;

    .line 13
    new-instance v0, Ldev/android/dynamicisland/island/graphics/Spring;

    const v5, 0x3f666666    # 0.9f

    invoke-direct {v0, v3, v2, v5}, Ldev/android/dynamicisland/island/graphics/Spring;-><init>(FFF)V

    const v5, 0x3a03126f    # 5.0E-4f

    invoke-virtual {v0, v5}, Ldev/android/dynamicisland/island/graphics/Spring;->setValueThreshold(F)Ldev/android/dynamicisland/island/graphics/Spring;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Springs;->press:Ldev/android/dynamicisland/island/graphics/Spring;

    .line 15
    new-instance v0, Ldev/android/dynamicisland/island/graphics/Spring;

    const v6, 0x3e99999a    # 0.3f

    const v7, 0x3f0ccccd    # 0.55f

    invoke-direct {v0, v1, v6, v7}, Ldev/android/dynamicisland/island/graphics/Spring;-><init>(FFF)V

    invoke-virtual {v0, v5}, Ldev/android/dynamicisland/island/graphics/Spring;->setValueThreshold(F)Ldev/android/dynamicisland/island/graphics/Spring;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Springs;->pulse:Ldev/android/dynamicisland/island/graphics/Spring;

    .line 16
    new-instance v0, Ldev/android/dynamicisland/island/graphics/Spring;

    const v5, 0x3eb33333    # 0.35f

    const v8, 0x3f333333    # 0.7f

    invoke-direct {v0, v1, v5, v8}, Ldev/android/dynamicisland/island/graphics/Spring;-><init>(FFF)V

    invoke-virtual {v0, v6}, Ldev/android/dynamicisland/island/graphics/Spring;->setValueThreshold(F)Ldev/android/dynamicisland/island/graphics/Spring;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Springs;->offsetX:Ldev/android/dynamicisland/island/graphics/Spring;

    .line 18
    new-instance v0, Ldev/android/dynamicisland/island/graphics/Spring;

    const v5, 0x3ed70a3d    # 0.42f

    const v8, 0x3f1eb852    # 0.62f

    invoke-direct {v0, v1, v5, v8}, Ldev/android/dynamicisland/island/graphics/Spring;-><init>(FFF)V

    invoke-virtual {v0, v4}, Ldev/android/dynamicisland/island/graphics/Spring;->setValueThreshold(F)Ldev/android/dynamicisland/island/graphics/Spring;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Springs;->split:Ldev/android/dynamicisland/island/graphics/Spring;

    .line 20
    new-instance v0, Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-direct {v0, v3, v2, v3}, Ldev/android/dynamicisland/island/graphics/Spring;-><init>(FFF)V

    invoke-virtual {v0, v4}, Ldev/android/dynamicisland/island/graphics/Spring;->setValueThreshold(F)Ldev/android/dynamicisland/island/graphics/Spring;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Springs;->pillBlob:Ldev/android/dynamicisland/island/graphics/Spring;

    .line 22
    new-instance v0, Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-direct {v0, v3, v6, v3}, Ldev/android/dynamicisland/island/graphics/Spring;-><init>(FFF)V

    invoke-virtual {v0, v4}, Ldev/android/dynamicisland/island/graphics/Spring;->setValueThreshold(F)Ldev/android/dynamicisland/island/graphics/Spring;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Springs;->outlineFade:Ldev/android/dynamicisland/island/graphics/Spring;

    .line 23
    new-instance v0, Ldev/android/dynamicisland/island/graphics/Spring;

    const v2, 0x3ee66666    # 0.45f

    invoke-direct {v0, v1, v2, v7}, Ldev/android/dynamicisland/island/graphics/Spring;-><init>(FFF)V

    invoke-virtual {v0, v6}, Ldev/android/dynamicisland/island/graphics/Spring;->setValueThreshold(F)Ldev/android/dynamicisland/island/graphics/Spring;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Springs;->stackDx:Ldev/android/dynamicisland/island/graphics/Spring;

    .line 24
    new-instance v0, Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-direct {v0, v1, v2, v7}, Ldev/android/dynamicisland/island/graphics/Spring;-><init>(FFF)V

    invoke-virtual {v0, v6}, Ldev/android/dynamicisland/island/graphics/Spring;->setValueThreshold(F)Ldev/android/dynamicisland/island/graphics/Spring;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Springs;->stackDy:Ldev/android/dynamicisland/island/graphics/Spring;

    .line 26
    const/16 v0, 0xc

    new-array v0, v0, [Ldev/android/dynamicisland/island/graphics/Spring;

    const/4 v1, 0x0

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Springs;->width:Ldev/android/dynamicisland/island/graphics/Spring;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Springs;->height:Ldev/android/dynamicisland/island/graphics/Spring;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Springs;->visibility:Ldev/android/dynamicisland/island/graphics/Spring;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Springs;->suppress:Ldev/android/dynamicisland/island/graphics/Spring;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Springs;->press:Ldev/android/dynamicisland/island/graphics/Spring;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Springs;->pulse:Ldev/android/dynamicisland/island/graphics/Spring;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Springs;->offsetX:Ldev/android/dynamicisland/island/graphics/Spring;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Springs;->split:Ldev/android/dynamicisland/island/graphics/Spring;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Springs;->pillBlob:Ldev/android/dynamicisland/island/graphics/Spring;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Springs;->stackDx:Ldev/android/dynamicisland/island/graphics/Spring;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Springs;->stackDy:Ldev/android/dynamicisland/island/graphics/Spring;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Springs;->outlineFade:Ldev/android/dynamicisland/island/graphics/Spring;

    aput-object v2, v0, v1

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Springs;->all:[Ldev/android/dynamicisland/island/graphics/Spring;

    return-void
.end method


# virtual methods
.method step(F)Z
    .registers 7

    .line 30
    nop

    .line 31
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Springs;->all:[Ldev/android/dynamicisland/island/graphics/Spring;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_6
    if-ge v2, v1, :cond_12

    aget-object v4, v0, v2

    .line 32
    invoke-virtual {v4, p1}, Ldev/android/dynamicisland/island/graphics/Spring;->step(F)Z

    move-result v4

    or-int/2addr v3, v4

    .line 31
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 34
    :cond_12
    return v3
.end method
