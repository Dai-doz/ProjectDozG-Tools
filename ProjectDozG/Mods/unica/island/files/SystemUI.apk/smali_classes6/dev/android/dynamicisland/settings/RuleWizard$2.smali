.class public final synthetic Ldev/android/dynamicisland/settings/RuleWizard$2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/RuleWizard;"
    method = "lambda$page$10"
    proto = "(Ljava/lang/String;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/RuleWizard;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/RuleWizard;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/RuleWizard$2;->f$0:Ldev/android/dynamicisland/settings/RuleWizard;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard$2;->f$0:Ldev/android/dynamicisland/settings/RuleWizard;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Ldev/android/dynamicisland/settings/RuleWizard;->$r8$lambda$xrrUWRV7dLCGCwwZkNDgzMMpX_E(Ldev/android/dynamicisland/settings/RuleWizard;Ljava/lang/String;)V

    return-void
.end method
