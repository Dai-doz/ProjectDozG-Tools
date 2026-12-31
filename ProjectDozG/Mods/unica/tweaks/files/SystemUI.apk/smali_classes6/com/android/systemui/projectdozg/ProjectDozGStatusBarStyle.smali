.class public final Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;
.super Ljava/lang/Object;
.source "ProjectDozGStatusBarStyle.java"


# static fields
.field private static sAppContext:Landroid/content/Context;

.field private static sCachedStyle:I

.field private static sInitialized:Z

.field private static sIos27Available:Z

.field private static sReceiver:Lcom/android/systemui/projectdozg/ProjectDozGStatusBarReceiver;

.field private static sReceiverRegistered:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->sIos27Available:Z

    const/4 v0, 0x1

    sput v0, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->sCachedStyle:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static currentStyle(Landroid/content/Context;)I
    .locals 2

    sget-boolean v0, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->sInitialized:Z

    if-nez v0, :loaded

    invoke-static {p0}, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->reloadStyle(Landroid/content/Context;)V

    :loaded
    sget v0, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->sCachedStyle:I

    return v0
.end method

.method public static ensureReceiver(Landroid/content/Context;)V
    .locals 4

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :have_app

    move-object v0, p0

    :have_app
    sput-object v0, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->sAppContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->reloadStyle(Landroid/content/Context;)V

    sget-boolean v0, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->sReceiverRegistered:Z

    if-nez v0, :done

    :try_start_0
    new-instance v1, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarReceiver;

    invoke-direct {v1}, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarReceiver;-><init>()V

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.projectdozg.action.STATUS_BAR_STYLE_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v3, "com.projectdozg.action.RESTART_SYSTEMUI"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const/4 v3, 0x2

    invoke-virtual {p0, v1, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    sput-object v1, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->sReceiver:Lcom/android/systemui/projectdozg/ProjectDozGStatusBarReceiver;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->sReceiverRegistered:Z
    :try_end_0
    goto :done

    :catchall_0
    move-exception v1

    const-string v2, "ProjectDozGStatusBar"

    const-string v3, "registerReceiver failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :done
    return-void
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
.end method

.method public static getAppContext()Landroid/content/Context;
    .locals 1

    sget-object v0, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->sAppContext:Landroid/content/Context;

    return-object v0
.end method

.method public static isPixel(Landroid/content/Context;)Z
    .locals 2

    invoke-static {p0}, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->currentStyle(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :one_ui

    const/4 v0, 0x1

    return v0

    :one_ui
    const/4 v0, 0x0

    return v0
.end method

.method public static isPixelCached()Z
    .locals 2

    sget v0, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->sCachedStyle:I

    const/4 v1, 0x1

    if-ne v0, v1, :one_ui

    const/4 v0, 0x1

    return v0

    :one_ui
    const/4 v0, 0x0

    return v0
.end method

.method public static isIos27(Landroid/content/Context;)Z
    .locals 2

    invoke-static {p0}, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->currentStyle(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :false

    sget-boolean v0, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->sIos27Available:Z

    if-eqz v0, :false

    const/4 v0, 0x1

    return v0

    :false
    const/4 v0, 0x0

    return v0
.end method

.method public static isIos27Cached()Z
    .locals 2

    sget v0, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->sCachedStyle:I

    const/4 v1, 0x2

    if-ne v0, v1, :false

    sget-boolean v0, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->sIos27Available:Z

    if-eqz v0, :false

    const/4 v0, 0x1

    return v0

    :false
    const/4 v0, 0x0

    return v0
.end method

.method public static readStyle(Landroid/content/Context;)I
    .locals 4

    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "projectdozg_status_bar_style"

    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :style_zero

    const/4 v2, 0x2

    if-ne v1, v2, :invalid_style

    const/4 v0, 0x2

    goto :try_end_0

    :style_zero
    const/4 v0, 0x0

    goto :try_end_0

    :invalid_style
    const/4 v0, 0x1

    :try_end_0
    return v0

    :catchall_0
    move-exception v1

    const-string v2, "ProjectDozGStatusBar"

    const-string v3, "readStyle failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x1

    return v0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
.end method

.method public static reloadStyle(Landroid/content/Context;)V
    .locals 2

    invoke-static {p0}, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->readStyle(Landroid/content/Context;)I

    move-result v0

    sput v0, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->sCachedStyle:I

    invoke-static {p0}, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->probeIos27(Landroid/content/Context;)Z

    move-result v0

    sput-boolean v0, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->sIos27Available:Z

    const/4 v0, 0x1

    sput-boolean v0, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->sInitialized:Z

    return-void
.end method

.method private static probeIos27(Landroid/content/Context;)Z
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    if-eqz p0, :use_saved_context

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :use_passed_context

    goto :have_context

    :use_passed_context
    move-object v1, p0

    goto :have_context

    :use_saved_context
    sget-object v1, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->sAppContext:Landroid/content/Context;

    :have_context
    if-eqz v1, :done

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    if-eqz v2, :done

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v3, "projectdozg_ios27_blank"

    const-string v4, "drawable"

    invoke-virtual {v2, v3, v4, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :done

    const/4 v0, 0x1
    :try_end_0
    goto :done

    :catchall_0
    move-exception v1

    const-string v2, "ProjectDozGStatusBar"

    const-string v3, "ios27 probe failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    :done
    return v0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
.end method

.method public static resolveBinderIcon(Landroid/widget/ImageView;Lcom/android/systemui/common/shared/model/Icon;)Landroid/graphics/drawable/Drawable;
    .locals 4

    :try_start_0
    if-eqz p0, :null_result

    if-eqz p1, :null_result

    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v1, p1, Lcom/android/systemui/common/shared/model/Icon$Resource;

    if-eqz v1, :null_result

    check-cast p1, Lcom/android/systemui/common/shared/model/Icon$Resource;

    iget v1, p1, Lcom/android/systemui/common/shared/model/Icon$Resource;->resId:I

    invoke-static {v0, v1}, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->resolvePixelDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0

    :null_result
    const/4 v0, 0x0

    return-object v0
    :try_end_0

    :catchall_0
    move-exception v0

    const-string v1, "ProjectDozGStatusBar"

    const-string v2, "resolveBinderIcon failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return-object v0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
.end method

.method public static resolvePixelDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    .locals 6

    :try_start_0
    if-eqz p0, :null_result

    invoke-static {p0}, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->isPixel(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :check_ios27

    const/4 v5, 0x0

    goto :style_ready

    :check_ios27
    invoke-static {p0}, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->isIos27(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :null_result

    const/4 v5, 0x1

    :style_ready
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v2

    if-nez v5, :ios27_map

    invoke-static {v2}, Lcom/android/systemui/projectdozg/ProjectDozGIconMap;->lookup(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :mapped

    :ios27_map
    invoke-static {v2}, Lcom/android/systemui/projectdozg/ProjectDozGIconMap;->lookupIos27(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :mapped
    if-eqz v3, :null_result

    const-string v0, "drawable"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v0, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :null_result

    invoke-virtual {p0, v2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0

    :null_result
    const/4 v0, 0x0

    return-object v0
    :try_end_0

    :catchall_0
    move-exception v0

    const-string v1, "ProjectDozGStatusBar"

    const-string v2, "resolvePixelDrawable failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return-object v0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
.end method

.method public static resolveStatusBarIcon(Landroid/content/Context;Lcom/android/internal/statusbar/StatusBarIcon;)Landroid/graphics/drawable/Drawable;
    .locals 3

    :try_start_0
    if-eqz p1, :null_result

    iget-object v0, p1, Lcom/android/internal/statusbar/StatusBarIcon;->icon:Landroid/graphics/drawable/Icon;

    if-eqz v0, :null_result

    invoke-virtual {v0}, Landroid/graphics/drawable/Icon;->getType()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :null_result

    invoke-virtual {v0}, Landroid/graphics/drawable/Icon;->getResId()I

    move-result v1

    invoke-static {p0, v1}, Lcom/android/systemui/projectdozg/ProjectDozGStatusBarStyle;->resolvePixelDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0

    :null_result
    const/4 v0, 0x0

    return-object v0
    :try_end_0

    :catchall_0
    move-exception v0

    const-string v1, "ProjectDozGStatusBar"

    const-string v2, "resolveStatusBarIcon failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return-object v0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
.end method
