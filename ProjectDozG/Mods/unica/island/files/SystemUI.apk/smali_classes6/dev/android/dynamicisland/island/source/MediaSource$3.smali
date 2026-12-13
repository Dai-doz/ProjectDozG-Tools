.class public final synthetic Ldev/android/dynamicisland/island/source/MediaSource$3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/source/MediaSource;"
    method = "lambda$resolveArt$1"
    proto = "(Ljava/lang/String;)Ldev/android/dynamicisland/island/source/MediaSource$Cover;"
.end annotation


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Ldev/android/dynamicisland/island/source/MediaSource;->lambda$resolveArt$1(Ljava/lang/String;)Ldev/android/dynamicisland/island/source/MediaSource$Cover;

    move-result-object p1

    return-object p1
.end method
