.class public final synthetic Ldev/android/dynamicisland/settings/RulesScreen$14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/RulesScreen;"
    method = "lambda$stageDialog$15"
    proto = "(Ljava/lang/String;ILjava/lang/String;Landroid/widget/LinearLayout;Landroid/view/View;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/RulesScreen;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Landroid/widget/LinearLayout;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;ILjava/lang/String;Landroid/widget/LinearLayout;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen$14;->f$0:Ldev/android/dynamicisland/settings/RulesScreen;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/RulesScreen$14;->f$1:Ljava/lang/String;

    iput p3, p0, Ldev/android/dynamicisland/settings/RulesScreen$14;->f$2:I

    iput-object p4, p0, Ldev/android/dynamicisland/settings/RulesScreen$14;->f$3:Ljava/lang/String;

    iput-object p5, p0, Ldev/android/dynamicisland/settings/RulesScreen$14;->f$4:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 8

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen$14;->f$0:Ldev/android/dynamicisland/settings/RulesScreen;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen$14;->f$1:Ljava/lang/String;

    iget v2, p0, Ldev/android/dynamicisland/settings/RulesScreen$14;->f$2:I

    iget-object v3, p0, Ldev/android/dynamicisland/settings/RulesScreen$14;->f$3:Ljava/lang/String;

    iget-object v4, p0, Ldev/android/dynamicisland/settings/RulesScreen$14;->f$4:Landroid/widget/LinearLayout;

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Ldev/android/dynamicisland/settings/RulesScreen;->$r8$lambda$fnTahj-G1opZ1KxRkC1fId_6i48(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/String;ILjava/lang/String;Landroid/widget/LinearLayout;Landroid/view/View;)V

    return-void
.end method
