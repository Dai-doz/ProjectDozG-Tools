#!/usr/bin/env python3
import re
import sys

from smali_patcher import SmaliFile, find_smali


EYE_COMFORT_EAD = """    :cond_2
    iget-boolean v3, p0, Lcom/samsung/android/displaysolution/EyeComfortSolutionService;->mEnvironmentAdaptiveDisplaySupported:Z

    if-eqz v3, :unica_ead_update_night_dim

    iget-object v3, p0, Lcom/samsung/android/displaysolution/EyeComfortSolutionService;->mMdnieManager:Lcom/samsung/android/hardware/display/SemMdnieManager;

    if-eqz v3, :unica_ead_update_night_dim

    iget-boolean v4, p0, Lcom/samsung/android/displaysolution/EyeComfortSolutionService;->mColorOnPixelRatioSupported:Z

    const/16 v5, 0x65

    if-eqz v4, :unica_ead_cap_ready

    const/16 v5, 0x2f

    :unica_ead_cap_ready
    iget v4, p0, Lcom/samsung/android/displaysolution/EyeComfortSolutionService;->mBlfIndexEadOffset:I

    add-int/2addr v4, p1

    add-int/lit8 v4, v4, 0xb

    if-le v4, v5, :unica_ead_step_ready

    move v5, v4

    :unica_ead_step_ready
    invoke-virtual {v3, v5}, Lcom/samsung/android/hardware/display/SemMdnieManager;->setNightModeStep(I)Z

    int-to-double v7, p1

    mul-double/2addr v7, v15

    sub-double v7, v11, v7

    iget v4, p0, Lcom/samsung/android/displaysolution/EyeComfortSolutionService;->mBlfIndexEadOffset:I

    mul-int/lit8 v4, v4, 0x16

    int-to-double v9, v4

    sub-double v7, v7, v9

    double-to-int v7, v7

    invoke-virtual {v3, v7}, Lcom/samsung/android/hardware/display/SemMdnieManager;->setNightModeCct(I)Z

    invoke-virtual {v3, p2, v5}, Lcom/samsung/android/hardware/display/SemMdnieManager;->setNightMode(ZI)Z

    :unica_ead_update_night_dim
    invoke-virtual/range {p0 .. p1}, Lcom/samsung/android/displaysolution/EyeComfortSolutionService;->updateNightDimSettings(I)V"""


SETTINGS_OBSERVER_EAD = """    const-string p1, "EAD_ENABLED_URI onChange"

    invoke-static {v7, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/samsung/android/hardware/display/SemMdnieManagerService$SettingsObserver;->this$0:Lcom/samsung/android/hardware/display/SemMdnieManagerService;

    iget-boolean v0, p1, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mEnvironmentAdaptiveDisplaySupported:Z

    if-eqz v0, :unica_ead_obs_return

    iget-object v0, p1, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    const-string/jumbo p1, "ead_enabled"

    const/4 v0, 0x0

    const/4 v1, -0x2

    invoke-static {p2, p1, v0, v1}, Landroid/provider/Settings$System;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result p1

    iget-object p2, p0, Lcom/samsung/android/hardware/display/SemMdnieManagerService$SettingsObserver;->this$0:Lcom/samsung/android/hardware/display/SemMdnieManagerService;

    iget-boolean v0, p2, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mSupportAPmDNIe:Z

    if-eqz v0, :unica_ead_obs_ddi

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AP setEnvironmentAdaptiveDisplayMode : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "SemMdnieManagerService"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p2, p2, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mDisplayAiqeManager:Lcom/samsung/android/displayaiqe/DisplayAiqeManager;

    invoke-virtual {p2, p1}, Lcom/samsung/android/displayaiqe/DisplayAiqeManager;->setEnvironmentAdaptiveDisplayMode(I)Z

    goto :unica_ead_obs_refresh

    :unica_ead_obs_ddi
    const-string v0, "/sys/class/mdnie/mdnie/adaptive_mode"

    invoke-static {v0}, Lcom/android/server/BatteryService$$ExternalSyntheticOutline0;->m(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :unica_ead_obs_ddi1

    invoke-static {p1, v0}, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->sysfsWrite(ILjava/lang/String;)Z

    :unica_ead_obs_ddi1
    const-string v0, "/sys/class/mdnie/mdnie1/adaptive_mode"

    invoke-static {v0}, Lcom/android/server/BatteryService$$ExternalSyntheticOutline0;->m(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :unica_ead_obs_ddi2

    invoke-static {p1, v0}, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->sysfsWrite(ILjava/lang/String;)Z

    :unica_ead_obs_ddi2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DDI setEnvironmentAdaptiveDisplayMode : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "SemMdnieManagerService"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    :unica_ead_obs_refresh
    iget-object p2, p0, Lcom/samsung/android/hardware/display/SemMdnieManagerService$SettingsObserver;->this$0:Lcom/samsung/android/hardware/display/SemMdnieManagerService;

    invoke-static {p2}, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->-$$Nest$msetting_is_changed(Lcom/samsung/android/hardware/display/SemMdnieManagerService;)V

    :unica_ead_obs_return"""


