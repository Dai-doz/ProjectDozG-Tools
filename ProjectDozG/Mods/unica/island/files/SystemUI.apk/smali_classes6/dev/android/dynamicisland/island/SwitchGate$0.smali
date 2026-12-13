.class public final synthetic Ldev/android/dynamicisland/island/SwitchGate$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/SwitchGate;"
    method = "lambda$apply$0"
    proto = "(Ldev/android/dynamicisland/island/SwitchGate$Switches;Ldev/android/dynamicisland/island/model/IslandItem;)Z"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/SwitchGate$Switches;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/SwitchGate$Switches;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/SwitchGate$0;->f$0:Ldev/android/dynamicisland/island/SwitchGate$Switches;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/SwitchGate$0;->f$0:Ldev/android/dynamicisland/island/SwitchGate$Switches;

    check-cast p1, Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-static {v0, p1}, Ldev/android/dynamicisland/island/SwitchGate;->lambda$apply$0(Ldev/android/dynamicisland/island/SwitchGate$Switches;Ldev/android/dynamicisland/island/model/IslandItem;)Z

    move-result p1

    return p1
.end method
