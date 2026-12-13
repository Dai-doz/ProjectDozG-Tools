.class Ldev/android/dynamicisland/settings/ModuleSettings$1;
.super Landroid/database/ContentObserver;
.source "ModuleSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/android/dynamicisland/settings/ModuleSettings;->ensureStarted()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Landroid/os/Handler;)V
    .registers 2

    .line 287
    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 2

    .line 287
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->-$$Nest$smrefresh()V

    return-void
.end method
