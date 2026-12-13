.class public final synthetic Ldev/android/dynamicisland/island/source/MediaSource$4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/source/MediaSource;"
    method = "lambda$resolveArt$2"
    proto = "(Ljava/lang/String;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/source/MediaSource;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/source/MediaSource;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/source/MediaSource$4;->f$0:Ldev/android/dynamicisland/island/source/MediaSource;

    iput-object p2, p0, Ldev/android/dynamicisland/island/source/MediaSource$4;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/MediaSource$4;->f$0:Ldev/android/dynamicisland/island/source/MediaSource;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/MediaSource$4;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Ldev/android/dynamicisland/island/source/MediaSource;->$r8$lambda$qSr__7dDsRMHDHxMc9fANZCB08Y(Ldev/android/dynamicisland/island/source/MediaSource;Ljava/lang/String;)V

    return-void
.end method
