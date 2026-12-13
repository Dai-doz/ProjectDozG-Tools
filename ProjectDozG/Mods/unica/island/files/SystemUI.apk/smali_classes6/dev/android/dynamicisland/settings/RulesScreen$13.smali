.class public final synthetic Ldev/android/dynamicisland/settings/RulesScreen$13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/RulesScreen;"
    method = "lambda$listPage$1"
    proto = "(Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/RulesScreen;

.field public final synthetic f$1:Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/RulesScreen;Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen$13;->f$0:Ldev/android/dynamicisland/settings/RulesScreen;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/RulesScreen$13;->f$1:Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen$13;->f$0:Ldev/android/dynamicisland/settings/RulesScreen;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen$13;->f$1:Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;

    invoke-static {v0, v1}, Ldev/android/dynamicisland/settings/RulesScreen;->$r8$lambda$ZKxZXgYtSJmimEZD8q_xgOrAc3Y(Ldev/android/dynamicisland/settings/RulesScreen;Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;)V

    return-void
.end method
