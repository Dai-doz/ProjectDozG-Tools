.class public final enum Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;
.super Ljava/lang/Enum;
.source "GlyphIcon.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/island/graphics/GlyphIcon;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Kind"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

.field public static final enum BATTERY:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

.field public static final enum BATTERY_CHARGING:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

.field public static final enum BELL:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

.field public static final enum BELL_OFF:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

.field public static final enum CAMERA:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

.field public static final enum DOWNLOAD:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

.field public static final enum HEADPHONES:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

.field public static final enum HOTSPOT:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

.field public static final enum LOCATION:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

.field public static final enum MIC:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

.field public static final enum MOON:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

.field public static final enum PLANE:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

.field public static final enum POWER_SAVE:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

.field public static final enum ROTATE_LOCK:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

.field public static final enum SPEAKER:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

.field public static final enum TORCH:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

.field public static final enum VIBRATE:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;


# direct methods
.method private static synthetic $values()[Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;
    .registers 18

    .line 21
    sget-object v1, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->BATTERY:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    sget-object v2, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->BATTERY_CHARGING:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    sget-object v3, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->BELL:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    sget-object v4, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->BELL_OFF:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    sget-object v5, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->VIBRATE:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    sget-object v6, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->HEADPHONES:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    sget-object v7, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->CAMERA:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    sget-object v8, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->MIC:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    sget-object v9, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->LOCATION:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    sget-object v10, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->MOON:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    sget-object v11, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->PLANE:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    sget-object v12, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->TORCH:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    sget-object v13, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->HOTSPOT:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    sget-object v14, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->ROTATE_LOCK:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    sget-object v15, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->POWER_SAVE:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    sget-object v16, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->DOWNLOAD:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    sget-object v17, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->SPEAKER:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    filled-new-array/range {v1 .. v17}, [Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 21
    new-instance v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    const-string v1, "BATTERY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->BATTERY:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    new-instance v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    const-string v1, "BATTERY_CHARGING"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->BATTERY_CHARGING:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    new-instance v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    const-string v1, "BELL"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->BELL:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    new-instance v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    const-string v1, "BELL_OFF"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->BELL_OFF:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    new-instance v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    const-string v1, "VIBRATE"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->VIBRATE:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    new-instance v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    const-string v1, "HEADPHONES"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->HEADPHONES:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    new-instance v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    const-string v1, "CAMERA"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->CAMERA:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    new-instance v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    const-string v1, "MIC"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->MIC:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    new-instance v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    const-string v1, "LOCATION"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->LOCATION:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    new-instance v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    const-string v1, "MOON"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->MOON:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    new-instance v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    const-string v1, "PLANE"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->PLANE:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    new-instance v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    const-string v1, "TORCH"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->TORCH:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    new-instance v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    const-string v1, "HOTSPOT"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->HOTSPOT:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    new-instance v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    const-string v1, "ROTATE_LOCK"

    const/16 v2, 0xd

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->ROTATE_LOCK:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    new-instance v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    const-string v1, "POWER_SAVE"

    const/16 v2, 0xe

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->POWER_SAVE:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    new-instance v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    const-string v1, "DOWNLOAD"

    const/16 v2, 0xf

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->DOWNLOAD:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    new-instance v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    const-string v1, "SPEAKER"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->SPEAKER:Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    invoke-static {}, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->$values()[Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->$VALUES:[Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 21
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 21
    const-class v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    return-object p0
.end method

.method public static values()[Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;
    .registers 1

    .line 21
    sget-object v0, Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->$VALUES:[Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    invoke-virtual {v0}, [Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ldev/android/dynamicisland/island/graphics/GlyphIcon$Kind;

    return-object v0
.end method
