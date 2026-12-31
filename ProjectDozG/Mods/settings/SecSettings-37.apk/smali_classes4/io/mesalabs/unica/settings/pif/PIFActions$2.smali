.class Lio/mesalabs/unica/settings/pif/PIFActions$2;
.super Ljava/lang/Object;
.source "PIFActions.java"

# interfaces
.implements Landroid/content/DialogInterface$OnMultiChoiceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/pif/PIFActions;->showOptions(Landroid/content/Context;)V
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

    .line 117
    iput-object p1, p0, Lio/mesalabs/unica/settings/pif/PIFActions$2;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;IZ)V
    .registers 4

    .line 120
    invoke-static {}, Lio/mesalabs/unica/settings/pif/PIFActions;->-$$Nest$sfgetTOGGLES()[Ljava/lang/String;

    move-result-object p1

    aget-object p1, p1, p2

    invoke-static {p3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lio/mesalabs/unica/settings/pif/PIFActions;->-$$Nest$smset(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    iget-object p1, p0, Lio/mesalabs/unica/settings/pif/PIFActions$2;->val$context:Landroid/content/Context;

    invoke-static {p1}, Lio/mesalabs/unica/settings/pif/PIFActions;->-$$Nest$smkillGms(Landroid/content/Context;)V

    .line 122
    return-void
.end method
