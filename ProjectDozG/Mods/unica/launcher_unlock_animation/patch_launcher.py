#!/usr/bin/env python3
"""Wire the unlock animation into TouchWizHome without context-based .patch files.

Methods are located by class and signature, so missing .line directives, shifted
line numbers or a renamed obfuscated class do not break the mod.

Usage: patch_launcher.py <decoded TouchWizHome_2017.apk directory>
"""
import re
import shutil
import sys
from pathlib import Path

FILES = Path(__file__).resolve().parent / "files" / "TouchWizHome_2017.apk"
WRAPPER = "com/android/systemui/shared/system/InteractionJankMonitorWrapper.smali"
BEGIN_SIGNATURES = (
    "begin(Landroid/view/View;I)V",
    "begin(Landroid/view/View;IJ)V",
    "begin(Landroid/view/View;ILjava/lang/String;)V",
)
UNLOCK = "e(Landroid/view/View;JJ)V"
PLAY = "playUnlockAnimation(ZJJ)V"

GUARD = """
    if-eqz p0, :projectdozg_attached

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :projectdozg_attached

    return-void

    :projectdozg_attached
"""

HOOK = """
    const/4 v0, 0x0

    :try_start_hook
    invoke-static {p1, p4, p5}, Lcom/projectdozg/unlock/UnlockAnimationController;->handleUnlock(Landroid/view/View;J)Z

    move-result v0

    if-eqz v0, :projectdozg_root_ready

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    move-object p1, v2

    :projectdozg_root_ready
    :try_end_hook
    goto :projectdozg_after_hook

    :catchall_hook
    move-exception v3

    const/4 v0, 0x0

    :try_start_reset
    invoke-static {}, Lcom/projectdozg/unlock/UnlockAnimationController;->resetCurrent()V
    :try_end_reset
    .catchall {:try_start_reset .. :try_end_reset} :catchall_reset
    goto :projectdozg_after_hook

    :catchall_reset
    move-exception v3

    :projectdozg_after_hook
"""

CATCHES = """    .catchall {:try_start_hook .. :try_end_hook} :catchall_hook
    .catchall {:try_start_reset .. :try_end_reset} :catchall_reset
"""


def fail(message):
    sys.exit(f"! {message}")


def method_pattern(signature):
    return re.compile(
        r"^(\.method [^\n]*?(?<= )" + re.escape(signature) + r"\n)(.*?)(^\.end method)",
        re.M | re.S,
    )


def edit_method(text, signature, marker, min_locals, code, tail=""):
    match = method_pattern(signature).search(text)
    if not match:
        fail(f"Method not found: {signature}")
    head, body, end = match.groups()
    if marker in body:
        return text  # already patched
    locals_line = re.search(r"^    \.locals (\d+)\n", body, re.M)
    if not locals_line:
        fail(f"No .locals in {signature}")
    count = max(int(locals_line.group(1)), min_locals)
    if count > 10:
        fail(f"Too many registers in {signature} (.locals {count})")
    body = (body[:locals_line.start()] + f"    .locals {count}\n" + code
            + body[locals_line.end():] + tail)
    return text[:match.start()] + head + body + end + text[match.end():]


def main():
    if len(sys.argv) != 2:
        fail("Usage: patch_launcher.py <decoded apk dir>")
    root = Path(sys.argv[1])

    wrappers = list(root.glob(f"smali*/{WRAPPER}"))
    if len(wrappers) != 1:
        fail(f"Expected 1 InteractionJankMonitorWrapper, found {len(wrappers)}")

    callbacks = []
    for path in root.glob("smali*/**/*.smali"):
        text = path.read_text(encoding="utf-8")
        if (method_pattern(UNLOCK).search(text) and method_pattern(PLAY).search(text)
                and '"rootView"' in text):
            callbacks.append(path)
    if len(callbacks) != 1:
        fail(f"Expected 1 unlock callback class, found {len(callbacks)}: {callbacks}")

    # Compute every edit before writing, so a failure leaves the APK untouched.
    wrapper = wrappers[0].read_text(encoding="utf-8")
    for signature in BEGIN_SIGNATURES:
        wrapper = edit_method(wrapper, signature, ":projectdozg_attached", 1, GUARD)
    callback = edit_method(callbacks[0].read_text(encoding="utf-8"), UNLOCK,
                           "Lcom/projectdozg/unlock/", 6, HOOK, CATCHES)

    smali_root = root / callbacks[0].relative_to(root).parts[0]
    sources = sorted(FILES.glob("smali*/**/*.smali"))
    if not sources:
        fail(f"No smali files in {FILES}")
    for source in sources:
        target = smali_root / Path(*source.relative_to(FILES).parts[1:])
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(source, target)

    wrappers[0].write_text(wrapper, encoding="utf-8")
    callbacks[0].write_text(callback, encoding="utf-8")
    print(f"  - Added {len(sources)} classes, hooked {callbacks[0].relative_to(root)}")


if __name__ == "__main__":
    main()
