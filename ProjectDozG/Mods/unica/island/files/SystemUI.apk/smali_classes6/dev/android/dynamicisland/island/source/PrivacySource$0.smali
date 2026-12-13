.class public final synthetic Ldev/android/dynamicisland/island/source/PrivacySource$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/app/AppOpsManager$OnOpActiveChangedListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/source/PrivacySource;"
    method = "onOp"
    proto = "(Ljava/lang/String;ILjava/lang/String;Z)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/source/PrivacySource;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/source/PrivacySource;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/source/PrivacySource$0;->f$0:Ldev/android/dynamicisland/island/source/PrivacySource;

    return-void
.end method


# virtual methods
.method public final onOpActiveChanged(Ljava/lang/String;ILjava/lang/String;Z)V
    .registers 6

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PrivacySource$0;->f$0:Ldev/android/dynamicisland/island/source/PrivacySource;

    invoke-static {v0, p1, p2, p3, p4}, Ldev/android/dynamicisland/island/source/PrivacySource;->$r8$lambda$SDc96BwH61a4u2wmXc8oeRloC4E(Ldev/android/dynamicisland/island/source/PrivacySource;Ljava/lang/String;ILjava/lang/String;Z)V

    return-void
.end method
