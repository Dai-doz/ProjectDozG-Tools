.class public final Ldev/android/dynamicisland/island/rules/RuleConfig;
.super Ljava/lang/Object;
.source "RuleConfig.java"


# static fields
.field public static final DEFAULT:Ldev/android/dynamicisland/island/rules/RuleConfig;


# instance fields
.field public final custom:Ljava/lang/String;

.field public final disabled:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final revision:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 11
    new-instance v0, Ldev/android/dynamicisland/island/rules/RuleConfig;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldev/android/dynamicisland/island/rules/RuleConfig;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/android/dynamicisland/island/rules/RuleConfig;->DEFAULT:Ldev/android/dynamicisland/island/rules/RuleConfig;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 20
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Ldev/android/dynamicisland/island/rules/RuleConfig;-><init>(Ljava/lang/String;Ljava/util/Set;)V

    .line 21
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/Set;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleConfig;->custom:Ljava/lang/String;

    .line 25
    if-nez p2, :cond_b

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p2

    :cond_b
    iput-object p2, p0, Ldev/android/dynamicisland/island/rules/RuleConfig;->disabled:Ljava/util/Set;

    .line 26
    if-nez p1, :cond_11

    const/4 p1, 0x0

    goto :goto_15

    :cond_11
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    :goto_15
    mul-int/lit8 p1, p1, 0x1f

    iget-object p2, p0, Ldev/android/dynamicisland/island/rules/RuleConfig;->disabled:Ljava/util/Set;

    invoke-interface {p2}, Ljava/util/Set;->hashCode()I

    move-result p2

    add-int/2addr p1, p2

    iput p1, p0, Ldev/android/dynamicisland/island/rules/RuleConfig;->revision:I

    .line 27
    return-void
.end method
