.class public final Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationTask;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.field private final mArg1:Ljava/lang/String;
.field private final mArg2:Ljava/lang/String;
.field private final mArg3:Ljava/lang/String;
.field private final mFragment:Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationFragment;
.field private final mOp:I
.field private mPhase:I
.field private mResult:Ljava/lang/String;
.method public constructor <init>(Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationFragment;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationTask;->mFragment:Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationFragment;
    iput p2, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationTask;->mOp:I
    iput-object p3, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationTask;->mArg1:Ljava/lang/String;
    iput-object p4, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationTask;->mArg2:Ljava/lang/String;
    iput-object p5, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationTask;->mArg3:Ljava/lang/String;
    const/4 v0, 0x0
    iput v0, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationTask;->mPhase:I
    return-void
.end method
.method public run()V
    .locals 6
    iget v0, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationTask;->mPhase:I
    if-nez v0, :ui_phase
    const/4 v0, 0x1
    iput v0, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationTask;->mPhase:I
    iget-object v0, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationTask;->mFragment:Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationFragment;
    if-eqz v0, :done
    iget v1, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationTask;->mOp:I
    iget-object v2, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationTask;->mArg1:Ljava/lang/String;
    iget-object v3, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationTask;->mArg2:Ljava/lang/String;
    iget-object v4, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationTask;->mArg3:Ljava/lang/String;
    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationFragment;->doIo(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationTask;->mResult:Ljava/lang/String;
    invoke-virtual {v0}, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationFragment;->getUiHandler()Landroid/os/Handler;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    goto :done
    :ui_phase
    iget-object v0, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationTask;->mFragment:Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationFragment;
    if-eqz v0, :done
    iget v1, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationTask;->mOp:I
    iget-object v2, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationTask;->mArg1:Ljava/lang/String;
    iget-object v3, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationTask;->mArg2:Ljava/lang/String;
    iget-object v4, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationTask;->mArg3:Ljava/lang/String;
    iget-object v5, p0, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationTask;->mResult:Ljava/lang/String;
    invoke-virtual/range {v0 .. v5}, Lcom/samsung/android/settings/projectdozg/ProjectDozGBootAnimationFragment;->onIoResult(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :done
    return-void
.end method
