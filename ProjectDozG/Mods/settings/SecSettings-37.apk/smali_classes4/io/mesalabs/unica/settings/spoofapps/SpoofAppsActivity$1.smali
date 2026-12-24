.class Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$1;
.super Ljava/lang/Object;
.source "SpoofAppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;

.field final synthetic val$footerText:Ljava/lang/String;

.field final synthetic val$titleText:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p2, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$1;->val$titleText:Ljava/lang/String;

    iput-object p3, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$1;->val$footerText:Ljava/lang/String;

    iput-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$1;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$1;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$1;->val$titleText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$1;->val$footerText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const v0, 0x104000a

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
