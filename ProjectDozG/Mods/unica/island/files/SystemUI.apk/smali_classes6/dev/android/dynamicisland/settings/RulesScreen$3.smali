.class public final synthetic Ldev/android/dynamicisland/settings/RulesScreen$3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/RulesScreen;"
    method = "lambda$rulePage$13"
    proto = "(Ljava/lang/String;ZLandroid/content/DialogInterface;I)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/RulesScreen;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;Z)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen$3;->f$0:Ldev/android/dynamicisland/settings/RulesScreen;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/RulesScreen$3;->f$1:Ljava/lang/String;

    iput-boolean p3, p0, Ldev/android/dynamicisland/settings/RulesScreen$3;->f$2:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen$3;->f$0:Ldev/android/dynamicisland/settings/RulesScreen;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen$3;->f$1:Ljava/lang/String;

    iget-boolean v2, p0, Ldev/android/dynamicisland/settings/RulesScreen$3;->f$2:Z

    invoke-static {v0, v1, v2, p1, p2}, Ldev/android/dynamicisland/settings/RulesScreen;->$r8$lambda$c5Wa3mu9WG2HsOgR2iSaxFG6C3U(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;ZLandroid/content/DialogInterface;I)V

    return-void
.end method
