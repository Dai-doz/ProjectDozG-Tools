.class public final Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationCompletionListener;
.super Ljava/lang/Object;
.implements Landroid/media/MediaPlayer$OnCompletionListener;
.field private final mLoop:Z
.field private final mVideo:Landroid/widget/VideoView;
.method public constructor <init>(Landroid/widget/VideoView;Z)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationCompletionListener;->mVideo:Landroid/widget/VideoView;
    iput-boolean p2, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationCompletionListener;->mLoop:Z
    return-void
.end method
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 1
    iget-boolean v0, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationCompletionListener;->mLoop:Z
    if-eqz v0, :done
    iget-object v0, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationCompletionListener;->mVideo:Landroid/widget/VideoView;
    if-eqz v0, :done
    const/4 p1, 0x0
    invoke-virtual {v0, p1}, Landroid/widget/VideoView;->seekTo(I)V
    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V
    :done
    return-void
.end method
