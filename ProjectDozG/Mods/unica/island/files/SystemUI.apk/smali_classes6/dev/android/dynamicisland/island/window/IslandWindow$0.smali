.class public final synthetic Ldev/android/dynamicisland/island/window/IslandWindow$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/window/ReplyBar;"
    method = "focusField"
    proto = "()V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/window/ReplyBar;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/window/ReplyBar;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/window/IslandWindow$0;->f$0:Ldev/android/dynamicisland/island/window/ReplyBar;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/IslandWindow$0;->f$0:Ldev/android/dynamicisland/island/window/ReplyBar;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/window/ReplyBar;->focusField()V

    return-void
.end method
