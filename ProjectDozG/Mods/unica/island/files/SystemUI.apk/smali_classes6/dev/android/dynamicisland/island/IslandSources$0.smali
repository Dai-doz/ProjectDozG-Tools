.class public final synthetic Ldev/android/dynamicisland/island/IslandSources$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/xposed/hooks/HideDuplicated;"
    method = "rebuild"
    proto = "()V"
.end annotation


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    invoke-static {}, Ldev/android/dynamicisland/xposed/hooks/HideDuplicated;->rebuild()V

    return-void
.end method
