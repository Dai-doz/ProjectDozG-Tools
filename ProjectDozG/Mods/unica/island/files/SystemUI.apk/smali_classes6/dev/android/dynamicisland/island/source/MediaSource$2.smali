.class Ldev/android/dynamicisland/island/source/MediaSource$2;
.super Ljava/util/LinkedHashMap;
.source "MediaSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/island/source/MediaSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/LinkedHashMap<",
        "Landroid/media/session/MediaSession$Token;",
        "Ldev/android/dynamicisland/island/model/IslandItem;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Ldev/android/dynamicisland/island/source/MediaSource;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/source/MediaSource;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 54
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/MediaSource$2;->this$0:Ldev/android/dynamicisland/island/source/MediaSource;

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    return-void
.end method


# virtual methods
.method protected removeEldestEntry(Ljava/util/Map$Entry;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "Landroid/media/session/MediaSession$Token;",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;)Z"
        }
    .end annotation

    .line 57
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/source/MediaSource$2;->size()I

    move-result p1

    const/4 v0, 0x4

    if-le p1, v0, :cond_9

    const/4 p1, 0x1

    goto :goto_a

    :cond_9
    const/4 p1, 0x0

    :goto_a
    return p1
.end method
