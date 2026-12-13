.class public final Ldev/android/dynamicisland/island/detect/IconContrast$Stats;
.super Ljava/lang/Object;
.source "IconContrast.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/island/detect/IconContrast;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Stats"
.end annotation


# instance fields
.field final nearlyWhite:Z

.field final visibleRatio:F


# direct methods
.method constructor <init>(ZF)V
    .registers 3

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-boolean p1, p0, Ldev/android/dynamicisland/island/detect/IconContrast$Stats;->nearlyWhite:Z

    .line 37
    iput p2, p0, Ldev/android/dynamicisland/island/detect/IconContrast$Stats;->visibleRatio:F

    .line 38
    return-void
.end method
