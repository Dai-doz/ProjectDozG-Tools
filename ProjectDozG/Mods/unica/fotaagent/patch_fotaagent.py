#!/usr/bin/env python3
import pathlib
import re
import sys

from smali_patcher import SmaliFile, copy_overlay_tree, find_smali


def body_start(sf: SmaliFile, sig: str, code: str) -> None:
    seg = sf.get_method(sig)
    m = re.search(r"^[ \t]*\.locals[ \t]+\d+[ \t]*$", seg, re.MULTILINE)
    if m is None:
        raise RuntimeError(f"{sf.path.name}: no .locals in {sig}")
    if seg[m.end() :].lstrip("\n").startswith(code.strip("\n")):
        return
    sf.edit_method(sig, lambda s: s[: m.end()] + "\n\n" + code + s[m.end() :])


def replace_body(sf: SmaliFile, sig: str, body: str) -> None:
    sf.replace_method_body(sig, body)


def replace_text(sf: SmaliFile, old: str, new: str, label: str) -> None:
    if new in sf.text:
        return
    if sf.text.count(old) != 1:
        raise RuntimeError(f"{sf.path.name}: {label}: expected 1 match, found {sf.text.count(old)}")
    sf.text = sf.text.replace(old, new)


def main() -> int:
    fota_dir = sys.argv[1]
    mod_dir = pathlib.Path(__file__).resolve().parent
    copy_overlay_tree(mod_dir / "files/FotaAgent.apk", fota_dir)

    aborted_log = (
        '    const-string v0, "UN1CA: Samsung FOTA REST API blocked"\n'
        "    invoke-static {v0}, Lcom/samsung/android/fotaagent/common/log/Log;->W(Ljava/lang/Object;)V\n"
        "    const/4 v0, 0x0\n"
        "    return v0"
    )
    sf = SmaliFile(find_smali(fota_dir, "com/idm/fotaagent/restapi/restclient/BaseRestClient.smali"))
    body_start(sf, "execute()Z", aborted_log)
    sf.write()

    sf = SmaliFile(find_smali(fota_dir, "com/idm/agent/dm/IDMDmAgent.smali"))
    body_start(
        sf,
        "idmSendPackage(ILjava/lang/String;[BLcom/idm/agent/dm/IDMDmAbortInfo;)Lcom/idm/network/IDMNetworkSendRecvState;",
        '    const-string v0, "UN1CA: Samsung DM session blocked"\n'
        "    invoke-static {v0}, Lcom/idm/adapter/logmanager/IDMDebug;->I(Ljava/lang/String;)V\n"
        "    const/16 v0, 0x1f6\n"
        "    invoke-virtual {p4, v0}, Lcom/idm/agent/dm/IDMDmAbortInfo;->idmSetErrorCode(I)V\n"
        "    sget-object v0, Lcom/idm/network/IDMNetworkSendRecvHandler;->RETRY:Lcom/idm/network/IDMNetworkSendRecvHandler;\n"
        "    return-object v0",
    )
    sf.write()

    sf = SmaliFile(find_smali(fota_dir, "com/idm/agent/restclient/RestRequestExecutor.smali"))
    body_start(
        sf,
        "start()V",
        "    invoke-direct {p0}, Lcom/idm/agent/restclient/RestRequestExecutor;->executeFailureCallback()V\n"
        "    return-void",
    )
    sf.write()

    for rel in (
        "com/samsung/context/sdk/samsunganalytics/internal/policy/PolicyClient.smali",
        "com/samsung/context/sdk/samsunganalytics/internal/sender/DLS/DLSAPIClient.smali",
        "com/samsung/context/sdk/samsunganalytics/internal/terms/RegisterTask.smali",
    ):
        sf = SmaliFile(find_smali(fota_dir, rel))
        body_start(sf, "run()V", "    return-void")
        sf.write()

    sf = SmaliFile(find_smali(fota_dir, "com/idm/fotaagent/analytics/diagmon/DiagMon.smali"))
    body_start(sf, "setup(Landroid/content/Context;)V", "    return-void")
    sf.write()

    sf = SmaliFile(find_smali(fota_dir, "com/idm/fotaagent/restapi/restclient/push/message/PushType$1.smali"))
    body_start(sf, "isAvailable(Landroid/content/Context;)Z", "    const/4 p0, 0x0\n    return p0")
    body_start(sf, "configFcmAutoInit()V", "    return-void")
    sf.write()

    sf = SmaliFile(find_smali(fota_dir, "com/idm/fotaagent/restapi/restclient/push/message/PushType$2.smali"))
    body_start(sf, "isAvailable(Landroid/content/Context;)Z", "    const/4 p0, 0x0\n    return p0")
    sf.write()

    sf = SmaliFile(find_smali(fota_dir, "com/idm/fotaagent/scheduler/DeviceInfoState.smali"))
    body_start(
        sf,
        "get()Lcom/idm/fotaagent/scheduler/DeviceInfoState;",
        "    sget-object v0, Lcom/idm/fotaagent/scheduler/DeviceInfoState;->RUNNABLE:Lcom/idm/fotaagent/scheduler/DeviceInfoState;\n"
        "    return-object v0",
    )
    sf.write()

    install_rel = "com/idm/fotaagent/enabler/fumo/IDMFumoInstallHandler.smali"
    sf = SmaliFile(find_smali(fota_dir, install_rel))
    body_start(sf, "checkRootingDevice()V", "    return-void")
    replace_text(
        sf,
        "    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V\n\n"
        "    invoke-static {v0, v1}, Landroid/os/RecoverySystem;->installPackage(Landroid/content/Context;Ljava/io/File;)V",
        "    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V\n\n"
        "    invoke-static {p0}, Lio/unica/fota/RecoveryScript;->write(Ljava/lang/String;)V\n\n"
        "    invoke-static {v0, v1}, Landroid/os/RecoverySystem;->installPackage(Landroid/content/Context;Ljava/io/File;)V",
        "RecoveryScript hand-off",
    )
    sf.write()

    sf = SmaliFile(find_smali(fota_dir, "com/idm/fotaagent/database/room/data/repository/DeviceRegistrationRepository.smali"))
    body_start(sf, "isRegistered()Z", "    const/4 v0, 0x1\n    return v0")
    sf.write()

    finish_body = (
        "    .locals 2\n\n"
        '    const-string v0, ""\n\n'
        "    invoke-static {v0}, Lcom/samsung/android/fotaagent/common/log/Log;->I(Ljava/lang/Object;)V\n\n"
        "__REPORT__"
        "    new-instance v0, Lcom/idm/fotaagent/utils/storage/FileManager;\n\n"
        "    invoke-direct {v0}, Lcom/idm/fotaagent/utils/storage/FileManager;-><init>()V\n\n"
        "    invoke-virtual {v0}, Lcom/idm/fotaagent/utils/storage/FileManager;->deleteDeltaAndMetadataFiles()V\n\n"
        "    iget-object v1, p0, Lcom/idm/fotaagent/enabler/fumo/executor/IDMFumoExecutor;->context:Landroid/content/Context;\n\n"
        "    new-instance v0, Lcom/idm/fotaagent/database/room/data/repository/FotaJobRepository;\n\n"
        "    invoke-direct {v0, v1}, Lcom/idm/fotaagent/database/room/data/repository/FotaJobRepository;-><init>(Landroid/content/Context;)V\n\n"
        "    invoke-virtual {v0}, Lcom/idm/fotaagent/database/room/data/repository/FotaJobRepository;->resetUpdateInfo()V\n\n"
        "    new-instance v0, Lcom/idm/fotaagent/database/room/data/repository/InstallParamRepository;\n\n"
        "    invoke-direct {v0, v1}, Lcom/idm/fotaagent/database/room/data/repository/InstallParamRepository;-><init>(Landroid/content/Context;)V\n\n"
        "    invoke-virtual {v0}, Lcom/idm/fotaagent/database/room/data/repository/InstallParamRepository;->clear()V\n\n"
        "    new-instance v0, Lcom/idm/fotaagent/enabler/fumo/uimanager/taskevent/IDMFumoTaskDmFinish;\n\n"
        "    iget-object v1, p0, Lcom/idm/fotaagent/enabler/fumo/executor/IDMFumoExecutor;->taskId:Ljava/lang/String;\n\n"
        "    invoke-direct {v0, v1}, Lcom/idm/fotaagent/enabler/fumo/uimanager/taskevent/IDMFumoTaskDmFinish;-><init>(Ljava/lang/String;)V\n\n"
        "    invoke-virtual {v0}, Lcom/idm/fotaagent/enabler/fumo/uimanager/IDMFumoTaskCommon;->execute()V\n\n"
        "    return-void"
    )

    sf = SmaliFile(find_smali(fota_dir, "com/idm/fotaagent/enabler/fumo/executor/IDMFumoExecutorUpdateFailedNodata.smali"))
    replace_body(
        sf,
        "idmFumoStart()V",
        finish_body.replace(
            "__REPORT__",
            "    invoke-direct {p0}, Lcom/idm/fotaagent/enabler/fumo/executor/IDMFumoExecutorUpdateFailedNodata;->reportSystemUpdateApplyPreventedIfNeeded()V\n\n",
        ),
    )
    sf.write()

    for rel in (
        "com/idm/fotaagent/enabler/fumo/executor/IDMFumoExecutorUpdateSuccessfulNodata.smali",
        "com/idm/fotaagent/enabler/fumo/executor/IDMFumoExecutorDownloadFailedReporting.smali",
    ):
        sf = SmaliFile(find_smali(fota_dir, rel))
        replace_body(sf, "idmFumoStart()V", finish_body.replace("__REPORT__", ""))
        sf.write()

    sf = SmaliFile(find_smali(fota_dir, "com/idm/fotaagent/enabler/fumo/executor/IDMFumoExecutorFumoStart.smali"))
    replace_text(
        sf,
        "    :goto_0\n"
        "    iget-object v1, p0, Lcom/idm/fotaagent/enabler/fumo/executor/IDMFumoExecutor;->actionInfoDao:Lcom/idm/fotaagent/database/sqlite/database/dao/ActionInfoDao;",
        "    :goto_0\n"
        "    iget-object v2, p0, Lcom/idm/fotaagent/enabler/fumo/executor/IDMFumoExecutor;->actionInfoDao:Lcom/idm/fotaagent/database/sqlite/database/dao/ActionInfoDao;\n\n"
        "    invoke-virtual {v2}, Lcom/idm/fotaagent/database/sqlite/database/dao/ActionInfoDao;->getActionInfo()Lcom/idm/service/actioninfo/IDMActionInfo;\n\n"
        "    move-result-object v2\n\n"
        "    if-eqz v2, :unica_read_pkgurl\n\n"
        "    invoke-virtual {v2}, Lcom/idm/service/actioninfo/IDMActionInfo;->idmGetDownloadDescriptorUrl()Ljava/lang/String;\n\n"
        "    move-result-object v2\n\n"
        "    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z\n\n"
        "    move-result v2\n\n"
        "    if-eqz v2, :unica_skip_pkgurl\n\n"
        "    :unica_read_pkgurl\n"
        "    iget-object v1, p0, Lcom/idm/fotaagent/enabler/fumo/executor/IDMFumoExecutor;->actionInfoDao:Lcom/idm/fotaagent/database/sqlite/database/dao/ActionInfoDao;",
        "descriptor URL guard",
    )
    replace_text(
        sf,
        "    invoke-virtual {v0, p1}, Lcom/idm/fotaagent/database/sqlite/database/dao/ActionInfoDao;->setDownloadDescriptorUrl(Ljava/lang/String;)V\n",
        "    invoke-virtual {v0, p1}, Lcom/idm/fotaagent/database/sqlite/database/dao/ActionInfoDao;->setDownloadDescriptorUrl(Ljava/lang/String;)V\n\n"
        "    :unica_skip_pkgurl\n",
        "descriptor URL skip label",
    )
    sf.write()

    sf = SmaliFile(find_smali(fota_dir, "com/idm/fotaagent/enabler/fumo/IDMFumoExecuteHandler.smali"))
    replace_text(
        sf,
        "    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;",
        "    if-nez v0, :unica_has_exec\n\n"
        "    const/4 v0, 0x1\n\n"
        "    return v0\n\n"
        "    :unica_has_exec\n"
        "    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;",
        "ROM updater command fallback",
    )
    sf.write()

    sf = SmaliFile(find_smali(fota_dir, "com/idm/agent/dl/DlAgent.smali"))
    replace_text(
        sf,
        "    move-result-object v5\n\n"
        "    new-instance v0, Ljava/lang/StringBuilder;\n\n"
        '    const-string v1, "Uri : "',
        "    move-result-object v5\n\n"
        "    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :unica_has_url\n\n"
        "    iget-object v0, p0, Lcom/idm/agent/dl/DlAgent;->actionInfo:Lcom/idm/service/actioninfo/IDMActionInfo;\n\n"
        "    invoke-virtual {v0}, Lcom/idm/service/actioninfo/IDMActionInfo;->idmGetCommand()I\n\n"
        "    move-result v0\n\n"
        "    invoke-direct {p0, v0}, Lcom/idm/agent/dl/DlAgent;->getVerifyCommand(I)I\n\n"
        "    move-result v0\n\n"
        "    const/4 v1, 0x3\n\n"
        "    if-ne v0, v1, :unica_has_url\n\n"
        "    iget-object v0, p0, Lcom/idm/agent/dl/DlAgent;->messageHandler:Lcom/idm/agent/IDMAgentMessageHandler;\n\n"
        "    sget-object v1, Lcom/idm/agent/interfaces/IDMEventInterface$IDM_DL_TASK_EVENT;->IDM_DL_TASK_EVENT_FINISH:Lcom/idm/agent/interfaces/IDMEventInterface$IDM_DL_TASK_EVENT;\n\n"
        "    iget-object v2, p0, Lcom/idm/agent/dl/DlAgent;->actionInfo:Lcom/idm/service/actioninfo/IDMActionInfo;\n\n"
        "    invoke-virtual {v2}, Lcom/idm/service/actioninfo/IDMActionInfo;->idmGetDlNotifyDownloadReportCode()I\n\n"
        "    move-result v2\n\n"
        "    invoke-virtual {v0, v1, v2}, Lcom/idm/agent/IDMAgentMessageHandler;->idmSendMessage(Ljava/lang/Enum;I)V\n\n"
        "    return-void\n\n"
        "    :unica_has_url\n\n"
        "    new-instance v0, Ljava/lang/StringBuilder;\n\n"
        '    const-string v1, "Uri : "',
        "download report guard",
    )
    sf.write()

    sf = SmaliFile(find_smali(fota_dir, "com/idm/fotaagent/scheduler/intentresume/IDMIntentBootResume.smali"))
    replace_text(
        sf,
        "    move-result-object p0\n\n    if-nez p0, :cond_3\n\n"
        "    new-instance p0, Lcom/idm/fotaagent/database/sqlite/database/mo/MoFumoExtDao;",
        "    move-result-object p0\n\n    goto :cond_3\n\n"
        "    new-instance p0, Lcom/idm/fotaagent/database/sqlite/database/mo/MoFumoExtDao;",
        "boot resume without DM Exec",
    )
    sf.write()

    sf = SmaliFile(find_smali(fota_dir, "com/idm/fotaagent/IDMApplication.smali"))
    replace_text(
        sf,
        "    invoke-super {p0}, Landroid/app/Application;->onCreate()V\n",
        "    invoke-super {p0}, Landroid/app/Application;->onCreate()V\n\n"
        "    invoke-static {p0}, Lio/unica/fota/PartProxy;->startIfPending(Landroid/content/Context;)V\n",
        "part proxy resume",
    )
    sf.write()

    sf = SmaliFile(find_smali(fota_dir, "com/idm/fotaagent/database/sqlite/database/polling/PollingInfo.smali"))
    replace_body(
        sf,
        "getNextPollingTime()J",
        "    .locals 2\n\n"
        "    invoke-static {}, Lio/unica/fota/UpdateChecker;->nextPollingTime()J\n\n"
        "    move-result-wide v0\n\n"
        "    return-wide v0",
    )
    sf.write()

    sf = SmaliFile(find_smali(fota_dir, "com/idm/fotaagent/restapi/restclient/polling/PollingTimer.smali"))
    replace_body(
        sf,
        "getFirstPollingTimeWithDm()J",
        "    .locals 2\n\n"
        "    invoke-static {}, Lio/unica/fota/UpdateChecker;->firstPollingTime()J\n\n"
        "    move-result-wide v0\n\n"
        "    return-wide v0",
    )
    sf.write()

    sf = SmaliFile(find_smali(fota_dir, "com/idm/fotaagent/restapi/restclient/polling/state/PollingStartState.smali"))
    replace_body(
        sf,
        "onExecute()V",
        "    .locals 2\n\n"
        "    iget-object v0, p0, Lcom/idm/fotaagent/restapi/restclient/polling/state/PollingState;->context:Landroid/content/Context;\n\n"
        "    invoke-static {v0}, Lio/unica/fota/UpdateChecker;->poll(Landroid/content/Context;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_failed\n\n"
        "    new-instance v1, Lcom/idm/fotaagent/restapi/restclient/polling/state/PollingReservationState;\n\n"
        "    invoke-direct {v1, p0}, Lcom/idm/fotaagent/restapi/restclient/polling/state/PollingReservationState;-><init>(Lcom/idm/fotaagent/restapi/restclient/polling/context/PollingContext;)V\n\n"
        "    invoke-virtual {p0, v1}, Lcom/idm/fotaagent/restapi/restclient/polling/context/PollingContext;->changeState(Lcom/idm/fotaagent/restapi/restclient/polling/state/PollingState;)V\n\n"
        "    return-void\n\n"
        "    :cond_failed\n"
        "    new-instance v1, Lcom/idm/fotaagent/restapi/restclient/polling/state/PollingFinishedState;\n\n"
        "    invoke-direct {v1, p0}, Lcom/idm/fotaagent/restapi/restclient/polling/state/PollingFinishedState;-><init>(Lcom/idm/fotaagent/restapi/restclient/polling/context/PollingContext;)V\n\n"
        "    invoke-virtual {p0, v1}, Lcom/idm/fotaagent/restapi/restclient/polling/context/PollingContext;->changeState(Lcom/idm/fotaagent/restapi/restclient/polling/state/PollingState;)V\n\n"
        "    return-void",
    )
    sf.write()

    sf = SmaliFile(find_smali(fota_dir, "com/idm/fotaagent/scheduler/DmSessionStarter.smali"))
    replace_text(
        sf,
        "    invoke-static {p0}, Lcom/idm/fotaagent/LibraryStarter;->startDMTask(Lcom/idm/service/actioninfo/IDMActionInfo;)V",
        "    invoke-static {p0}, Lio/unica/fota/UpdateChecker;->startDMTask(Lcom/idm/service/actioninfo/IDMActionInfo;)V",
        "manifest DMTask entry",
    )
    sf.write()

    sf = SmaliFile(find_smali(fota_dir, "com/idm/adapter/networkinfo/IDMNetworkInfoAdapter.smali"))
    sf.text, n = re.subn(
        r"    :cond_6\n    invoke-virtual \{p2\}, Ljava/net/URLConnection;->getURL\(\)Ljava/net/URL;.*?\n    invoke-virtual \{p2, p1, p0\}, Ljava/net/URLConnection;->setRequestProperty\(Ljava/lang/String;Ljava/lang/String;\)V\n",
        "    :cond_6\n",
        sf.text,
        count=1,
        flags=re.DOTALL,
    )
    if n != 1:
        raise RuntimeError(f"{sf.path.name}: Host header block not found")
    sf.write()

    manifest = pathlib.Path(fota_dir) / "AndroidManifest.xml"
    text = manifest.read_text()
    receiver = (
        '        <receiver android:exported="true" android:name="io.unica.fota.UpdateReceiver" android:permission="android.permission.DUMP">\n'
        "            <intent-filter>\n"
        '                <action android:name="io.unica.fota.START_UPDATE"/>\n'
        "            </intent-filter>\n"
        "        </receiver>\n"
    )
    if "io.unica.fota.UpdateReceiver" not in text:
        text, n = re.subn(r"    </application>", receiver + "    </application>", text, count=1)
        if n != 1:
            raise RuntimeError("AndroidManifest.xml: </application> not found")
        manifest.write_text(text)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
