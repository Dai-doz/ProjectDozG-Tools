.class final Lio/mesalabs/unica/KeyboxOperationUtils$KeyAgreementOperation;
.super Lio/mesalabs/unica/KeyboxOperationUtils$BaseOperation;
.source "KeyboxOperationUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/mesalabs/unica/KeyboxOperationUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "KeyAgreementOperation"
.end annotation


# instance fields
.field private final blacklist keyAgreement:Ljavax/crypto/KeyAgreement;

.field private final blacklist output:Ljava/io/ByteArrayOutputStream;


# direct methods
.method constructor blacklist <init>(Ljava/security/PrivateKey;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-direct {p0}, Lio/mesalabs/unica/KeyboxOperationUtils$BaseOperation;-><init>()V

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lio/mesalabs/unica/KeyboxOperationUtils$KeyAgreementOperation;->output:Ljava/io/ByteArrayOutputStream;

    const-string v0, "ECDH"

    invoke-static {v0}, Ljavax/crypto/KeyAgreement;->getInstance(Ljava/lang/String;)Ljavax/crypto/KeyAgreement;

    move-result-object v0

    iput-object v0, p0, Lio/mesalabs/unica/KeyboxOperationUtils$KeyAgreementOperation;->keyAgreement:Ljavax/crypto/KeyAgreement;

    invoke-virtual {v0, p1}, Ljavax/crypto/KeyAgreement;->init(Ljava/security/Key;)V

    return-void
.end method


# virtual methods
.method public blacklist finish([B[B)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    invoke-virtual {p0}, Lio/mesalabs/unica/KeyboxOperationUtils$KeyAgreementOperation;->checkOperationLifecycle()V

    invoke-virtual {p0, p1}, Lio/mesalabs/unica/KeyboxOperationUtils$KeyAgreementOperation;->checkInputLength([B)V

    :try_start_0
    iget-object p2, p0, Lio/mesalabs/unica/KeyboxOperationUtils$KeyAgreementOperation;->output:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p2, p1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    const-string p1, "EC"

    invoke-static {p1}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object p1

    new-instance p2, Ljava/security/spec/X509EncodedKeySpec;

    iget-object v0, p0, Lio/mesalabs/unica/KeyboxOperationUtils$KeyAgreementOperation;->output:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-direct {p2, v0}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    invoke-virtual {p1, p2}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object p1

    iget-object p2, p0, Lio/mesalabs/unica/KeyboxOperationUtils$KeyAgreementOperation;->keyAgreement:Ljavax/crypto/KeyAgreement;

    const/4 v0, 0x1

    invoke-virtual {p2, p1, v0}, Ljavax/crypto/KeyAgreement;->doPhase(Ljava/security/Key;Z)Ljava/security/Key;

    iget-object p0, p0, Lio/mesalabs/unica/KeyboxOperationUtils$KeyAgreementOperation;->keyAgreement:Ljavax/crypto/KeyAgreement;

    invoke-virtual {p0}, Ljavax/crypto/KeyAgreement;->generateSecret()[B

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance p1, Landroid/os/RemoteException;

    invoke-direct {p1, p0}, Landroid/os/RemoteException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public blacklist update([B)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    invoke-virtual {p0}, Lio/mesalabs/unica/KeyboxOperationUtils$KeyAgreementOperation;->checkOperationLifecycle()V

    invoke-virtual {p0, p1}, Lio/mesalabs/unica/KeyboxOperationUtils$KeyAgreementOperation;->checkInputLength([B)V

    :try_start_0
    iget-object p0, p0, Lio/mesalabs/unica/KeyboxOperationUtils$KeyAgreementOperation;->output:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write([B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x0

    return-object p0

    :catch_0
    move-exception p0

    new-instance p1, Landroid/os/RemoteException;

    invoke-direct {p1, p0}, Landroid/os/RemoteException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method
