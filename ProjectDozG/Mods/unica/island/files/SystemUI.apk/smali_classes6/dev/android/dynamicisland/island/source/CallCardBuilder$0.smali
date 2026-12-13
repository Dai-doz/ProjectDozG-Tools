.class public final synthetic Ldev/android/dynamicisland/island/source/CallCardBuilder$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/source/CallCardBuilder;"
    method = "lambda$addButtons$0"
    proto = "(Landroid/app/PendingIntent;Z)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/source/CallCardBuilder;

.field public final synthetic f$1:Landroid/app/PendingIntent;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/source/CallCardBuilder;Landroid/app/PendingIntent;Z)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder$0;->f$0:Ldev/android/dynamicisland/island/source/CallCardBuilder;

    iput-object p2, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder$0;->f$1:Landroid/app/PendingIntent;

    iput-boolean p3, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder$0;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder$0;->f$0:Ldev/android/dynamicisland/island/source/CallCardBuilder;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder$0;->f$1:Landroid/app/PendingIntent;

    iget-boolean v2, p0, Ldev/android/dynamicisland/island/source/CallCardBuilder$0;->f$2:Z

    invoke-static {v0, v1, v2}, Ldev/android/dynamicisland/island/source/CallCardBuilder;->$r8$lambda$q8ioQmmehoV9FZsMwiEzdBv6myY(Ldev/android/dynamicisland/island/source/CallCardBuilder;Landroid/app/PendingIntent;Z)V

    return-void
.end method
