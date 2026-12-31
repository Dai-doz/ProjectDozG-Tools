.class final Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt$Options;
.super Ljava/lang/Object;
.source "PlayStoreDataPrompt.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Options"
.end annotation


# instance fields
.field private final before:Ljava/lang/String;

.field private final context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt$Options;->context:Landroid/content/Context;

    iput-object p2, p0, Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt$Options;->before:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    iget-object p1, p0, Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt$Options;->context:Landroid/content/Context;

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt$Options;->before:Ljava/lang/String;

    invoke-static {p1, v0}, Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt;->onPifChanged(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
