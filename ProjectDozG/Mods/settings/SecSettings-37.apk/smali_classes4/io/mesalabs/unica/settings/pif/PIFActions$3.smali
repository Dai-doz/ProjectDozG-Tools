.class Lio/mesalabs/unica/settings/pif/PIFActions$3;
.super Ljava/lang/Object;
.source "PIFActions.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/pif/PIFActions;->chooseDevice(Landroid/content/Context;)V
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

    .line 146
    iput-object p1, p0, Lio/mesalabs/unica/settings/pif/PIFActions$3;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 149
    iget-object p1, p0, Lio/mesalabs/unica/settings/pif/PIFActions$3;->val$context:Landroid/content/Context;

    invoke-static {}, Lio/mesalabs/unica/settings/pif/PIFActions;->-$$Nest$sfgetDEVICES()[[Ljava/lang/String;

    move-result-object v0

    aget-object p2, v0, p2

    invoke-static {p1, p2}, Lio/mesalabs/unica/settings/pif/PIFActions;->-$$Nest$smfetch(Landroid/content/Context;[Ljava/lang/String;)V

    .line 150
    return-void
.end method
