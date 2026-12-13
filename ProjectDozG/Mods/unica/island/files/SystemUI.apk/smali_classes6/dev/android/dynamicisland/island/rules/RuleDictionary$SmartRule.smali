.class public final Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;
.super Ljava/lang/Object;
.source "RuleDictionary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/island/rules/RuleDictionary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SmartRule"
.end annotation


# instance fields
.field public final cooldownMinutes:I

.field public final excludePatterns:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            ">;"
        }
    .end annotation
.end field

.field public final finalTtlMinutes:I

.field public final id:Ljava/lang/String;

.field public final maxStage:I

.field public final options:Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;

.field public final packageHints:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final signals:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;",
            ">;"
        }
    .end annotation
.end field

.field public final textTriggers:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final ttlMinutes:I


# direct methods
.method constructor <init>(Ljava/lang/String;ILjava/util/Set;Ljava/util/Set;Ljava/util/List;Ljava/util/List;IIILdev/android/dynamicisland/island/rules/RuleDictionary$Options;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            ">;",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;",
            ">;III",
            "Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;",
            ")V"
        }
    .end annotation

    .line 524
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 525
    iput-object p10, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->options:Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;

    .line 526
    iput p9, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->cooldownMinutes:I

    .line 527
    iput p7, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->ttlMinutes:I

    .line 528
    iput p8, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->finalTtlMinutes:I

    .line 529
    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->id:Ljava/lang/String;

    .line 530
    iput p2, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->maxStage:I

    .line 531
    iput-object p3, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->packageHints:Ljava/util/Set;

    .line 532
    iput-object p4, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->textTriggers:Ljava/util/Set;

    .line 533
    iput-object p5, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->excludePatterns:Ljava/util/List;

    .line 534
    iput-object p6, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->signals:Ljava/util/List;

    .line 535
    return-void
.end method

.method static synthetic lambda$mergedWith$0(Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;)I
    .registers 2

    .line 599
    iget p1, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;->stage:I

    iget p0, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;->stage:I

    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method


# virtual methods
.method public hidesOriginal()Z
    .registers 2

    .line 615
    iget-object v0, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->options:Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;

    iget-object v0, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->hideOriginal:Ljava/lang/Boolean;

    if-eqz v0, :cond_12

    iget-object v0, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->options:Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;

    iget-object v0, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->hideOriginal:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return v0
.end method

