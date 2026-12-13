.class public final synthetic Ldev/android/dynamicisland/settings/RulesScreen$33;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/RulesScreen;"
    method = "lambda$addExcludeDialog$21"
    proto = "(Landroid/widget/EditText;Ljava/lang/String;Landroid/app/AlertDialog;Landroid/view/View;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/RulesScreen;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/RulesScreen;Landroid/widget/EditText;Ljava/lang/String;Landroid/app/AlertDialog;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen$33;->f$0:Ldev/android/dynamicisland/settings/RulesScreen;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/RulesScreen$33;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Ldev/android/dynamicisland/settings/RulesScreen$33;->f$2:Ljava/lang/String;

    iput-object p4, p0, Ldev/android/dynamicisland/settings/RulesScreen$33;->f$3:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 6

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen$33;->f$0:Ldev/android/dynamicisland/settings/RulesScreen;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen$33;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/RulesScreen$33;->f$2:Ljava/lang/String;

    iget-object v3, p0, Ldev/android/dynamicisland/settings/RulesScreen$33;->f$3:Landroid/app/AlertDialog;

    invoke-static {v0, v1, v2, v3, p1}, Ldev/android/dynamicisland/settings/RulesScreen;->$r8$lambda$mKxUo5TmLshmPicI6X2oLtKMbRo(Ldev/android/dynamicisland/settings/RulesScreen;Landroid/widget/EditText;Ljava/lang/String;Landroid/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method
