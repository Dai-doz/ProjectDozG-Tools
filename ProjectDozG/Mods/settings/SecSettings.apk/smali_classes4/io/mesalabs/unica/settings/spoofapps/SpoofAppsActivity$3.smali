.class Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$3;
.super Ljava/lang/Object;
.source "SpoofAppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->addValueRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;

.field final synthetic val$defaultValue:Ljava/lang/String;

.field final synthetic val$isCodename:Z

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$value:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;ZLjava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V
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

    iput-boolean p2, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$3;->val$isCodename:Z

    iput-object p3, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$3;->val$key:Ljava/lang/String;

    iput-object p4, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$3;->val$defaultValue:Ljava/lang/String;

    iput-object p5, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$3;->val$value:Landroid/widget/TextView;

    iput-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$3;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    iget-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$3;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;

    iget-boolean v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$3;->val$isCodename:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$3;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;

    const-string v1, "unica_spoof_codename_title"

    const-string v2, "Spoof Codename"

    invoke-static {v0, v1, v2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->access$000(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1b

    :cond_11
    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$3;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;

    const-string v1, "unica_spoof_model_title"

    const-string v2, "Spoof Model"

    invoke-static {v0, v1, v2}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->access$000(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1b
    iget-object v1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$3;->val$key:Ljava/lang/String;

    iget-object v2, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$3;->val$defaultValue:Ljava/lang/String;

    iget-object v3, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$3;->val$value:Landroid/widget/TextView;

    invoke-static {p1, v0, v1, v2, v3}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->access$100(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V

    return-void
.end method
