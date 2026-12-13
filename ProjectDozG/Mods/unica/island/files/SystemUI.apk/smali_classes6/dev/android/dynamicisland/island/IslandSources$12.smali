.class public final synthetic Ldev/android/dynamicisland/island/IslandSources$12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/IslandSources;"
    method = "lambda$gather$7"
    proto = "(Ljava/util/List;Ljava/lang/String;Ldev/android/dynamicisland/island/IslandSources$Gathered;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/IslandSources;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ldev/android/dynamicisland/island/IslandSources$Gathered;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/IslandSources;Ljava/util/List;Ljava/lang/String;Ldev/android/dynamicisland/island/IslandSources$Gathered;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandSources$12;->f$0:Ldev/android/dynamicisland/island/IslandSources;

    iput-object p2, p0, Ldev/android/dynamicisland/island/IslandSources$12;->f$1:Ljava/util/List;

    iput-object p3, p0, Ldev/android/dynamicisland/island/IslandSources$12;->f$2:Ljava/lang/String;

    iput-object p4, p0, Ldev/android/dynamicisland/island/IslandSources$12;->f$3:Ldev/android/dynamicisland/island/IslandSources$Gathered;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandSources$12;->f$0:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandSources$12;->f$1:Ljava/util/List;

    iget-object v2, p0, Ldev/android/dynamicisland/island/IslandSources$12;->f$2:Ljava/lang/String;

    iget-object v3, p0, Ldev/android/dynamicisland/island/IslandSources$12;->f$3:Ldev/android/dynamicisland/island/IslandSources$Gathered;

    invoke-static {v0, v1, v2, v3}, Ldev/android/dynamicisland/island/IslandSources;->$r8$lambda$onExtNiFwG394_hWlVI5msq4AAU(Ldev/android/dynamicisland/island/IslandSources;Ljava/util/List;Ljava/lang/String;Ldev/android/dynamicisland/island/IslandSources$Gathered;)V

    return-void
.end method
