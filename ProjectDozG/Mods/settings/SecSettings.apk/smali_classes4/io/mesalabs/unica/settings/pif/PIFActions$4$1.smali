.class Lio/mesalabs/unica/settings/pif/PIFActions$4$1;
.super Ljava/lang/Object;
.source "PIFActions.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/pif/PIFActions$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/pif/PIFActions$4;

.field final synthetic val$message:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/pif/PIFActions$4;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 170
    iput-object p1, p0, Lio/mesalabs/unica/settings/pif/PIFActions$4$1;->this$0:Lio/mesalabs/unica/settings/pif/PIFActions$4;

    iput-object p2, p0, Lio/mesalabs/unica/settings/pif/PIFActions$4$1;->val$message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 173
    const-string v0, "unica_pif_toast_updated"

    iget-object v1, p0, Lio/mesalabs/unica/settings/pif/PIFActions$4$1;->val$message:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 174
    iget-object v0, p0, Lio/mesalabs/unica/settings/pif/PIFActions$4$1;->this$0:Lio/mesalabs/unica/settings/pif/PIFActions$4;

    iget-object v0, v0, Lio/mesalabs/unica/settings/pif/PIFActions$4;->val$context:Landroid/content/Context;

    invoke-static {v0}, Lio/mesalabs/unica/settings/pif/PIFActions;->-$$Nest$smkillGms(Landroid/content/Context;)V

    invoke-static {v0}, Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt;->onPifUpdated(Landroid/content/Context;)V

    .line 176
    :cond_11
    iget-object v0, p0, Lio/mesalabs/unica/settings/pif/PIFActions$4$1;->this$0:Lio/mesalabs/unica/settings/pif/PIFActions$4;

    iget-object v0, v0, Lio/mesalabs/unica/settings/pif/PIFActions$4;->val$context:Landroid/content/Context;

    iget-object v1, p0, Lio/mesalabs/unica/settings/pif/PIFActions$4$1;->val$message:Ljava/lang/String;

    invoke-static {v0, v1}, Lio/mesalabs/unica/settings/pif/PIFActions;->-$$Nest$smtoast(Landroid/content/Context;Ljava/lang/String;)V

    .line 177
    return-void
.end method
