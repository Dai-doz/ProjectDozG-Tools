.class final enum Ldev/android/dynamicisland/island/view/TouchController$Axis;
.super Ljava/lang/Enum;
.source "TouchController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/android/dynamicisland/island/view/TouchController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "Axis"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ldev/android/dynamicisland/island/view/TouchController$Axis;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Ldev/android/dynamicisland/island/view/TouchController$Axis;

.field public static final enum HORIZONTAL:Ldev/android/dynamicisland/island/view/TouchController$Axis;

.field public static final enum UNDECIDED:Ldev/android/dynamicisland/island/view/TouchController$Axis;

.field public static final enum VERTICAL:Ldev/android/dynamicisland/island/view/TouchController$Axis;


# direct methods
.method private static synthetic $values()[Ldev/android/dynamicisland/island/view/TouchController$Axis;
    .registers 3

    .line 32
    sget-object v0, Ldev/android/dynamicisland/island/view/TouchController$Axis;->UNDECIDED:Ldev/android/dynamicisland/island/view/TouchController$Axis;

    sget-object v1, Ldev/android/dynamicisland/island/view/TouchController$Axis;->HORIZONTAL:Ldev/android/dynamicisland/island/view/TouchController$Axis;

    sget-object v2, Ldev/android/dynamicisland/island/view/TouchController$Axis;->VERTICAL:Ldev/android/dynamicisland/island/view/TouchController$Axis;

    filled-new-array {v0, v1, v2}, [Ldev/android/dynamicisland/island/view/TouchController$Axis;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 32
    new-instance v0, Ldev/android/dynamicisland/island/view/TouchController$Axis;

    const-string v1, "UNDECIDED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/view/TouchController$Axis;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/view/TouchController$Axis;->UNDECIDED:Ldev/android/dynamicisland/island/view/TouchController$Axis;

    new-instance v0, Ldev/android/dynamicisland/island/view/TouchController$Axis;

    const-string v1, "HORIZONTAL"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/view/TouchController$Axis;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/view/TouchController$Axis;->HORIZONTAL:Ldev/android/dynamicisland/island/view/TouchController$Axis;

    new-instance v0, Ldev/android/dynamicisland/island/view/TouchController$Axis;

    const-string v1, "VERTICAL"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Ldev/android/dynamicisland/island/view/TouchController$Axis;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ldev/android/dynamicisland/island/view/TouchController$Axis;->VERTICAL:Ldev/android/dynamicisland/island/view/TouchController$Axis;

    invoke-static {}, Ldev/android/dynamicisland/island/view/TouchController$Axis;->$values()[Ldev/android/dynamicisland/island/view/TouchController$Axis;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/view/TouchController$Axis;->$VALUES:[Ldev/android/dynamicisland/island/view/TouchController$Axis;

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

    .line 32
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ldev/android/dynamicisland/island/view/TouchController$Axis;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 32
    const-class v0, Ldev/android/dynamicisland/island/view/TouchController$Axis;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ldev/android/dynamicisland/island/view/TouchController$Axis;

    return-object p0
.end method

.method public static values()[Ldev/android/dynamicisland/island/view/TouchController$Axis;
    .registers 1

    .line 32
    sget-object v0, Ldev/android/dynamicisland/island/view/TouchController$Axis;->$VALUES:[Ldev/android/dynamicisland/island/view/TouchController$Axis;

    invoke-virtual {v0}, [Ldev/android/dynamicisland/island/view/TouchController$Axis;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ldev/android/dynamicisland/island/view/TouchController$Axis;

    return-object v0
.end method
