.class final Ldev/android/dynamicisland/island/source/OaActivity;
.super Ljava/lang/Object;
.source "OaActivity.java"


# static fields
.field private static final FIRST_NOWBAR_STYLE:I = 0x2


# instance fields
.field final data:Ljava/lang/Object;

.field final entry:Ljava/lang/Object;

.field final key:Ljava/lang/String;

.field final notification:Landroid/app/Notification;

.field final pendingIntent:Landroid/app/PendingIntent;

.field final pkg:Ljava/lang/String;

.field final sbn:Landroid/service/notification/StatusBarNotification;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .registers 4

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/OaActivity;->data:Ljava/lang/Object;

    .line 29
    const-string v0, "mNotiID"

    invoke-static {p1, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/OaActivity;->key:Ljava/lang/String;

    .line 30
    const-string v0, "mPackageName"

    invoke-static {p1, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/OaActivity;->pkg:Ljava/lang/String;

    .line 31
    const-string v0, "mPendingIntent"

    invoke-static {p1, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/PendingIntent;

    iput-object v0, p0, Ldev/android/dynamicisland/island/source/OaActivity;->pendingIntent:Landroid/app/PendingIntent;

    .line 32
    const-string v0, "mNotificationEntry"

    invoke-static {p1, v0}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Ldev/android/dynamicisland/island/source/OaActivity;->entry:Ljava/lang/Object;

    .line 33
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/OaActivity;->entry:Ljava/lang/Object;

    const/4 v0, 0x0

    if-nez p1, :cond_32

    move-object p1, v0

    goto :goto_3c

    :cond_32
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/OaActivity;->entry:Ljava/lang/Object;

    const-string v1, "mSbn"

    invoke-static {p1, v1}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/service/notification/StatusBarNotification;

    :goto_3c
    iput-object p1, p0, Ldev/android/dynamicisland/island/source/OaActivity;->sbn:Landroid/service/notification/StatusBarNotification;

    .line 34
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/OaActivity;->sbn:Landroid/service/notification/StatusBarNotification;

    if-nez p1, :cond_43

    goto :goto_49

    :cond_43
    iget-object p1, p0, Ldev/android/dynamicisland/island/source/OaActivity;->sbn:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v0

    :goto_49
    iput-object v0, p0, Ldev/android/dynamicisland/island/source/OaActivity;->notification:Landroid/app/Notification;

    .line 35
    return-void
.end method

.method static isProgressStyle(Landroid/app/Notification;)Z
    .registers 4

    .line 105
    if-eqz p0, :cond_22

    const-string v0, "$ProgressStyle"

    invoke-static {p0, v0}, Ldev/android/dynamicisland/island/source/OaActivity;->templateEndsWith(Landroid/app/Notification;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_20

    iget-object v1, p0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 106
    const-string v2, "androidx.core.app.extra.COMPAT_TEMPLATE"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_22

    iget-object p0, p0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 107
    invoke-virtual {p0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_22

    :cond_20
    const/4 p0, 0x1

    goto :goto_23

    :cond_22
    const/4 p0, 0x0

    .line 105
    :goto_23
    return p0
.end method

.method static styleOf(Landroid/app/Notification;)I
    .registers 3

    .line 87
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 88
    return v0

    .line 90
    :cond_4
    iget-object p0, p0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v1, "android.ongoingActivityNoti.style"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 91
    instance-of v1, p0, Ljava/lang/Number;

    if-eqz v1, :cond_17

    .line 92
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    .line 94
    :cond_17
    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_28

    .line 96
    :try_start_1b
    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_25
    .catch Ljava/lang/NumberFormatException; {:try_start_1b .. :try_end_25} :catch_26

    return p0

    .line 97
    :catch_26
    move-exception p0

    .line 98
    return v0

    .line 101
    :cond_28
    return v0
.end method

.method private static templateEndsWith(Landroid/app/Notification;Ljava/lang/String;)Z
    .registers 3

    .line 111
    iget-object p0, p0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v0, "android.template"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 112
    if-eqz p0, :cond_12

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method


# virtual methods
.method isCallStyle()Z
    .registers 3

    .line 51
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaActivity;->notification:Landroid/app/Notification;

    if-eqz v0, :cond_10

    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaActivity;->notification:Landroid/app/Notification;

    const-string v1, "$CallStyle"

    invoke-static {v0, v1}, Ldev/android/dynamicisland/island/source/OaActivity;->templateEndsWith(Landroid/app/Notification;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method isDemoted()Z
    .registers 5

    .line 56
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaActivity;->entry:Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 57
    return v1

    .line 59
    :cond_6
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaActivity;->entry:Ljava/lang/Object;

    const-string v2, "isPromotedState"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {v0, v2, v3}, Ldev/android/dynamicisland/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 60
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v2, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_28

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v2, p0, Ldev/android/dynamicisland/island/source/OaActivity;->entry:Ljava/lang/Object;

    const-string v3, "mIsBindCutOff"

    invoke-static {v2, v3}, Ldev/android/dynamicisland/xposed/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_29

    :cond_28
    const/4 v1, 0x1

    :cond_29
    return v1
.end method

.method isGroupSummary()Z
    .registers 2

    .line 42
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaActivity;->notification:Landroid/app/Notification;

    if-eqz v0, :cond_e

    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaActivity;->notification:Landroid/app/Notification;

    iget v0, v0, Landroid/app/Notification;->flags:I

    and-int/lit16 v0, v0, 0x200

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method isMedia()Z
    .registers 4

    .line 38
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaActivity;->data:Ljava/lang/Object;

    const-string v1, "mIsMediaOngoingData"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Ldev/android/dynamicisland/xposed/Refl;->getBool(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method isNowBarStyle()Z
    .registers 5

    .line 47
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaActivity;->notification:Landroid/app/Notification;

    invoke-static {v0}, Ldev/android/dynamicisland/island/source/OaActivity;->styleOf(Landroid/app/Notification;)I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_14

    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaActivity;->data:Ljava/lang/Object;

    const-string v2, "mStyle"

    const/4 v3, 0x0

    invoke-static {v0, v2, v3}, Ldev/android/dynamicisland/xposed/Refl;->getInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v0

    if-lt v0, v1, :cond_15

    :cond_14
    const/4 v3, 0x1

    :cond_15
    return v3
.end method

.method targetPackage()Ljava/lang/String;
    .registers 4

    .line 65
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaActivity;->pendingIntent:Landroid/app/PendingIntent;

    if-nez v0, :cond_6

    .line 66
    const/4 v0, 0x0

    return-object v0

    .line 69
    :cond_6
    :try_start_6
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaActivity;->pendingIntent:Landroid/app/PendingIntent;

    const-string v1, "getIntent"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Ldev/android/dynamicisland/xposed/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 70
    instance-of v1, v0, Landroid/content/Intent;

    if-eqz v1, :cond_33

    .line 71
    move-object v1, v0

    check-cast v1, Landroid/content/Intent;

    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v1

    .line 72
    if-eqz v1, :cond_23

    .line 73
    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 75
    :cond_23
    move-object v1, v0

    check-cast v1, Landroid/content/Intent;

    invoke-virtual {v1}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_33

    .line 76
    check-cast v0, Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v0
    :try_end_32
    .catchall {:try_start_6 .. :try_end_32} :catchall_34

    return-object v0

    .line 81
    :cond_33
    goto :goto_35

    .line 79
    :catchall_34
    move-exception v0

    .line 82
    :goto_35
    iget-object v0, p0, Ldev/android/dynamicisland/island/source/OaActivity;->pendingIntent:Landroid/app/PendingIntent;

    invoke-virtual {v0}, Landroid/app/PendingIntent;->getCreatorPackage()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
