#!/usr/bin/env python3
import pathlib
import re
import sys

from smali_patcher import SmaliFile, copy_overlay_tree, find_smali


NB = "Ldev/android/dynamicisland/island/NativeBridge;"


def body_start_hook(sf: SmaliFile, sig: str, code: str, marker: str) -> None:
    if marker in sf.get_method(sig):
        return
    seg = sf.get_method(sig)
    m = re.search(r"^[ \t]*\.locals[ \t]+\d+[ \t]*$", seg, re.MULTILINE)
    if m is None:
        raise RuntimeError(f"{sf.path.name}: no .locals in {sig}")
    sf.edit_method(sig, lambda s: s[: m.end()] + "\n\n" + code + s[m.end() :])


def ctor_hook(sf: SmaliFile, anchor: str, code: str, marker: str) -> None:
    if marker in sf.text:
        return
    if sf.text.count(anchor) != 1:
        raise RuntimeError(f"{sf.path.name}: constructor anchor found {sf.text.count(anchor)} times")
    sf.text = sf.text.replace(anchor, anchor + "\n" + code)


def refresh(sf: SmaliFile, sig: str) -> None:
    body_start_hook(
        sf,
        sig,
        f"    invoke-static {{}}, {NB}->refresh()V",
        f"{NB}->refresh()V",
    )


def guard(sf: SmaliFile, sig: str, invoke: str, return_code: str) -> None:
    body_start_hook(
        sf,
        sig,
        f"{invoke}\n"
        "    move-result v0\n"
        "    if-eqz v0, :cond_cipher_original\n"
        f"{return_code}\n"
        "\n"
        ":cond_cipher_original",
        ";cond_cipher_original",
    )


def patch_ongoing_activity(systemui_dir: str) -> None:
    sf = SmaliFile(find_smali(systemui_dir, "com/android/systemui/statusbar/phone/ongoingactivity/OngoingActivityController.smali"))
    ctor_hook(
        sf,
        "    invoke-direct {p0}, Landroid/app/Service;-><init>()V",
        f"    invoke-static {{p0 .. p0}}, {NB}->capture(Ljava/lang/Object;)V",
        f"{NB}->capture(Ljava/lang/Object;)V",
    )
    for sig in (
        "OaDataListChanged()V",
        "add$1()V",
        "killGhost()V",
        "onAsyncInflationFinished(Lcom/android/systemui/statusbar/notification/collection/NotificationEntry;Z)V",
        "remove(I)V",
        "removeOngoingActivityData(Lcom/android/systemui/statusbar/notification/collection/NotificationEntry;Lcom/android/systemui/statusbar/phone/ongoingactivity/OngoingActivityController$DelayedEntryState;)V",
        "update(Ljava/lang/String;)V",
        "update$1$1()V",
        "updateMediaChipData()V",
        "updateMediaChipData(Landroid/graphics/drawable/Icon;Ljava/lang/String;ILandroid/app/PendingIntent;Ljava/lang/Boolean;)V",
    ):
        refresh(sf, sig)
    guard(
        sf,
        "isChipExpandCondition()Z",
        f"    invoke-static {{}}, {NB}->shouldReplace()Z",
        "    const/4 v0, 0x0\n    return v0",
    )
    guard(
        sf,
        "sendChipInfoForAppExitAnimation()V",
        f"    invoke-static {{p0 .. p0}}, {NB}->exitTargets(Ljava/lang/Object;)Z",
        "    return-void",
    )
    guard(
        sf,
        "updateParentViewVisibility(Z)V",
        f"    invoke-static {{p0 .. p0}}, {NB}->hideParent(Ljava/lang/Object;)Z",
        "    return-void",
    )
    sf.write()


def patch_ongoing_call(systemui_dir: str) -> None:
    sf = SmaliFile(find_smali(systemui_dir, "com/android/systemui/statusbar/phone/ongoingcall/SamsungOngoingCallController.smali"))
    ctor_hook(
        sf,
        "    invoke-direct {p0}, Ljava/lang/Object;-><init>()V",
        f"    invoke-static {{p0 .. p0}}, {NB}->capture(Ljava/lang/Object;)V",
        f"{NB}->capture(Ljava/lang/Object;)V",
    )
    for sig in ("removeChipInfo()V", "sendStateChangeEvent()V", "updateChip()V"):
        refresh(sf, sig)
    sf.write()


