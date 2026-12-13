.class public final synthetic Ldev/android/dynamicisland/island/source/EventSource$10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ldev/android/dynamicisland/island/source/EventSource$Handle;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/source/EventSource;"
    method = "lambda$startToggles$3"
    proto = "(Landroid/content/Intent;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/source/EventSource;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/source/EventSource;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/source/EventSource$10;->f$0:Ldev/android/dynamicisland/island/source/EventSource;

    return-void
.end method


# virtual methods
.method public final on(Landroid/content/Intent;)V
    .registers 3

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/EventSource$10;->f$0:Ldev/android/dynamicisland/island/source/EventSource;

    invoke-static {v0, p1}, Ldev/android/dynamicisland/island/source/EventSource;->$r8$lambda$e4SHewXF8gIjqU566A301jXJjCc(Ldev/android/dynamicisland/island/source/EventSource;Landroid/content/Intent;)V

    return-void
.end method
