.class Ldev/android/dynamicisland/settings/PositionScreen$2;
.super Ljava/lang/Object;
.source "PositionScreen.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/android/dynamicisland/settings/PositionScreen;->slider(Landroid/widget/LinearLayout;IIILjava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/android/dynamicisland/settings/PositionScreen;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$min:I

.field final synthetic val$shown:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/settings/PositionScreen;ILjava/lang/String;Landroid/widget/TextView;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 207
    iput-object p1, p0, Ldev/android/dynamicisland/settings/PositionScreen$2;->this$0:Ldev/android/dynamicisland/settings/PositionScreen;

    iput p2, p0, Ldev/android/dynamicisland/settings/PositionScreen$2;->val$min:I

    iput-object p3, p0, Ldev/android/dynamicisland/settings/PositionScreen$2;->val$key:Ljava/lang/String;

    iput-object p4, p0, Ldev/android/dynamicisland/settings/PositionScreen$2;->val$shown:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 6

    .line 210
    iget v0, p0, Ldev/android/dynamicisland/settings/PositionScreen$2;->val$min:I

    add-int/2addr p2, v0

    .line 211
    iget-object v0, p0, Ldev/android/dynamicisland/settings/PositionScreen$2;->this$0:Ldev/android/dynamicisland/settings/PositionScreen;

    iget-object v1, p0, Ldev/android/dynamicisland/settings/PositionScreen$2;->val$key:Ljava/lang/String;

    invoke-static {v0, v1, p2}, Ldev/android/dynamicisland/settings/PositionScreen;->-$$Nest$mlimitWidth(Ldev/android/dynamicisland/settings/PositionScreen;Ljava/lang/String;I)I

    move-result v0

    .line 212
    if-eq v0, p2, :cond_15

    .line 213
    nop

    .line 214
    iget p2, p0, Ldev/android/dynamicisland/settings/PositionScreen$2;->val$min:I

    sub-int/2addr v0, p2

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 215
    return-void

    .line 217
    :cond_15
    if-eqz p3, :cond_24

    .line 218
    iget-object p1, p0, Ldev/android/dynamicisland/settings/PositionScreen$2;->this$0:Ldev/android/dynamicisland/settings/PositionScreen;

    const-string p3, "pill_max_w_dp"

    iget-object v0, p0, Ldev/android/dynamicisland/settings/PositionScreen$2;->val$key:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    invoke-static {p1, p3}, Ldev/android/dynamicisland/settings/PositionScreen;->-$$Nest$fputsampleLong(Ldev/android/dynamicisland/settings/PositionScreen;Z)V

    .line 220
    :cond_24
    iget-object p1, p0, Ldev/android/dynamicisland/settings/PositionScreen$2;->val$shown:Landroid/widget/TextView;

    iget-object p3, p0, Ldev/android/dynamicisland/settings/PositionScreen$2;->this$0:Ldev/android/dynamicisland/settings/PositionScreen;

    iget-object v0, p0, Ldev/android/dynamicisland/settings/PositionScreen$2;->val$key:Ljava/lang/String;

    invoke-static {p3, v0, p2}, Ldev/android/dynamicisland/settings/PositionScreen;->-$$Nest$mdescribe(Ldev/android/dynamicisland/settings/PositionScreen;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 221
    iget-object p1, p0, Ldev/android/dynamicisland/settings/PositionScreen$2;->this$0:Ldev/android/dynamicisland/settings/PositionScreen;

    invoke-static {p1}, Ldev/android/dynamicisland/settings/PositionScreen;->-$$Nest$fgetlive(Ldev/android/dynamicisland/settings/PositionScreen;)Ljava/util/Map;

    move-result-object p1

    iget-object p3, p0, Ldev/android/dynamicisland/settings/PositionScreen$2;->val$key:Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 222
    iget-object p1, p0, Ldev/android/dynamicisland/settings/PositionScreen$2;->this$0:Ldev/android/dynamicisland/settings/PositionScreen;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Ldev/android/dynamicisland/settings/PositionScreen;->-$$Nest$msend(Ldev/android/dynamicisland/settings/PositionScreen;Z)V

    .line 223
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 227
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 5

    .line 231
    iget-object v0, p0, Ldev/android/dynamicisland/settings/PositionScreen$2;->this$0:Ldev/android/dynamicisland/settings/PositionScreen;

    invoke-static {v0}, Ldev/android/dynamicisland/settings/PositionScreen;->-$$Nest$fgetprefs(Ldev/android/dynamicisland/settings/PositionScreen;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Ldev/android/dynamicisland/settings/PositionScreen$2;->val$key:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    iget v2, p0, Ldev/android/dynamicisland/settings/PositionScreen$2;->val$min:I

    add-int/2addr p1, v2

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 232
    return-void
.end method
