.class public final synthetic Ldev/android/dynamicisland/island/view/Director$2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/view/Director;"
    method = "lambda$new$0"
    proto = "()V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/view/Director;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/view/Director;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/view/Director$2;->f$0:Ldev/android/dynamicisland/island/view/Director;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Director$2;->f$0:Ldev/android/dynamicisland/island/view/Director;

    invoke-static {v0}, Ldev/android/dynamicisland/island/view/Director;->$r8$lambda$cAQc568idDyG6i56_arrqCW6LDY(Ldev/android/dynamicisland/island/view/Director;)V

    return-void
.end method
