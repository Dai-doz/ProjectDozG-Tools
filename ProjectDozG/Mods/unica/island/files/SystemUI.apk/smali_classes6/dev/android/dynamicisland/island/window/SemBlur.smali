.class final Ldev/android/dynamicisland/island/window/SemBlur;
.super Ljava/lang/Object;
.source "SemBlur.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/island/window/SemBlur$Api;
    }
.end annotation


# static fields
.field private static final FEATURE_REAL_TIME_BLUR:Ljava/lang/String; = "SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_3D_SURFACE_TRANSITION_FLAG"

.field private static final SETTING_REDUCE_TRANSPARENCY:Ljava/lang/String; = "accessibility_reduce_transparency"

.field private static api:Ldev/android/dynamicisland/island/window/SemBlur$Api;

.field private static probed:Z


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    return-void
.end method

.method static apply(Landroid/view/View;IFI)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 99
    sget-object v0, Ldev/android/dynamicisland/island/window/SemBlur;->api:Ldev/android/dynamicisland/island/window/SemBlur$Api;

    iget-object v0, v0, Ldev/android/dynamicisland/island/window/SemBlur$Api;->newBuilder:Ljava/lang/reflect/Constructor;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 100
    sget-object v2, Ldev/android/dynamicisland/island/window/SemBlur;->api:Ldev/android/dynamicisland/island/window/SemBlur$Api;

    iget-object v2, v2, Ldev/android/dynamicisland/island/window/SemBlur$Api;->setRadius:Ljava/lang/reflect/Method;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, v0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    sget-object p1, Ldev/android/dynamicisland/island/window/SemBlur;->api:Ldev/android/dynamicisland/island/window/SemBlur$Api;

    iget-object p1, p1, Ldev/android/dynamicisland/island/window/SemBlur$Api;->setCornerRadius:Ljava/lang/reflect/Method;

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    sget-object p1, Ldev/android/dynamicisland/island/window/SemBlur;->api:Ldev/android/dynamicisland/island/window/SemBlur$Api;

    iget-object p1, p1, Ldev/android/dynamicisland/island/window/SemBlur$Api;->setColor:Ljava/lang/reflect/Method;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    sget-object p1, Ldev/android/dynamicisland/island/window/SemBlur;->api:Ldev/android/dynamicisland/island/window/SemBlur$Api;

    iget-object p1, p1, Ldev/android/dynamicisland/island/window/SemBlur$Api;->applyToView:Ljava/lang/reflect/Method;

    sget-object p2, Ldev/android/dynamicisland/island/window/SemBlur;->api:Ldev/android/dynamicisland/island/window/SemBlur$Api;

    iget-object p2, p2, Ldev/android/dynamicisland/island/window/SemBlur$Api;->build:Ljava/lang/reflect/Method;

    new-array p3, v1, [Ljava/lang/Object;

    invoke-virtual {p2, v0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    return-void
.end method

.method static clear(Landroid/view/View;)V
    .registers 3

    .line 109
    :try_start_0
    sget-object v0, Ldev/android/dynamicisland/island/window/SemBlur;->api:Ldev/android/dynamicisland/island/window/SemBlur$Api;

    iget-object v0, v0, Ldev/android/dynamicisland/island/window/SemBlur$Api;->applyToView:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_d

    .line 112
    goto :goto_e

    .line 110
    :catchall_d
    move-exception p0

    .line 113
    :goto_e
    return-void
.end method

.method static giveUp()V
    .registers 1

    .line 117
    const/4 v0, 0x0

    sput-object v0, Ldev/android/dynamicisland/island/window/SemBlur;->api:Ldev/android/dynamicisland/island/window/SemBlur$Api;

    .line 118
    return-void
.end method

.method static isSupported()Z
    .registers 6

    .line 42
    sget-boolean v0, Ldev/android/dynamicisland/island/window/SemBlur;->probed:Z

    const/4 v1, 0x1

    if-nez v0, :cond_54

    .line 43
    sput-boolean v1, Ldev/android/dynamicisland/island/window/SemBlur;->probed:Z

    .line 45
    const/4 v0, 0x0

    :try_start_8
    new-instance v2, Ldev/android/dynamicisland/island/window/SemBlur$Api;

    invoke-direct {v2}, Ldev/android/dynamicisland/island/window/SemBlur$Api;-><init>()V

    .line 46
    invoke-static {}, Ldev/android/dynamicisland/island/window/SemBlur;->unusableReason()Ljava/lang/String;

    move-result-object v3
    :try_end_11
    .catchall {:try_start_8 .. :try_end_11} :catchall_4c

    .line 47
    const-string v4, "blur"

    if-nez v3, :cond_1d

    .line 48
    :try_start_15
    sput-object v2, Ldev/android/dynamicisland/island/window/SemBlur;->api:Ldev/android/dynamicisland/island/window/SemBlur$Api;

    .line 49
    const-string v2, "real-time (SemBlurInfo)"

    invoke-static {v4, v2}, Ldev/android/dynamicisland/xposed/Diagnostics;->fact(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4b

    .line 51
    :cond_1d
    sput-object v0, Ldev/android/dynamicisland/island/window/SemBlur;->api:Ldev/android/dynamicisland/island/window/SemBlur$Api;

    .line 52
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "off: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Ldev/android/dynamicisland/xposed/Diagnostics;->fact(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "blur off: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldev/android/dynamicisland/xposed/XLog;->i(Ljava/lang/String;)V
    :try_end_4b
    .catchall {:try_start_15 .. :try_end_4b} :catchall_4c

    .line 58
    :goto_4b
    goto :goto_54

    .line 55
    :catchall_4c
    move-exception v2

    .line 56
    const-string v3, "SemBlurInfo unavailable"

    invoke-static {v3, v2}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 57
    sput-object v0, Ldev/android/dynamicisland/island/window/SemBlur;->api:Ldev/android/dynamicisland/island/window/SemBlur$Api;

    .line 60
    :cond_54
    :goto_54
    sget-object v0, Ldev/android/dynamicisland/island/window/SemBlur;->api:Ldev/android/dynamicisland/island/window/SemBlur$Api;

    if-eqz v0, :cond_59

    goto :goto_5a

    :cond_59
    const/4 v1, 0x0

    :goto_5a
    return v1
.end method

.method private static unusableReason()Ljava/lang/String;
    .registers 7

    .line 73
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_2
    const-string v2, "com.samsung.android.feature.SemFloatingFeature"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getInstance"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 74
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getBoolean"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v1

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const-string v4, "SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_3D_SURFACE_TRANSITION_FLAG"

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 75
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v3, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3c

    .line 76
    const-string v0, "this phone has no real-time blur (SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_3D_SURFACE_TRANSITION_FLAG=false)"
    :try_end_3b
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_3b} :catch_6f
    .catchall {:try_start_2 .. :try_end_3b} :catchall_3d

    return-object v0

    .line 82
    :cond_3c
    goto :goto_43

    .line 80
    :catchall_3d
    move-exception v2

    .line 81
    const-string v3, "blur feature check failed"

    invoke-static {v3, v2}, Ldev/android/dynamicisland/xposed/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 84
    :goto_43
    :try_start_43
    const-string v2, "android.app.ActivityThread"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "currentApplication"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 85
    instance-of v3, v2, Landroid/content/Context;

    if-eqz v3, :cond_6c

    .line 86
    check-cast v2, Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 87
    const-string v3, "accessibility_reduce_transparency"

    invoke-static {v2, v3, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_6c

    .line 88
    const-string v0, "\"reduce transparency\" is on in the accessibility settings"
    :try_end_6b
    .catchall {:try_start_43 .. :try_end_6b} :catchall_6d

    return-object v0

    .line 93
    :cond_6c
    goto :goto_6e

    .line 91
    :catchall_6d
    move-exception v1

    .line 94
    :goto_6e
    return-object v0

    .line 78
    :catch_6f
    move-exception v1

    .line 79
    return-object v0
.end method
