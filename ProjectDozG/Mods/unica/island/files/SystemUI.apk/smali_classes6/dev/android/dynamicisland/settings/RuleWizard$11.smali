.class public final synthetic Ldev/android/dynamicisland/settings/RuleWizard$11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/RuleWizard;"
    method = "lambda$page$5"
    proto = "(Ljava/lang/String;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/RuleWizard;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/RuleWizard;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/RuleWizard$11;->f$0:Ldev/android/dynamicisland/settings/RuleWizard;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/RuleWizard$11;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard$11;->f$0:Ldev/android/dynamicisland/settings/RuleWizard;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleWizard$11;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Ldev/android/dynamicisland/settings/RuleWizard;->$r8$lambda$PkGRTMzlPMUL7fKMjZBHshhMEHI(Ldev/android/dynamicisland/settings/RuleWizard;Ljava/lang/String;)V

    return-void
.end method
