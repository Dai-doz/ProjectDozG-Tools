.class public final synthetic Ldev/android/dynamicisland/island/IslandSources$17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/IslandSources;"
    method = "lambda$gather$12"
    proto = "(Ljava/util/List;Ljava/lang/String;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/IslandSources;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/IslandSources;Ljava/util/List;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/IslandSources$17;->f$0:Ldev/android/dynamicisland/island/IslandSources;

    iput-object p2, p0, Ldev/android/dynamicisland/island/IslandSources$17;->f$1:Ljava/util/List;

    iput-object p3, p0, Ldev/android/dynamicisland/island/IslandSources$17;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/IslandSources$17;->f$0:Ldev/android/dynamicisland/island/IslandSources;

    iget-object v1, p0, Ldev/android/dynamicisland/island/IslandSources$17;->f$1:Ljava/util/List;

    iget-object v2, p0, Ldev/android/dynamicisland/island/IslandSources$17;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Ldev/android/dynamicisland/island/IslandSources;->$r8$lambda$bBhE_6MJepuHZF6GlQyYFKwHf04(Ldev/android/dynamicisland/island/IslandSources;Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method
