.class public final synthetic Ldev/android/dynamicisland/settings/RuleEditor$4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/RuleEditor;"
    method = "lambda$colorDialog$14"
    proto = "(Landroid/widget/EditText;Ljava/util/function/Consumer;Landroid/app/AlertDialog;Landroid/view/View;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/RuleEditor;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Ljava/util/function/Consumer;

.field public final synthetic f$3:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/RuleEditor;Landroid/widget/EditText;Ljava/util/function/Consumer;Landroid/app/AlertDialog;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/RuleEditor$4;->f$0:Ldev/android/dynamicisland/settings/RuleEditor;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/RuleEditor$4;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Ldev/android/dynamicisland/settings/RuleEditor$4;->f$2:Ljava/util/function/Consumer;

    iput-object p4, p0, Ldev/android/dynamicisland/settings/RuleEditor$4;->f$3:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 6

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleEditor$4;->f$0:Ldev/android/dynamicisland/settings/RuleEditor;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleEditor$4;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/RuleEditor$4;->f$2:Ljava/util/function/Consumer;

    iget-object v3, p0, Ldev/android/dynamicisland/settings/RuleEditor$4;->f$3:Landroid/app/AlertDialog;

    invoke-static {v0, v1, v2, v3, p1}, Ldev/android/dynamicisland/settings/RuleEditor;->$r8$lambda$rxATPO_A5YhtV9J633vQWE9KvkY(Ldev/android/dynamicisland/settings/RuleEditor;Landroid/widget/EditText;Ljava/util/function/Consumer;Landroid/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method
