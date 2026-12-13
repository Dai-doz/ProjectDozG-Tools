.class Ldev/android/dynamicisland/island/source/EventSource$2;
.super Landroid/content/BroadcastReceiver;
.source "EventSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/android/dynamicisland/island/source/EventSource;->register(Ljava/lang/String;Landroid/content/IntentFilter;Ljava/lang/String;ILdev/android/dynamicisland/island/source/EventSource$Handle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/android/dynamicisland/island/source/EventSource;

.field final synthetic val$handle:Ldev/android/dynamicisland/island/source/EventSource$Handle;

.field final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/source/EventSource;Ldev/android/dynamicisland/island/source/EventSource$Handle;Ljava/lang/String;)V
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

    .line 107
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/EventSource$2;->this$0:Ldev/android/dynamicisland/island/source/EventSource;

    iput-object p2, p0, Ldev/android/dynamicisland/island/source/EventSource$2;->val$handle:Ldev/android/dynamicisland/island/source/EventSource$Handle;

    iput-object p3, p0, Ldev/android/dynamicisland/island/source/EventSource$2;->val$name:Ljava/lang/String;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6

    .line 110
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/EventSource$2;->this$0:Ldev/android/dynamicisland/island/source/EventSource;

    invoke-virtual {p0}, Ldev/android/dynamicisland/island/source/EventSource$2;->isInitialStickyBroadcast()Z

    move-result v0

    invoke-static {p1, v0}, Ldev/android/dynamicisland/island/source/EventSource;->-$$Nest$fputbaseline(Ldev/android/dynamicisland/island/source/EventSource;Z)V

    .line 112
    const/4 p1, 0x0

    :try_start_a
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/EventSource$2;->val$handle:Ldev/android/dynamicisland/island/source/EventSource$Handle;

    invoke-interface {v0, p2}, Ldev/android/dynamicisland/island/source/EventSource$Handle;->on(Landroid/content/Intent;)V
    :try_end_f
    .catchall {:try_start_a .. :try_end_f} :catchall_15

    .line 116
    :goto_f
    iget-object p2, p0, Ldev/android/dynamicisland/island/source/EventSource$2;->this$0:Ldev/android/dynamicisland/island/source/EventSource;

    invoke-static {p2, p1}, Ldev/android/dynamicisland/island/source/EventSource;->-$$Nest$fputbaseline(Ldev/android/dynamicisland/island/source/EventSource;Z)V

    .line 117
    goto :goto_35

    .line 113
    :catchall_15
    move-exception p2

    .line 114
    :try_start_16
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/EventSource$2;->val$name:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "event receiver "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " failed"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p2}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_34
    .catchall {:try_start_16 .. :try_end_34} :catchall_36

    goto :goto_f

    .line 118
    :goto_35
    return-void

    .line 116
    :catchall_36
    move-exception p2

    iget-object v0, p0, Ldev/android/dynamicisland/island/source/EventSource$2;->this$0:Ldev/android/dynamicisland/island/source/EventSource;

    invoke-static {v0, p1}, Ldev/android/dynamicisland/island/source/EventSource;->-$$Nest$fputbaseline(Ldev/android/dynamicisland/island/source/EventSource;Z)V

    .line 117
    throw p2
.end method
