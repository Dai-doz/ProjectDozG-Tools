.class public final synthetic Ldev/android/dynamicisland/island/source/MediaSource$Session$4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/source/MediaSource$Session;"
    method = "lambda$bindCustomActions$1"
    proto = "(Landroid/media/session/MediaController$TransportControls;Landroid/media/session/PlaybackState$CustomAction;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/media/session/MediaController$TransportControls;

.field public final synthetic f$1:Landroid/media/session/PlaybackState$CustomAction;


# direct methods
.method public synthetic constructor <init>(Landroid/media/session/MediaController$TransportControls;Landroid/media/session/PlaybackState$CustomAction;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session$4;->f$0:Landroid/media/session/MediaController$TransportControls;

    iput-object p2, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session$4;->f$1:Landroid/media/session/PlaybackState$CustomAction;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session$4;->f$0:Landroid/media/session/MediaController$TransportControls;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session$4;->f$1:Landroid/media/session/PlaybackState$CustomAction;

    invoke-static {v0, v1}, Ldev/android/dynamicisland/island/source/MediaSource$Session;->lambda$bindCustomActions$1(Landroid/media/session/MediaController$TransportControls;Landroid/media/session/PlaybackState$CustomAction;)V

    return-void
.end method