SCREEN_WATCHING_EAD = """    :goto_0
    iget-object p1, p0, Lcom/samsung/android/hardware/display/SemMdnieManagerService$ScreenWatchingReceiver;->this$0:Lcom/samsung/android/hardware/display/SemMdnieManagerService;

    iget-boolean p1, p1, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mEnvironmentAdaptiveDisplaySupported:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/samsung/android/hardware/display/SemMdnieManagerService$ScreenWatchingReceiver;->this$0:Lcom/samsung/android/hardware/display/SemMdnieManagerService;

    iget-object p2, p1, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mDisplayAiqeManager:Lcom/samsung/android/displayaiqe/DisplayAiqeManager;

    iget-object p1, p1, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string/jumbo v3, "ead_enabled"

    const/4 v2, 0x0

    const/4 v4, -0x2

    invoke-static {p1, v3, v2, v4}, Landroid/provider/Settings$System;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result p1

    move v2, p1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v3, "AP setEnvironmentAdaptiveDisplayMode : "

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v3, "SemMdnieManagerService"

    invoke-static {v3, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p2, v2}, Lcom/samsung/android/displayaiqe/DisplayAiqeManager;->setEnvironmentAdaptiveDisplayMode(I)Z"""


SYSFS_ADAPTIVE_ARRAY = """.method public static sysfsWrite_AdaptiveArray(Ljava/lang/String;[I)V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    aget v1, p1, v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    aget v2, p1, v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x2

    aget p1, p1, v1

    invoke-static {v0, p1}, Lcom/android/server/am/ProcessList$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;I)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    :unica_ead_sysfs_try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :unica_ead_sysfs_try_end_0
    .catch Ljava/io/FileNotFoundException; {:unica_ead_sysfs_try_start_0 .. :unica_ead_sysfs_try_end_0} :unica_ead_sysfs_catch_2
    .catch Ljava/io/IOException; {:unica_ead_sysfs_try_start_0 .. :unica_ead_sysfs_try_end_0} :unica_ead_sysfs_catch_1

    :unica_ead_sysfs_try_start_1
    const-string/jumbo p0, "UTF-8"

    invoke-static {p0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :unica_ead_sysfs_try_end_1
    .catch Ljava/io/IOException; {:unica_ead_sysfs_try_start_1 .. :unica_ead_sysfs_try_end_1} :unica_ead_sysfs_catch_0

    return-void

    :unica_ead_sysfs_catch_0
    move-exception p0

    move-object v0, v1

    goto :unica_ead_sysfs_goto_0

    :unica_ead_sysfs_catch_1
    move-exception p0

    goto :unica_ead_sysfs_goto_0

    :unica_ead_sysfs_catch_2
    move-exception p0

    :unica_ead_sysfs_try_start_2
    invoke-virtual {p0}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :unica_ead_sysfs_try_end_2
    .catch Ljava/io/IOException; {:unica_ead_sysfs_try_start_2 .. :unica_ead_sysfs_try_end_2} :unica_ead_sysfs_catch_1

    goto :unica_ead_sysfs_goto_1

    :unica_ead_sysfs_goto_0
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :unica_ead_sysfs_try_start_3
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :unica_ead_sysfs_try_end_3
    .catch Ljava/lang/Exception; {:unica_ead_sysfs_try_start_3 .. :unica_ead_sysfs_try_end_3} :unica_ead_sysfs_catch_3

    goto :unica_ead_sysfs_goto_1

    :unica_ead_sysfs_catch_3
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :unica_ead_sysfs_goto_1
    return-void
.end method"""


