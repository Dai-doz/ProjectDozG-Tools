.class Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$5;
.super Ljava/lang/Object;
.source "SpoofAppsActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->showEditDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;

.field final synthetic val$defaultValue:Ljava/lang/String;

.field final synthetic val$input:Landroid/widget/EditText;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$valueView:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;Landroid/widget/EditText;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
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

    iput-object p2, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$5;->val$input:Landroid/widget/EditText;

    iput-object p3, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$5;->val$defaultValue:Ljava/lang/String;

    iput-object p4, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$5;->val$key:Ljava/lang/String;

    iput-object p5, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$5;->val$valueView:Landroid/widget/TextView;

    iput-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$5;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    iget-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$5;->val$input:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_16

    iget-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$5;->val$defaultValue:Ljava/lang/String;

    :cond_16
    iget-object p2, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$5;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$5;->val$key:Ljava/lang/String;

    invoke-static {p2, v0, p1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsStore;->setValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$5;->val$valueView:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
