.class public final synthetic Ldev/android/dynamicisland/island/ItemLedger$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/ItemLedger;"
    method = "byBoostThenRank"
    proto = "(Ldev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/model/IslandItem;)I"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/ItemLedger;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/ItemLedger;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/ItemLedger$0;->f$0:Ldev/android/dynamicisland/island/ItemLedger;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/ItemLedger$0;->f$0:Ldev/android/dynamicisland/island/ItemLedger;

    check-cast p1, Ldev/android/dynamicisland/island/model/IslandItem;

    check-cast p2, Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-static {v0, p1, p2}, Ldev/android/dynamicisland/island/ItemLedger;->$r8$lambda$zWOVo_-SVkILNXzfPQ3hUtAER58(Ldev/android/dynamicisland/island/ItemLedger;Ldev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/model/IslandItem;)I

    move-result p1

    return p1
.end method