EAD_MODE_BODY = """    .locals 2

    iget-boolean p1, p0, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mEnvironmentAdaptiveDisplaySupported:Z

    if-eqz p1, :unica_ead_mode_return

    iget-boolean p1, p0, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mSupportAPmDNIe:Z

    const-string v0, ")"

    const-string/jumbo v1, "SemMdnieManagerService"

    if-eqz p1, :unica_ead_mode_ddi

    iget-object p0, p0, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mDisplayAiqeManager:Lcom/samsung/android/displayaiqe/DisplayAiqeManager;

    invoke-virtual {p0, p2}, Lcom/samsung/android/displayaiqe/DisplayAiqeManager;->setEnvironmentAdaptiveDisplayLevel(I)Z

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "AP setEadMode : index("

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :unica_ead_mode_ddi
    const-string p0, "/sys/class/mdnie/mdnie/whiteRGB"

    invoke-static {p0}, Lcom/android/server/BatteryService$$ExternalSyntheticOutline0;->m(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :unica_ead_mode_return

    invoke-static {p0, p3}, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->sysfsWrite_AdaptiveArray(Ljava/lang/String;[I)V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "DDI setEadMode : arr("

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    aget p1, p3, p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p2, 0x1

    aget p2, p3, p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p1, 0x2

    aget p1, p3, p1

    invoke-static {p1, v0, v1, p0}, Lcom/android/server/CustomizedBinderCallsStatsInternal$$ExternalSyntheticOutline0;->m(ILjava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    :unica_ead_mode_return
    return-void"""


EAD_MODE_SUB_BODY = """    .locals 2

    iget-boolean p1, p0, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mEnvironmentAdaptiveDisplaySupported:Z

    if-eqz p1, :unica_ead_sub_return

    iget-boolean p0, p0, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mSupportAPmDNIe:Z

    const-string p1, ")"

    const-string/jumbo v0, "SemMdnieManagerService"

    if-eqz p0, :unica_ead_sub_ddi

    const-string p0, "AP setEadModeSub : index("

    invoke-static {p2, p0, p1, v0}, Lcom/android/server/BootReceiver$$ExternalSyntheticOutline0;->m(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :unica_ead_sub_ddi
    const-string p0, "/sys/class/mdnie/mdnie1/whiteRGB"

    invoke-static {p0}, Lcom/android/server/BatteryService$$ExternalSyntheticOutline0;->m(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :unica_ead_sub_return

    invoke-static {p0, p3}, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->sysfsWrite_AdaptiveArray(Ljava/lang/String;[I)V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "DDI setEadModeSub : arr("

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 p2, 0x0

    aget p2, p3, p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ","

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    aget v1, p3, v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p2, 0x2

    aget p2, p3, p2

    invoke-static {p2, p1, v0, p0}, Lcom/android/server/CustomizedBinderCallsStatsInternal$$ExternalSyntheticOutline0;->m(ILjava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    :unica_ead_sub_return
    return-void"""


