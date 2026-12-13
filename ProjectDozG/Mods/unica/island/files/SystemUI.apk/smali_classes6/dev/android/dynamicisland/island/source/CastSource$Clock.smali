.class final Ldev/android/dynamicisland/island/source/CastSource$Clock;
.super Ljava/lang/Object;
.source "CastSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/island/source/CastSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Clock"
.end annotation


# instance fields
.field final base:J

.field final countDown:Z


# direct methods
.method constructor <init>(JZ)V
    .registers 4

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 145
    iput-wide p1, p0, Ldev/android/dynamicisland/island/source/CastSource$Clock;->base:J

    .line 146
    iput-boolean p3, p0, Ldev/android/dynamicisland/island/source/CastSource$Clock;->countDown:Z

    .line 147
    return-void
.end method
