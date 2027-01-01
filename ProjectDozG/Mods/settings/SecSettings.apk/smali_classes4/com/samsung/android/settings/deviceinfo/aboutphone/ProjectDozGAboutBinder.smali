.class public final Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder;
.super Ljava/lang/Object;
.source "ProjectDozGAboutBinder.java"

# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bindIfEnabled(Landroid/view/View;)V
    .locals 1

    invoke-static {}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutUtils;->isColorOsStyleEnabled()Z

    move-result v0

    if-eqz v0, :ret

    invoke-static {p0}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder;->bind(Landroid/view/View;)V

    :ret
    return-void
.end method

.method public static bind(Landroid/view/View;)V
    .locals 7

    if-eqz p0, :ret

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :ret

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ro.projectdozg.version"

    invoke-static {v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :version_ok

    const-string v3, "ProjectDozG"

    :version_ok

    const-string v4, "projectdozg_about_version"

    invoke-static {p0, v1, v4, v2}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder;->findTextView(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    if-eqz v4, :after_version

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :after_version
    const-string v4, "rom_name_details"

    const-string v5, "string"

    invoke-virtual {v1, v4, v5, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    if-nez v4, :rom_name_fallback

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    goto :rom_name_ready

    :rom_name_fallback
    move-object v4, v3

    :rom_name_ready
    const-string v5, "projectdozg_about_rom"

    invoke-static {p0, v1, v5, v2}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder;->findTextView(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    if-eqz v5, :after_rom

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :after_rom
    const-string v3, "projectdozg_about_processor"

    invoke-static {p0, v1, v3, v2}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder;->findTextView(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    if-eqz v3, :after_processor

    invoke-static {}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder;->resolveProcessor()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :after_processor
    const-string v3, "device_name"

    invoke-static {p0, v1, v3, v2}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder;->findTextView(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    if-eqz v3, :start_loader

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :device_ready

    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :device_ready
    check-cast v4, Ljava/lang/CharSequence;

    const-string v3, "projectdozg_about_hero_name"

    invoke-static {p0, v1, v3, v2}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder;->findTextView(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    if-eqz v3, :start_loader

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :start_loader
    const/4 v3, 0x0

    invoke-static {p0, v0, v3}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder;->startTask(Landroid/view/View;Landroid/content/Context;I)V

    const/4 v3, 0x1

    invoke-static {p0, v0, v3}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder;->startTask(Landroid/view/View;Landroid/content/Context;I)V

    const/4 v3, 0x2

    invoke-static {p0, v0, v3}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder;->startTask(Landroid/view/View;Landroid/content/Context;I)V

    const/4 v3, 0x3

    invoke-static {p0, v0, v3}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder;->startTask(Landroid/view/View;Landroid/content/Context;I)V

    :ret
    return-void
.end method

.method public static findTextView(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    const-string v0, "id"

    invoke-virtual {p1, p2, v0, p3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    return-object v1
.end method

.method public static resolveProcessor()Ljava/lang/String;
    .locals 2

    sget-object v0, Landroid/os/Build;->SOC_MODEL:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cpu_hardware

    goto :cpu_found

    :cpu_hardware
    sget-object v0, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cpu_board

    goto :cpu_found

    :cpu_board
    sget-object v0, Landroid/os/Build;->BOARD:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cpu_prop_soc

    goto :cpu_found

    :cpu_prop_soc
    const-string v0, "ro.soc.model"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cpu_prop_board

    goto :cpu_found

    :cpu_prop_board
    const-string v0, "ro.board.platform"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cpu_prop_hw

    goto :cpu_found

    :cpu_prop_hw
    const-string v0, "ro.hardware"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cpu_prop_product

    goto :cpu_found

    :cpu_prop_product
    const-string v0, "ro.product.board"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cpu_unknown

    goto :cpu_found

    :cpu_unknown
    const-string v0, "-"

    :cpu_found
    const-string v1, "s5e8845"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cpu_normalized

    const-string v0, "Exynos 1480"

    :cpu_normalized
    return-object v0
.end method

.method public static startTask(Landroid/view/View;Landroid/content/Context;I)V
    .locals 2

    new-instance v0, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;

    invoke-direct {v0}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;-><init>()V

    iput-object p0, v0, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->view:Landroid/view/View;

    iput-object p1, v0, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->context:Landroid/content/Context;

    iput p2, v0, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder$Loader;->task:I

    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static storagePercent(Lcom/android/settingslib/deviceinfo/PrivateStorageInfo;)I
    .locals 8

    iget-wide v0, p0, Lcom/android/settingslib/deviceinfo/PrivateStorageInfo;->freeBytes:J

    iget-wide v2, p0, Lcom/android/settingslib/deviceinfo/PrivateStorageInfo;->totalBytes:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :zero

    sub-long v0, v2, v0

    const-wide/16 v4, 0x64

    mul-long/2addr v0, v4

    div-long/2addr v0, v2

    long-to-int v6, v0

    if-ltz v6, :zero

    const/16 v7, 0x64

    if-gt v6, v7, :cap

    return v6

    :cap
    return v7

    :zero
    const/4 v6, 0x0

    return v6
.end method

.method public static formatStorageSize(J)Ljava/lang/String;
    .locals 6

    const-wide/16 v0, 0x400

    cmp-long v2, p0, v0

    if-ltz v2, :bytes

    const-wide/32 v0, 0x100000

    cmp-long v2, p0, v0

    if-ltz v2, :kib

    const-wide/32 v0, 0x40000000

    cmp-long v2, p0, v0

    if-ltz v2, :mib

    const-wide v0, 0x10000000000L

    cmp-long v2, p0, v0

    if-ltz v2, :gib

    const-wide v0, 0x10000000000L

    const-wide v2, 0x80000000L

    const-string v4, " TB"

    goto :finish

    :gib
    const-wide/32 v0, 0x40000000

    const-wide/32 v2, 0x20000000

    const-string v4, " GB"

    goto :finish

    :mib
    const-wide/32 v0, 0x100000

    const-wide/32 v2, 0x80000

    const-string v4, " MB"

    goto :finish

    :kib
    const-wide/16 v0, 0x400

    const-wide/16 v2, 0x200

    const-string v4, " KB"

    goto :finish

    :bytes
    const-wide/16 v0, 0x1

    const-wide/16 v2, 0x0

    const-string v4, " B"

    :finish
    add-long/2addr p0, v2

    div-long/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    return-object v5
.end method

.method public static storageText(Landroid/content/Context;Lcom/android/settingslib/deviceinfo/PrivateStorageInfo;)Ljava/lang/String;
    .locals 8

    iget-wide v0, p1, Lcom/android/settingslib/deviceinfo/PrivateStorageInfo;->freeBytes:J

    iget-wide v2, p1, Lcom/android/settingslib/deviceinfo/PrivateStorageInfo;->totalBytes:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :null

    sub-long v0, v2, v0

    invoke-static {v0, v1}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder;->formatStorageSize(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v3}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBinder;->formatStorageSize(J)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " / "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :null
    const/4 v0, 0x0

    return-object v0
.end method
