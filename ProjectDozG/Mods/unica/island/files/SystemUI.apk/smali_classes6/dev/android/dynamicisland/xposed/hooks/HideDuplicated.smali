.class public final Ldev/android/dynamicisland/xposed/hooks/HideDuplicated;
.super Ljava/lang/Object;
.source "HideDuplicated.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static copyKeysOf(Ljava/lang/String;)Ljava/util/Set;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 6
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public static originalSubText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .registers 2

    .line 7
    const/4 p0, 0x0

    return-object p0
.end method

.method public static rebuild()V
    .registers 0

    .line 5
    invoke-static {}, Ldev/android/dynamicisland/island/NativeBridge;->rebuildNotifications()V

    return-void
.end method
