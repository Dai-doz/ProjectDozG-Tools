.class public final Ldev/android/dynamicisland/island/graphics/Fonts;
.super Ljava/lang/Object;
.source "Fonts.java"


# static fields
.field private static final BOLD_FROM_WEIGHT:I = 0x258


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    return-void
.end method

.method public static key()Ljava/lang/Object;
    .registers 2

    .line 19
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const-string v1, "native_instance"

    invoke-static {v0, v1}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 20
    if-nez v0, :cond_c

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :cond_c
    return-object v0
.end method

.method public static of(I)Landroid/graphics/Typeface;
    .registers 3

    .line 25
    invoke-static {}, Ldev/android/dynamicisland/island/graphics/Fonts;->usesFlipFont()Z

    move-result v0

    if-nez v0, :cond_e

    .line 26
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0

    .line 28
    :cond_e
    const/16 v0, 0x258

    if-lt p0, v0, :cond_15

    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_17

    :cond_15
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_17
    return-object p0
.end method

.method private static usesFlipFont()Z
    .registers 3

    .line 32
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-class v1, Landroid/graphics/Typeface;

    const-string v2, "isFlipFontUsed"

    invoke-static {v1, v2}, Ldev/android/dynamicisland/xposed/Refl;->getStatic(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
