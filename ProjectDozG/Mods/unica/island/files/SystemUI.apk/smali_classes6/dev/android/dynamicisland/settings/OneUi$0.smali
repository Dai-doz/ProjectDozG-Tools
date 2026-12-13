.class public final synthetic Ldev/android/dynamicisland/settings/OneUi$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/settings/OneUi;"
    method = "lambda$switchRow$2"
    proto = "(Landroid/widget/Switch;Ljava/util/List;Landroid/view/View;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/widget/Switch;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/Switch;Ljava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/settings/OneUi$0;->f$0:Landroid/widget/Switch;

    iput-object p2, p0, Ldev/android/dynamicisland/settings/OneUi$0;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/settings/OneUi$0;->f$0:Landroid/widget/Switch;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/OneUi$0;->f$1:Ljava/util/List;

    invoke-static {v0, v1, p1}, Ldev/android/dynamicisland/settings/OneUi;->lambda$switchRow$2(Landroid/widget/Switch;Ljava/util/List;Landroid/view/View;)V

    return-void
.end method
