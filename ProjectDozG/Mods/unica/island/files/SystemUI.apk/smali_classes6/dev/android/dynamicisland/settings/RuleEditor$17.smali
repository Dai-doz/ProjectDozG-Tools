.class public final synthetic Ldev/android/dynamicisland/settings/RuleEditor$17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/RuleEditor;"
    method = "lambda$triggersDialog$16"
    proto = "(Landroid/widget/EditText;Ljava/lang/String;Landroid/content/DialogInterface;I)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/RuleEditor;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/RuleEditor;Landroid/widget/EditText;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/RuleEditor$17;->f$0:Ldev/android/dynamicisland/settings/RuleEditor;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/RuleEditor$17;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Ldev/android/dynamicisland/settings/RuleEditor$17;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleEditor$17;->f$0:Ldev/android/dynamicisland/settings/RuleEditor;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleEditor$17;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/RuleEditor$17;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, v2, p1, p2}, Ldev/android/dynamicisland/settings/RuleEditor;->$r8$lambda$6fBhAFCoY5H6f3iGkXw2uKO94wI(Ldev/android/dynamicisland/settings/RuleEditor;Landroid/widget/EditText;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method
