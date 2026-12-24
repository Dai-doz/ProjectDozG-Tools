.class Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$4;
.super Ljava/lang/Object;
.source "SpoofAppsPickerActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->buildSearchContainer()Landroid/view/View;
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

    iput-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$4;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    iget-object p2, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$4;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    if-nez p1, :cond_7

    const-string p1, ""

    goto :goto_b

    :cond_7
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_b
    invoke-static {p2, p1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->access$300(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;Ljava/lang/String;)V

    return-void
.end method
