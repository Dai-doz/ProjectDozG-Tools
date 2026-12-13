.class public final synthetic Ldev/android/dynamicisland/island/source/RuleSource$3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/source/RuleSource;"
    method = "lambda$new$1"
    proto = "(Ljava/lang/Runnable;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Runnable;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/source/RuleSource$3;->f$0:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/RuleSource$3;->f$0:Ljava/lang/Runnable;

    invoke-static {v0}, Ldev/android/dynamicisland/island/source/RuleSource;->lambda$new$1(Ljava/lang/Runnable;)V

    return-void
.end method
