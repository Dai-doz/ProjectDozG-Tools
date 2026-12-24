.class Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$6;
.super Ljava/lang/Object;
.source "SpoofAppsPickerActivity.java"

# interfaces
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->showOverflowMenu(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$6;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_d

    iget-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$6;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-static {p1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->access$400(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)V

    return v0

    :cond_d
    const/4 p1, 0x0

    return p1
.end method
