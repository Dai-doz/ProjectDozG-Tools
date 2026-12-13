.class final Ldev/android/dynamicisland/island/source/ProgressBinder;
.super Ljava/lang/Object;
.source "ProgressBinder.java"


# static fields
.field private static final SEG_COLOR:Ljava/lang/String; = "android.ongoingActivityNoti.progressSegments.segmentColor"

.field private static final SEG_START:Ljava/lang/String; = "android.ongoingActivityNoti.progressSegments.segmentStart"


# instance fields
.field private final icons:Ldev/android/dynamicisland/island/source/IconLoader;

.field private final tracedPackages:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ldev/android/dynamicisland/island/source/IconLoader;)V
    .registers 3

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/ProgressBinder;->tracedPackages:Ljava/util/Set;

    .line 29
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/ProgressBinder;->icons:Ldev/android/dynamicisland/island/source/IconLoader;

    .line 30
    return-void
.end method

.method private static bindPoints(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/util/List;J)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            "Ljava/util/List<",
            "Landroid/os/Bundle;",
            ">;J)V"
        }
    .end annotation

    .line 144
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [F

    .line 145
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [I

    .line 146
    nop

    .line 147
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v2, 0x0

    move v3, v2

    :goto_13
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_48

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Bundle;

    .line 148
    const-string v5, "positionInt"

    const-string v6, "position"

    filled-new-array {v5, v6}, [Ljava/lang/String;

    move-result-object v5

    const/4 v6, -0x1

    invoke-static {v4, v6, v5}, Ldev/android/dynamicisland/island/source/ProgressBinder;->firstInt(Landroid/os/Bundle;I[Ljava/lang/String;)I

    move-result v5

    .line 149
    if-ltz v5, :cond_47

    .line 150
    int-to-float v5, v5

    long-to-float v6, p2

    div-float/2addr v5, v6

    invoke-static {v5}, Ldev/android/dynamicisland/island/source/ProgressBinder;->fraction(F)F

    move-result v5

    aput v5, v0, v3

    .line 151
    const-string v5, "colorInt"

    const-string v6, "color"

    filled-new-array {v5, v6}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v2, v5}, Ldev/android/dynamicisland/island/source/ProgressBinder;->firstInt(Landroid/os/Bundle;I[Ljava/lang/String;)I

    move-result v4

    aput v4, v1, v3

    .line 152
    add-int/lit8 v3, v3, 0x1

    .line 154
    :cond_47
    goto :goto_13

    .line 155
    :cond_48
    if-lez v3, :cond_56

    .line 156
    invoke-static {v0, v3}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object p1

    iput-object p1, p0, Ldev/android/dynamicisland/island/model/IslandItem;->progressPointPositions:[F

    .line 157
    invoke-static {v1, v3}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p1

    iput-object p1, p0, Ldev/android/dynamicisland/island/model/IslandItem;->progressPointColors:[I

    .line 159
    :cond_56
    return-void
.end method

.method private bindSamsungSegments(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/Object;Ljava/lang/String;)V
    .registers 11

    .line 52
    const-string v0, "mProgressSegments"

    invoke-static {p2, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, [Ljava/lang/Object;

    if-nez v1, :cond_b

    .line 53
    return-void

    .line 55
    :cond_b
    invoke-static {p2, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ldev/android/dynamicisland/island/source/ProgressBinder;->bundlesOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 56
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 57
    return-void

    .line 59
    :cond_1a
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v2, v1, [I

    .line 60
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [F

    .line 61
    const/4 v4, 0x0

    :goto_27
    if-ge v4, v1, :cond_4c

    .line 62
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/Bundle;

    const-string v6, "android.ongoingActivityNoti.progressSegments.segmentColor"

    invoke-virtual {v5, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v5

    aput v5, v2, v4

    .line 63
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/Bundle;

    const-string v6, "android.ongoingActivityNoti.progressSegments.segmentStart"

    invoke-virtual {v5, v6}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    move-result v5

    invoke-static {v5}, Ldev/android/dynamicisland/island/source/ProgressBinder;->fraction(F)F

    move-result v5

    aput v5, v3, v4

    .line 61
    add-int/lit8 v4, v4, 0x1

    goto :goto_27

    .line 65
    :cond_4c
    iput-object v2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->progressSegmentColors:[I

    .line 66
    iput-object v3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->progressSegmentStarts:[F

    .line 67
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/ProgressBinder;->icons:Ldev/android/dynamicisland/island/source/IconLoader;

    const-string v1, "mProgressSegmentIcon"

    invoke-static {p2, v1}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/drawable/Icon;

    invoke-virtual {v0, p2, p3}, Ldev/android/dynamicisland/island/source/IconLoader;->load(Landroid/graphics/drawable/Icon;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p1, Ldev/android/dynamicisland/island/model/IslandItem;->progressThumb:Landroid/graphics/drawable/Drawable;

    .line 68
    return-void
.end method

.method private static bundlesOf(Ljava/lang/Object;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Landroid/os/Bundle;",
            ">;"
        }
    .end annotation

    .line 171
    instance-of v0, p0, [Ljava/lang/Object;

    if-eqz v0, :cond_b

    check-cast p0, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    goto :goto_16

    .line 172
    :cond_b
    instance-of v0, p0, Ljava/util/List;

    if-eqz v0, :cond_12

    check-cast p0, Ljava/util/List;

    goto :goto_16

    :cond_12
    invoke-static {}, Ljava/util/List;->of()Ljava/util/List;

    move-result-object p0

    .line 173
    :goto_16
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 174
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 175
    instance-of v2, v1, Landroid/os/Bundle;

    if-eqz v2, :cond_32

    .line 176
    check-cast v1, Landroid/os/Bundle;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 178
    :cond_32
    goto :goto_1f

    .line 179
    :cond_33
    return-object v0
.end method

.method private static varargs firstInt(Landroid/os/Bundle;I[Ljava/lang/String;)I
    .registers 7

    .line 184
    array-length v0, p2

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_14

    aget-object v2, p2, v1

    .line 185
    invoke-virtual {p0, v2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_11

    .line 186
    invoke-virtual {p0, v2, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 184
    :cond_11
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 189
    :cond_14
    return p1
.end method

.method static fraction(F)F
    .registers 2

    .line 193
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method static synthetic lambda$bindStyle$0(I)Z
    .registers 1

    .line 103
    if-eqz p0, :cond_4

    const/4 p0, 0x1

    goto :goto_5

    :cond_4
    const/4 p0, 0x0

    :goto_5
    return p0
.end method

.method private static segmentAt([FF)I
    .registers 5

    .line 134
    nop

    .line 135
    const/4 v0, 0x0

    move v1, v0

    :goto_3
    array-length v2, p0

    if-ge v0, v2, :cond_10

    .line 136
    aget v2, p0, v0

    cmpg-float v2, v2, p1

    if-gtz v2, :cond_d

    .line 137
    move v1, v0

    .line 135
    :cond_d
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 140
    :cond_10
    return v1
.end method

.method private traceOnce(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/os/Bundle;",
            ">;",
            "Ljava/util/List<",
            "Landroid/os/Bundle;",
            ">;)V"
        }
    .end annotation

    .line 163
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/ProgressBinder;->tracedPackages:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_57

    .line 164
    const/4 v0, 0x0

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/Bundle;

    invoke-virtual {p2}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 165
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1f

    const/4 p3, 0x0

    goto :goto_29

    :cond_1f
    invoke-interface {p3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/os/Bundle;

    invoke-virtual {p3}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object p3

    :goto_29
    invoke-static {p3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ProgressStyle from "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ": segment keys "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ", point keys "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 164
    invoke-static {p1}, Ldev/android/dynamicisland/xposed/XLog;->i(Ljava/lang/String;)V

    .line 167
    :cond_57
    return-void
.end method


# virtual methods
.method bindBar(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/Object;Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 9

    .line 34
    const-string v0, "mProgress"

    const/4 v1, -0x1

    invoke-static {p2, v0, v1}, Ldev/android/dynamicisland/xposed/Refl;->getInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v0

    .line 35
    const-string v1, "mProgressMax"

    const/4 v2, 0x0

    invoke-static {p2, v1, v2}, Ldev/android/dynamicisland/xposed/Refl;->getInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v1

    .line 36
    const-string v3, "mProgressIndeterminate"

    invoke-static {p2, v3, v2}, Ldev/android/dynamicisland/xposed/Refl;->getBool(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->progressIndeterminate:Z

    .line 37
    iget-boolean v3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->progressStyle:Z

    if-nez v3, :cond_1c

    if-gtz v1, :cond_28

    .line 39
    :cond_1c
    const-string v3, "android.progress"

    invoke-virtual {p3, v3, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 40
    const-string v3, "android.progressMax"

    invoke-virtual {p3, v3, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 42
    :cond_28
    if-ltz v0, :cond_3c

    iget-boolean p3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->progressIndeterminate:Z

    if-nez p3, :cond_3c

    .line 44
    int-to-float p3, v0

    if-lez v1, :cond_32

    goto :goto_34

    :cond_32
    const/16 v1, 0x64

    :goto_34
    int-to-float v0, v1

    div-float/2addr p3, v0

    invoke-static {p3}, Ldev/android/dynamicisland/island/source/ProgressBinder;->fraction(F)F

    move-result p3

    iput p3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    .line 46
    :cond_3c
    const-string p3, "mProgressColor"

    invoke-static {p2, p3, v2}, Ldev/android/dynamicisland/xposed/Refl;->getInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result p3

    iput p3, p1, Ldev/android/dynamicisland/island/model/IslandItem;->progressTrackColor:I

    .line 47
    invoke-direct {p0, p1, p2, p4}, Ldev/android/dynamicisland/island/source/ProgressBinder;->bindSamsungSegments(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    return-void
.end method

.method bindStyle(Ldev/android/dynamicisland/island/model/IslandItem;Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 23

    .line 75
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const-string v4, "android.progressSegments"

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ldev/android/dynamicisland/island/source/ProgressBinder;->bundlesOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 76
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_19

    .line 77
    return-void

    .line 79
    :cond_19
    const-string v5, "android.progressPoints"

    invoke-virtual {v2, v5}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Ldev/android/dynamicisland/island/source/ProgressBinder;->bundlesOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    .line 80
    invoke-direct {v0, v3, v4, v5}, Ldev/android/dynamicisland/island/source/ProgressBinder;->traceOnce(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 82
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    .line 83
    new-array v7, v6, [I

    .line 84
    new-array v8, v6, [J

    .line 85
    nop

    .line 86
    const/4 v11, 0x0

    move v12, v11

    const-wide/16 v13, 0x0

    :goto_33
    if-ge v12, v6, :cond_6a

    .line 87
    invoke-interface {v4, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/os/Bundle;

    const-wide/16 v16, 0x0

    const-string v9, "length"

    const-string v10, "lengthInt"

    filled-new-array {v9, v10}, [Ljava/lang/String;

    move-result-object v9

    invoke-static {v15, v11, v9}, Ldev/android/dynamicisland/island/source/ProgressBinder;->firstInt(Landroid/os/Bundle;I[Ljava/lang/String;)I

    move-result v9

    invoke-static {v11, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    int-to-long v9, v9

    aput-wide v9, v8, v12

    .line 88
    invoke-interface {v4, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/os/Bundle;

    const-string v10, "colorInt"

    const-string v15, "color"

    filled-new-array {v10, v15}, [Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v11, v10}, Ldev/android/dynamicisland/island/source/ProgressBinder;->firstInt(Landroid/os/Bundle;I[Ljava/lang/String;)I

    move-result v9

    aput v9, v7, v12

    .line 89
    aget-wide v9, v8, v12

    add-long/2addr v13, v9

    .line 86
    add-int/lit8 v12, v12, 0x1

    goto :goto_33

    .line 91
    :cond_6a
    const-wide/16 v16, 0x0

    cmp-long v4, v13, v16

    if-gtz v4, :cond_76

    .line 93
    const-wide/16 v9, 0x1

    invoke-static {v8, v9, v10}, Ljava/util/Arrays;->fill([JJ)V

    .line 94
    int-to-long v13, v6

    .line 96
    :cond_76
    new-array v4, v6, [F

    .line 97
    nop

    .line 98
    move v12, v11

    move-wide/from16 v9, v16

    :goto_7c
    if-ge v12, v6, :cond_8b

    .line 99
    long-to-float v15, v9

    long-to-float v11, v13

    div-float/2addr v15, v11

    aput v15, v4, v12

    .line 100
    aget-wide v17, v8, v12

    add-long v9, v9, v17

    .line 98
    add-int/lit8 v12, v12, 0x1

    const/4 v11, 0x0

    goto :goto_7c

    .line 103
    :cond_8b
    invoke-static {v7}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v6

    new-instance v8, Ldev/android/dynamicisland/island/source/ProgressBinder$0;

    invoke-direct {v8}, Ldev/android/dynamicisland/island/source/ProgressBinder$0;-><init>()V

    invoke-interface {v6, v8}, Ljava/util/stream/IntStream;->anyMatch(Ljava/util/function/IntPredicate;)Z

    move-result v6

    .line 104
    if-eqz v6, :cond_b0

    .line 105
    iput-object v7, v1, Ldev/android/dynamicisland/island/model/IslandItem;->progressSegmentColors:[I

    .line 106
    iput-object v4, v1, Ldev/android/dynamicisland/island/model/IslandItem;->progressSegmentStarts:[F

    .line 108
    const-string v8, "android.styledByProgress"

    invoke-virtual {v2, v8}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_a7

    .line 109
    goto :goto_a9

    :cond_a7
    const-string v8, "android.progressStyledByProgress"

    .line 110
    :goto_a9
    const/4 v9, 0x1

    invoke-virtual {v2, v8, v9}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    iput-boolean v8, v1, Ldev/android/dynamicisland/island/model/IslandItem;->progressStyledByProgress:Z

    .line 113
    :cond_b0
    const-string v8, "android.progress"

    const/4 v9, -0x1

    invoke-virtual {v2, v8, v9}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v8

    .line 114
    const-string v9, "android.progressMax"

    const/4 v10, 0x0

    invoke-virtual {v2, v9, v10}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v9

    .line 115
    if-ltz v8, :cond_d2

    iget-boolean v11, v1, Ldev/android/dynamicisland/island/model/IslandItem;->progressIndeterminate:Z

    if-nez v11, :cond_d2

    .line 116
    int-to-float v8, v8

    if-lez v9, :cond_c9

    int-to-long v11, v9

    goto :goto_ca

    :cond_c9
    move-wide v11, v13

    :goto_ca
    long-to-float v9, v11

    div-float/2addr v8, v9

    invoke-static {v8}, Ldev/android/dynamicisland/island/source/ProgressBinder;->fraction(F)F

    move-result v8

    iput v8, v1, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    .line 118
    :cond_d2
    if-eqz v6, :cond_ef

    .line 119
    iget v6, v1, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    const/4 v8, 0x0

    cmpl-float v6, v6, v8

    if-ltz v6, :cond_e2

    iget v6, v1, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    invoke-static {v4, v6}, Ldev/android/dynamicisland/island/source/ProgressBinder;->segmentAt([FF)I

    move-result v11

    goto :goto_e3

    :cond_e2
    move v11, v10

    .line 120
    :goto_e3
    aget v4, v7, v11

    if-eqz v4, :cond_ef

    .line 121
    aget v4, v7, v11

    invoke-static {v4}, Ldev/android/dynamicisland/island/graphics/Colors;->readableOnBlack(I)I

    move-result v4

    iput v4, v1, Ldev/android/dynamicisland/island/model/IslandItem;->accent:I

    .line 125
    :cond_ef
    invoke-static {v1, v5, v13, v14}, Ldev/android/dynamicisland/island/source/ProgressBinder;->bindPoints(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/util/List;J)V

    .line 126
    const-string v4, "android.progressTrackerIcon"

    const-class v5, Landroid/graphics/drawable/Icon;

    invoke-virtual {v2, v4, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/Icon;

    .line 127
    if-eqz v2, :cond_106

    .line 128
    iget-object v0, v0, Ldev/android/dynamicisland/island/source/ProgressBinder;->icons:Ldev/android/dynamicisland/island/source/IconLoader;

    invoke-virtual {v0, v2, v3}, Ldev/android/dynamicisland/island/source/IconLoader;->load(Landroid/graphics/drawable/Icon;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, v1, Ldev/android/dynamicisland/island/model/IslandItem;->progressThumb:Landroid/graphics/drawable/Drawable;

    .line 130
    :cond_106
    return-void
.end method
