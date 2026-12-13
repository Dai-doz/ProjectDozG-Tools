.class public final synthetic Ldev/android/dynamicisland/settings/OneUi$2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/OneUi;"
    method = "lambda$ruleRow$3"
    proto = "(Ljava/util/function/Consumer;Landroid/widget/CompoundButton;Z)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/Consumer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/OneUi$2;->f$0:Ljava/util/function/Consumer;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 4

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/OneUi$2;->f$0:Ljava/util/function/Consumer;

    invoke-static {v0, p1, p2}, Ldev/android/dynamicisland/settings/OneUi;->lambda$ruleRow$3(Ljava/util/function/Consumer;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
