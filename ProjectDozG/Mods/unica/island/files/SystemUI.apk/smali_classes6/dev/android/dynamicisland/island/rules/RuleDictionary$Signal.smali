.class public final Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;
.super Ljava/lang/Object;
.source "RuleDictionary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/island/rules/RuleDictionary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Signal"
.end annotation


# instance fields
.field public final pattern:Ldev/android/dynamicisland/island/rules/Rx;

.field public final percentGroup:I

.field public final stage:I


# direct methods
.method constructor <init>(ILdev/android/dynamicisland/island/rules/Rx;I)V
    .registers 4

    .line 483
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 484
    iput p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;->stage:I

    .line 485
    iput-object p2, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;->pattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 486
    iput p3, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;->percentGroup:I

    .line 487
    return-void
.end method
