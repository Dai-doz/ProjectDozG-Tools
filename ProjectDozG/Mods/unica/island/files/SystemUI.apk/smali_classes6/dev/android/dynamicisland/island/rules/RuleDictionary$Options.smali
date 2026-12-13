.class public final Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;
.super Ljava/lang/Object;
.source "RuleDictionary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/island/rules/RuleDictionary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Options"
.end annotation


# static fields
.field public static final NONE:Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;


# instance fields
.field public final accent:I

.field public final hideOriginal:Ljava/lang/Boolean;

.field public final name:Ljava/lang/String;

.field public final showProgress:Ljava/lang/Boolean;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 625
    new-instance v0, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, v1, v1, v1, v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;-><init>(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;I)V

    sput-object v0, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->NONE:Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;I)V
    .registers 5

    .line 633
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 634
    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->name:Ljava/lang/String;

    .line 635
    iput-object p2, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->showProgress:Ljava/lang/Boolean;

    .line 636
    iput-object p3, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->hideOriginal:Ljava/lang/Boolean;

    .line 637
    iput p4, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->accent:I

    .line 638
    return-void
.end method

.method static parse(Lorg/json/JSONObject;)Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;
    .registers 9

    .line 641
    const-string v0, "name"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 642
    nop

    .line 643
    const-string v2, "accent"

    invoke-virtual {p0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 644
    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_49

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v5, 0x7

    if-eq v2, v5, :cond_30

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v6, 0x9

    if-ne v2, v6, :cond_49

    .line 646
    :cond_30
    :try_start_30
    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    const/16 v6, 0x10

    invoke-static {v2, v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v6

    .line 647
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1
    :try_end_3e
    .catch Ljava/lang/NumberFormatException; {:try_start_30 .. :try_end_3e} :catch_48

    if-ne v1, v5, :cond_46

    const-wide v1, 0xff000000L

    or-long/2addr v6, v1

    :cond_46
    long-to-int v1, v6

    .line 650
    goto :goto_4a

    .line 648
    :catch_48
    move-exception v1

    .line 652
    :cond_49
    move v1, v4

    :goto_4a
    new-instance v2, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_54

    move-object v0, v6

    :cond_54
    const-string v5, "show_progress"

    invoke-virtual {p0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_65

    invoke-virtual {p0, v5, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    goto :goto_66

    :cond_65
    move-object v3, v6

    .line 653
    :goto_66
    const-string v5, "hide_original"

    invoke-virtual {p0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_76

    invoke-virtual {p0, v5, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    :cond_76
    invoke-direct {v2, v0, v3, v6, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;-><init>(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;I)V

    .line 652
    return-object v2
.end method


# virtual methods
.method mergedWith(Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;)Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;
    .registers 7

    .line 657
    new-instance v0, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;

    iget-object v1, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->name:Ljava/lang/String;

    if-eqz v1, :cond_9

    iget-object v1, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->name:Ljava/lang/String;

    goto :goto_b

    :cond_9
    iget-object v1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->name:Ljava/lang/String;

    .line 658
    :goto_b
    iget-object v2, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->showProgress:Ljava/lang/Boolean;

    if-eqz v2, :cond_12

    iget-object v2, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->showProgress:Ljava/lang/Boolean;

    goto :goto_14

    :cond_12
    iget-object v2, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->showProgress:Ljava/lang/Boolean;

    .line 659
    :goto_14
    iget-object v3, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->hideOriginal:Ljava/lang/Boolean;

    if-eqz v3, :cond_1b

    iget-object v3, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->hideOriginal:Ljava/lang/Boolean;

    goto :goto_1d

    :cond_1b
    iget-object v3, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->hideOriginal:Ljava/lang/Boolean;

    .line 660
    :goto_1d
    iget v4, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->accent:I

    if-eqz v4, :cond_24

    iget p1, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->accent:I

    goto :goto_26

    :cond_24
    iget p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->accent:I

    :goto_26
    invoke-direct {v0, v1, v2, v3, p1}, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;-><init>(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;I)V

    .line 657
    return-object v0
.end method
