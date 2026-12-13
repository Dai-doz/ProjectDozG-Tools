.class public final synthetic Ldev/android/dynamicisland/island/source/TorchSource$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/source/TorchSource;"
    method = "setFraction"
    proto = "(F)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/source/TorchSource;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/source/TorchSource;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/source/TorchSource$0;->f$0:Ldev/android/dynamicisland/island/source/TorchSource;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/TorchSource$0;->f$0:Ldev/android/dynamicisland/island/source/TorchSource;

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/source/TorchSource;->setFraction(F)V

    return-void
.end method
