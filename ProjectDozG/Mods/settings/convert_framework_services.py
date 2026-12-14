#!/usr/bin/env python3
"""Convert archived upstream diffs into build-time text edits and Smali overlays.

This maintainer tool reads the reference .patch files only while regenerating
the checked-in converted data. The ROM build uses apply_framework_services.py
and never reads or executes a .patch file.
"""

from __future__ import annotations

import hashlib
import json
import pathlib
import re
import shutil


ROOT = pathlib.Path(__file__).resolve().parent
UPSTREAM = ROOT / "upstream"
CONVERTED = UPSTREAM / "converted"
BRANCHES = ("sixteen-qpr2", "seventeen")
ARTIFACTS = ("framework", "services")


def safe_path(raw: str) -> str:
    path = pathlib.PurePosixPath(raw)
    if path.is_absolute() or ".." in path.parts:
        raise RuntimeError(f"Unsafe Smali path in upstream diff: {raw}")
    if not path.parts or not path.parts[0].startswith("smali"):
        raise RuntimeError(f"Expected a Smali dex path in upstream diff: {raw}")
    return str(path)


def parse_file_diff(section: str) -> tuple[str, bool, list[dict[str, str]]]:
    header = re.search(r"(?m)^\+\+\+ b/(.+)$", section)
    if header is None:
        raise RuntimeError("Diff entry has no destination path")
    rel_path = safe_path(header.group(1))
    is_new_file = bool(re.search(r"(?m)^new file mode ", section))
    hunks: list[dict[str, str]] = []
    old_lines: list[str] | None = None
    new_lines: list[str] | None = None
    previous_prefix: str | None = None

    def finish_hunk() -> None:
        nonlocal old_lines, new_lines
        if old_lines is None or new_lines is None:
            return
        old = "".join(old_lines)
        new = "".join(new_lines)
        if old != new:
            hunks.append({"old": old, "new": new})
        old_lines = None
        new_lines = None

    for raw_line in section.splitlines(keepends=True):
        if raw_line.startswith("-- "):
            finish_hunk()
            break
        if raw_line.startswith("@@"):
            finish_hunk()
            old_lines, new_lines = [], []
            previous_prefix = None
            continue
        if old_lines is None or new_lines is None:
            continue

        line = raw_line[:-1] if raw_line.endswith("\n") else raw_line
        if line.startswith("\\ No newline at end of file"):
            if previous_prefix in (" ", "-") and old_lines:
                old_lines[-1] = old_lines[-1].removesuffix("\n")
            if previous_prefix in (" ", "+") and new_lines:
                new_lines[-1] = new_lines[-1].removesuffix("\n")
            continue

        # Several archived diffs were generated with empty context lines that
        # lost git's leading context-space marker. They remain source context.
        if line == "":
            old_lines.append("\n")
            new_lines.append("\n")
            previous_prefix = " "
            continue

        prefix = line[:1]
        if prefix not in (" ", "+", "-"):
            continue
        content = line[1:]
        if raw_line.endswith("\n"):
            content += "\n"
        if prefix in (" ", "-"):
            old_lines.append(content)
        if prefix in (" ", "+"):
            new_lines.append(content)
        previous_prefix = prefix

    finish_hunk()
    if is_new_file and (not hunks or any(hunk["old"] for hunk in hunks)):
        raise RuntimeError(f"Malformed new Smali file diff: {rel_path}")
    if not is_new_file and any(not hunk["old"] for hunk in hunks):
        raise RuntimeError(f"Edit has no old-text anchor: {rel_path}")
    return rel_path, is_new_file, hunks


def apply_generated_edit(text: str, rel_path: str, hunk: dict[str, str]) -> str:
    old = hunk["old"]
    matches = text.count(old)
    if matches != 1:
        raise RuntimeError(
            f"Cannot compose converted overlay {rel_path}: expected one old-text "
            f"match, found {matches}"
        )
    return text.replace(old, hunk["new"], 1)


def convert_artifact(branch: str, artifact: str) -> dict[str, object]:
    source = UPSTREAM / branch / "smali/system/framework" / f"{artifact}.jar"
    if not source.is_dir():
        raise RuntimeError(f"Upstream source directory missing: {source}")

    edits: list[dict[str, object]] = []
    overlay_bodies: dict[str, str] = {}
    for patch_path in sorted(source.glob("*.patch")):
        patch_text = patch_path.read_text(encoding="utf-8")
        sections = re.split(r"(?m)(?=^diff --git )", patch_text)
        for section in sections:
            if not section.startswith("diff --git "):
                continue
            rel_path, is_new_file, hunks = parse_file_diff(section)
            if is_new_file:
                if rel_path in overlay_bodies:
                    raise RuntimeError(f"Duplicate new Smali class in archive: {rel_path}")
                overlay_bodies[rel_path] = "".join(hunk["new"] for hunk in hunks)
                continue
            if not hunks:
                continue
            edits.append({"path": rel_path, "source": patch_path.name, "hunks": hunks})

    # Compose changes to newly introduced classes now. This leaves the build
    # with a single base overlay and ordered old-text edits, just like existing
    # classes, while also recording the exact final class content for conflict
    # detection and safe reruns.
    final_overlays = dict(overlay_bodies)
    for edit in edits:
        rel_path = str(edit["path"])
        if rel_path not in final_overlays:
            continue
        for hunk in edit["hunks"]:
            final_overlays[rel_path] = apply_generated_edit(
                final_overlays[rel_path], rel_path, hunk
            )

    output = CONVERTED / branch / artifact
    overlay_root = output / "overlays"
    shutil.rmtree(output, ignore_errors=True)
    overlay_root.mkdir(parents=True, exist_ok=True)
    new_classes: list[dict[str, str]] = []
    for rel_path, body in sorted(overlay_bodies.items()):
        relative_class = pathlib.PurePosixPath(*pathlib.PurePosixPath(rel_path).parts[1:])
        base_file = overlay_root / relative_class
        base_file.parent.mkdir(parents=True, exist_ok=True)
        base_file.write_text(body, encoding="utf-8", newline="")
        new_classes.append(
            {
                "path": rel_path,
                "sha256": hashlib.sha256(body.encode("utf-8")).hexdigest(),
                "final_sha256": hashlib.sha256(final_overlays[rel_path].encode("utf-8")).hexdigest(),
            }
        )

    manifest = {
        "format": 1,
        "branch": branch,
        "artifact": artifact,
        "edits": edits,
        "new_classes": new_classes,
    }
    (output / "direct_edits.json").write_text(
        json.dumps(manifest, indent=2, ensure_ascii=False) + "\n",
        encoding="utf-8",
    )
    return manifest


def main() -> int:
    total_edits = total_new_classes = 0
    for branch in BRANCHES:
        for artifact in ARTIFACTS:
            manifest = convert_artifact(branch, artifact)
            total_edits += sum(len(edit["hunks"]) for edit in manifest["edits"])
            total_new_classes += len(manifest["new_classes"])
    print(
        f"Converted framework/services for {len(BRANCHES)} branches: "
        f"{total_edits} anchored edits and {total_new_classes} Smali overlays"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
