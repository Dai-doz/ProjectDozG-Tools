.class public final synthetic Ldev/android/dynamicisland/island/ItemDedupe$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/ItemDedupe;"
    method = "lambda$apply$0"
    proto = "(Ljava/util/Set;Ldev/android/dynamicisland/island/model/IslandItem;)Z"
.end annotation


# instance fields
.field public final synthetic f$0:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Set;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/ItemDedupe$0;->f$0:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/ItemDedupe$0;->f$0:Ljava/util/Set;

    check-cast p1, Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-static {v0, p1}, Ldev/android/dynamicisland/island/ItemDedupe;->lambda$apply$0(Ljava/util/Set;Ldev/android/dynamicisland/island/model/IslandItem;)Z

    move-result p1

    return p1
.end method
