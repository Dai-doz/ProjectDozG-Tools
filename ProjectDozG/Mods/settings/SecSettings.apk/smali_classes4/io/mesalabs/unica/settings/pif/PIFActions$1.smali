.class Lio/mesalabs/unica/settings/pif/PIFActions$1;
.super Ljava/lang/Object;
.source "PIFActions.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/pif/PIFActions;->confirmReset(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 95
    iput-object p1, p0, Lio/mesalabs/unica/settings/pif/PIFActions$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 7

    .line 98
    invoke-static {}, Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt;->pifSnapshot()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lio/mesalabs/unica/settings/pif/PIFActions;->-$$Nest$sfgetPROPS()[Ljava/lang/String;

    move-result-object p1

    array-length p2, p1

    const/4 v0, 0x0

    :goto_6
    if-ge v0, p2, :cond_12

    aget-object v1, p1, v0

    .line 99
    const-string v2, ""

    invoke-static {v1, v2}, Lio/mesalabs/unica/settings/pif/PIFActions;->-$$Nest$smset(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 101
    :cond_12
    iget-object p1, p0, Lio/mesalabs/unica/settings/pif/PIFActions$1;->val$context:Landroid/content/Context;

    invoke-static {p1}, Lio/mesalabs/unica/settings/pif/PIFActions;->-$$Nest$smkillGms(Landroid/content/Context;)V

    invoke-static {p1, v3}, Lio/mesalabs/unica/settings/spoof/PlayStoreDataPrompt;->onPifChanged(Landroid/content/Context;Ljava/lang/String;)V

    .line 102
    iget-object p1, p0, Lio/mesalabs/unica/settings/pif/PIFActions$1;->val$context:Landroid/content/Context;

    const-string p2, "unica_pif_toast_reset"

    invoke-static {p1, p2}, Lio/mesalabs/unica/settings/pif/PIFActions;->-$$Nest$smtoast(Landroid/content/Context;Ljava/lang/String;)V

    .line 103
    return-void
.end method
