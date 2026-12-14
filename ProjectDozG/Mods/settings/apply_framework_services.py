#!/usr/bin/env python3
"""Apply converted framework/services Smali edits without patch utilities."""

from __future__ import annotations

import hashlib
import json
import pathlib
import re
import shutil
import sys


ROOT = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT.parent / "unica_mods"))
from smali_patcher import find_smali  # noqa: E402


CONVERTED = ROOT / "upstream/converted"


def digest(text: str) -> str:
    return hashlib.sha256(text.encode("utf-8")).hexdigest()


def smali_dex_dirs(root: pathlib.Path) -> list[pathlib.Path]:
    dirs = [
        path
        for path in root.iterdir()
        if path.is_dir()
        and (path.name == "smali" or re.fullmatch(r"smali_classes\d+", path.name))
    ]
    return sorted(
        dirs,
        key=lambda path: 1
        if path.name == "smali"
        else int(path.name.removeprefix("smali_classes")),
    )


def overlay_file(overlay_root: pathlib.Path, rel_path: str) -> pathlib.Path:
    parts = pathlib.PurePosixPath(rel_path).parts
    return overlay_root.joinpath(*parts[1:])


def install_overlays(
    artifact: str,
    root: pathlib.Path,
    overlay_root: pathlib.Path,
    new_classes: list[dict[str, str]],
) -> None:
    dex_dirs = smali_dex_dirs(root)
    if not dex_dirs:
        raise RuntimeError(f"No decoded Smali dex directories in {root}")

    for entry in new_classes:
        rel_path = entry["path"]
        source = overlay_file(overlay_root, rel_path)
        if not source.is_file():
            raise RuntimeError(f"Converted {artifact} overlay is missing: {source}")
        source_text = source.read_text(encoding="utf-8")
        if digest(source_text) != entry["sha256"]:
            raise RuntimeError(f"Converted {artifact} overlay checksum mismatch: {source}")

        existing = find_smali(root, rel_path, required=False)
        if existing is not None:
            existing_hash = digest(existing.read_text(encoding="utf-8"))
            if existing_hash not in (entry["sha256"], entry["final_sha256"]):
                raise RuntimeError(
                    f"{artifact}/{rel_path}: existing class conflicts with the "
                    "converted upstream class"
                )
            continue

        parts = pathlib.PurePosixPath(rel_path).parts
        preferred = parts[0]
        target_dex = root / preferred
        if not target_dex.is_dir():
            target_dex = dex_dirs[-1]
        target = target_dex.joinpath(*parts[1:])
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(source, target)


def apply_edit(
    artifact: str,
    root: pathlib.Path,
    rel_path: str,
    hunks: list[dict[str, str]],
    source_name: str,
) -> int:
    path = find_smali(root, rel_path)
    text = path.read_text(encoding="utf-8")
    changes = 0
    for index, hunk in enumerate(hunks, start=1):
        old, new = hunk["old"], hunk["new"]
        old_matches = text.count(old)
        if old_matches == 1:
            text = text.replace(old, new, 1)
            changes += 1
            continue
        if old_matches > 1:
            raise RuntimeError(
                f"{artifact}/{rel_path} ({source_name}, edit {index}): "
                f"old-text anchor is ambiguous ({old_matches} matches)"
            )
        new_matches = text.count(new)
        if new_matches == 1:
            continue
        raise RuntimeError(
            f"{artifact}/{rel_path} ({source_name}, edit {index}): expected "
            f"one source anchor, found {old_matches}; converted text present "
            f"{new_matches} times"
        )

    if changes:
        path.write_text(text, encoding="utf-8", newline="")
    return changes


def apply(branch: str, artifact: str, root: pathlib.Path) -> None:
    if branch not in ("sixteen-qpr2", "seventeen"):
        raise RuntimeError(f"Unsupported Settings patch branch: {branch}")
    if artifact not in ("framework", "services"):
        raise RuntimeError(f"Unsupported Settings patch artifact: {artifact}")
    if not root.is_dir():
        raise RuntimeError(f"Decoded {artifact} directory not found: {root}")

    converted_dir = CONVERTED / branch / artifact
    manifest_path = converted_dir / "direct_edits.json"
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    if (manifest.get("format"), manifest.get("branch"), manifest.get("artifact")) != (
        1,
        branch,
        artifact,
    ):
        raise RuntimeError(f"Invalid converted manifest: {manifest_path}")

    install_overlays(
        artifact,
        root,
        converted_dir / "overlays",
        manifest["new_classes"],
    )
    total_edits = 0
    for edit in manifest["edits"]:
        total_edits += apply_edit(
            artifact,
            root,
            edit["path"],
            edit["hunks"],
            edit["source"],
        )

    for entry in manifest["new_classes"]:
        installed = find_smali(root, entry["path"])
        actual = digest(installed.read_text(encoding="utf-8"))
        if actual != entry["final_sha256"]:
            raise RuntimeError(
                f"{artifact}/{entry['path']}: converted class did not reach "
                "its expected final content"
            )

    print(
        f"Applied Settings upstream edits to {artifact} ({branch}): "
        f"{total_edits} text replacements, {len(manifest['new_classes'])} classes"
    )


def main() -> int:
    if len(sys.argv) != 4:
        raise SystemExit(
            "Usage: apply_framework_services.py <branch> <framework|services> <decoded-dir>"
        )
    apply(sys.argv[1], sys.argv[2], pathlib.Path(sys.argv[3]))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
