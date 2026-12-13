.class public final synthetic Ldev/android/dynamicisland/settings/RuleWizard$13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/RuleWizard;"
    method = "lambda$page$8"
    proto = "(I)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/RuleWizard;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/RuleWizard;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/RuleWizard$13;->f$0:Ldev/android/dynamicisland/settings/RuleWizard;

    iput p2, p0, Ldev/android/dynamicisland/settings/RuleWizard$13;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard$13;->f$0:Ldev/android/dynamicisland/settings/RuleWizard;

    iget v1, p0, Ldev/android/dynamicisland/settings/RuleWizard$13;->f$1:I

    invoke-static {v0, v1}, Ldev/android/dynamicisland/settings/RuleWizard;->$r8$lambda$Q2M4d6Yg_4D5r9rVQl32RYHD3lI(Ldev/android/dynamicisland/settings/RuleWizard;I)V

    return-void
.end method
