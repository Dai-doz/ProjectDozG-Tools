.class final Ldev/android/dynamicisland/island/source/MediaSource$Cover;
.super Ljava/lang/Object;
.source "MediaSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/island/source/MediaSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Cover"
.end annotation


# instance fields
.field accent:I

.field art:Landroid/graphics/Bitmap;

.field pendingSince:J

.field pendingTrack:Ljava/lang/String;

.field track:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 242
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 244
    const/4 v0, -0x1

    iput v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Cover;->accent:I

    return-void
.end method

.method synthetic constructor <init>(Ldev/android/dynamicisland/island/source/MediaSource-IA;)V
    .registers 2

    invoke-direct {p0}, Ldev/android/dynamicisland/island/source/MediaSource$Cover;-><init>()V

    return-void
.end method