.method public isExcluded(Ljava/lang/String;)Z
    .registers 4

    .line 553
    iget-object v0, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->excludePatterns:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/rules/Rx;

    .line 554
    invoke-virtual {v1, p1}, Ldev/android/dynamicisland/island/rules/Rx;->matches(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 555
    const/4 p1, 0x1

    return p1

    .line 557
    :cond_1a
    goto :goto_6

    .line 558
    :cond_1b
    const/4 p1, 0x0

    return p1
.end method

.method public isRelevant(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 539
    iget-object v0, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->packageHints:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 540
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 541
    return v2

    .line 543
    :cond_1a
    goto :goto_6

    .line 544
    :cond_1b
    iget-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->textTriggers:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_21
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_35

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 545
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_34

    .line 546
    return v2

    .line 548
    :cond_34
    goto :goto_21

    .line 549
    :cond_35
    const/4 p1, 0x0

    return p1
.end method

.method mergedWith(Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;)Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;
    .registers 13

    .line 588
    new-instance v6, Ljava/util/ArrayList;

    iget-object v0, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->signals:Ljava/util/List;

    invoke-direct {v6, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 589
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 590
    iget-object v1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->signals:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_12
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, ":"

    if-eqz v2, :cond_41

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;

    .line 591
    iget v4, v2, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;->stage:I

    iget-object v2, v2, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;->pattern:Ldev/android/dynamicisland/island/rules/Rx;

    invoke-virtual {v2}, Ldev/android/dynamicisland/island/rules/Rx;->source()Ljava/lang/String;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 592
    goto :goto_12

    .line 593
    :cond_41
    iget-object v1, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->signals:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_47
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;

    .line 594
    iget v4, v2, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;->stage:I

    iget-object v5, v2, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;->pattern:Ldev/android/dynamicisland/island/rules/Rx;

    invoke-virtual {v5}, Ldev/android/dynamicisland/island/rules/Rx;->source()Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_79

    .line 595
    invoke-interface {v6, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 597
    :cond_79
    goto :goto_47

    .line 599
    :cond_7a
    new-instance v0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule$0;

    invoke-direct {v0}, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule$0;-><init>()V

    invoke-interface {v6, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 600
    new-instance v0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;

    iget-object v1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->id:Ljava/lang/String;

    iget v2, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->maxStage:I

    iget v3, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->maxStage:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget-object v3, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->packageHints:Ljava/util/Set;

    iget-object v4, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->packageHints:Ljava/util/Set;

    invoke-static {v3, v4}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->-$$Nest$smunion(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    iget-object v4, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->textTriggers:Ljava/util/Set;

    iget-object v5, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->textTriggers:Ljava/util/Set;

    .line 601
    invoke-static {v4, v5}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->-$$Nest$smunion(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v4

    iget-object v5, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->excludePatterns:Ljava/util/List;

    iget-object v7, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->excludePatterns:Ljava/util/List;

    invoke-static {v5, v7}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->-$$Nest$smunionPatterns(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    .line 602
    iget v7, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->ttlMinutes:I

    if-eqz v7, :cond_ad

    iget v7, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->ttlMinutes:I

    goto :goto_af

    :cond_ad
    iget v7, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->ttlMinutes:I

    .line 603
    :goto_af
    iget v8, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->finalTtlMinutes:I

    if-eqz v8, :cond_b6

    iget v8, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->finalTtlMinutes:I

    goto :goto_b8

    :cond_b6
    iget v8, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->finalTtlMinutes:I

    .line 604
    :goto_b8
    iget v9, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->cooldownMinutes:I

    if-eqz v9, :cond_bf

    iget v9, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->cooldownMinutes:I

    goto :goto_c1

    :cond_bf
    iget v9, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->cooldownMinutes:I

    :goto_c1
    iget-object v10, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->options:Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;

    iget-object p1, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->options:Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;

    .line 605
    invoke-virtual {v10, p1}, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->mergedWith(Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;)Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;

    move-result-object v10

    invoke-direct/range {v0 .. v10}, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;-><init>(Ljava/lang/String;ILjava/util/Set;Ljava/util/Set;Ljava/util/List;Ljava/util/List;IIILdev/android/dynamicisland/island/rules/RuleDictionary$Options;)V

    .line 600
    return-object v0
.end method

.method public read(Ljava/lang/String;)Ldev/android/dynamicisland/island/rules/RuleDictionary$Reading;
    .registers 5

    .line 569
    iget-object v0, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->signals:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;

    .line 570
    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;->pattern:Ldev/android/dynamicisland/island/rules/Rx;

    invoke-virtual {v2, p1}, Ldev/android/dynamicisland/island/rules/Rx;->find(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 571
    if-nez v2, :cond_1b

    .line 572
    goto :goto_6

    .line 574
    :cond_1b
    nop

    .line 575
    iget p1, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;->percentGroup:I

    if-lez p1, :cond_50

    iget p1, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;->percentGroup:I

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->groupCount()I

    move-result v0

    if-gt p1, v0, :cond_50

    iget p1, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;->percentGroup:I

    invoke-virtual {v2, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_50

    .line 577
    :try_start_30
    iget p1, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;->percentGroup:I

    invoke-virtual {v2, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x2c

    const/16 v2, 0x2e

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1

    const/high16 v0, 0x42c80000    # 100.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v2, 0x0

    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1
    :try_end_4d
    .catch Ljava/lang/NumberFormatException; {:try_start_30 .. :try_end_4d} :catch_4f

    div-float/2addr p1, v0

    .line 580
    goto :goto_52

    .line 578
    :catch_4f
    move-exception p1

    .line 582
    :cond_50
    const/high16 p1, -0x40800000    # -1.0f

    :goto_52
    new-instance v0, Ldev/android/dynamicisland/island/rules/RuleDictionary$Reading;

    iget v1, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;->stage:I

    invoke-direct {v0, v1, p1}, Ldev/android/dynamicisland/island/rules/RuleDictionary$Reading;-><init>(IF)V

    return-object v0

    .line 584
    :cond_5a
    const/4 p1, 0x0

    return-object p1
.end method

.method public showsProgress()Z
    .registers 2

    .line 610
    iget-object v0, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->options:Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;

    iget-object v0, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->showProgress:Ljava/lang/Boolean;

    if-eqz v0, :cond_13

    iget-object v0, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->options:Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;

    iget-object v0, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->showProgress:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 v0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 v0, 0x1

    :goto_14
    return v0
.end method

.method public stageOf(Ljava/lang/String;)I
    .registers 2

    .line 563
    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->read(Ljava/lang/String;)Ldev/android/dynamicisland/island/rules/RuleDictionary$Reading;

    move-result-object p1

    .line 564
    if-nez p1, :cond_8

    const/4 p1, -0x1

    goto :goto_a

    :cond_8
    iget p1, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$Reading;->stage:I

    :goto_a
    return p1
.end method
