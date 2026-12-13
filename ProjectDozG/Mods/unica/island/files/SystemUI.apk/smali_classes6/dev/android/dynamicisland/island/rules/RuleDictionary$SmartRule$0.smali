.class public final synthetic Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;"
    method = "lambda$mergedWith$0"
    proto = "(Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;)I"
.end annotation


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 0
    check-cast p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;

    check-cast p2, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;

    invoke-static {p1, p2}, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->lambda$mergedWith$0(Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;)I

    move-result p1

    return p1
.end method
