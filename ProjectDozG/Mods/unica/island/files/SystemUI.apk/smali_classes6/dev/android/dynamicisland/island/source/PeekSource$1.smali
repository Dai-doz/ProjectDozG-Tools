.class Ldev/android/dynamicisland/island/source/PeekSource$1;
.super Ljava/lang/Object;
.source "PeekSource.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/island/source/PeekSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/android/dynamicisland/island/source/PeekSource;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/source/PeekSource;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 43
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/PeekSource$1;->this$0:Ldev/android/dynamicisland/island/source/PeekSource;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 46
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PeekSource$1;->this$0:Ldev/android/dynamicisland/island/source/PeekSource;

    invoke-static {v0}, Ldev/android/dynamicisland/island/source/PeekSource;->-$$Nest$fgetonChange(Ldev/android/dynamicisland/island/source/PeekSource;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 47
    return-void
.end method
