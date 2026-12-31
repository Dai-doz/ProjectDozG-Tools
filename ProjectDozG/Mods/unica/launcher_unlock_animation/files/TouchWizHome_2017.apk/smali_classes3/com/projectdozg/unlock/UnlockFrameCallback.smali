.class public final Lcom/projectdozg/unlock/UnlockFrameCallback;
.super Ljava/lang/Object;
.source "UnlockFrameCallback.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# instance fields
.field private final controller:Lcom/projectdozg/unlock/UnlockAnimationController;

.field private final runId:I


# direct methods
.method public constructor <init>(Lcom/projectdozg/unlock/UnlockAnimationController;I)V
    .registers 3

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-object p1, p0, Lcom/projectdozg/unlock/UnlockFrameCallback;->controller:Lcom/projectdozg/unlock/UnlockAnimationController;

    .line 11
    iput p2, p0, Lcom/projectdozg/unlock/UnlockFrameCallback;->runId:I

    .line 12
    return-void
.end method


# virtual methods
.method public doFrame(J)V
    .registers 5

    .line 16
    iget-object v0, p0, Lcom/projectdozg/unlock/UnlockFrameCallback;->controller:Lcom/projectdozg/unlock/UnlockAnimationController;

    .line 17
    if-eqz v0, :cond_9

    .line 18
    iget v1, p0, Lcom/projectdozg/unlock/UnlockFrameCallback;->runId:I

    invoke-virtual {v0, v1, p1, p2}, Lcom/projectdozg/unlock/UnlockAnimationController;->onFrame(IJ)V

    .line 20
    :cond_9
    return-void
.end method
