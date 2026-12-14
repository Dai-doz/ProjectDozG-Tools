#!/usr/bin/env python3
"""Convert the upstream side-FP diffs into line-number-independent text edits.

This is a maintainer utility only. The build uses the generated JSON and
overlay files; it never invokes a patch utility or reads a .patch file.
"""

from __future__ import annotations

import json
import pathlib
import re
import shutil
import sys


ROOT = pathlib.Path(__file__).resolve().parent
INPUT_DIR = ROOT / "fingerprint"
OUTPUT_DIR = ROOT / "converted"
ARTIFACTS = ("services", "settings", "systemui")


def _safe_path(raw: str) -> pathlib.PurePosixPath:
    path = pathlib.PurePosixPath(raw)
    if path.is_absolute() or ".." in path.parts:
        raise RuntimeError(f"Unsafe archive path: {raw}")
    return path


def _parse_file_diff(section: str) -> tuple[str, bool, list[dict[str, str]]]:
    header = re.search(r"(?m)^\+\+\+ b/(.+)$", section)
    if header is None:
        raise RuntimeError("Diff entry has no destination path")
    path = str(_safe_path(header.group(1)))
    is_new_file = bool(re.search(r"(?m)^new file mode ", section))
    hunks: list[dict[str, str]] = []
    current_old: list[str] | None = None
    current_new: list[str] | None = None
    prior_prefix: str | None = None

    def finish_hunk() -> None:
        nonlocal current_old, current_new
        if current_old is None or current_new is None:
            return
        old = "".join(current_old)
        new = "".join(current_new)
        if old != new:
            hunks.append({"old": old, "new": new})
        current_old = None
        current_new = None

    for raw_line in section.splitlines(keepends=True):
        if raw_line.startswith("@@"):
            finish_hunk()
            current_old = []
            current_new = []
            prior_prefix = None
            continue
        if current_old is None or current_new is None:
            continue

        line = raw_line[:-1] if raw_line.endswith("\n") else raw_line
        if line.startswith("\\ No newline at end of file"):
            # The marker describes the immediately preceding source/result line.
            # Hunk files here use normal Smali newlines, but preserve this case.
            if prior_prefix in (" ", "-") and current_old:
                current_old[-1] = current_old[-1].removesuffix("\n")
            if prior_prefix in (" ", "+") and current_new:
                current_new[-1] = current_new[-1].removesuffix("\n")
            continue

        prefix = line[:1]
        if prefix not in (" ", "+", "-"):
            continue
        content = line[1:]
        if raw_line.endswith("\n"):
            content += "\n"
        if prefix in (" ", "-"):
            current_old.append(content)
        if prefix in (" ", "+"):
            current_new.append(content)
        prior_prefix = prefix

    finish_hunk()
    if is_new_file and hunks:
        if any(hunk["old"] for hunk in hunks):
            raise RuntimeError(f"New file unexpectedly has deleted source lines: {path}")
    return path, is_new_file, hunks


def _parse_archive(artifact: str) -> tuple[list[dict[str, object]], list[tuple[str, str]]]:
    patch_path = INPUT_DIR / f"{artifact}.patch"
    content = patch_path.read_text(encoding="utf-8")
    sections = re.split(r"(?m)(?=^diff --git )", content)
    edits: list[dict[str, object]] = []
    new_files: list[tuple[str, str]] = []
    for section in sections:
        if not section.startswith("diff --git "):
            continue
        path, is_new_file, hunks = _parse_file_diff(section)
        if is_new_file:
            body = "".join(hunk["new"] for hunk in hunks)
            new_files.append((path, body))
        elif hunks:
            for index, hunk in enumerate(hunks, start=1):
                if not hunk["old"]:
                    raise RuntimeError(
                        f"{artifact}:{path}: hunk {index} has no old-text anchor"
                    )
            edits.append({"path": path, "hunks": hunks})
    return edits, new_files


def main() -> int:
    if not INPUT_DIR.is_dir():
        raise RuntimeError(f"Archive directory not found: {INPUT_DIR}")

    shutil.rmtree(OUTPUT_DIR, ignore_errors=True)
    OUTPUT_DIR.mkdir(parents=True)
    manifest: dict[str, object] = {"format": 1, "artifacts": {}}
    total_edits = 0
    total_new_files = 0

    for artifact in ARTIFACTS:
        edits, new_files = _parse_archive(artifact)
        overlay_root = OUTPUT_DIR / "overlays" / artifact
        for rel_path, body in new_files:
            target = overlay_root / _safe_path(rel_path)
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_text(body, encoding="utf-8", newline="")
        manifest["artifacts"][artifact] = {
            "edits": edits,
            "new_files": [path for path, _ in new_files],
        }
        total_edits += sum(len(item["hunks"]) for item in edits)
        total_new_files += len(new_files)

    manifest_path = OUTPUT_DIR / "direct_edits.json"
    manifest_path.write_text(
        json.dumps(manifest, indent=2, ensure_ascii=False) + "\n",
        encoding="utf-8",
    )
    print(
        f"Converted {len(ARTIFACTS)} artifacts, {total_edits} text edits, "
        f"and {total_new_files} new Smali classes into {OUTPUT_DIR}"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
