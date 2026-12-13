.class final Ldev/android/dynamicisland/settings/RuleWizard$Stage;
.super Ljava/lang/Object;
.source "RuleWizard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/settings/RuleWizard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Stage"
.end annotation


# instance fields
.field label:Ljava/lang/String;

.field pattern:Ljava/lang/String;

.field percentGroup:I


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    const-string v0, ""

    iput-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard$Stage;->label:Ljava/lang/String;

    .line 30
    iput-object v0, p0, Ldev/android/dynamicisland/settings/RuleWizard$Stage;->pattern:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Ldev/android/dynamicisland/settings/RuleWizard-IA;)V
    .registers 2

    invoke-direct {p0}, Ldev/android/dynamicisland/settings/RuleWizard$Stage;-><init>()V

    return-void
.end method
