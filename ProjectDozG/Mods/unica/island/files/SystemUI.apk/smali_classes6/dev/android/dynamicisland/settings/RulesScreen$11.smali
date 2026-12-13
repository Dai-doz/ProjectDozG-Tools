.class public final synthetic Ldev/android/dynamicisland/settings/RulesScreen$11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ldev/android/dynamicisland/settings/RulesScreen$Picked;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/RulesScreen;"
    method = "lambda$testPage$24"
    proto = "(Landroid/widget/EditText;Ljava/lang/String;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/RulesScreen$11;->f$0:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final on(Ljava/lang/String;)V
    .registers 3

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/RulesScreen$11;->f$0:Landroid/widget/EditText;

    invoke-static {v0, p1}, Ldev/android/dynamicisland/settings/RulesScreen;->lambda$testPage$24(Landroid/widget/EditText;Ljava/lang/String;)V

    return-void
.end method
