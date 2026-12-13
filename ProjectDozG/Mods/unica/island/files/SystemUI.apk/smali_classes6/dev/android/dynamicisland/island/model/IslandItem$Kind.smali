.class public final enum Ldev/android/dynamicisland/island/model/IslandItem$Kind;
.super Ljava/lang/Enum;
.source "IslandItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/island/model/IslandItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Kind"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ldev/android/dynamicisland/island/model/IslandItem$Kind;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Ldev/android/dynamicisland/island/model/IslandItem$Kind;

.field public static final enum CALL:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

.field public static final enum CHARGING:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

.field public static final enum EVENT:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

.field public static final enum LIVE:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

.field public static final enum MEDIA:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

.field public static final enum NAVIGATION:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

.field public static final enum PEEK:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

.field public static final enum RECORDING:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

.field public static final enum TASK:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

.field public static final enum TIMER:Ldev/android/dynamicisland/island/model/IslandItem$Kind;


# instance fields
.field public final priority:I


# direct methods
.method private static synthetic $values()[Ldev/android/dynamicisland/island/model/IslandItem$Kind;
    .registers 10

    .line 207
    sget-object v0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->CALL:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    sget-object v1, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->PEEK:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    sget-object v2, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->NAVIGATION:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    sget-object v3, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->RECORDING:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    sget-object v4, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->TIMER:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    sget-object v5, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->EVENT:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    sget-object v6, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->LIVE:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    sget-object v7, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->TASK:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    sget-object v8, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->MEDIA:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    sget-object v9, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->CHARGING:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    filled-new-array/range {v0 .. v9}, [Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 208
    new-instance v0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    const/4 v1, 0x0

    const/16 v2, 0x64

    const-string v3, "CALL"

    invoke-direct {v0, v3, v1, v2}, Ldev/android/dynamicisland/island/model/IslandItem$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->CALL:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    .line 209
    new-instance v0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    const/4 v1, 0x1

    const/16 v2, 0x5f

    const-string v3, "PEEK"

    invoke-direct {v0, v3, v1, v2}, Ldev/android/dynamicisland/island/model/IslandItem$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->PEEK:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    .line 210
    new-instance v0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    const/4 v1, 0x2

    const/16 v2, 0x5a

    const-string v3, "NAVIGATION"

    invoke-direct {v0, v3, v1, v2}, Ldev/android/dynamicisland/island/model/IslandItem$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->NAVIGATION:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    .line 211
    new-instance v0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    const/4 v1, 0x3

    const/16 v2, 0x50

    const-string v3, "RECORDING"

    invoke-direct {v0, v3, v1, v2}, Ldev/android/dynamicisland/island/model/IslandItem$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->RECORDING:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    .line 212
    new-instance v0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    const/4 v1, 0x4

    const/16 v2, 0x46

    const-string v3, "TIMER"

    invoke-direct {v0, v3, v1, v2}, Ldev/android/dynamicisland/island/model/IslandItem$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->TIMER:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    .line 213
    new-instance v0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    const/4 v1, 0x5

    const/16 v2, 0x41

    const-string v3, "EVENT"

    invoke-direct {v0, v3, v1, v2}, Ldev/android/dynamicisland/island/model/IslandItem$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->EVENT:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    .line 214
    new-instance v0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    const/4 v1, 0x6

    const/16 v2, 0x3c

    const-string v3, "LIVE"

    invoke-direct {v0, v3, v1, v2}, Ldev/android/dynamicisland/island/model/IslandItem$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->LIVE:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    .line 215
    new-instance v0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    const/4 v1, 0x7

    const/16 v2, 0x37

    const-string v3, "TASK"

    invoke-direct {v0, v3, v1, v2}, Ldev/android/dynamicisland/island/model/IslandItem$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->TASK:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    .line 216
    new-instance v0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    const/16 v1, 0x8

    const/16 v2, 0x32

    const-string v3, "MEDIA"

    invoke-direct {v0, v3, v1, v2}, Ldev/android/dynamicisland/island/model/IslandItem$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->MEDIA:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    .line 217
    new-instance v0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    const/16 v1, 0x9

    const/16 v2, 0x28

    const-string v3, "CHARGING"

    invoke-direct {v0, v3, v1, v2}, Ldev/android/dynamicisland/island/model/IslandItem$Kind;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->CHARGING:Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    .line 207
    invoke-static {}, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->$values()[Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->$VALUES:[Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 221
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 222
    iput p3, p0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->priority:I

    .line 223
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ldev/android/dynamicisland/island/model/IslandItem$Kind;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 207
    const-class v0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    return-object p0
.end method

.method public static values()[Ldev/android/dynamicisland/island/model/IslandItem$Kind;
    .registers 1

    .line 207
    sget-object v0, Ldev/android/dynamicisland/island/model/IslandItem$Kind;->$VALUES:[Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    invoke-virtual {v0}, [Ldev/android/dynamicisland/island/model/IslandItem$Kind;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ldev/android/dynamicisland/island/model/IslandItem$Kind;

    return-object v0
.end method
