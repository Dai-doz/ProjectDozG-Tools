.class final Ldev/android/dynamicisland/island/source/OaViews$Chrono;
.super Ljava/lang/Object;
.source "OaViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/island/source/OaViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Chrono"
.end annotation


# instance fields
.field final base:J

.field final countDown:Z

.field final frozenText:Ljava/lang/CharSequence;

.field final running:Z


# direct methods
.method constructor <init>(JZZLjava/lang/CharSequence;)V
    .registers 6

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-wide p1, p0, Ldev/android/dynamicisland/island/source/OaViews$Chrono;->base:J

    .line 53
    iput-boolean p3, p0, Ldev/android/dynamicisland/island/source/OaViews$Chrono;->countDown:Z

    .line 54
    iput-boolean p4, p0, Ldev/android/dynamicisland/island/source/OaViews$Chrono;->running:Z

    .line 55
    iput-object p5, p0, Ldev/android/dynamicisland/island/source/OaViews$Chrono;->frozenText:Ljava/lang/CharSequence;

    .line 56
    return-void
.end method


# virtual methods
.method isFrozen()Z
    .registers 2

    .line 60
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/source/OaViews$Chrono;->running:Z

    if-nez v0, :cond_12

    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaViews$Chrono;->frozenText:Ljava/lang/CharSequence;

    if-eqz v0, :cond_12

    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaViews$Chrono;->frozenText:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return v0
.end method
