.class Ldev/android/dynamicisland/island/source/OutputSource$3;
.super Landroid/media/MediaRouter2$ControllerCallback;
.source "OutputSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/android/dynamicisland/island/source/OutputSource;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/android/dynamicisland/island/source/OutputSource;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/source/OutputSource;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 89
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/OutputSource$3;->this$0:Ldev/android/dynamicisland/island/source/OutputSource;

    invoke-direct {p0}, Landroid/media/MediaRouter2$ControllerCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onControllerUpdated(Landroid/media/MediaRouter2$RoutingController;)V
    .registers 2

    .line 92
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/OutputSource$3;->this$0:Ldev/android/dynamicisland/island/source/OutputSource;

    invoke-static {p1}, Ldev/android/dynamicisland/island/source/OutputSource;->-$$Nest$minvalidate(Ldev/android/dynamicisland/island/source/OutputSource;)V

    .line 93
    return-void
.end method
