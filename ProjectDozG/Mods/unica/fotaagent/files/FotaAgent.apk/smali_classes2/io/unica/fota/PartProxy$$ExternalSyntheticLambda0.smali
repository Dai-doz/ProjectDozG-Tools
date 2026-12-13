.class public final synthetic Lio/unica/fota/PartProxy$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/net/Socket;


# direct methods
.method public synthetic constructor <init>(Ljava/net/Socket;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/unica/fota/PartProxy$$ExternalSyntheticLambda0;->f$0:Ljava/net/Socket;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lio/unica/fota/PartProxy$$ExternalSyntheticLambda0;->f$0:Ljava/net/Socket;

    invoke-static {v0}, Lio/unica/fota/PartProxy;->lambda$acceptLoop$1(Ljava/net/Socket;)V

    return-void
.end method
