.class Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$2;
.super Ljava/lang/Object;
.source "SpoofAppsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->buildHeader()Landroid/view/View;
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

    iput-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$2;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    iget-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity$2;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;

    invoke-virtual {p1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsActivity;->finish()V

    return-void
.end method
