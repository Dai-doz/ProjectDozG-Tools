.class public final Ldev/android/dynamicisland/island/view/card/Btn;
.super Ljava/lang/Object;
.source "Btn.java"


# instance fields
.field public action:Ldev/android/dynamicisland/island/model/IslandItem$Action;

.field bg:I

.field circle:Z

.field glyph:I

.field icon:Landroid/graphics/drawable/Drawable;

.field label:Ljava/lang/String;

.field public final r:Landroid/graphics/RectF;

.field public run:Ljava/lang/Runnable;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/card/Btn;->r:Landroid/graphics/RectF;

    .line 30
    return-void
.end method
