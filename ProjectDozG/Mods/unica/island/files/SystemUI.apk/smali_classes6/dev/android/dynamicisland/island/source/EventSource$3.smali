.class Ldev/android/dynamicisland/island/source/EventSource$3;
.super Landroid/database/ContentObserver;
.source "EventSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/android/dynamicisland/island/source/EventSource;->startToggles()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/android/dynamicisland/island/source/EventSource;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/source/EventSource;Landroid/os/Handler;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 160
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/EventSource$3;->this$0:Ldev/android/dynamicisland/island/source/EventSource;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 6

    .line 164
    :try_start_0
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/EventSource$3;->this$0:Ldev/android/dynamicisland/island/source/EventSource;

    const-string v0, "rotate"

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/EventSource$3;->this$0:Ldev/android/dynamicisland/island/source/EventSource;

    invoke-static {v1}, Ldev/android/dynamicisland/island/source/EventSource;->-$$Nest$fgetctx(Ldev/android/dynamicisland/island/source/EventSource;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "accelerometer_rotation"

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_18

    goto :goto_19

    :cond_18
    const/4 v3, 0x0

    :goto_19
    invoke-virtual {p1, v0, v3}, Ldev/android/dynamicisland/island/source/EventSource;->onToggle(Ljava/lang/String;Z)V
    :try_end_1c
    .catchall {:try_start_0 .. :try_end_1c} :catchall_1d

    .line 167
    goto :goto_23

    .line 165
    :catchall_1d
    move-exception p1

    .line 166
    const-string v0, "EventSource.rotate"

    invoke-static {v0, p1}, Ldev/android/dynamicisland/xposed/XLog;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 168
    :goto_23
    return-void
.end method
