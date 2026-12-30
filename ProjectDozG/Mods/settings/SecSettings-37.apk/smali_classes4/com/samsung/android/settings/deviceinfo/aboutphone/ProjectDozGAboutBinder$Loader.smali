.class public final Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;
.super Ljava/lang/Object;
.source "ProjectDozGAboutBinder.java"

# interfaces
.implements Ljava/lang/Runnable;

# instance fields
.field public background:Landroid/graphics/Bitmap;

.field public battery:Ljava/lang/String;

.field public context:Landroid/content/Context;

.field public done:Z

.field public progress:I

.field public ram:Ljava/lang/String;

.field public storage:Ljava/lang/String;

.field public task:I

.field public view:Landroid/view/View;

# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static applyBattery(Landroid/view/View;Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;)V
    .locals 5

    if-eqz p0, :ret

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :ret

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "projectdozg_about_battery"

    invoke-static {p0, v0, v2, v1}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder;->findTextView(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    if-eqz v2, :ret

    iget-object v3, p1, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->battery:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :battery_ready

    const-string v3, "-"

    :battery_ready
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :ret
    return-void
.end method

.method private static applyBackground(Landroid/view/View;Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;)V
    .locals 4

    if-eqz p0, :ret

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :ret

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "projectdozg_about_hero_image"

    const-string v3, "id"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    if-eqz v2, :ret

    iget-object v3, p1, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->background:Landroid/graphics/Bitmap;

    if-eqz v3, :ret

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :ret
    return-void
.end method

.method private static applyRam(Landroid/view/View;Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;)V
    .locals 5

    if-eqz p0, :ret

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :ret

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "projectdozg_about_ram"

    invoke-static {p0, v0, v2, v1}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder;->findTextView(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    if-eqz v2, :ret

    iget-object v3, p1, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->ram:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :ram_ready

    const-string v3, "-"

    :ram_ready
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :ret
    return-void
.end method

.method private static applyStorage(Landroid/view/View;Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;)V
    .locals 7

    if-eqz p0, :ret

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :ret

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "projectdozg_about_storage_value"

    invoke-static {p0, v0, v2, v1}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder;->findTextView(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    if-eqz v2, :after_storage_text

    iget-object v3, p1, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->storage:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :storage_ready

    const-string v3, "-"

    :storage_ready
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :after_storage_text
    const-string v2, "projectdozg_about_storage_bar"

    const-string v3, "id"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ProgressBar;

    if-eqz v2, :ret

    iget v3, p1, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->progress:I

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/widget/ProgressBar;->setProgress(I)V

    const/4 v4, 0x2

    new-array v4, v4, [I

    const/4 v5, 0x0

    const/4 v6, 0x0

    aput v6, v4, v5

    const/4 v5, 0x1

    aput v3, v4, v5

    const-string v5, "progress"

    invoke-static {v2, v5, v4}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Ljava/lang/String;[I)Landroid/animation/ObjectAnimator;

    move-result-object v2

    if-eqz v2, :ret

    new-instance v4, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v4}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v2, v4}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const-wide/16 v4, 0x258

    invoke-virtual {v2, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v4

    invoke-virtual {v2}, Landroid/animation/ObjectAnimator;->start()V

    :ret
    return-void
.end method

.method private static applyValues(Landroid/view/View;Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;)V
    .locals 2

    if-eqz p0, :ret

    if-eqz p1, :ret

    iget v0, p1, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->task:I

    if-eqz v0, :apply_storage

    const/4 v1, 0x1

    if-eq v0, v1, :apply_battery

    const/4 v1, 0x2

    if-eq v0, v1, :apply_background

    invoke-static {p0, p1}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->applyRam(Landroid/view/View;Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;)V

    return-void

    :apply_storage
    invoke-static {p0, p1}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->applyStorage(Landroid/view/View;Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;)V

    return-void

    :apply_battery
    invoke-static {p0, p1}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->applyBattery(Landroid/view/View;Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;)V

    return-void

    :apply_background
    invoke-static {p0, p1}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->applyBackground(Landroid/view/View;Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;)V

    :ret
    return-void
.end method

.method private loadBattery()V
    .locals 6

    :try_start_battery
    iget-object v0, p0, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->context:Landroid/content/Context;

    if-eqz v0, :after_battery

    new-instance v1, Lcom/samsung/android/settings/deviceinfo/batteryinfo/BatteryInfoCapacityPreferenceController;

    const-string v2, "projectdozg_about_battery"

    invoke-direct {v1, v0, v2}, Lcom/samsung/android/settings/deviceinfo/batteryinfo/BatteryInfoCapacityPreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/samsung/android/settings/deviceinfo/batteryinfo/BatteryInfoCapacityPreferenceController;->getBatteryCapacityByType(I)I

    move-result v2

    if-lez v2, :battery_try_rated

    goto :battery_have

    :battery_try_rated
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lcom/samsung/android/settings/deviceinfo/batteryinfo/BatteryInfoCapacityPreferenceController;->getBatteryCapacityByType(I)I

    move-result v2

    :battery_have
    if-lez v2, :after_battery

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v3, "device_info_battery_capacity_summary"

    const-string v4, "string"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {v0, v1, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->battery:Ljava/lang/String;

    :try_end_battery
    .catch Ljava/lang/Throwable; {:try_start_battery .. :try_end_battery} :after_battery

    :after_battery
    return-void
.end method

.method private loadBackground()V
    .locals 2

    :try_start_background
    iget-object v0, p0, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->context:Landroid/content/Context;

    if-eqz v0, :after_background

    invoke-static {v0}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBackgroundUtils;->decodeCustomBackground(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->background:Landroid/graphics/Bitmap;

    :try_end_background
    .catch Ljava/lang/Throwable; {:try_start_background .. :try_end_background} :after_background

    :after_background
    return-void
.end method

.method private loadRam()V
    .locals 6

    :try_start_ram
    iget-object v0, p0, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->context:Landroid/content/Context;

    if-eqz v0, :after_ram

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    if-eqz v1, :after_ram

    new-instance v2, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v2}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    invoke-virtual {v1, v2}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    iget-wide v3, v2, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    invoke-static {v0, v3, v4}, Landroid/text/format/Formatter;->formatShortFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->ram:Ljava/lang/String;

    :try_end_ram
    .catch Ljava/lang/Throwable; {:try_start_ram .. :try_end_ram} :after_ram

    :after_ram
    return-void
.end method

.method private loadStorage()V
    .locals 3

    :try_start_storage
    iget-object v0, p0, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->context:Landroid/content/Context;

    if-eqz v0, :after_storage

    const-string v1, "storage"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/storage/StorageManager;

    if-eqz v1, :after_storage

    new-instance v2, Lcom/android/settingslib/deviceinfo/StorageManagerVolumeProvider;

    invoke-direct {v2, v1}, Lcom/android/settingslib/deviceinfo/StorageManagerVolumeProvider;-><init>(Landroid/os/storage/StorageManager;)V

    invoke-static {v2}, Lcom/android/settingslib/deviceinfo/PrivateStorageInfo;->getPrivateStorageInfo(Lcom/android/settingslib/deviceinfo/StorageManagerVolumeProvider;)Lcom/android/settingslib/deviceinfo/PrivateStorageInfo;

    move-result-object v1

    if-eqz v1, :after_storage

    invoke-static {v0, v1}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder;->storageText(Landroid/content/Context;Lcom/android/settingslib/deviceinfo/PrivateStorageInfo;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->storage:Ljava/lang/String;

    invoke-static {v1}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder;->storagePercent(Lcom/android/settingslib/deviceinfo/PrivateStorageInfo;)I

    move-result v2

    iput v2, p0, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->progress:I

    :try_end_storage
    .catch Ljava/lang/Throwable; {:try_start_storage .. :try_end_storage} :after_storage

    :after_storage
    return-void
.end method

# virtual methods
.method public final run()V
    .locals 3

    iget-boolean v0, p0, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->done:Z

    if-eqz v0, :load

    iget-object v0, p0, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->view:Landroid/view/View;

    invoke-static {v0, p0}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->applyValues(Landroid/view/View;Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;)V

    return-void

    :load
    iget-object v0, p0, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->context:Landroid/content/Context;

    if-eqz v0, :post

    iget v1, p0, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->task:I

    if-eqz v1, :load_storage

    const/4 v2, 0x1

    if-eq v1, v2, :load_battery

    const/4 v2, 0x2

    if-eq v1, v2, :load_background

    invoke-direct {p0}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->loadRam()V

    goto :post

    :load_storage
    invoke-direct {p0}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->loadStorage()V

    goto :post

    :load_battery
    invoke-direct {p0}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->loadBattery()V

    goto :post

    :load_background
    invoke-direct {p0}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->loadBackground()V

    :post
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->done:Z

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
