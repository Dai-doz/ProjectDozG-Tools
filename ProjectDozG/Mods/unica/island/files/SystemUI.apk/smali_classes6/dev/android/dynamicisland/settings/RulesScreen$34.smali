.class public final synthetic Ldev/android/dynamicisland/settings/RulesScreen$34;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/RulesScreen;"
    method = "lambda$pickApp$29"
    proto = "(Ldev/android/dynamicisland/settings/RulesScreen$Picked;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/RulesScreen;

.field public final synthetic f$1:Ldev/android/dynamicisland/settings/RulesScreen$Picked;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/RulesScreen;Ldev/android/dynamicisland/settings/RulesScreen$Picked;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen$34;->f$0:Ldev/android/dynamicisland/settings/RulesScreen;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/RulesScreen$34;->f$1:Ldev/android/dynamicisland/settings/RulesScreen$Picked;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen$34;->f$0:Ldev/android/dynamicisland/settings/RulesScreen;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen$34;->f$1:Ldev/android/dynamicisland/settings/RulesScreen$Picked;

    invoke-static {v0, v1}, Ldev/android/dynamicisland/settings/RulesScreen;->$r8$lambda$NrnMHVZotFUhZSR1Kjr20hBHsDE(Ldev/android/dynamicisland/settings/RulesScreen;Ldev/android/dynamicisland/settings/RulesScreen$Picked;)V

    return-void
.end method
