#!/usr/bin/env python3
import re
import sys

from smali_patcher import SmaliFile, find_smali


def _guard_enforce_task_permission(atms: SmaliFile, sig: str, label: str) -> None:
    if "PlayIntegrityHooks;->shouldBypassTaskPermission" in atms.get_method(sig):
        return
    atms.regex_in_method(
        sig,
        r"(const-string(?:/jumbo)? ([vp]\d+), \"[^\"]+\"\s+"
        r"invoke-static \{\2\}, Lcom/android/server/wm/ActivityTaskManagerService;->enforceTaskPermission\(Ljava/lang/String;\)V)",
        f"""iget-object v0, p0, Lcom/android/server/wm/ActivityTaskManagerService;->mContext:Landroid/content/Context;

    invoke-static {{v0}}, Lio/mesalabs/unica/PlayIntegrityHooks;->shouldBypassTaskPermission(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :{label}

    \\1

    :{label}""",
        label=sig,
    )


def main() -> int:
    services_dir = sys.argv[1]
    atms = SmaliFile(find_smali(services_dir, "com/android/server/wm/ActivityTaskManagerService.smali"))
    _guard_enforce_task_permission(
        atms,
        "getFocusedRootTaskInfo()Landroid/app/ActivityTaskManager$RootTaskInfo;",
        "cond_pif_root_task",
    )
    _guard_enforce_task_permission(
        atms,
        "registerTaskStackListener(Landroid/app/ITaskStackListener;)V",
        "cond_pif_task_listener",
    )
    atms.write()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
