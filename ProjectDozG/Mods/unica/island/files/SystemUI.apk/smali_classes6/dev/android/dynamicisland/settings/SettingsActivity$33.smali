.class public final synthetic Ldev/android/dynamicisland/settings/SettingsActivity$33;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/AnimationScreen;"
    method = "open"
    proto = "()V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/AnimationScreen;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/AnimationScreen;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity$33;->f$0:Ldev/android/dynamicisland/settings/AnimationScreen;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity$33;->f$0:Ldev/android/dynamicisland/settings/AnimationScreen;

    invoke-virtual {v0}, Ldev/android/dynamicisland/settings/AnimationScreen;->open()V

    return-void
.end method
