.class public final synthetic Ldev/android/dynamicisland/settings/RuleEditor$16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/RuleEditor;"
    method = "lambda$triggersDialog$15"
    proto = "(Ljava/lang/String;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/view/View;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/RuleEditor;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/widget/LinearLayout;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/RuleEditor;Ljava/lang/String;Ljava/lang/String;Landroid/widget/LinearLayout;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/RuleEditor$16;->f$0:Ldev/android/dynamicisland/settings/RuleEditor;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/RuleEditor$16;->f$1:Ljava/lang/String;

    iput-object p3, p0, Ldev/android/dynamicisland/settings/RuleEditor$16;->f$2:Ljava/lang/String;

    iput-object p4, p0, Ldev/android/dynamicisland/settings/RuleEditor$16;->f$3:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 6

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleEditor$16;->f$0:Ldev/android/dynamicisland/settings/RuleEditor;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleEditor$16;->f$1:Ljava/lang/String;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/RuleEditor$16;->f$2:Ljava/lang/String;

    iget-object v3, p0, Ldev/android/dynamicisland/settings/RuleEditor$16;->f$3:Landroid/widget/LinearLayout;

    invoke-static {v0, v1, v2, v3, p1}, Ldev/android/dynamicisland/settings/RuleEditor;->$r8$lambda$hpLwx4PGbnArY-u-r9EN9tT7nbk(Ldev/android/dynamicisland/settings/RuleEditor;Ljava/lang/String;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/view/View;)V

    return-void
.end method