def patch_constructor(systemui_dir: str, rel: str) -> None:
    sf = SmaliFile(find_smali(systemui_dir, rel))
    ctor_hook(
        sf,
        "    invoke-direct {p0}, Ljava/lang/Object;-><init>()V",
        f"    invoke-static {{p0 .. p0}}, {NB}->capture(Ljava/lang/Object;)V",
        f"{NB}->capture(Ljava/lang/Object;)V",
    )
    sf.write()


def patch_status_bar(systemui_dir: str) -> None:
    sf = SmaliFile(find_smali(systemui_dir, "com/android/systemui/statusbar/phone/PhoneStatusBarViewController.smali"))
    body_start_hook(
        sf,
        "onViewAttached()V",
        f"    invoke-static {{p0 .. p0}}, {NB}->attached(Ljava/lang/Object;)V",
        f"{NB}->attached(Ljava/lang/Object;)V",
    )
    body_start_hook(
        sf,
        "onViewDetached()V",
        f"    invoke-static {{p0 .. p0}}, {NB}->detached(Ljava/lang/Object;)V",
        f"{NB}->detached(Ljava/lang/Object;)V",
    )
    sf.write()


def patch_data_helper(systemui_dir: str) -> None:
    sf = SmaliFile(find_smali(systemui_dir, "com/android/systemui/statusbar/phone/ongoingactivity/OngoingActivityDataHelper.smali"))
    for sig in (
        "notifyRankingStateChanged(Ljava/lang/String;)V",
        "notifyRemoveItemNowbarObservers(Ljava/lang/String;)V",
        "notifyUpdateItemNowbarObservers(Lcom/android/systemui/plugins/keyguardstatusview/NowBarItem;)V",
        "removeOngoingActivityByKey(Ljava/lang/String;)V",
        "updateOngoingList(Lcom/android/systemui/statusbar/NotificationLockscreenUserManager;Z)V",
        "setBaseActivityComponentName(Landroid/content/ComponentName;Lcom/android/systemui/statusbar/NotificationLockscreenUserManager;)V",
    ):
        refresh(sf, sig)
    sf.write()


def patch_status_bar_binder(systemui_dir: str) -> None:
    sf = SmaliFile(find_smali(systemui_dir, "com/android/systemui/statusbar/pipeline/shared/ui/binder/HomeStatusBarViewBinderImpl.smali"))
    guard(
        sf,
        "adjustVisibility(Landroid/view/View;Lcom/android/systemui/statusbar/pipeline/shared/ui/model/VisibilityModel;)V",
        f"    invoke-static {{p0 .. p1}}, {NB}->hideView(Landroid/view/View;Ljava/lang/Object;)Z",
        "    return-void",
    )
    sf.write()


def patch_chip_animation(systemui_dir: str) -> None:
    sf = SmaliFile(find_smali(systemui_dir, "com/android/systemui/statusbar/phone/ongoingactivity/ChipAnimationController.smali"))
    guard(
        sf,
        "animateChipShow(Landroid/view/View;Z)V",
        f"    invoke-static {{p1 .. p1}}, {NB}->hideCapsule(Landroid/view/View;)Z",
        "    return-void",
    )
    for sig in (
        "clockViewNudgeAnimation()V",
        "handleOnGoingActivityChipAnimation(Z)V",
        "handleOnGoingCallChipAnimation(Z)V",
    ):
        guard(sf, sig, f"    invoke-static {{}}, {NB}->shouldReplace()Z", "    return-void")
    sf.write()


