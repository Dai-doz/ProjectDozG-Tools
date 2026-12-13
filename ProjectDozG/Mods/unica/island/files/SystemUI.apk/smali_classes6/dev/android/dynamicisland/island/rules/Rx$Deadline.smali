.class final Ldev/android/dynamicisland/island/rules/Rx$Deadline;
.super Ljava/lang/Object;
.source "Rx.java"

# interfaces
.implements Ljava/lang/CharSequence;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/island/rules/Rx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Deadline"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/island/rules/Rx$Deadline$Expired;
    }
.end annotation


# instance fields
.field private final deadlineNanos:J

.field private reads:I

.field private final text:Ljava/lang/CharSequence;


# direct methods
.method constructor <init>(Ljava/lang/CharSequence;J)V
    .registers 4

    .line 178
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 179
    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/Rx$Deadline;->text:Ljava/lang/CharSequence;

    .line 180
    iput-wide p2, p0, Ldev/android/dynamicisland/island/rules/Rx$Deadline;->deadlineNanos:J

    .line 181
    return-void
.end method


# virtual methods
.method public charAt(I)C
    .registers 6

    .line 186
    iget v0, p0, Ldev/android/dynamicisland/island/rules/Rx$Deadline;->reads:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldev/android/dynamicisland/island/rules/Rx$Deadline;->reads:I

    and-int/lit16 v0, v0, 0x3ff

    if-nez v0, :cond_1b

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-wide v2, p0, Ldev/android/dynamicisland/island/rules/Rx$Deadline;->deadlineNanos:J

    cmp-long v0, v0, v2

    if-gtz v0, :cond_15

    goto :goto_1b

    .line 187
    :cond_15
    new-instance p1, Ldev/android/dynamicisland/island/rules/Rx$Deadline$Expired;

    invoke-direct {p1}, Ldev/android/dynamicisland/island/rules/Rx$Deadline$Expired;-><init>()V

    throw p1

    .line 189
    :cond_1b
    :goto_1b
    iget-object v0, p0, Ldev/android/dynamicisland/island/rules/Rx$Deadline;->text:Ljava/lang/CharSequence;

    invoke-interface {v0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p1

    return p1
.end method

.method public length()I
    .registers 2

    .line 194
    iget-object v0, p0, Ldev/android/dynamicisland/island/rules/Rx$Deadline;->text:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    return v0
.end method

.method public subSequence(II)Ljava/lang/CharSequence;
    .registers 6

    .line 199
    new-instance v0, Ldev/android/dynamicisland/island/rules/Rx$Deadline;

    iget-object v1, p0, Ldev/android/dynamicisland/island/rules/Rx$Deadline;->text:Ljava/lang/CharSequence;

    invoke-interface {v1, p1, p2}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    iget-wide v1, p0, Ldev/android/dynamicisland/island/rules/Rx$Deadline;->deadlineNanos:J

    invoke-direct {v0, p1, v1, v2}, Ldev/android/dynamicisland/island/rules/Rx$Deadline;-><init>(Ljava/lang/CharSequence;J)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 204
    iget-object v0, p0, Ldev/android/dynamicisland/island/rules/Rx$Deadline;->text:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
