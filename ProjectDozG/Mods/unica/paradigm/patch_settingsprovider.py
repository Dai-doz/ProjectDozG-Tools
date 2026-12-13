#!/usr/bin/env python3
import re
import sys

from smali_patcher import SmaliFile, find_smali


ANCHOR = re.compile(
    r"(?P<label>[ \t]*:cond_17[ \t]*\n)"
    r"(?P<tail>[ \t]*invoke-static \{\}, "
    r"Lcom/samsung/android/feature/SemFloatingFeature;->getInstance\(\)"
    r"Lcom/samsung/android/feature/SemFloatingFeature;)"
)

EAD_DEFAULT = """    const-string v1, "ead_enabled"

    invoke-virtual {v4, v1}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/providers/settings/SettingsState$Setting;->isNull()Z

    move-result v1

    if-eqz v1, :unica_ead_done

    const/4 v8, 0x1

    const-string v9, "android"

    const-string v5, "ead_enabled"

    const-string v6, "0"

    const/4 v7, 0x0

    invoke-virtual/range {v4 .. v9}, Lcom/android/providers/settings/SettingsState;->insertSettingOverrideableByRestoreLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    :unica_ead_done
"""


def main() -> int:
    upgrade = SmaliFile(
        find_smali(sys.argv[1], "com/android/providers/settings/SecUpgradeController.smali")
    )
    if 'const-string v1, "ead_enabled"' in upgrade.text:
        return 0

    matches = list(ANCHOR.finditer(upgrade.text))
    if len(matches) != 1:
        raise RuntimeError(
            f"SecUpgradeController: expected 1 cond_17 anchor, found {len(matches)}"
        )

    match = matches[0]
    upgrade.text = (
        upgrade.text[: match.start()]
        + match.group("label")
        + EAD_DEFAULT
        + "\n"
        + match.group("tail")
        + upgrade.text[match.end():]
    )
    upgrade.write()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
