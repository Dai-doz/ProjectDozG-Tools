.class final Ldev/android/dynamicisland/island/source/PrivacySource$Use;
.super Ljava/lang/Object;
.source "PrivacySource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/island/source/PrivacySource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Use"
.end annotation


# instance fields
.field active:Z

.field lastActive:J

.field noted:Z

.field final op:Ljava/lang/String;

.field final pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/PrivacySource$Use;->op:Ljava/lang/String;

    .line 58
    iput-object p2, p0, Ldev/android/dynamicisland/island/source/PrivacySource$Use;->pkg:Ljava/lang/String;

    .line 59
    return-void
.end method
