.class public final Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationObserver;
.super Landroid/os/FileObserver;
.implements Ljava/lang/Runnable;
.field private final mFragment:Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationFragment;
.field private final mHandler:Landroid/os/Handler;
.method public constructor <init>(Ljava/lang/String;Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationFragment;Landroid/os/Handler;)V
    .locals 1
    const/16 v0, 0x1ca
    invoke-direct {p0, p1, v0}, Landroid/os/FileObserver;-><init>(Ljava/lang/String;I)V
    iput-object p2, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationObserver;->mFragment:Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationFragment;
    iput-object p3, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationObserver;->mHandler:Landroid/os/Handler;
    return-void
.end method
.method public onEvent(ILjava/lang/String;)V
    .locals 2
    if-eqz p2, :done
    const-string v0, "response"
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :done
    iget-object v1, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationObserver;->mHandler:Landroid/os/Handler;
    if-eqz v1, :done
    invoke-virtual {v1, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    invoke-virtual {v1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :done
    return-void
.end method
.method public run()V
    .locals 1
    iget-object v0, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationObserver;->mFragment:Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationFragment;
    if-eqz v0, :done
    invoke-virtual {v0}, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationFragment;->onDirectoryChanged()V
    :done
    return-void
.end method
