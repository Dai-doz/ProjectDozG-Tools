.class public final synthetic Ldev/android/dynamicisland/settings/RulesScreen$26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnMultiChoiceClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/RulesScreen;"
    method = "lambda$appsDialog$17"
    proto = "([ZLandroid/content/DialogInterface;IZ)V"
.end annotation


# instance fields
.field public final synthetic f$0:[Z


# direct methods
.method public synthetic constructor <init>([Z)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen$26;->f$0:[Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;IZ)V
    .registers 5

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen$26;->f$0:[Z

    invoke-static {v0, p1, p2, p3}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$appsDialog$17([ZLandroid/content/DialogInterface;IZ)V

    return-void
.end method