WHITE_RGB_BODY = """    .locals 7

    const-string/jumbo v0, "setWhiteRGB("

    const-string v1, ","

    invoke-static {p1, p2, v0, v1, v1}, Lcom/android/internal/util/jobs/ArrayUtils$$ExternalSyntheticOutline0;->m(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p3, p4, v1, v1, v0}, Lcom/android/server/ServiceKeeper$$ExternalSyntheticOutline0;->m(IILjava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    const-string v2, ")"

    invoke-static {p5, p6, v1, v2, v0}, Lcom/android/server/am/BroadcastController$$ExternalSyntheticOutline0;->m(IILjava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v3, "SemMdnieManagerService"

    invoke-static {v3, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean v0, p0, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mEnvironmentAdaptiveDisplaySupported:Z

    if-eqz v0, :unica_ead_wb_done

    iget-boolean v0, p0, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mEnvironmentAdaptiveDisplayEnabled:Z

    if-eqz v0, :unica_ead_wb_done

    iget-boolean v0, p0, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mSupportAPmDNIe:Z

    const-string v4, ") , Sub RGB offset ("

    if-eqz v0, :unica_ead_wb_ddi

    const-string v0, "AP setWhiteBalanceMode : Main RGB offset ("

    invoke-static {p1, p2, v0, v1, v1}, Lcom/android/internal/util/jobs/ArrayUtils$$ExternalSyntheticOutline0;->m(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p3, p4, v4, v1, v0}, Lcom/android/server/ServiceKeeper$$ExternalSyntheticOutline0;->m(IILjava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    invoke-static {p5, p6, v1, v2, v0}, Lcom/android/server/am/BroadcastController$$ExternalSyntheticOutline0;->m(IILjava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mDisplayAiqeManager:Lcom/samsung/android/displayaiqe/DisplayAiqeManager;

    invoke-virtual/range {p0 .. p6}, Lcom/samsung/android/displayaiqe/DisplayAiqeManager;->setWhiteBalanceMode(IIIIII)Z

    goto :unica_ead_wb_done

    :unica_ead_wb_ddi
    const-string p0, "/sys/class/mdnie/mdnie/whiteRGB"

    invoke-static {p0}, Lcom/android/server/BatteryService$$ExternalSyntheticOutline0;->m(Ljava/lang/String;)Z

    move-result v0

    const-string v5, " "

    if-eqz v0, :unica_ead_wb_sub

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->sysfsWriteSting(Ljava/lang/String;Ljava/lang/String;)Z

    :unica_ead_wb_sub
    const-string p0, "/sys/class/mdnie/mdnie1/whiteRGB"

    invoke-static {p0}, Lcom/android/server/BatteryService$$ExternalSyntheticOutline0;->m(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :unica_ead_wb_log

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->sysfsWriteSting(Ljava/lang/String;Ljava/lang/String;)Z

    :unica_ead_wb_log
    const-string p0, "DDI setWhiteBalanceMode : Main RGB offset ("

    invoke-static {p1, p2, p0, v1, v1}, Lcom/android/internal/util/jobs/ArrayUtils$$ExternalSyntheticOutline0;->m(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p3, p4, v4, v1, p0}, Lcom/android/server/ServiceKeeper$$ExternalSyntheticOutline0;->m(IILjava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    invoke-static {p5, p6, v1, v2, p0}, Lcom/android/server/am/BroadcastController$$ExternalSyntheticOutline0;->m(IILjava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0

    :unica_ead_wb_done
    const/4 p0, 0x0

    return p0"""


def _methods(smali: SmaliFile):
    for m in re.finditer(r"^[ \t]*\.method\b[^\n]*[ \t]([^\s]+)[ \t]*$", smali.text, re.MULTILINE):
        yield m.group(1)


def _method_with(smali: SmaliFile, *needles: str) -> str:
    for sig in _methods(smali):
        body = smali.get_method(sig)
        if all(needle in body for needle in needles):
            return sig
    raise RuntimeError(f"{smali.path.name}: no method contains {needles!r}")


def _replace_first(smali: SmaliFile, old: str, new: str, *, marker: str, label: str) -> None:
    for sig in _methods(smali):
        body = smali.get_method(sig)
        if marker in body:
            return
        if old in body:
            smali.replace_in_method(sig, old, new, label=label)
            return
    raise RuntimeError(f"{smali.path.name}: {label} anchor not found")


