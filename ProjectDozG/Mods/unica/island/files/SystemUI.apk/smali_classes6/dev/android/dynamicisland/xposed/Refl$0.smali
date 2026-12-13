.class public final synthetic Ldev/android/dynamicisland/xposed/Refl$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/xposed/Refl;"
    method = "lambda$proxy$0"
    proto = "(Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;"
.end annotation


# instance fields
.field public final synthetic f$0:Ljava/lang/Class;

.field public final synthetic f$1:Ljava/lang/reflect/InvocationHandler;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/xposed/Refl$0;->f$0:Ljava/lang/Class;

    iput-object p2, p0, Ldev/android/dynamicisland/xposed/Refl$0;->f$1:Ljava/lang/reflect/InvocationHandler;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/xposed/Refl$0;->f$0:Ljava/lang/Class;

    iget-object v1, p0, Ldev/android/dynamicisland/xposed/Refl$0;->f$1:Ljava/lang/reflect/InvocationHandler;

    invoke-static {v0, v1, p1, p2, p3}, Ldev/android/dynamicisland/xposed/Refl;->lambda$proxy$0(Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
