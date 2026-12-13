.class public final synthetic Ldev/android/dynamicisland/settings/RulesScreen$19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/RulesScreen;"
    method = "lambda$rulePage$7"
    proto = "(Ljava/lang/String;I)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/RulesScreen;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen$19;->f$0:Ldev/android/dynamicisland/settings/RulesScreen;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/RulesScreen$19;->f$1:Ljava/lang/String;

    iput p3, p0, Ldev/android/dynamicisland/settings/RulesScreen$19;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen$19;->f$0:Ldev/android/dynamicisland/settings/RulesScreen;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen$19;->f$1:Ljava/lang/String;

    iget v2, p0, Ldev/android/dynamicisland/settings/RulesScreen$19;->f$2:I

    invoke-static {v0, v1, v2}, Ldev/android/dynamicisland/settings/RulesScreen;->$r8$lambda$PYmG-dsKa5-VOik-DxshSg0y51M(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;I)V

    return-void
.end method
