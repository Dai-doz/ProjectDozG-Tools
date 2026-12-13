.class public final synthetic Ldev/android/dynamicisland/settings/RulesScreen$15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/RulesScreen;"
    method = "lambda$stageDialog$16"
    proto = "(Landroid/widget/EditText;Ljava/lang/String;ILandroid/widget/EditText;Landroid/widget/EditText;Landroid/app/AlertDialog;Landroid/view/View;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/RulesScreen;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:I

.field public final synthetic f$4:Landroid/widget/EditText;

.field public final synthetic f$5:Landroid/widget/EditText;

.field public final synthetic f$6:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/RulesScreen;Landroid/widget/EditText;Ljava/lang/String;ILandroid/widget/EditText;Landroid/widget/EditText;Landroid/app/AlertDialog;)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen$15;->f$0:Ldev/android/dynamicisland/settings/RulesScreen;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/RulesScreen$15;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Ldev/android/dynamicisland/settings/RulesScreen$15;->f$2:Ljava/lang/String;

    iput p4, p0, Ldev/android/dynamicisland/settings/RulesScreen$15;->f$3:I

    iput-object p5, p0, Ldev/android/dynamicisland/settings/RulesScreen$15;->f$4:Landroid/widget/EditText;

    iput-object p6, p0, Ldev/android/dynamicisland/settings/RulesScreen$15;->f$5:Landroid/widget/EditText;

    iput-object p7, p0, Ldev/android/dynamicisland/settings/RulesScreen$15;->f$6:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 10

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen$15;->f$0:Ldev/android/dynamicisland/settings/RulesScreen;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen$15;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/RulesScreen$15;->f$2:Ljava/lang/String;

    iget v3, p0, Ldev/android/dynamicisland/settings/RulesScreen$15;->f$3:I

    iget-object v4, p0, Ldev/android/dynamicisland/settings/RulesScreen$15;->f$4:Landroid/widget/EditText;

    iget-object v5, p0, Ldev/android/dynamicisland/settings/RulesScreen$15;->f$5:Landroid/widget/EditText;

    iget-object v6, p0, Ldev/android/dynamicisland/settings/RulesScreen$15;->f$6:Landroid/app/AlertDialog;

    move-object v7, p1

    invoke-static/range {v0 .. v7}, Ldev/android/dynamicisland/settings/RulesScreen;->$r8$lambda$zwcMSjmq5tPNeykJEsrKz4ApzOE(Ldev/android/dynamicisland/settings/RulesScreen;Landroid/widget/EditText;Ljava/lang/String;ILandroid/widget/EditText;Landroid/widget/EditText;Landroid/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method
