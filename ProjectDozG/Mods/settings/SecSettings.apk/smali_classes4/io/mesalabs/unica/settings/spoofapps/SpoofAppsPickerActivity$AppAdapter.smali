.class final Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;
.super Landroid/widget/BaseAdapter;
.source "SpoofAppsPickerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "AppAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;


# direct methods
.method private constructor <init>(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;-><init>(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-static {v0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->access$500(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-static {v0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->access$500(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 7

    if-nez p2, :cond_dd

    new-instance p2, Landroid/widget/LinearLayout;

    iget-object p3, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-direct {p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x10

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    const/16 v1, 0x40

    invoke-static {v0, v1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->access$600(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;I)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    const/16 v1, 0x14

    invoke-static {v0, v1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->access$600(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;I)I

    move-result v0

    iget-object v2, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    const/16 v3, 0xa

    invoke-static {v2, v3}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->access$600(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;I)I

    move-result v2

    iget-object v4, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-static {v4, v1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->access$600(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;I)I

    move-result v1

    iget-object v4, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-static {v4, v3}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->access$600(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;I)I

    move-result v3

    invoke-virtual {p2, v0, v2, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-static {v0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->access$700(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)I

    move-result v0

    if-eqz v0, :cond_4d

    iget-object v0, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-static {v0}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->access$700(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    :cond_4d
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, p3, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v3, 0x41800000    # 16.0f

    const/4 v4, 0x2

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v3, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-static {v3}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->access$800(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setSingleLine(Z)V

    new-instance p3, Landroid/widget/TextView;

    iget-object v3, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-direct {p3, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {p3, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v3, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-static {v3}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->access$900(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)I

    move-result v3

    invoke-virtual {p3, v3}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/ImageView;

    iget-object v3, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-direct {v1, v3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v4, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    const/16 v5, 0x18

    invoke-static {v4, v5}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->access$600(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;I)I

    move-result v4

    iget-object v6, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-static {v6, v5}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->access$600(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;I)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v4, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    const/16 v5, 0xc

    invoke-static {v4, v5}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->access$600(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$RowHolder;

    const/4 v3, 0x0

    invoke-direct {v0, v3}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$RowHolder;-><init>(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$1;)V

    iput-object v2, v0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$RowHolder;->label:Landroid/widget/TextView;

    iput-object p3, v0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$RowHolder;->packageName:Landroid/widget/TextView;

    iput-object v1, v0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$RowHolder;->checkbox:Landroid/widget/ImageView;

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    nop

    goto :goto_e4

    :cond_dd
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    move-object v0, p3

    check-cast v0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$RowHolder;

    :goto_e4
    iget-object p3, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-static {p3}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->access$500(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)Ljava/util/List;

    move-result-object p3

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;

    iget-object p3, v0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$RowHolder;->label:Landroid/widget/TextView;

    iget-object v1, p1, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p3, v0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$RowHolder;->packageName:Landroid/widget/TextView;

    iget-object v1, p1, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p3, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-static {p3}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->access$1100(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)Ljava/util/LinkedHashSet;

    move-result-object p3

    iget-object v1, p1, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {p3, v1}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result p3

    iget-object v0, v0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$RowHolder;->checkbox:Landroid/widget/ImageView;

    if-eqz p3, :cond_115

    iget-object p3, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-static {p3}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->access$1200(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)I

    move-result p3

    goto :goto_11b

    :cond_115
    iget-object p3, p0, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;->this$0:Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;

    invoke-static {p3}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;->access$1300(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity;)I

    move-result p3

    :goto_11b
    invoke-virtual {v0, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    new-instance p3, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter$1;

    invoke-direct {p3, p0, p1}, Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter$1;-><init>(Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppAdapter;Lio/mesalabs/unica/settings/spoofapps/SpoofAppsPickerActivity$AppEntry;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p2
.end method
