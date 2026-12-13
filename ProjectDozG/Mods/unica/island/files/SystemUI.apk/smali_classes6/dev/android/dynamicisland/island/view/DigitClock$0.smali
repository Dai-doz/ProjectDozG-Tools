.class public final synthetic Ldev/android/dynamicisland/island/view/DigitClock$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/view/DigitClock;"
    method = "lambda$rollFor$0"
    proto = "(JLdev/android/dynamicisland/island/view/DigitRoll;)Z"
.end annotation


# instance fields
.field public final synthetic f$0:J


# direct methods
.method public synthetic constructor <init>(J)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Ldev/android/dynamicisland/island/view/DigitClock$0;->f$0:J

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 4

    .line 0
    iget-wide v0, p0, Ldev/android/dynamicisland/island/view/DigitClock$0;->f$0:J

    check-cast p1, Ldev/android/dynamicisland/island/view/DigitRoll;

    invoke-static {v0, v1, p1}, Ldev/android/dynamicisland/island/view/DigitClock;->lambda$rollFor$0(JLdev/android/dynamicisland/island/view/DigitRoll;)Z

    move-result p1

    return p1
.end method
