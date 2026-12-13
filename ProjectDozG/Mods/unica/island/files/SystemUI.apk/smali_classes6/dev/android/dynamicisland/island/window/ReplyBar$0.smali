.class public final synthetic Ldev/android/dynamicisland/island/window/ReplyBar$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/window/ReplyBar;"
    method = "lambda$new$0"
    proto = "(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/window/ReplyBar;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/window/ReplyBar;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/window/ReplyBar$0;->f$0:Ldev/android/dynamicisland/island/window/ReplyBar;

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 5

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/ReplyBar$0;->f$0:Ldev/android/dynamicisland/island/window/ReplyBar;

    invoke-static {v0, p1, p2, p3}, Ldev/android/dynamicisland/island/window/ReplyBar;->$r8$lambda$dv5X8aYhm6FxZOeq0MKz4as3AvI(Ldev/android/dynamicisland/island/window/ReplyBar;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
