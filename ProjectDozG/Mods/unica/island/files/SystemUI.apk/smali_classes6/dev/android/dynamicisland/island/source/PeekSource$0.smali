.class public final synthetic Ldev/android/dynamicisland/island/source/PeekSource$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Ldev/android/dynamicisland/island/source/PeekSource;"
    method = "lambda$otpItem$0"
    proto = "(Ljava/lang/String;Landroid/service/notification/StatusBarNotification;Ldev/android/dynamicisland/island/detect/OtpDetector$Match;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ldev/android/dynamicisland/island/source/PeekSource;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/service/notification/StatusBarNotification;

.field public final synthetic f$3:Ldev/android/dynamicisland/island/detect/OtpDetector$Match;


# direct methods
.method public synthetic constructor <init>(Ldev/android/dynamicisland/island/source/PeekSource;Ljava/lang/String;Landroid/service/notification/StatusBarNotification;Ldev/android/dynamicisland/island/detect/OtpDetector$Match;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/android/dynamicisland/island/source/PeekSource$0;->f$0:Ldev/android/dynamicisland/island/source/PeekSource;

    iput-object p2, p0, Ldev/android/dynamicisland/island/source/PeekSource$0;->f$1:Ljava/lang/String;

    iput-object p3, p0, Ldev/android/dynamicisland/island/source/PeekSource$0;->f$2:Landroid/service/notification/StatusBarNotification;

    iput-object p4, p0, Ldev/android/dynamicisland/island/source/PeekSource$0;->f$3:Ldev/android/dynamicisland/island/detect/OtpDetector$Match;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/PeekSource$0;->f$0:Ldev/android/dynamicisland/island/source/PeekSource;

    iget-object v1, p0, Ldev/android/dynamicisland/island/source/PeekSource$0;->f$1:Ljava/lang/String;

    iget-object v2, p0, Ldev/android/dynamicisland/island/source/PeekSource$0;->f$2:Landroid/service/notification/StatusBarNotification;

    iget-object v3, p0, Ldev/android/dynamicisland/island/source/PeekSource$0;->f$3:Ldev/android/dynamicisland/island/detect/OtpDetector$Match;

    invoke-static {v0, v1, v2, v3}, Ldev/android/dynamicisland/island/source/PeekSource;->$r8$lambda$nvauNXIYDYpN0qSSLPOoCGzpXfA(Ldev/android/dynamicisland/island/source/PeekSource;Ljava/lang/String;Landroid/service/notification/StatusBarNotification;Ldev/android/dynamicisland/island/detect/OtpDetector$Match;)V

    return-void
.end method
