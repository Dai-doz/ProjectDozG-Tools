.class public final synthetic Ldev/android/dynamicisland/island/IslandSources$10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/IslandSources;"
    method = "lambda$gather$18"
    proto = "(Ldev/android/dynamicisland/island/model/IslandItem;)Z"
.end annotation


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    check-cast p1, Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-static {p1}, Ldev/android/dynamicisland/island/IslandSources;->lambda$gather$18(Ldev/android/dynamicisland/island/model/IslandItem;)Z

    move-result p1

    return p1
.end method
