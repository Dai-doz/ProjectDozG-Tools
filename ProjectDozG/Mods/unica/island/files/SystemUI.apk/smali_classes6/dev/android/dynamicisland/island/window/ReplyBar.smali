.class final Ldev/android/dynamicisland/island/window/ReplyBar;
.super Landroid/widget/LinearLayout;
.source "ReplyBar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/island/window/ReplyBar$Listener;
    }
.end annotation


# static fields
.field private static final ACCENT:I = -0xf57b01

.field private static final FILL:I = -0xfdfdfde


# instance fields
.field private final field:Landroid/widget/EditText;

.field private final listener:Ldev/android/dynamicisland/island/window/ReplyBar$Listener;


# direct methods
.method public static synthetic $r8$lambda$Q4we43H0nMU2ZAW-sXsaoWblX5M(Ldev/android/dynamicisland/island/window/ReplyBar;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/window/ReplyBar;->lambda$new$1(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$dv5X8aYhm6FxZOeq0MKz4as3AvI(Ldev/android/dynamicisland/island/window/ReplyBar;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/android/dynamicisland/island/window/ReplyBar;->lambda$new$0(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method constructor <init>(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ldev/android/dynamicisland/island/window/ReplyBar$Listener;)V
    .registers 11

    .line 37
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 38
    iput-object p4, p0, Ldev/android/dynamicisland/island/window/ReplyBar;->listener:Ldev/android/dynamicisland/island/window/ReplyBar$Listener;

    .line 39
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    invoke-virtual {p4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p4

    iget p4, p4, Landroid/util/DisplayMetrics;->density:F

    .line 40
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/island/window/ReplyBar;->setOrientation(I)V

    .line 41
    const/16 v1, 0x10

    invoke-virtual {p0, v1}, Ldev/android/dynamicisland/island/window/ReplyBar;->setGravity(I)V

    .line 42
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 43
    const v2, -0xfdfdfde

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 44
    const/high16 v2, 0x41e00000    # 28.0f

    mul-float/2addr v2, p4

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 45
    invoke-virtual {p0, v1}, Ldev/android/dynamicisland/island/window/ReplyBar;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 46
    const/high16 v1, 0x41800000    # 16.0f

    mul-float v2, p4, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 47
    const/high16 v3, 0x40c00000    # 6.0f

    mul-float/2addr v3, p4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    mul-float/2addr v5, p4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {p0, v2, v4, v5, v3}, Ldev/android/dynamicisland/island/window/ReplyBar;->setPadding(IIII)V

    .line 49
    new-instance v3, Landroid/widget/EditText;

    invoke-direct {v3, p1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Ldev/android/dynamicisland/island/window/ReplyBar;->field:Landroid/widget/EditText;

    .line 50
    iget-object v3, p0, Ldev/android/dynamicisland/island/window/ReplyBar;->field:Landroid/widget/EditText;

    invoke-virtual {v3, p2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 51
    iget-object p2, p0, Ldev/android/dynamicisland/island/window/ReplyBar;->field:Landroid/widget/EditText;

    const v3, -0x66000001

    invoke-virtual {p2, v3}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 52
    iget-object p2, p0, Ldev/android/dynamicisland/island/window/ReplyBar;->field:Landroid/widget/EditText;

    const/4 v3, -0x1

    invoke-virtual {p2, v3}, Landroid/widget/EditText;->setTextColor(I)V

    .line 53
    iget-object p2, p0, Ldev/android/dynamicisland/island/window/ReplyBar;->field:Landroid/widget/EditText;

    invoke-virtual {p2, v1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 54
    iget-object p2, p0, Ldev/android/dynamicisland/island/window/ReplyBar;->field:Landroid/widget/EditText;

    const/4 v3, 0x0

    invoke-virtual {p2, v3}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 55
    iget-object p2, p0, Ldev/android/dynamicisland/island/window/ReplyBar;->field:Landroid/widget/EditText;

    const/4 v3, 0x4

    invoke-virtual {p2, v3}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 56
    iget-object p2, p0, Ldev/android/dynamicisland/island/window/ReplyBar;->field:Landroid/widget/EditText;

    const v4, 0x24001

    invoke-virtual {p2, v4}, Landroid/widget/EditText;->setInputType(I)V

    .line 57
    iget-object p2, p0, Ldev/android/dynamicisland/island/window/ReplyBar;->field:Landroid/widget/EditText;

    invoke-virtual {p2, v3}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 58
    iget-object p2, p0, Ldev/android/dynamicisland/island/window/ReplyBar;->field:Landroid/widget/EditText;

    new-instance v3, Ldev/android/dynamicisland/island/window/ReplyBar$0;

    invoke-direct {v3, p0}, Ldev/android/dynamicisland/island/window/ReplyBar$0;-><init>(Ldev/android/dynamicisland/island/window/ReplyBar;)V

    invoke-virtual {p2, v3}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 65
    iget-object p2, p0, Ldev/android/dynamicisland/island/window/ReplyBar;->field:Landroid/widget/EditText;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {v3, v0, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, p2, v3}, Ldev/android/dynamicisland/island/window/ReplyBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 68
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    const p1, -0xf57b01

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 70
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 71
    const/16 p1, 0x11

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 72
    const/high16 p1, 0x41200000    # 10.0f

    mul-float/2addr p4, p1

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p3

    invoke-virtual {p2, v2, p1, v2, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 73
    new-instance p1, Ldev/android/dynamicisland/island/window/ReplyBar$1;

    invoke-direct {p1, p0}, Ldev/android/dynamicisland/island/window/ReplyBar$1;-><init>(Ldev/android/dynamicisland/island/window/ReplyBar;)V

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 74
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p2, p1}, Ldev/android/dynamicisland/island/window/ReplyBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 75
    return-void
.end method

.method private synthetic lambda$new$0(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 4

    .line 59
    const/4 p1, 0x4

    if-ne p2, p1, :cond_8

    .line 60
    invoke-direct {p0}, Ldev/android/dynamicisland/island/window/ReplyBar;->send()V

    .line 61
    const/4 p1, 0x1

    return p1

    .line 63
    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method private synthetic lambda$new$1(Landroid/view/View;)V
    .registers 2

    .line 73
    invoke-direct {p0}, Ldev/android/dynamicisland/island/window/ReplyBar;->send()V

    return-void
.end method

.method private send()V
    .registers 3

    .line 78
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/ReplyBar;->field:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 79
    if-eqz v0, :cond_23

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_23

    .line 80
    iget-object v1, p0, Ldev/android/dynamicisland/island/window/ReplyBar;->listener:Ldev/android/dynamicisland/island/window/ReplyBar$Listener;

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ldev/android/dynamicisland/island/window/ReplyBar$Listener;->onSend(Ljava/lang/CharSequence;)V

    .line 82
    :cond_23
    return-void
.end method


# virtual methods
.method public dispatchKeyEventPreIme(Landroid/view/KeyEvent;)Z
    .registers 4

    .line 95
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_14

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_14

    .line 96
    iget-object p1, p0, Ldev/android/dynamicisland/island/window/ReplyBar;->listener:Ldev/android/dynamicisland/island/window/ReplyBar$Listener;

    invoke-interface {p1}, Ldev/android/dynamicisland/island/window/ReplyBar$Listener;->onDismiss()V

    .line 97
    return v1

    .line 99
    :cond_14
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchKeyEventPreIme(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method focusField()V
    .registers 4

    .line 86
    iget-object v0, p0, Ldev/android/dynamicisland/island/window/ReplyBar;->field:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 87
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/window/ReplyBar;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 88
    if-eqz v0, :cond_19

    .line 89
    iget-object v1, p0, Ldev/android/dynamicisland/island/window/ReplyBar;->field:Landroid/widget/EditText;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 91
    :cond_19
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 4

    .line 104
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_e

    .line 105
    iget-object p1, p0, Ldev/android/dynamicisland/island/window/ReplyBar;->listener:Ldev/android/dynamicisland/island/window/ReplyBar$Listener;

    invoke-interface {p1}, Ldev/android/dynamicisland/island/window/ReplyBar$Listener;->onDismiss()V

    .line 106
    const/4 p1, 0x1

    return p1

    .line 108
    :cond_e
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
