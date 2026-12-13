.class final Ldev/android/dynamicisland/island/ItemLauncher;
.super Ljava/lang/Object;
.source "ItemLauncher.java"


# instance fields
.field private final anchor:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final ctx:Landroid/content/Context;

.field private final haptics:Ldev/android/dynamicisland/island/feedback/Haptics;


# direct methods
.method constructor <init>(Landroid/content/Context;Ldev/android/dynamicisland/island/feedback/Haptics;Ljava/util/function/Supplier;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ldev/android/dynamicisland/island/feedback/Haptics;",
            "Ljava/util/function/Supplier<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Ldev/android/dynamicisland/island/ItemLauncher;->ctx:Landroid/content/Context;

    .line 24
    iput-object p2, p0, Ldev/android/dynamicisland/island/ItemLauncher;->haptics:Ldev/android/dynamicisland/island/feedback/Haptics;

    .line 25
    iput-object p3, p0, Ldev/android/dynamicisland/island/ItemLauncher;->anchor:Ljava/util/function/Supplier;

    .line 26
    return-void
.end method

.method private static allowBackgroundStart(Landroid/app/ActivityOptions;)V
    .registers 2

    .line 100
    const/4 v0, 0x1

    :try_start_1
    invoke-virtual {p0, v0}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_5

    .line 103
    goto :goto_6

    .line 101
    :catchall_5
    move-exception p0

    .line 104
    :goto_6
    return-void
.end method

.method private static backgroundStartOptions()Landroid/app/ActivityOptions;
    .registers 1

    .line 92
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    .line 93
    invoke-static {v0}, Ldev/android/dynamicisland/island/ItemLauncher;->allowBackgroundStart(Landroid/app/ActivityOptions;)V

    .line 94
    return-object v0
.end method

.method private launchOptions(Landroid/graphics/RectF;)Landroid/os/Bundle;
    .registers 6

    .line 79
    iget-object v0, p0, Ldev/android/dynamicisland/island/ItemLauncher;->anchor:Ljava/util/function/Supplier;

    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 81
    if-eqz v0, :cond_36

    if-eqz p1, :cond_36

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_36

    .line 82
    iget v1, p1, Landroid/graphics/RectF;->left:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget v2, p1, Landroid/graphics/RectF;->top:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 83
    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 82
    invoke-static {v0, v1, v2, v3, p1}, Landroid/app/ActivityOptions;->makeScaleUpAnimation(Landroid/view/View;IIII)Landroid/app/ActivityOptions;

    move-result-object p1

    goto :goto_3a

    .line 85
    :cond_36
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object p1

    .line 87
    :goto_3a
    invoke-static {p1}, Ldev/android/dynamicisland/island/ItemLauncher;->allowBackgroundStart(Landroid/app/ActivityOptions;)V

    .line 88
    invoke-virtual {p1}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method open(Ldev/android/dynamicisland/island/model/IslandItem;Landroid/graphics/RectF;)V
    .registers 11

    .line 30
    :try_start_0
    invoke-direct {p0, p2}, Ldev/android/dynamicisland/island/ItemLauncher;->launchOptions(Landroid/graphics/RectF;)Landroid/os/Bundle;

    move-result-object v7

    .line 31
    iget-object p2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->contentIntent:Landroid/app/PendingIntent;

    if-eqz p2, :cond_15

    .line 32
    iget-object v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->contentIntent:Landroid/app/PendingIntent;

    .line 33
    iget-object v1, p0, Ldev/android/dynamicisland/island/ItemLauncher;->ctx:Landroid/content/Context;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;Landroid/app/PendingIntent$OnFinished;Landroid/os/Handler;Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_32

    .line 34
    :cond_15
    iget-object p2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    if-eqz p2, :cond_32

    .line 35
    iget-object p2, p0, Ldev/android/dynamicisland/island/ItemLauncher;->ctx:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    iget-object p1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->packageName:Ljava/lang/String;

    invoke-virtual {p2, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 36
    if-eqz p1, :cond_33

    .line 37
    const/high16 p2, 0x10000000

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 38
    iget-object p2, p0, Ldev/android/dynamicisland/island/ItemLauncher;->ctx:Landroid/content/Context;

    invoke-virtual {p2, p1, v7}, Landroid/content/Context;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V
    :try_end_31
    .catchall {:try_start_0 .. :try_end_31} :catchall_34

    goto :goto_33

    .line 34
    :cond_32
    :goto_32
    nop

    .line 43
    :cond_33
    :goto_33
    goto :goto_3b

    .line 41
    :catchall_34
    move-exception v0

    move-object p1, v0

    .line 42
    const-string p2, "open item failed"

    invoke-static {p2, p1}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 44
    :goto_3b
    return-void
.end method

.method runAction(Ldev/android/dynamicisland/island/model/IslandItem$Action;)V
    .registers 11

    .line 47
    iget-object v0, p0, Ldev/android/dynamicisland/island/ItemLauncher;->haptics:Ldev/android/dynamicisland/island/feedback/Haptics;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/feedback/Haptics;->click()V

    .line 49
    :try_start_5
    iget-object v0, p1, Ldev/android/dynamicisland/island/model/IslandItem$Action;->runnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_f

    .line 50
    iget-object p1, p1, Ldev/android/dynamicisland/island/model/IslandItem$Action;->runnable:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_27

    .line 51
    :cond_f
    iget-object v0, p1, Ldev/android/dynamicisland/island/model/IslandItem$Action;->intent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_27

    .line 52
    iget-object v1, p1, Ldev/android/dynamicisland/island/model/IslandItem$Action;->intent:Landroid/app/PendingIntent;

    iget-object v2, p0, Ldev/android/dynamicisland/island/ItemLauncher;->ctx:Landroid/content/Context;

    invoke-static {}, Ldev/android/dynamicisland/island/ItemLauncher;->backgroundStartOptions()Landroid/app/ActivityOptions;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v8

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v1 .. v8}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;Landroid/app/PendingIntent$OnFinished;Landroid/os/Handler;Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_27
    .catchall {:try_start_5 .. :try_end_27} :catchall_28

    .line 56
    :cond_27
    :goto_27
    goto :goto_2f

    .line 54
    :catchall_28
    move-exception v0

    move-object p1, v0

    .line 55
    const-string v0, "action failed"

    invoke-static {v0, p1}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 57
    :goto_2f
    return-void
.end method

.method sendReply(Ldev/android/dynamicisland/island/model/IslandItem$Action;Ljava/lang/CharSequence;)Z
    .registers 13

    .line 62
    const/4 v1, 0x0

    :try_start_1
    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5}, Landroid/content/Intent;-><init>()V

    .line 63
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 64
    iget-object v2, p1, Ldev/android/dynamicisland/island/model/IslandItem$Action;->remoteInputs:[Landroid/app/RemoteInput;

    array-length v3, v2

    move v4, v1

    :goto_f
    if-ge v4, v3, :cond_1d

    aget-object v6, v2, v4

    .line 65
    invoke-virtual {v6}, Landroid/app/RemoteInput;->getResultKey()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6, p2}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 64
    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    .line 67
    :cond_1d
    iget-object p2, p1, Ldev/android/dynamicisland/island/model/IslandItem$Action;->remoteInputs:[Landroid/app/RemoteInput;

    invoke-static {p2, v5, v0}, Landroid/app/RemoteInput;->addResultsToIntent([Landroid/app/RemoteInput;Landroid/content/Intent;Landroid/os/Bundle;)V

    .line 68
    iget-object v2, p1, Ldev/android/dynamicisland/island/model/IslandItem$Action;->intent:Landroid/app/PendingIntent;

    iget-object v3, p0, Ldev/android/dynamicisland/island/ItemLauncher;->ctx:Landroid/content/Context;

    invoke-static {}, Ldev/android/dynamicisland/island/ItemLauncher;->backgroundStartOptions()Landroid/app/ActivityOptions;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v9

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v2 .. v9}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;Landroid/app/PendingIntent$OnFinished;Landroid/os/Handler;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 69
    iget-object p1, p0, Ldev/android/dynamicisland/island/ItemLauncher;->haptics:Ldev/android/dynamicisland/island/feedback/Haptics;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/feedback/Haptics;->click()V
    :try_end_3a
    .catchall {:try_start_1 .. :try_end_3a} :catchall_3c

    .line 70
    const/4 p1, 0x1

    return p1

    .line 71
    :catchall_3c
    move-exception v0

    move-object p1, v0

    .line 72
    const-string p2, "reply failed"

    invoke-static {p2, p1}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 73
    return v1
.end method