def patch_eye_comfort(services_dir: str) -> None:
    ecs = SmaliFile(find_smali(services_dir, "com/samsung/android/displaysolution/EyeComfortSolutionService.smali"))
    if "mEnvironmentAdaptiveDisplaySupported" not in ecs.text:
        ecs.add_field(".field public final mEnvironmentAdaptiveDisplaySupported:Z", section="# instance fields")

    ctor = "<init>(Landroid/content/Context;)V"
    ctor_body = ecs.get_method(ctor)
    if "mEnvironmentAdaptiveDisplaySupported" not in ctor_body:
        ecs.replace_in_method(
            ctor,
            "    iput v5, p0, Lcom/samsung/android/displaysolution/EyeComfortSolutionService;->BOPR_MAX_VALUE:I",
            """    iput v5, p0, Lcom/samsung/android/displaysolution/EyeComfortSolutionService;->BOPR_MAX_VALUE:I

    const/4 v5, 0x1

    iput-boolean v5, p0, Lcom/samsung/android/displaysolution/EyeComfortSolutionService;->mEnvironmentAdaptiveDisplaySupported:Z""",
            label="EyeComfort mEnvironmentAdaptiveDisplaySupported init",
        )

    if '"mEnvironmentAdaptiveDisplaySupported false"' in ctor_body:
        ecs.replace_in_method(
            ctor,
            '"mEnvironmentAdaptiveDisplaySupported false"',
            '"mEnvironmentAdaptiveDisplaySupported true"',
            label="EyeComfort EAD log state",
        )

    sig = _method_with(ecs, '"BLF Adaptive Mode Enable : "', "updateNightDimSettings(I)V")
    if "unica_ead_update_night_dim" not in ecs.get_method(sig):

        def add_ead_branch(segment: str) -> str:
            guarded, matched = re.subn(
                r"(?m)^    iget-object (v\d+), (v0|p0), "
                r"Lcom/samsung/android/displaysolution/EyeComfortSolutionService;->"
                r"mMdnieManager:Lcom/samsung/android/hardware/display/SemMdnieManager;\n\n"
                r"    if-eqz \1, :cond_2\n\n"
                r"    add-int/lit8 (v\d+), (v1|p1), 0xb$",
                r"    iget-boolean \3, \2, "
                r"Lcom/samsung/android/displaysolution/EyeComfortSolutionService;->"
                r"mEnvironmentAdaptiveDisplaySupported:Z\n\n"
                r"    if-nez \3, :cond_2\n\n\g<0>",
                segment,
                count=1,
            )
            if matched != 1:
                raise RuntimeError("EyeComfort EAD guard anchor not found")
            tail = """    :cond_2
    invoke-virtual/range {p0 .. p1}, Lcom/samsung/android/displaysolution/EyeComfortSolutionService;->updateNightDimSettings(I)V"""
            if guarded.count(tail) != 1:
                raise RuntimeError("EyeComfort EAD tail anchor not found")
            return guarded.replace(tail, EYE_COMFORT_EAD, 1)

        ecs.edit_method(sig, add_ead_branch)
    ecs.write()


def patch_mdnie_scenario(services_dir: str) -> None:
    scenario = SmaliFile(find_smali(services_dir, "com/samsung/android/displaysolution/MdnieScenarioControlService.smali"))
    old = '"mEnvironmentAdaptiveDisplaySupported false , mGlareReductionSupported : false"'
    new = '"mEnvironmentAdaptiveDisplaySupported true , mGlareReductionSupported : false"'
    if new not in scenario.text:
        scenario.replace(old, new, label="MdnieScenarioControlService EAD log state")
        scenario.write()


