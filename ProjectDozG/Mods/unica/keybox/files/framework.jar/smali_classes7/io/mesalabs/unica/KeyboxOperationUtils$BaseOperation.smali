.class Lio/mesalabs/unica/KeyboxOperationUtils$BaseOperation;
.super Landroid/system/keystore2/IKeystoreOperation$Default;
.source "KeyboxOperationUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/mesalabs/unica/KeyboxOperationUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "BaseOperation"
.end annotation


# instance fields
.field private blacklist aborted:Z

.field private blacklist pruned:Z


# direct methods
.method constructor blacklist <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/system/keystore2/IKeystoreOperation$Default;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/mesalabs/unica/KeyboxOperationUtils$BaseOperation;->aborted:Z

    iput-boolean v0, p0, Lio/mesalabs/unica/KeyboxOperationUtils$BaseOperation;->pruned:Z

    return-void
.end method


# virtual methods
.method public blacklist abort()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    invoke-virtual {p0}, Lio/mesalabs/unica/KeyboxOperationUtils$BaseOperation;->checkOperationLifecycle()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/mesalabs/unica/KeyboxOperationUtils$BaseOperation;->aborted:Z

    return-void
.end method

.method protected blacklist checkInputLength([B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    if-eqz p1, :cond_1

    array-length p0, p1

    const p1, 0x8000

    if-gt p0, p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Landroid/os/RemoteException;

    new-instance p1, Landroid/os/ServiceSpecificException;

    const/16 v0, -0x15

    invoke-direct {p1, v0}, Landroid/os/ServiceSpecificException;-><init>(I)V

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/Throwable;)V

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method protected blacklist checkOperationLifecycle()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-boolean v0, p0, Lio/mesalabs/unica/KeyboxOperationUtils$BaseOperation;->aborted:Z

    if-nez v0, :cond_0

    iget-boolean p0, p0, Lio/mesalabs/unica/KeyboxOperationUtils$BaseOperation;->pruned:Z

    if-nez p0, :cond_0

    return-void

    :cond_0
    new-instance p0, Landroid/os/RemoteException;

    new-instance v0, Landroid/os/ServiceSpecificException;

    const/16 v1, -0x1c

    invoke-direct {v0, v1}, Landroid/os/ServiceSpecificException;-><init>(I)V

    invoke-direct {p0, v0}, Landroid/os/RemoteException;-><init>(Ljava/lang/Throwable;)V

    throw p0
.end method

.method public blacklist getInterfaceHash()Ljava/lang/String;
    .locals 0

    const-string p0, "98d815116c190250e9e5a1d9182cea8126fd0e97"

    return-object p0
.end method

.method public blacklist getInterfaceVersion()I
    .locals 0

    const/4 p0, 0x5

    return p0
.end method

.method blacklist prune()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/mesalabs/unica/KeyboxOperationUtils$BaseOperation;->pruned:Z

    return-void
.end method

.method public blacklist updateAad([B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    invoke-virtual {p0}, Lio/mesalabs/unica/KeyboxOperationUtils$BaseOperation;->checkOperationLifecycle()V

    new-instance p0, Landroid/os/RemoteException;

    new-instance p1, Landroid/os/ServiceSpecificException;

    const/16 v0, -0x3e8

    invoke-direct {p1, v0}, Landroid/os/ServiceSpecificException;-><init>(I)V

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/Throwable;)V

    throw p0
.end method
