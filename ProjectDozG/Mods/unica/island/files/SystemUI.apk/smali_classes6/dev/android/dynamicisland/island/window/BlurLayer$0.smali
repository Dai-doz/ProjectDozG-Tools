.class public final synthetic Ldev/android/dynamicisland/island/window/BlurLayer$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/window/BlurLayer;"
    method = "lambda$release$0"
    proto = "(Ldev/android/dynamicisland/island/window/BlurLayer$Slot;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/window/BlurLayer;

.field public final synthetic f$1:Ldev/android/dynamicisland/island/window/BlurLayer$Slot;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/window/BlurLayer;Ldev/android/dynamicisland/island/window/BlurLayer$Slot;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/window/BlurLayer$0;->f$0:Ldev/android/dynamicisland/island/window/BlurLayer;

    iput-object p2, p0, Ldev/android/dynamicisland/island/window/BlurLayer$0;->f$1:Ldev/android/dynamicisland/island/window/BlurLayer$Slot;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/BlurLayer$0;->f$0:Ldev/android/dynamicisland/island/window/BlurLayer;

    iget-object v1, p0, Ldev/android/dynamicisland/island/window/BlurLayer$0;->f$1:Ldev/android/dynamicisland/island/window/BlurLayer$Slot;

    invoke-static {v0, v1}, Ldev/android/dynamicisland/island/window/BlurLayer;->$r8$lambda$N-256Mb413rZeX3ghasSmPyPPGs(Ldev/android/dynamicisland/island/window/BlurLayer;Ldev/android/dynamicisland/island/window/BlurLayer$Slot;)V

    return-void
.end method
