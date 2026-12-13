.class final Ldev/android/dynamicisland/island/source/OaViews$Chip;
.super Ljava/lang/Object;
.source "OaViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/island/source/OaViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Chip"
.end annotation


# instance fields
.field final left:Landroid/graphics/drawable/Drawable;

.field final right:Landroid/graphics/drawable/Drawable;

.field final text:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Ljava/lang/String;)V
    .registers 4

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/OaViews$Chip;->left:Landroid/graphics/drawable/Drawable;

    .line 38
    iput-object p2, p0, Ldev/android/dynamicisland/island/source/OaViews$Chip;->right:Landroid/graphics/drawable/Drawable;

    .line 39
    iput-object p3, p0, Ldev/android/dynamicisland/island/source/OaViews$Chip;->text:Ljava/lang/String;

    .line 40
    return-void
.end method
