.class public final Ldev/android/dynamicisland/xposed/hooks/HeadsUpHooks;
.super Ljava/lang/Object;
.source "HeadsUpHooks.java"


# static fields
.field public static manager:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static dismissStock(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 6
    sget-object v0, Ldev/android/dynamicisland/xposed/hooks/HeadsUpHooks;->manager:Ljava/lang/Object;

    if-nez v0, :cond_7

    const-string p0, "no active banner"

    return-object p0

    .line 7
    :cond_7
    sget-object v0, Ldev/android/dynamicisland/xposed/hooks/HeadsUpHooks;->manager:Ljava/lang/Object;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "native island"

    filled-new-array {p0, v2, v1}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "removeNotification"

    invoke-static {v0, v1, p0}, Ldev/android/dynamicisland/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "removed"

    return-object p0
.end method
