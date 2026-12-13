.class public final synthetic Ldev/android/dynamicisland/island/source/CallCardBuilder$1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/source/CallCardBuilder;"
    method = "lambda$addButtons$1"
    proto = "(ZLandroid/app/PendingIntent;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/source/CallCardBuilder;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Landroid/app/PendingIntent;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/source/CallCardBuilder;ZLandroid/app/PendingIntent;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder$1;->f$0:Ldev/android/dynamicisland/island/source/CallCardBuilder;

    iput-boolean p2, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder$1;->f$1:Z

    iput-object p3, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder$1;->f$2:Landroid/app/PendingIntent;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder$1;->f$0:Ldev/android/dynamicisland/island/source/CallCardBuilder;

    iget-boolean v1, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder$1;->f$1:Z

    iget-object v2, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder$1;->f$2:Landroid/app/PendingIntent;

    invoke-static {v0, v1, v2}, Ldev/android/dynamicisland/island/source/CallCardBuilder;->$r8$lambda$wNb7QfSRZvBFNmX7x9TMVaTbuCY(Ldev/android/dynamicisland/island/source/CallCardBuilder;ZLandroid/app/PendingIntent;)V

    return-void
.end method
