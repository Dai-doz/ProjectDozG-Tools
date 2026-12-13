.class public Lio/unica/fota/UpdateReceiver$Job;
.super Ljava/lang/Object;
.source "UpdateReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;

.field private final context:Landroid/content/Context;
.field private final url:Ljava/lang/String;

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/unica/fota/UpdateReceiver$Job;->context:Landroid/content/Context;
    iput-object p2, p0, Lio/unica/fota/UpdateReceiver$Job;->url:Ljava/lang/String;
    return-void
.end method

.method public run()V
    .locals 5

    const-string v4, "UnicaFota"

    :try_start_0
    invoke-static {}, Lcom/idm/fotaagent/InitExecutor;->get()Lcom/idm/fotaagent/InitExecutor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/idm/fotaagent/InitExecutor;->isDmInitialized()Z

    move-result v0

    if-nez v0, :cond_ready

    # Run the app's own DM initialisation (DDF/MO tree) and wait for it.
    invoke-static {}, Lcom/idm/fotaagent/InitExecutor;->get()Lcom/idm/fotaagent/InitExecutor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/idm/fotaagent/InitExecutor;->initialize()V

    invoke-virtual {v0}, Lcom/idm/fotaagent/InitExecutor;->waitForInitialization()V

    invoke-virtual {v0}, Lcom/idm/fotaagent/InitExecutor;->isDmInitialized()Z

    move-result v0

    if-nez v0, :cond_ready

    const-string v0, "DM initialisation failed"

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_ready
    # Same job record the hidden local test creates (release profile,
    # /DownloadAndUpdate alert node, new session id).
    new-instance v0, Lcom/idm/fotaagent/enabler/ui/admin/main/hidden/command/Localtest;

    iget-object v1, p0, Lio/unica/fota/UpdateReceiver$Job;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/idm/fotaagent/enabler/ui/admin/main/hidden/command/Localtest;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/idm/fotaagent/enabler/ui/admin/main/hidden/command/Localtest;->createAndSaveActionInfo()Lcom/idm/service/actioninfo/IDMActionInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/idm/service/actioninfo/IDMActionInfo;->idmGetSessionId()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "job "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " dd="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lio/unica/fota/UpdateReceiver$Job;->url:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Lcom/idm/fotaagent/database/sqlite/database/dao/ActionInfoDao;

    invoke-direct {v1, v0}, Lcom/idm/fotaagent/database/sqlite/database/dao/ActionInfoDao;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lio/unica/fota/UpdateReceiver$Job;->url:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/idm/fotaagent/database/sqlite/database/dao/ActionInfoDao;->setDownloadDescriptorUrl(Ljava/lang/String;)V

    # nDownloadType 1 = ./FUMO/DownloadAndUpdate
    new-instance v1, Lcom/idm/fotaagent/enabler/fumo/executor/IDMFumoExecutorFumoStart;

    const/4 v2, 0x1

    invoke-direct {v1, v0, v2}, Lcom/idm/fotaagent/enabler/fumo/executor/IDMFumoExecutorFumoStart;-><init>(Ljava/lang/String;I)V

    const-string v2, ""

    invoke-virtual {v1, v2}, Lcom/idm/fotaagent/enabler/fumo/executor/IDMFumoExecutorFumoStart;->idmExecute(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "failed to start the update job"

    invoke-static {v4, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
