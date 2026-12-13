.class public final synthetic Ldev/android/dynamicisland/settings/RulesScreen$32;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/RulesScreen;"
    method = "lambda$importRules$22"
    proto = "(Ljava/lang/CharSequence;Landroid/content/DialogInterface;I)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/RulesScreen;

.field public final synthetic f$1:Ljava/lang/CharSequence;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/CharSequence;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen$32;->f$0:Ldev/android/dynamicisland/settings/RulesScreen;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/RulesScreen$32;->f$1:Ljava/lang/CharSequence;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen$32;->f$0:Ldev/android/dynamicisland/settings/RulesScreen;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RulesScreen$32;->f$1:Ljava/lang/CharSequence;

    invoke-static {v0, v1, p1, p2}, Ldev/android/dynamicisland/settings/RulesScreen;->$r8$lambda$HTnsK06CEU8zjipuF1pegcJSet8(Ldev/android/dynamicisland/settings/RulesScreen;Ljava/lang/CharSequence;Landroid/content/DialogInterface;I)V

    return-void
.end method
