.class Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$3;
.super Ljava/lang/Object;
.source "SpoofAppsPickerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->buildHeader()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

.field final synthetic val$more:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;Landroid/widget/ImageView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p2, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$3;->val$more:Landroid/widget/ImageView;

    iput-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$3;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$3;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$3;->val$more:Landroid/widget/ImageView;

    invoke-static {p1, v0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->access$200(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;Landroid/view/View;)V

    return-void
.end method
