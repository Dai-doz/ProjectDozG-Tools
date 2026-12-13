.class public final synthetic Ldev/android/dynamicisland/island/source/RuleSource$4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/source/RuleSource;"
    method = "lambda$new$3"
    proto = "(Landroid/os/Handler;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/source/RuleSource;

.field public final synthetic f$1:Landroid/os/Handler;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/source/RuleSource;Landroid/os/Handler;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/source/RuleSource$4;->f$0:Ldev/android/dynamicisland/island/source/RuleSource;

    iput-object p2, p0, Ldev/android/dynamicisland/island/source/RuleSource$4;->f$1:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/RuleSource$4;->f$0:Ldev/android/dynamicisland/island/source/RuleSource;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/RuleSource$4;->f$1:Landroid/os/Handler;

    invoke-static {v0, v1}, Ldev/android/dynamicisland/island/source/RuleSource;->$r8$lambda$uUuiqd2MKxmnrgG5L85P82iVnuM(Ldev/android/dynamicisland/island/source/RuleSource;Landroid/os/Handler;)V

    return-void
.end method
