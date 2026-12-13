.class public final synthetic Ldev/android/dynamicisland/settings/RuleEditor$3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/RuleEditor;"
    method = "lambda$colorDialog$13"
    proto = "(Ljava/util/function/Consumer;ILandroid/app/AlertDialog;Landroid/view/View;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ljava/util/function/Consumer;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/Consumer;ILandroid/app/AlertDialog;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/RuleEditor$3;->f$0:Ljava/util/function/Consumer;

    iput p2, p0, Ldev/android/dynamicisland/settings/RuleEditor$3;->f$1:I

    iput-object p3, p0, Ldev/android/dynamicisland/settings/RuleEditor$3;->f$2:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleEditor$3;->f$0:Ljava/util/function/Consumer;

    iget v1, p0, Ldev/android/dynamicisland/settings/RuleEditor$3;->f$1:I

    iget-object v2, p0, Ldev/android/dynamicisland/settings/RuleEditor$3;->f$2:Landroid/app/AlertDialog;

    invoke-static {v0, v1, v2, p1}, Ldev/android/dynamicisland/settings/RuleEditor;->lambda$colorDialog$13(Ljava/util/function/Consumer;ILandroid/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method
