#!/usr/bin/env python3
import re
import sys

from smali_patcher import SmaliFile, find_smali


def patch_app_compaction(services_dir: str) -> None:
    cao_path = find_smali(services_dir, "com/android/server/am/CachedAppOptimizer.smali", required=False)
    if cao_path is not None:
        cao = SmaliFile(cao_path)
        if ".field static final DEFAULT_USE_COMPACTION:Z = true" in cao.text:
            cao.replace(
                ".field static final DEFAULT_USE_COMPACTION:Z = true",
                ".field static final DEFAULT_USE_COMPACTION:Z = false",
            )
        if cao.has_method("updateUseCompaction()V"):
            def fix_update(seg: str) -> str:
                return re.sub(
                    r"(^\.method[^\n]*updateUseCompaction\(\)V\s+\.locals \d+\s+)const/4 ([vp]\d+), 0x1(\s+const-string(?:/jumbo)? [vp]\d+, \"activity_manager\")",
                    r"\1const/4 \2, 0x0\3",
                    seg,
                    count=1,
                    flags=re.MULTILINE,
                )
            cao.edit_method("updateUseCompaction()V", lambda s: fix_update(s) if "const/4 v0, 0x1" in s or 'activity_manager' in s else s)
        cao.write()

    dha_path = find_smali(services_dir, "com/android/server/am/DynamicHiddenApp.smali", required=False)
    if dha_path is not None:
        dha = SmaliFile(dha_path)
        for m in re.finditer(r"^[ \t]*\.method\b[^\n]*[ \t]([^\s]+)[ \t]*$", dha.text, re.MULTILINE):
            sig = m.group(1)
            seg = dha.get_method(sig)
            if '"  APPCOMPACTOR_ENABLE "' in seg and "CachedAppOptimizer;->isDebuggable:Z" in seg:
                def patch_dha(body: str) -> str:
                    updated, n = re.subn(
                        r'new-instance ([vp]\d+), Ljava/lang/StringBuilder;\s+'
                        r'const-string ([vp]\d+), "  APPCOMPACTOR_ENABLE "\s+'
                        r'invoke-direct \{\1, \2\}, Ljava/lang/StringBuilder;-><init>\(Ljava/lang/String;\)V\s+'
                        r'iget-object p0, p0, Lcom/android/server/am/DynamicHiddenApp;->mAm:Lcom/android/server/am/ActivityManagerService;\s+'
                        r'iget-object p0, p0, Lcom/android/server/am/ActivityManagerService;->mOomAdjuster:Lcom/android/server/am/OomAdjuster;\s+'
                        r'iget-object p0, p0, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;\s+'
                        r'iget-boolean p0, p0, Lcom/android/server/am/CachedAppOptimizer;->isDebuggable:Z\s+'
                        r'xor-int/lit8 p0, p0, 0x1\s+'
                        r'invoke-static \{\1, p0, (p\d+)\}, [^\n]+',
                        r'const-string p0, "  APPCOMPACTOR_ENABLE false"\n\n    invoke-virtual {\3, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V',
                        body,
                        count=1,
                    )
                    if n == 1:
                        return updated
                    return body
                try:
                    dha.edit_method(sig, patch_dha)
                except RuntimeError:
                    pass
        dha.write()


def patch_haptic_dc_motors(services_dir: str) -> None:
    haptics = SmaliFile(find_smali(services_dir, "com/android/server/vibrator/HapticFeedbackVibrationProvider.smali"))
    changed = False
    for m in re.finditer(r"^[ \t]*\.method\b[^\n]*[ \t]([^\s]+)[ \t]*$", haptics.text, re.MULTILINE):
        sig = m.group(1)
        seg = haptics.get_method(sig)
        if "0xc3d4" not in seg:
            continue

        def add_2713(body: str) -> str:
            if "0x2713" in body:
                return body
            updated, n = re.subn(
                r"(if-eqz ([vp]\d+), (:cond_\w+)\s+)(const v0, 0xc3d4)",
                r"\1const/16 v0, 0x2713\n\n    if-eq \2, v0, \3\n\n    \4",
                body,
                count=1,
            )
            if n != 1:
                raise RuntimeError(f"HapticFeedbackVibrationProvider: 0xc3d4 guard not matched in {sig}")
            return updated

        try:
            haptics.edit_method(sig, add_2713)
            changed = True
        except RuntimeError as e:
            if "produced no change" in str(e):
                changed = True
            else:
                raise
    if not changed:
        raise RuntimeError("HapticFeedbackVibrationProvider: 0xc3d4 site not found")
    haptics.write()


def main() -> int:
    services_dir = sys.argv[1]
    mode = sys.argv[2] if len(sys.argv) > 2 else "all"
    if mode in ("appcompactor", "all"):
        try:
            patch_app_compaction(services_dir)
        except Exception:
            if mode == "appcompactor":
                pass
            else:
                raise
    if mode in ("haptics", "all"):
        patch_haptic_dc_motors(services_dir)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
