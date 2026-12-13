.class public final synthetic Ldev/android/dynamicisland/island/source/TorchSource$2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/source/TorchSource;"
    method = "lambda$card$0"
    proto = "(Ljava/lang/Float;)Ljava/lang/String;"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/source/TorchSource;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/source/TorchSource;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/source/TorchSource$2;->f$0:Ldev/android/dynamicisland/island/source/TorchSource;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/TorchSource$2;->f$0:Ldev/android/dynamicisland/island/source/TorchSource;

    check-cast p1, Ljava/lang/Float;

    invoke-static {v0, p1}, Ldev/android/dynamicisland/island/source/TorchSource;->$r8$lambda$nVozD3Fe1zZe0Cdxogzr_-AhQK0(Ldev/android/dynamicisland/island/source/TorchSource;Ljava/lang/Float;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
