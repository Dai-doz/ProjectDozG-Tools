.class Ldev/android/dynamicisland/island/source/EventSource$1;
.super Ljava/lang/Object;
.source "EventSource.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/island/source/EventSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/android/dynamicisland/island/source/EventSource;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/source/EventSource;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 63
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/EventSource$1;->this$0:Ldev/android/dynamicisland/island/source/EventSource;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 66
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/EventSource$1;->this$0:Ldev/android/dynamicisland/island/source/EventSource;

    invoke-static {v0}, Ldev/android/dynamicisland/island/source/EventSource;->-$$Nest$fgetonChange(Ldev/android/dynamicisland/island/source/EventSource;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 67
    return-void
.end method
