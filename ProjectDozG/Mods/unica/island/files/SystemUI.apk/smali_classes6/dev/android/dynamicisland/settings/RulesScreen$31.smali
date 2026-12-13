.class public final synthetic Ldev/android/dynamicisland/settings/RulesScreen$31;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/RulesScreen;"
    method = "lambda$pickApp$28"
    proto = "([Ljava/lang/String;Ldev/android/dynamicisland/settings/RulesScreen$Picked;Ljava/util/List;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/RulesScreen;

.field public final synthetic f$1:[Ljava/lang/String;

.field public final synthetic f$2:Ldev/android/dynamicisland/settings/RulesScreen$Picked;

.field public final synthetic f$3:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/RulesScreen;[Ljava/lang/String;Ldev/android/dynamicisland/settings/RulesScreen$Picked;Ljava/util/List;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen$31;->f$0:Ldev/android/dynamicisland/settings/RulesScreen;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/RulesScreen$31;->f$1:[Ljava/lang/String;

    iput-object p3, p0, Ldev/android/dynamicisland/settings/RulesScreen$31;->f$2:Ldev/android/dynamicisland/settings/RulesScreen$Picked;

    iput-object p4, p0, Ldev/android/dynamicisland/settings/RulesScreen$31;->f$3:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen$31;->f$0:Ldev/android/dynamicisland/settings/RulesScreen;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen$31;->f$1:[Ljava/lang/String;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/RulesScreen$31;->f$2:Ldev/android/dynamicisland/settings/RulesScreen$Picked;

    iget-object v3, p0, Ldev/android/dynamicisland/settings/RulesScreen$31;->f$3:Ljava/util/List;

    invoke-static {v0, v1, v2, v3}, Ldev/android/dynamicisland/settings/RulesScreen;->$r8$lambda$NlTtI_GK0kt-Lu2P0dOFaT5gg2s(Ldev/android/dynamicisland/settings/RulesScreen;[Ljava/lang/String;Ldev/android/dynamicisland/settings/RulesScreen$Picked;Ljava/util/List;)V

    return-void
.end method
