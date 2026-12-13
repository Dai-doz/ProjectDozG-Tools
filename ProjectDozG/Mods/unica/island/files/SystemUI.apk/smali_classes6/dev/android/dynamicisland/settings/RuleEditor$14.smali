.class public final synthetic Ldev/android/dynamicisland/settings/RuleEditor$14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/RuleEditor;"
    method = "lambda$minutesDialog$9"
    proto = "(Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/settings/RuleEditor;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/settings/RuleEditor;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/RuleEditor$14;->f$0:Ldev/android/dynamicisland/settings/RuleEditor;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/RuleEditor$14;->f$1:Ljava/lang/String;

    iput-object p3, p0, Ldev/android/dynamicisland/settings/RuleEditor$14;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RuleEditor$14;->f$0:Ldev/android/dynamicisland/settings/RuleEditor;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/RuleEditor$14;->f$1:Ljava/lang/String;

    iget-object v2, p0, Ldev/android/dynamicisland/settings/RuleEditor$14;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, v2, p1, p2}, Ldev/android/dynamicisland/settings/RuleEditor;->$r8$lambda$Pojk5ylQET4K2kx-b5JfKw7yo90(Ldev/android/dynamicisland/settings/RuleEditor;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method
