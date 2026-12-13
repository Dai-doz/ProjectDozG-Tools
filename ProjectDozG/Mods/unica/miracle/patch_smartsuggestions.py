#!/usr/bin/env python3
import re
import sys

from smali_patcher import SmaliFile, find_smali


def patch_notification_summary(ss_dir: str) -> None:
    target = find_smali(
        ss_dir,
        "com/samsung/android/smartsuggestions/feature/aisuggestion/category/spec/categories/b.smali",
        required=False,
    )
    if target is None:
        return
    sf = SmaliFile(target)
    old_act = "com.samsung.android.smartsuggestions.feature.aisuggestion.briefsettings.notification.BriefNotificationSummarySettingsActivity"
    new_act = "com.samsung.android.smartsuggestions.feature.aisuggestion.briefsettings.contents.BriefContentsSubSettingsActivity"
    if old_act not in sf.text:
        return
    sf.text = re.sub(
        rf'const-string ([vp]\d+), "{re.escape(old_act)}"\s+'
        r"(invoke-static \{[^\}]+\}, Lcom/samsung/android/smartsuggestions/feature/aisuggestion/category/spec/categories/CategoryPlatformActionsKt;->explicitActivityIntent\$default\([^\)]+\)Landroid/content/Intent;\s+"
        r"move-result-object \1)",
        f'''const-string \\1, "{new_act}"

    \\2

    const-string v2, "parent_key"

    const-string v3, "summary_notification"

    invoke-virtual {{\\1, v2, v3}}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object \\1''',
        sf.text,
        count=1,
    )
    sf.write()


def patch_llm_stub(ss_dir: str) -> None:
    target = find_smali(
        ss_dir,
        "com/samsung/android/smartsuggestions/feature/aisuggestion/ui/policy/LLMPolicy.smali",
        required=False,
    )
    if target is None:
        return
    sf = SmaliFile(target)
    if '"stub"' in sf.text and "getOndeviceCapability" in sf.text:
        return
    sf.text = re.sub(
        r"new-instance ([vp]\d+), Lorg/json/JSONArray;\s+"
        r"(invoke-virtual \{([vp]\d+)\}, Lcom/samsung/android/sdk/scs/ai/language/Configuration;->getOndeviceCapability\(\)Ljava/lang/String;\s+"
        r"move-result-object ([vp]\d+))\s+"
        r"invoke-direct \{\1, \4\}, Lorg/json/JSONArray;-><init>\(Ljava/lang/String;\)V",
        r"""\2

    const-string \1, "stub"

    invoke-virtual {\1, \4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result \1

    if-eqz \1, :unica_parse_ondevice_capability

    invoke-virtual {\3}, Lcom/samsung/android/sdk/scs/ai/language/Configuration;->release()V

    return v3

    :unica_parse_ondevice_capability
    new-instance \1, Lorg/json/JSONArray;

    invoke-direct {\1, \4}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V""",
        sf.text,
        count=1,
    )
    sf.write()


def main() -> int:
    ss_dir = sys.argv[1]
    patch_notification_summary(ss_dir)
    patch_llm_stub(ss_dir)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
