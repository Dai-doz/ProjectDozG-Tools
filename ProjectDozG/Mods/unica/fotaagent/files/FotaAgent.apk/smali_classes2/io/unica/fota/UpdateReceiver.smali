.class public Lio/unica/fota/UpdateReceiver;
.super Landroid/content/BroadcastReceiver;
.source "UpdateReceiver.java"

# UN1CA: starts a FUMO job from a download descriptor URL, without a DM
# session. am broadcast -a io.unica.fota.START_UPDATE
#   -n com.wssyncmldm/io.unica.fota.UpdateReceiver --es dd_url <url>
# Guarded by android.permission.DUMP (shell and system only).

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    const-string v0, "dd_url"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_start

    const-string v1, "UnicaFota"

    const-string v2, "missing dd_url"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_start
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lio/unica/fota/UpdateReceiver$Job;

    invoke-direct {v2, p1, v0}, Lio/unica/fota/UpdateReceiver$Job;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method
