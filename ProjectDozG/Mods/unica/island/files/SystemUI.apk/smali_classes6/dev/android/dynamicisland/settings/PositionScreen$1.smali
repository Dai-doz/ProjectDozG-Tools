.class Ldev/android/dynamicisland/settings/PositionScreen$1;
.super Ljava/lang/Object;
.source "PositionScreen.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/settings/PositionScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/android/dynamicisland/settings/PositionScreen;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/settings/PositionScreen;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 27
    iput-object p1, p0, Ldev/android/dynamicisland/settings/PositionScreen$1;->this$0:Ldev/android/dynamicisland/settings/PositionScreen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 30
    iget-object v0, p0, Ldev/android/dynamicisland/settings/PositionScreen$1;->this$0:Ldev/android/dynamicisland/settings/PositionScreen;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ldev/android/dynamicisland/settings/PositionScreen;->-$$Nest$msend(Ldev/android/dynamicisland/settings/PositionScreen;Z)V

    .line 31
    iget-object v0, p0, Ldev/android/dynamicisland/settings/PositionScreen$1;->this$0:Ldev/android/dynamicisland/settings/PositionScreen;

    invoke-static {v0}, Ldev/android/dynamicisland/settings/PositionScreen;->-$$Nest$fgethandler(Ldev/android/dynamicisland/settings/PositionScreen;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 32
    return-void
.end method