def patch_shade_list(systemui_dir: str) -> None:
    sf = SmaliFile(find_smali(systemui_dir, "com/android/systemui/statusbar/notification/collection/ShadeListBuilder.smali"))
    body_start_hook(
        sf,
        "applyFilters(Lcom/android/systemui/statusbar/notification/collection/NotificationEntry;JLjava/util/List;)Z",
        f"    invoke-static {{p0 .. p0}}, {NB}->hideNotification(Ljava/lang/Object;)Z\n"
        "    move-result v0\n"
        "    if-eqz v0, :cond_cipher_original\n"
        "    const/4 v0, 0x1\n"
        "    return v0\n"
        "\n"
        ":cond_cipher_original",
        ";cond_cipher_original",
    )
    body_start_hook(
        sf,
        "filterNotifs(Ljava/util/Collection;Ljava/util/List;Ljava/util/List;)V",
        f"    invoke-static {{p0 .. p0}}, {NB}->captureListBuilder(Ljava/lang/Object;)V\n"
        f"    invoke-static {{p1 .. p3}}, {NB}->snapshot(Ljava/util/Collection;Ljava/lang/Object;Ljava/lang/Object;)V",
        "->captureListBuilder(Ljava/lang/Object;)V",
    )
    sf.write()


def patch_heads_up(systemui_dir: str) -> None:
    sf = SmaliFile(find_smali(systemui_dir, "com/android/systemui/statusbar/notification/headsup/HeadsUpManagerImpl.smali"))
    sig = "setEntryPinned(Lcom/android/systemui/statusbar/notification/headsup/HeadsUpManagerImpl$HeadsUpEntry;Lcom/android/systemui/statusbar/notification/headsup/PinnedStatus;Ljava/lang/String;)V"
    body_start_hook(
        sf,
        sig,
        f"    invoke-static {{p0 .. p2}}, {NB}->pinStatus(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;\n"
        "    move-result-object p2\n"
        "    check-cast p2, Lcom/android/systemui/statusbar/notification/headsup/PinnedStatus;",
        "->pinStatus(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
    )
    old_sig = "shouldHeadsUpBecomePinned(Lcom/android/systemui/statusbar/notification/collection/NotificationEntry;)Z"
    new_sig = f"nativeOriginal_{old_sig}"
    if sf.has_method(old_sig) and not sf.has_method(new_sig):
        sf.replace(
            f".method public {old_sig}",
            f".method public {new_sig}",
            label="rename shouldHeadsUpBecomePinned",
        )
        sf.append_method(
            f".method public {old_sig}\n"
            "    .locals 1\n"
            "\n"
            "    invoke-virtual {p0, p1}, Lcom/android/systemui/statusbar/notification/headsup/HeadsUpManagerImpl;->nativeOriginal_shouldHeadsUpBecomePinned(Lcom/android/systemui/statusbar/notification/collection/NotificationEntry;)Z\n"
            "    move-result v0\n"
            "\n"
            "    if-eqz v0, :return_stock\n"
            "\n"
            f"    invoke-static {{p0, p1}}, {NB}->headsUp(Ljava/lang/Object;Ljava/lang/Object;)Z\n"
            "    move-result v0\n"
            "    xor-int/lit8 v0, v0, 0x1\n"
            "\n"
            ":return_stock\n"
            "    return v0\n"
            ".end method"
        )
    elif sf.has_method(old_sig):
        raise RuntimeError(f"{sf.path.name}: unexpected shouldHeadsUpBecomePinned layout")
    sf.write()


def main() -> int:
    systemui_dir = sys.argv[1]
    mod_dir = pathlib.Path(__file__).resolve().parent
    copy_overlay_tree(mod_dir / "files/SystemUI.apk", systemui_dir)
    patch_ongoing_activity(systemui_dir)
    patch_ongoing_call(systemui_dir)
    for rel in (
        "com/android/systemui/statusbar/phone/ongoingcast/SamsungOngoingCastController.smali",
        "com/android/systemui/statusbar/phone/ongoingcast/SamsungOngoingCastViewModel$SamsungCastChipBundle.smali",
        "com/android/systemui/shade/ShadeExpansionStateManager.smali",
        "com/android/systemui/statusbar/StatusBarStateControllerImpl.smali",
        "com/android/systemui/statusbar/window/StatusBarWindowStateController.smali",
    ):
        patch_constructor(systemui_dir, rel)
    patch_status_bar(systemui_dir)
    patch_data_helper(systemui_dir)
    patch_status_bar_binder(systemui_dir)
    patch_chip_animation(systemui_dir)
    patch_shade_list(systemui_dir)
    patch_heads_up(systemui_dir)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
