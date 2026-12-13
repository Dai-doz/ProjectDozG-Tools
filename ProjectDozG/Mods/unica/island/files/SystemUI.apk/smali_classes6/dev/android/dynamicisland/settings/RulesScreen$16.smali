.class public final synthetic Ldev/android/dynamicisland/settings/RulesScreen$16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/RulesScreen;"
    method = "lambda$pickApp$27"
    proto = "(Ldev/android/dynamicisland/settings/RulesScreen$Picked;Ljava/util/List;Landroid/content/DialogInterface;I)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/RulesScreen$Picked;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/RulesScreen$Picked;Ljava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen$16;->f$0:Ldev/android/dynamicisland/settings/RulesScreen$Picked;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/RulesScreen$16;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen$16;->f$0:Ldev/android/dynamicisland/settings/RulesScreen$Picked;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen$16;->f$1:Ljava/util/List;

    invoke-static {v0, v1, p1, p2}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$pickApp$27(Ldev/android/dynamicisland/settings/RulesScreen$Picked;Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method
