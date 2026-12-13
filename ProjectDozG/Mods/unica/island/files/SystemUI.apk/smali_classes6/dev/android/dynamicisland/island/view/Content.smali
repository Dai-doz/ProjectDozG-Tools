.class public abstract Ldev/android/dynamicisland/island/view/Content;
.super Ljava/lang/Object;
.source "Content.java"


# instance fields
.field final item:Ldev/android/dynamicisland/island/model/IslandItem;

.field final owner:Ldev/android/dynamicisland/island/view/IslandView;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/model/IslandItem;)V
    .registers 3

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Ldev/android/dynamicisland/island/view/Content;->owner:Ldev/android/dynamicisland/island/view/IslandView;

    .line 14
    iput-object p2, p0, Ldev/android/dynamicisland/island/view/Content;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 15
    return-void
.end method


# virtual methods
.method abstract desiredWidth()F
.end method

.method abstract draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;FJ)V
.end method
