.class public final synthetic Ldev/android/dynamicisland/island/IslandController$12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/AudioManager$OnCommunicationDeviceChangedListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/IslandController;"
    method = "lambda$start$4"
    proto = "(Landroid/media/AudioDeviceInfo;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/IslandController;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/IslandController;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandController$12;->f$0:Ldev/android/dynamicisland/island/IslandController;

    return-void
.end method


# virtual methods
.method public final onCommunicationDeviceChanged(Landroid/media/AudioDeviceInfo;)V
    .registers 3

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandController$12;->f$0:Ldev/android/dynamicisland/island/IslandController;

    invoke-static {v0, p1}, Ldev/android/dynamicisland/island/IslandController;->$r8$lambda$TsK7E6aRldDuYP67DKIfkrCHD0Y(Ldev/android/dynamicisland/island/IslandController;Landroid/media/AudioDeviceInfo;)V

    return-void
.end method
