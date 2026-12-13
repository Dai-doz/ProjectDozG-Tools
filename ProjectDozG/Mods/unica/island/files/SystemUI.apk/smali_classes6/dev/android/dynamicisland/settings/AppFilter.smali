.class public final Ldev/android/dynamicisland/settings/AppFilter;
.super Ljava/lang/Object;
.source "AppFilter.java"


# static fields
.field public static final OFF:Ldev/android/dynamicisland/settings/AppFilter;


# instance fields
.field private final onlyListed:Z

.field private final packages:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 12
    new-instance v0, Ldev/android/dynamicisland/settings/AppFilter;

    const/4 v1, 0x0

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/settings/AppFilter;-><init>(ZLjava/util/Set;)V

    sput-object v0, Ldev/android/dynamicisland/settings/AppFilter;->OFF:Ldev/android/dynamicisland/settings/AppFilter;

    return-void
.end method

.method public constructor <init>(ZLjava/util/Set;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-boolean p1, p0, Ldev/android/dynamicisland/settings/AppFilter;->onlyListed:Z

    .line 19
    if-nez p2, :cond_b

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p2

    :cond_b
    iput-object p2, p0, Ldev/android/dynamicisland/settings/AppFilter;->packages:Ljava/util/Set;

    .line 20
    return-void
.end method


# virtual methods
.method public allows(Ljava/lang/String;)Z
    .registers 4

    .line 24
    const/4 v0, 0x1

    if-nez p1, :cond_4

    .line 25
    return v0

    .line 27
    :cond_4
    iget-object v1, p0, Ldev/android/dynamicisland/settings/AppFilter;->packages:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    iget-boolean v1, p0, Ldev/android/dynamicisland/settings/AppFilter;->onlyListed:Z

    if-ne p1, v1, :cond_f

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    return v0
.end method

.method public onlyListed()Z
    .registers 2

    .line 31
    iget-boolean v0, p0, Ldev/android/dynamicisland/settings/AppFilter;->onlyListed:Z

    return v0
.end method

.method public size()I
    .registers 2

    .line 35
    iget-object v0, p0, Ldev/android/dynamicisland/settings/AppFilter;->packages:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    return v0
.end method
