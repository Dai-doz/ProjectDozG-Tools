.class public final synthetic Ldev/android/dynamicisland/island/source/PrivacySource$2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/source/PrivacySource;"
    method = "lambda$start$1"
    proto = "(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/source/PrivacySource;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/source/PrivacySource;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/source/PrivacySource$2;->f$0:Ldev/android/dynamicisland/island/source/PrivacySource;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PrivacySource$2;->f$0:Ldev/android/dynamicisland/island/source/PrivacySource;

    invoke-static {v0, p1, p2, p3}, Ldev/android/dynamicisland/island/source/PrivacySource;->$r8$lambda$dTgyflTE8OXBwOzuyAJJGDhu9Ls(Ldev/android/dynamicisland/island/source/PrivacySource;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
