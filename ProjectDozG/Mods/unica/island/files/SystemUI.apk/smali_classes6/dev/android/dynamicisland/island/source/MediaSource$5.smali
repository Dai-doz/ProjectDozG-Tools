.class public final synthetic Ldev/android/dynamicisland/island/source/MediaSource$5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/source/MediaSource;"
    method = "sync"
    proto = "(Ljava/util/List;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/source/MediaSource;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/source/MediaSource;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/source/MediaSource$5;->f$0:Ldev/android/dynamicisland/island/source/MediaSource;

    return-void
.end method


# virtual methods
.method public final onActiveSessionsChanged(Ljava/util/List;)V
    .registers 3

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$5;->f$0:Ldev/android/dynamicisland/island/source/MediaSource;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/source/MediaSource;->sync(Ljava/util/List;)V

    return-void
.end method
