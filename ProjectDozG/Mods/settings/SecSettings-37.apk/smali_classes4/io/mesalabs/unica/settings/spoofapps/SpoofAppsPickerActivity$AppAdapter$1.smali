.class Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter$1;
.super Ljava/lang/Object;
.source "SpoofAppsPickerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;

.field final synthetic val$entry:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;)V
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

    iput-object p2, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter$1;->val$entry:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;

    iput-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter$1;->this$1:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter$1;->this$1:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;

    iget-object p1, p1, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-static {p1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->access$1100(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)Ljava/util/LinkedHashSet;

    move-result-object p1

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter$1;->val$entry:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;

    iget-object v0, v0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_22

    iget-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter$1;->this$1:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;

    iget-object p1, p1, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-static {p1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->access$1100(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)Ljava/util/LinkedHashSet;

    move-result-object p1

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter$1;->val$entry:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;

    iget-object v0, v0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z

    goto :goto_31

    :cond_22
    iget-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter$1;->this$1:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;

    iget-object p1, p1, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-static {p1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->access$1100(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)Ljava/util/LinkedHashSet;

    move-result-object p1

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter$1;->val$entry:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;

    iget-object v0, v0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :goto_31
    iget-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter$1;->this$1:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;

    iget-object p1, p1, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter$1;->this$1:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;

    iget-object v0, v0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-static {v0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->access$1100(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)Ljava/util/LinkedHashSet;

    move-result-object v0

    invoke-static {p1, v0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsStore;->saveSelectedPackages(Landroid/content/Context;Ljava/util/Set;)V

    iget-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter$1;->this$1:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;

    invoke-virtual {p1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->notifyDataSetChanged()V

    return-void
.end method
