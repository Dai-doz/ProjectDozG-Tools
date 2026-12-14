#!/usr/bin/env python3
"""Apply converted side-fingerprint Smali edits without running .patch files."""

from __future__ import annotations

import json
import pathlib
import re
import shutil
import sys

from smali_patcher import find_smali, remove_smali_classes


ROOT = pathlib.Path(__file__).resolve().parent
CONVERTED = ROOT / "converted"
MANIFEST_PATH = CONVERTED / "direct_edits.json"
ARTIFACTS = ("services", "settings", "systemui")


def _apply_hunks(artifact: str, source_path: str, hunks: list[dict[str, str]], root: pathlib.Path) -> bool:
    smali_path = find_smali(root, source_path)
    text = smali_path.read_text(encoding="utf-8")
    changed = False
    for index, hunk in enumerate(hunks, start=1):
        old = hunk["old"]
        new = hunk["new"]
        if old in text:
            matches = text.count(old)
            if matches != 1:
                raise RuntimeError(
                    f"{artifact}/{source_path}: converted edit {index} "
                    f"is ambiguous ({matches} matches)"
                )
            text = text.replace(old, new, 1)
            changed = True
        elif new in text:
            # The edit is already present, making reruns safe.
            continue
        else:
            raise RuntimeError(
                f"{artifact}/{source_path}: converted edit {index} has no "
                "matching source text; firmware Smali differs from the archive"
            )
    if changed:
        smali_path.write_text(text, encoding="utf-8", newline="")
    return changed


def _install_new_classes(artifact: str, rel_paths: list[str], root: pathlib.Path) -> int:
    overlays = CONVERTED / "overlays" / artifact
    installed = 0
    for rel in rel_paths:
        source = overlays / rel
        if not source.is_file():
            raise RuntimeError(f"Converted class overlay missing: {source}")
        existing = find_smali(root, rel, required=False)
        expected = source.read_text(encoding="utf-8")
        if existing is not None:
            if existing.read_text(encoding="utf-8") != expected:
                raise RuntimeError(
                    f"{artifact}/{rel}: a different class with the same name already exists"
                )
            continue

        parts = pathlib.PurePosixPath(rel).parts
        preferred_dex = parts[0] if parts and (parts[0] == "smali" or parts[0].startswith("smali_classes")) else None
        rel_class = pathlib.PurePosixPath(*parts[1:]) if preferred_dex else pathlib.PurePosixPath(rel)
        target_dex = root / preferred_dex if preferred_dex and (root / preferred_dex).is_dir() else None
        if target_dex is None:
            dex_dirs = sorted(
                [p for p in root.iterdir() if p.is_dir() and (p.name == "smali" or re.fullmatch(r"smali_classes\d+", p.name))],
                key=lambda p: 1 if p.name == "smali" else int(p.name.removeprefix("smali_classes")),
            )
            if not dex_dirs:
                raise RuntimeError(f"No decoded Smali dex directory in {root}")
            target_dex = dex_dirs[-1]

        target = target_dex / rel_class
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(source, target)
        installed += 1
    return installed


def _set_implements(root: pathlib.Path, rel: str, interface: str, *, add: bool) -> None:
    path = find_smali(root, rel)
    text = path.read_text(encoding="utf-8")
    directive = f".implements {interface}"
    if directive in text:
        return

    lines = text.splitlines(keepends=True)
    implements = [i for i, line in enumerate(lines) if line.lstrip().startswith(".implements ")]
    if add:
        super_line = next((i for i, line in enumerate(lines) if line.lstrip().startswith(".super ")), None)
        if super_line is None:
            raise RuntimeError(f"{path.name}: .super directive not found")
        lines.insert(super_line + 1, directive + "\n")
    else:
        if len(implements) != 1:
            raise RuntimeError(
                f"{path.name}: expected one .implements declaration to replace, found {len(implements)}"
            )
        lines[implements[0]] = lines[implements[0]].replace(
            lines[implements[0]].strip(), directive
        )
    path.write_text("".join(lines), encoding="utf-8", newline="")


def _apply_customize_steps(roots: dict[str, pathlib.Path]) -> None:
    _set_implements(
        roots["services"],
        "smali/com/android/server/biometrics/sensors/fingerprint/SemFingerprintServiceExtImpl.smali",
        "Lcom/android/server/biometrics/sensors/fingerprint/SemFpHalLifecycleListener;",
        add=True,
    )
    _set_implements(
        roots["settings"],
        "smali_classes4/com/samsung/android/settings/biometrics/fingerprint/SuwFingerprintUsefulFeature$$ExternalSyntheticLambda1.smali",
        "Landroid/widget/CompoundButton$OnCheckedChangeListener;",
        add=False,
    )
    _set_implements(
        roots["systemui"],
        "smali/com/android/keyguard/KeyguardSecUpdateMonitorImpl$$ExternalSyntheticLambda28.smali",
        "Ljava/util/function/Consumer;",
        add=False,
    )

    remove_smali_classes(
        roots["settings"],
        [
            "com/samsung/android/settings/biometrics/fingerprint/SuwFingerprintUsefulFeature$$ExternalSyntheticLambda4.smali",
            "com/samsung/android/settings/biometrics/fingerprint/SuwFingerprintUsefulFeature$$ExternalSyntheticLambda9.smali",
            "com/samsung/android/settings/biometrics/fingerprint/SuwFingerprintUsefulFeature$1.smali",
        ],
    )
    remove_smali_classes(
        roots["systemui"],
        [
            f"com/android/keyguard/KeyguardSecUpdateMonitorImpl$$ExternalSyntheticLambda{number}.smali"
            for number in (24, 29, 33, 40, 42)
        ],
    )


def main() -> int:
    if len(sys.argv) != 4:
        raise SystemExit("Usage: apply_direct_edits.py <services-smali> <settings-smali> <systemui-smali>")
    roots = {
        artifact: pathlib.Path(argument)
        for artifact, argument in zip(ARTIFACTS, sys.argv[1:], strict=True)
    }
    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    if manifest.get("format") != 1:
        raise RuntimeError(f"Unsupported converted side-FP format: {manifest.get('format')}")

    total_edits = 0
    total_new = 0
    for artifact in ARTIFACTS:
        if not roots[artifact].is_dir():
            raise RuntimeError(f"Decoded {artifact} directory not found: {roots[artifact]}")
        entry = manifest["artifacts"][artifact]
        for file_entry in entry["edits"]:
            _apply_hunks(artifact, file_entry["path"], file_entry["hunks"], roots[artifact])
            total_edits += len(file_entry["hunks"])
        total_new += _install_new_classes(artifact, entry["new_files"], roots[artifact])

    _apply_customize_steps(roots)
    print(
        f"Applied converted side-FP edits to services, Settings, and SystemUI "
        f"({total_edits} source edits; {total_new} new classes)"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
