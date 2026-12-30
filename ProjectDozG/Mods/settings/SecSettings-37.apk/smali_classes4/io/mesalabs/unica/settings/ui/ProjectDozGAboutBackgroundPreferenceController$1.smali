.class Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController$1;
.super Ljava/lang/Object;
.source "ProjectDozGAboutBackgroundPreferenceController.java"

# interfaces
.implements Landroidx/activity/result/ActivityResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;Landroidx/fragment/app/Fragment;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroidx/activity/result/ActivityResultCallback<",
        "Landroidx/activity/result/ActivityResult;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 41
    iput-object p1, p0, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController$1;->this$0:Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityResult(Landroidx/activity/result/ActivityResult;)V
    .locals 1

    .line 44
    iget-object v0, p0, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController$1;->this$0:Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;

    invoke-static {v0, p1}, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;->access$000(Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController;Landroidx/activity/result/ActivityResult;)V

    .line 45
    return-void
.end method

.method public bridge synthetic onActivityResult(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 41
    check-cast p1, Landroidx/activity/result/ActivityResult;

    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/ui/ProjectDozGAboutBackgroundPreferenceController$1;->onActivityResult(Landroidx/activity/result/ActivityResult;)V

    return-void
.end method
