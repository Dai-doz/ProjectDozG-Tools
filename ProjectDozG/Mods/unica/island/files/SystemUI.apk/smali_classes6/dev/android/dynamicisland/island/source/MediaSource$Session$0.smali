.class public final synthetic Ldev/android/dynamicisland/island/source/MediaSource$Session$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Landroid/media/session/MediaController$TransportControls;"
    method = "skipToPrevious"
    proto = "()V"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/media/session/MediaController$TransportControls;


# direct methods
.method public synthetic constructor <init>(Landroid/media/session/MediaController$TransportControls;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session$0;->f$0:Landroid/media/session/MediaController$TransportControls;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$Session$0;->f$0:Landroid/media/session/MediaController$TransportControls;

    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->skipToPrevious()V

    return-void
.end method
