.class public final synthetic Ldev/android/dynamicisland/island/rules/RuleDictionary$StageLabels$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/rules/RuleDictionary$StageLabels;"
    method = "lambda$mergedWith$0"
    proto = "(Ljava/lang/String;)Ljava/util/Map;"
.end annotation


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Ldev/android/dynamicisland/island/rules/RuleDictionary$StageLabels;->lambda$mergedWith$0(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method
