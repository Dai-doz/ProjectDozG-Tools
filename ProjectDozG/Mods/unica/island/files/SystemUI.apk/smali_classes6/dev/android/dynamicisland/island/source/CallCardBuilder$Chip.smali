.class final enum Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;
.super Ljava/lang/Enum;
.source "CallCardBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/island/source/CallCardBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "Chip"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;

.field public static final enum APP_VISIBLE:Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;

.field public static final enum NONE:Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;

.field public static final enum SHOWN:Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;


# direct methods
.method private static synthetic $values()[Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;
    .registers 3

    .line 42
    sget-object v0, Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;->NONE:Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;

    sget-object v1, Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;->SHOWN:Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;

    sget-object v2, Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;->APP_VISIBLE:Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;

    filled-new-array {v0, v1, v2}, [Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 42
    new-instance v0, Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;->NONE:Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;

    new-instance v0, Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;

    const-string v1, "SHOWN"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;->SHOWN:Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;

    new-instance v0, Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;

    const-string v1, "APP_VISIBLE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;->APP_VISIBLE:Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;

    invoke-static {}, Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;->$values()[Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;->$VALUES:[Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;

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

    .line 42
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 42
    const-class v0, Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;

    return-object p0
.end method

.method public static values()[Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;
    .registers 1

    .line 42
    sget-object v0, Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;->$VALUES:[Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;

    invoke-virtual {v0}, [Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ldev/android/dynamicisland/island/source/CallCardBuilder$Chip;

    return-object v0
.end method
