.class public final synthetic Ldev/android/dynamicisland/island/feedback/AudioLevels$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/feedback/AudioLevels;"
    method = "lambda$setActive$0"
    proto = "(Z)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/feedback/AudioLevels;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/feedback/AudioLevels;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$0;->f$0:Ldev/android/dynamicisland/island/feedback/AudioLevels;

    iput-boolean p2, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$0;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$0;->f$0:Ldev/android/dynamicisland/island/feedback/AudioLevels;

    iget-boolean v1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$0;->f$1:Z

    invoke-static {v0, v1}, Ldev/android/dynamicisland/island/feedback/AudioLevels;->$r8$lambda$AG50UGVxUE0RHsGMviPKwul1UJ4(Ldev/android/dynamicisland/island/feedback/AudioLevels;Z)V

    return-void
.end method
