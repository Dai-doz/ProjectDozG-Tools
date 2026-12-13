.class public final Ldev/android/dynamicisland/island/source/OutputSource$Output;
.super Ljava/lang/Object;
.source "OutputSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/island/source/OutputSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Output"
.end annotation


# instance fields
.field final battery:I

.field final icon:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

.field final name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;I)V
    .registers 4

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/OutputSource$Output;->name:Ljava/lang/String;

    .line 41
    iput-object p2, p0, Ldev/android/dynamicisland/island/source/OutputSource$Output;->icon:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    .line 42
    iput p3, p0, Ldev/android/dynamicisland/island/source/OutputSource$Output;->battery:I

    .line 43
    return-void
.end method
