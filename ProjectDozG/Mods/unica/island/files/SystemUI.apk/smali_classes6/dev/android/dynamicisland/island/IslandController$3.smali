.class Ldev/android/dynamicisland/island/IslandController$3;
.super Ljava/lang/Object;
.source "IslandController.java"

# interfaces
.implements Ldev/android/dynamicisland/island/window/IslandWindow$ReplyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/android/dynamicisland/island/IslandController;->startReply(Ldev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/model/IslandItem$Action;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/android/dynamicisland/island/IslandController;

.field final synthetic val$action:Ldev/android/dynamicisland/island/model/IslandItem$Action;

.field final synthetic val$window:Ldev/android/dynamicisland/island/window/IslandWindow;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/IslandController;Ldev/android/dynamicisland/island/model/IslandItem$Action;Ldev/android/dynamicisland/island/window/IslandWindow;)V
    .registers 4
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

    .line 312
    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandController$3;->this$0:Ldev/android/dynamicisland/island/IslandController;

    iput-object p2, p0, Ldev/android/dynamicisland/island/IslandController$3;->val$action:Ldev/android/dynamicisland/island/model/IslandItem$Action;

    iput-object p3, p0, Ldev/android/dynamicisland/island/IslandController$3;->val$window:Ldev/android/dynamicisland/island/window/IslandWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss()V
    .registers 3

    .line 321
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController$3;->this$0:Ldev/android/dynamicisland/island/IslandController;

    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandController$3;->val$window:Ldev/android/dynamicisland/island/window/IslandWindow;

    invoke-static {v0, v1}, Ldev/android/dynamicisland/island/IslandController;->-$$Nest$mendReply(Ldev/android/dynamicisland/island/IslandController;Ldev/android/dynamicisland/island/window/IslandWindow;)V

    .line 322
    return-void
.end method

.method public onSend(Ljava/lang/CharSequence;)V
    .registers 4

    .line 315
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController$3;->this$0:Ldev/android/dynamicisland/island/IslandController;

    invoke-static {v0}, Ldev/android/dynamicisland/island/IslandController;->-$$Nest$fgetlauncher(Ldev/android/dynamicisland/island/IslandController;)Ldev/android/dynamicisland/island/ItemLauncher;

    move-result-object v0

    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandController$3;->val$action:Ldev/android/dynamicisland/island/model/IslandItem$Action;

    invoke-virtual {v0, v1, p1}, Ldev/android/dynamicisland/island/ItemLauncher;->sendReply(Ldev/android/dynamicisland/island/model/IslandItem$Action;Ljava/lang/CharSequence;)Z

    .line 316
    iget-object p1, p0, Ldev/android/dynamicisland/island/IslandController$3;->this$0:Ldev/android/dynamicisland/island/IslandController;

    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController$3;->val$window:Ldev/android/dynamicisland/island/window/IslandWindow;

    invoke-static {p1, v0}, Ldev/android/dynamicisland/island/IslandController;->-$$Nest$mendReply(Ldev/android/dynamicisland/island/IslandController;Ldev/android/dynamicisland/island/window/IslandWindow;)V

    .line 317
    return-void
.end method
