.class public final synthetic Ldev/android/dynamicisland/settings/RulesScreen$24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/RulesScreen;"
    method = "lambda$rulePage$14"
    proto = "(ZLjava/lang/String;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/RulesScreen;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/RulesScreen;ZLjava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen$24;->f$0:Ldev/android/dynamicisland/settings/RulesScreen;

    iput-boolean p2, p0, Ldev/android/dynamicisland/settings/RulesScreen$24;->f$1:Z

    iput-object p3, p0, Ldev/android/dynamicisland/settings/RulesScreen$24;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen$24;->f$0:Ldev/android/dynamicisland/settings/RulesScreen;

    iget-boolean v1, p0, Ldev/android/dynamicisland/settings/RulesScreen$24;->f$1:Z

    iget-object v2, p0, Ldev/android/dynamicisland/settings/RulesScreen$24;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Ldev/android/dynamicisland/settings/RulesScreen;->$r8$lambda$3hqEa3ytmRB6kK3j2c3Ul_AyhlY(Ldev/android/dynamicisland/settings/RulesScreen;ZLjava/lang/String;)V

    return-void
.end method
