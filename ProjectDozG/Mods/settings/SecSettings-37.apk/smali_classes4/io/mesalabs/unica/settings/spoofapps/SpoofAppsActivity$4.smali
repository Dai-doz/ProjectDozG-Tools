.class Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$4;
.super Ljava/lang/Object;
.source "SpoofAppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->addSelectedApplicationsRow(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$4;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$4;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$4;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;

    const-class v2, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
