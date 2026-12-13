.class final Ldev/android/dynamicisland/island/source/OaViews;
.super Ljava/lang/Object;
.source "OaViews.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/island/source/OaViews$Chip;,
        Ldev/android/dynamicisland/island/source/OaViews$Chrono;
    }
.end annotation


# instance fields
.field private final ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/OaViews;->ctx:Landroid/content/Context;

    .line 28
    return-void
.end method

.method private static firstChronometer(Landroid/view/View;)Landroid/widget/Chronometer;
    .registers 3

    .line 136
    instance-of v0, p0, Landroid/widget/Chronometer;

    if-eqz v0, :cond_7

    .line 137
    check-cast p0, Landroid/widget/Chronometer;

    return-object p0

    .line 139
    :cond_7
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_22

    .line 140
    check-cast p0, Landroid/view/ViewGroup;

    .line 141
    const/4 v0, 0x0

    :goto_e
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_22

    .line 142
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Ldev/android/dynamicisland/island/source/OaViews;->firstChronometer(Landroid/view/View;)Landroid/widget/Chronometer;

    move-result-object v1

    .line 143
    if-eqz v1, :cond_1f

    .line 144
    return-object v1

    .line 141
    :cond_1f
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    .line 148
    :cond_22
    const/4 p0, 0x0

    return-object p0
.end method

.method private static gather(Landroid/view/View;Ljava/util/List;Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Landroid/graphics/drawable/Drawable;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 88
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_7

    .line 89
    return-void

    .line 91
    :cond_7
    instance-of v0, p0, Landroid/widget/ImageView;

    if-eqz v0, :cond_17

    .line 92
    check-cast p0, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 93
    if-eqz p0, :cond_1b

    .line 94
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1b

    .line 96
    :cond_17
    instance-of v0, p0, Landroid/widget/Chronometer;

    if-eqz v0, :cond_1c

    :cond_1b
    :goto_1b
    goto :goto_55

    .line 98
    :cond_1c
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_3d

    .line 99
    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    .line 100
    if-nez p0, :cond_2b

    const-string p0, ""

    goto :goto_33

    :cond_2b
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 101
    :goto_33
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_54

    .line 102
    invoke-interface {p2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_54

    .line 104
    :cond_3d
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_54

    .line 105
    check-cast p0, Landroid/view/ViewGroup;

    .line 106
    const/4 v0, 0x0

    :goto_44
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_55

    .line 107
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1, p2}, Ldev/android/dynamicisland/island/source/OaViews;->gather(Landroid/view/View;Ljava/util/List;Ljava/util/List;)V

    .line 106
    add-int/lit8 v0, v0, 0x1

    goto :goto_44

    .line 104
    :cond_54
    :goto_54
    nop

    .line 110
    :cond_55
    :goto_55
    return-void
.end method


# virtual methods
.method readChip(Landroid/widget/RemoteViews;)Ldev/android/dynamicisland/island/source/OaViews$Chip;
    .registers 9

    .line 66
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 67
    return-object v0

    .line 70
    :cond_4
    :try_start_4
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 71
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 72
    iget-object v3, p0, Ldev/android/dynamicisland/island/source/OaViews;->ctx:Landroid/content/Context;

    new-instance v4, Landroid/widget/FrameLayout;

    iget-object v5, p0, Ldev/android/dynamicisland/island/source/OaViews;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v3, v4}, Landroid/widget/RemoteViews;->apply(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v1, v2}, Ldev/android/dynamicisland/island/source/OaViews;->gather(Landroid/view/View;Ljava/util/List;Ljava/util/List;)V

    .line 73
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_25

    .line 74
    return-object v0

    .line 76
    :cond_25
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p1
    :try_end_29
    .catchall {:try_start_4 .. :try_end_29} :catchall_7f

    const-string v3, " "

    const/4 v4, 0x2

    if-lt p1, v4, :cond_75

    .line 77
    :try_start_2e
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p1

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-ne p1, v4, :cond_5a

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "-"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_5e

    :cond_5a
    invoke-static {v3, v2}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    .line 78
    :goto_5e
    new-instance v2, Ldev/android/dynamicisland/island/source/OaViews$Chip;

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/drawable/Drawable;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v5

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-direct {v2, v3, v1, p1}, Ldev/android/dynamicisland/island/source/OaViews$Chip;-><init>(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Ljava/lang/String;)V

    return-object v2

    .line 80
    :cond_75
    new-instance p1, Ldev/android/dynamicisland/island/source/OaViews$Chip;

    invoke-static {v3, v2}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v0, v1}, Ldev/android/dynamicisland/island/source/OaViews$Chip;-><init>(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Ljava/lang/String;)V
    :try_end_7e
    .catchall {:try_start_2e .. :try_end_7e} :catchall_7f

    return-object p1

    .line 81
    :catchall_7f
    move-exception p1

    .line 82
    const-string v1, "score chip failed"

    invoke-static {v1, p1}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 83
    return-object v0
