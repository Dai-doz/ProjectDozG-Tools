.class public final enum Ldev/android/dynamicisland/island/model/IslandItem$Trailing;
.super Ljava/lang/Enum;
.source "IslandItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/island/model/IslandItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Trailing"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ldev/android/dynamicisland/island/model/IslandItem$Trailing;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

.field public static final enum CHRONOMETER:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

.field public static final enum NONE:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

.field public static final enum PROGRESS_RING:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

.field public static final enum TEXT:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

.field public static final enum WAVEFORM:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;


# direct methods
.method private static synthetic $values()[Ldev/android/dynamicisland/island/model/IslandItem$Trailing;
    .registers 5

    .line 198
    sget-object v0, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->NONE:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    sget-object v1, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->TEXT:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    sget-object v2, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->CHRONOMETER:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    sget-object v3, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->PROGRESS_RING:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    sget-object v4, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->WAVEFORM:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    filled-new-array {v0, v1, v2, v3, v4}, [Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 199
    new-instance v0, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->NONE:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 200
    new-instance v0, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    const-string v1, "TEXT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->TEXT:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 201
    new-instance v0, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    const-string v1, "CHRONOMETER"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->CHRONOMETER:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 202
    new-instance v0, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    const-string v1, "PROGRESS_RING"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->PROGRESS_RING:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 203
    new-instance v0, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    const-string v1, "WAVEFORM"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->WAVEFORM:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    .line 198
    invoke-static {}, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->$values()[Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->$VALUES:[Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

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

    .line 198
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ldev/android/dynamicisland/island/model/IslandItem$Trailing;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 198
    const-class v0, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    return-object p0
.end method

.method public static values()[Ldev/android/dynamicisland/island/model/IslandItem$Trailing;
    .registers 1

    .line 198
    sget-object v0, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->$VALUES:[Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    invoke-virtual {v0}, [Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    return-object v0
.end method
