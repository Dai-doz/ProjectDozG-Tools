.class public final synthetic Ldev/android/dynamicisland/settings/SettingsActivity$4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/SettingsActivity;"
    method = "lambda$hub$2"
    proto = "(Ljava/lang/Boolean;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/SettingsActivity;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/SettingsActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/SettingsActivity$4;->f$0:Ldev/android/dynamicisland/settings/SettingsActivity;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/SettingsActivity$4;->f$0:Ldev/android/dynamicisland/settings/SettingsActivity;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {v0, p1}, Ldev/android/dynamicisland/settings/SettingsActivity;->$r8$lambda$so5R0xqZk83R2In7MfOWPNJKBow(Ldev/android/dynamicisland/settings/SettingsActivity;Ljava/lang/Boolean;)V

    return-void
.end method