.end method

.method readChrono(Ljava/lang/Object;Landroid/app/Notification;)Ldev/android/dynamicisland/island/source/OaViews$Chrono;
    .registers 13

    .line 114
    if-eqz p2, :cond_1f

    iget-object v0, p2, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v1, "android.showChronometer"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 115
    new-instance v3, Ldev/android/dynamicisland/island/source/OaViews$Chrono;

    iget-wide v4, p2, Landroid/app/Notification;->when:J

    iget-object p1, p2, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string p2, "android.chronometerCountDown"

    invoke-virtual {p1, p2, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    invoke-direct/range {v3 .. v8}, Ldev/android/dynamicisland/island/source/OaViews$Chrono;-><init>(JZZLjava/lang/CharSequence;)V

    return-object v3

    .line 117
    :cond_1f
    const-string p2, "mChronometerView"

    invoke-static {p1, p2}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/RemoteViews;

    .line 118
    const/4 p2, 0x0

    if-nez p1, :cond_2b

    .line 119
    return-object p2

    .line 122
    :cond_2b
    :try_start_2b
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaViews;->ctx:Landroid/content/Context;

    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v2, p0, Ldev/android/dynamicisland/island/source/OaViews;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->apply(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    invoke-static {p1}, Ldev/android/dynamicisland/island/source/OaViews;->firstChronometer(Landroid/view/View;)Landroid/widget/Chronometer;

    move-result-object p1

    .line 123
    if-nez p1, :cond_3f

    .line 124
    return-object p2

    .line 126
    :cond_3f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-virtual {p1}, Landroid/widget/Chronometer;->getBase()J

    move-result-wide v4

    sub-long/2addr v2, v4

    sub-long v5, v0, v2

    .line 127
    const-string v0, "mStarted"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Ldev/android/dynamicisland/xposed/Refl;->getBool(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v8

    .line 128
    new-instance v4, Ldev/android/dynamicisland/island/source/OaViews$Chrono;

    invoke-virtual {p1}, Landroid/widget/Chronometer;->isCountDown()Z

    move-result v7

    if-eqz v8, :cond_5f

    move-object v9, p2

    goto :goto_64

    :cond_5f
    invoke-virtual {p1}, Landroid/widget/Chronometer;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    move-object v9, p1

    :goto_64
    invoke-direct/range {v4 .. v9}, Ldev/android/dynamicisland/island/source/OaViews$Chrono;-><init>(JZZLjava/lang/CharSequence;)V
    :try_end_67
    .catchall {:try_start_2b .. :try_end_67} :catchall_68

    return-object v4

    .line 129
    :catchall_68
    move-exception v0

    move-object p1, v0

    .line 130
    const-string v0, "chronometer RemoteViews"

    invoke-static {v0, p1}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 131
    return-object p2
.end method