def patch_sem_mdnie_service(services_dir: str) -> None:
    smd = SmaliFile(find_smali(services_dir, "com/samsung/android/hardware/display/SemMdnieManagerService.smali"))

    if "mEnvironmentAdaptiveDisplaySupported" not in smd.text:
        smd.add_field(".field public final mEnvironmentAdaptiveDisplaySupported:Z", section="# instance fields")
    if "mNightDisplayOffsetDelta" not in smd.text:
        smd.add_field(".field public final mNightDisplayOffsetDelta:I", section="# instance fields")
    if "mWhiteBalancePresetIndex" not in smd.text:
        smd.add_field(".field public mWhiteBalancePresetIndex:I", section="# instance fields")

    _replace_first(
        smd,
        """    iput-boolean v2, v0, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mEnvironmentAdaptiveDisplayEnabled:Z

    iput-boolean v2, v0, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mUseAfterimageCompensationServiceConfig:Z""",
        """    iput-boolean v2, v0, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mEnvironmentAdaptiveDisplayEnabled:Z

    iput-boolean v2, v0, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mEnvironmentAdaptiveDisplaySupported:Z

    iput-boolean v2, v0, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mUseAfterimageCompensationServiceConfig:Z""",
        marker="iput-boolean v2, v0, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mEnvironmentAdaptiveDisplaySupported:Z",
        label="SemMdnieManagerService environment adaptive display default",
    )

    _replace_first(
        smd,
        """    invoke-static {v9, v2, v5, v3}, Landroid/provider/Settings$System;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    iget-object v2, v0, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mContext:Landroid/content/Context;""",
        """    invoke-static {v9, v2, v5, v3}, Landroid/provider/Settings$System;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v2

    iput v2, v0, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mWhiteBalancePresetIndex:I

    iget-object v2, v0, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mContext:Landroid/content/Context;""",
        marker="mWhiteBalancePresetIndex",
        label="SemMdnieManagerService white balance preset read",
    )

    _replace_first(
        smd,
        "    iput-boolean v4, v0, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mMdnieWhiteRGBSupported:Z",
        """    iput-boolean v4, v0, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mMdnieWhiteRGBSupported:Z

    iput-boolean v4, v0, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mEnvironmentAdaptiveDisplaySupported:Z""",
        marker="iput-boolean v4, v0, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mEnvironmentAdaptiveDisplaySupported:Z",
        label="SemMdnieManagerService environment adaptive display support",
    )

    _replace_first(
        smd,
        """    iput v2, v0, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mNaturalModeVersion:I

    const/4 v7, -0x6""",
        """    iput v2, v0, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mNaturalModeVersion:I

    const/4 v7, 0x2

    iput v7, v0, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mWhiteBalancePresetIndex:I

    const/16 v7, 0x1f4

    iput v7, v0, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->mNightDisplayOffsetDelta:I

    const/4 v7, -0x6""",
        marker="mNightDisplayOffsetDelta",
        label="SemMdnieManagerService default indices",
    )

    if not smd.has_method("sysfsWrite_AdaptiveArray(Ljava/lang/String;[I)V"):
        smd.append_method(SYSFS_ADAPTIVE_ARRAY)

    for sig, body in (
        ("setEadMode(II[I)V", EAD_MODE_BODY),
        ("setEadModeSub(II[I)V", EAD_MODE_SUB_BODY),
        ("setWhiteRGB(IIIIII)Z", WHITE_RGB_BODY),
    ):
        if "unica_ead_" in smd.get_method(sig):
            continue
        smd.replace_method_body(sig, body)

    smd.write()


def patch_sem_mdnie_receiver(services_dir: str) -> None:
    receiver = SmaliFile(
        find_smali(
            services_dir,
            "com/samsung/android/hardware/display/SemMdnieManagerService$ScreenWatchingReceiver.smali",
        )
    )
    if "unica_ead_" in receiver.text:
        return
    receiver.replace(
        """    :goto_0
    iget-object p1, p0, Lcom/samsung/android/hardware/display/SemMdnieManagerService$ScreenWatchingReceiver;->this$0:Lcom/samsung/android/hardware/display/SemMdnieManagerService;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;""",
        SCREEN_WATCHING_EAD,
        label="ScreenWatchingReceiver EAD mode",
    )
    receiver.write()


def patch_sem_mdnie_settings_observer(services_dir: str) -> None:
    observer = SmaliFile(
        find_smali(
            services_dir,
            "com/samsung/android/hardware/display/SemMdnieManagerService$SettingsObserver.smali",
        )
    )
    if "unica_ead_" in observer.text:
        return
    observer.replace(
        """    const-string p1, "EAD_ENABLED_URI onChange"

    invoke-static {v7, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/samsung/android/hardware/display/SemMdnieManagerService$SettingsObserver;->this$0:Lcom/samsung/android/hardware/display/SemMdnieManagerService;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;""",
        SETTINGS_OBSERVER_EAD,
        label="SettingsObserver EAD mode",
    )
    observer.write()


def main() -> int:
    services_dir = sys.argv[1]
    patch_eye_comfort(services_dir)
    patch_mdnie_scenario(services_dir)
    patch_sem_mdnie_service(services_dir)
    patch_sem_mdnie_receiver(services_dir)
    patch_sem_mdnie_settings_observer(services_dir)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
