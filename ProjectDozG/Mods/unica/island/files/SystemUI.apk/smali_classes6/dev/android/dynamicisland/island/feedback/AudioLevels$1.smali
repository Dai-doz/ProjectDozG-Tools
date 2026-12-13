.class Ldev/android/dynamicisland/island/feedback/AudioLevels$1;
.super Ljava/lang/Object;
.source "AudioLevels.java"

# interfaces
.implements Landroid/media/audiofx/Visualizer$OnDataCaptureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/android/dynamicisland/island/feedback/AudioLevels;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/android/dynamicisland/island/feedback/AudioLevels;


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/feedback/AudioLevels;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 98
    iput-object p1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$1;->this$0:Ldev/android/dynamicisland/island/feedback/AudioLevels;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFftDataCapture(Landroid/media/audiofx/Visualizer;[BI)V
    .registers 4

    .line 105
    iget-object p1, p0, Ldev/android/dynamicisland/island/feedback/AudioLevels$1;->this$0:Ldev/android/dynamicisland/island/feedback/AudioLevels;

    invoke-static {p1, p2, p3}, Ldev/android/dynamicisland/island/feedback/AudioLevels;->-$$Nest$monFft(Ldev/android/dynamicisland/island/feedback/AudioLevels;[BI)V

    .line 106
    return-void
.end method

.method public onWaveFormDataCapture(Landroid/media/audiofx/Visualizer;[BI)V
    .registers 4

    .line 101
    return-void
.end method
