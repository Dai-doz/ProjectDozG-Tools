.class Lio/mesalabs/unica/settings/pif/PIFActions$4;
.super Ljava/lang/Object;
.source "PIFActions.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/pif/PIFActions;->fetch(Landroid/content/Context;[Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$device:[Ljava/lang/String;

.field final synthetic val$handler:Landroid/os/Handler;


# direct methods
.method constructor <init>([Ljava/lang/String;Landroid/os/Handler;Landroid/content/Context;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 159
    iput-object p1, p0, Lio/mesalabs/unica/settings/pif/PIFActions$4;->val$device:[Ljava/lang/String;

    iput-object p2, p0, Lio/mesalabs/unica/settings/pif/PIFActions$4;->val$handler:Landroid/os/Handler;

    iput-object p3, p0, Lio/mesalabs/unica/settings/pif/PIFActions$4;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 164
    :try_start_0
    iget-object v0, p0, Lio/mesalabs/unica/settings/pif/PIFActions$4;->val$device:[Ljava/lang/String;

    invoke-static {v0}, Lio/mesalabs/unica/settings/pif/PIFActions;->-$$Nest$smfetchCanary([Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "unica_pif_toast_updated"

    goto :goto_d

    :cond_b
    const-string v0, "unica_pif_toast_up_to_date"
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_e

    .line 168
    :goto_d
    goto :goto_18

    .line 165
    :catch_e
    move-exception v0

    .line 166
    const-string v1, "PIFActions"

    const-string v2, "Canary fetch failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 167
    const-string v0, "unica_pif_toast_error"

    .line 169
    :goto_18
    nop

    .line 170
    iget-object v1, p0, Lio/mesalabs/unica/settings/pif/PIFActions$4;->val$handler:Landroid/os/Handler;

    new-instance v2, Lio/mesalabs/unica/settings/pif/PIFActions$4$1;

    invoke-direct {v2, p0, v0}, Lio/mesalabs/unica/settings/pif/PIFActions$4$1;-><init>(Lio/mesalabs/unica/settings/pif/PIFActions$4;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 179
    return-void
.end method
