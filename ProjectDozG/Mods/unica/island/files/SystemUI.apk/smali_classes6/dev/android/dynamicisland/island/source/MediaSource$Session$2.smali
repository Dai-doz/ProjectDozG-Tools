.class public final synthetic Ldev/android/dynamicisland/island/source/MediaSource$Session$2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/source/MediaSource$Session;"
    method = "lambda$bindPlayback$0"
    proto = "(Landroid/media/session/MediaController$TransportControls;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/source/MediaSource$Session;

.field public final synthetic f$1:Landroid/media/session/MediaController$TransportControls;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/source/MediaSource$Session;Landroid/media/session/MediaController$TransportControls;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session$2;->f$0:Ldev/android/dynamicisland/island/source/MediaSource$Session;

    iput-object p2, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session$2;->f$1:Landroid/media/session/MediaController$TransportControls;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session$2;->f$0:Ldev/android/dynamicisland/island/source/MediaSource$Session;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session$2;->f$1:Landroid/media/session/MediaController$TransportControls;

    invoke-static {v0, v1}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->$r8$lambda$NjMhHdsqyD5usipOsPDx6yGECKk(Ldev/android/dynamicisland/island/source/MediaSource$Session;Landroid/media/session/MediaController$TransportControls;)V

    return-void
.end method
