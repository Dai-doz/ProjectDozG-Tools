.class public final synthetic Ldev/android/dynamicisland/island/window/StatusBarIconFader$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/window/StatusBarIconFader;"
    method = "onStatusBarLayout"
    proto = "()V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/window/StatusBarIconFader;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/window/StatusBarIconFader;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader$0;->f$0:Ldev/android/dynamicisland/island/window/StatusBarIconFader;

    return-void
.end method


# virtual methods
.method public final onGlobalLayout()V
    .registers 2

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/StatusBarIconFader$0;->f$0:Ldev/android/dynamicisland/island/window/StatusBarIconFader;

    invoke-static {v0}, Ldev/android/dynamicisland/island/window/StatusBarIconFader;->$r8$lambda$GN0F014w9X7rc9igtZnA4JQOpog(Ldev/android/dynamicisland/island/window/StatusBarIconFader;)V

    return-void
.end method
