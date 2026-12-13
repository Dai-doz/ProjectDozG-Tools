#!/usr/bin/env python3
"""Hunk-free Smali, XML, and overlay patching utilities for ProjectDozG UN1CA mods."""

from __future__ import annotations

import pathlib
import re
import shutil
from typing import Callable, Iterable, Optional


def _smali_dirs(root: pathlib.Path) -> list[pathlib.Path]:
    """Return smali* dex directories sorted in dex order (smali, smali_classes2, ...)."""
    dirs: list[tuple[int, pathlib.Path]] = []
    for p in root.iterdir():
        if not p.is_dir():
            continue
        if p.name == "smali":
            dirs.append((1, p))
        elif p.name.startswith("smali_classes"):
            suffix = p.name[len("smali_classes"):]
            if suffix.isdigit():
                dirs.append((int(suffix), p))
    dirs.sort(key=lambda item: item[0])
    return [p for _, p in dirs]


def find_smali(
    root: str | pathlib.Path,
    class_rel_path: str,
    *,
    required: bool = True,
) -> Optional[pathlib.Path]:
    """Locate a smali file across any smali* dex directory.

    ``class_rel_path`` may start with ``smali/`` or ``smali_classesN/`` or be a
    bare class path like ``com/android/server/pm/InstallPackageHelper.smali``.
    """
    root_path = pathlib.Path(root)
    rel = class_rel_path.lstrip("/")
    if rel.startswith("smali/") or rel.startswith("smali_classes"):
        direct = root_path / rel
        if direct.is_file():
            return direct
        parts = rel.split("/", 1)
        rel = parts[1] if len(parts) == 2 else rel

    for d in _smali_dirs(root_path):
        candidate = d / rel
        if candidate.is_file():
            return candidate

    if required:
        raise RuntimeError(f"Smali not found in {root_path}: {class_rel_path}")
    return None


def find_smali_by_text(
    root: str | pathlib.Path,
    needle: str,
    *,
    path_glob: str = "*.smali",
) -> list[pathlib.Path]:
    """Find all smali files under ``root`` containing ``needle``."""
    root_path = pathlib.Path(root)
    matches: list[pathlib.Path] = []
    for d in _smali_dirs(root_path):
        for p in d.rglob(path_glob):
            if needle in p.read_text(errors="replace"):
                matches.append(p)
    return matches


def remove_smali_classes(root: str | pathlib.Path, class_rel_paths: Iterable[str]) -> int:
    """Remove smali files across any smali* dex directory. Returns count removed."""
    root_path = pathlib.Path(root)
    removed = 0
    smali_dirs = _smali_dirs(root_path)
    for rel in class_rel_paths:
        rel_clean = rel.lstrip("/")
        if rel_clean.startswith("smali/") or rel_clean.startswith("smali_classes"):
            rel_clean = rel_clean.split("/", 1)[1]
        for d in smali_dirs:
            target = d / rel_clean
            if target.is_file():
                target.unlink()
                removed += 1
    return removed


def copy_overlay_tree(
    src_root: str | pathlib.Path,
    dst_root: str | pathlib.Path,
    *,
    auto_dex_classes: bool = False,
) -> None:
    """Copy a directory tree of new/replacement files into a decoded APK/JAR."""
    src = pathlib.Path(src_root)
    dst = pathlib.Path(dst_root)
    if not src.is_dir():
        raise RuntimeError(f"Overlay directory not found: {src}")

    dex_dirs = _smali_dirs(dst)
    target_dex_name = dex_dirs[-1].name if (auto_dex_classes and dex_dirs) else None

    for item in src.rglob("*"):
        if item.is_dir():
            continue
        rel = item.relative_to(src)
        parts = list(rel.parts)
        if auto_dex_classes and target_dex_name and parts and (
            parts[0] == "smali" or parts[0].startswith("smali_classes")
        ):
            # If the explicit smali_classesN doesn't exist yet, place in that
            # numbered dex (which apktool builds as a new dex) or keep exact name.
            pass
        out_path = dst / rel
        out_path.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(item, out_path)


def install_smali_file(
    src_file: str | pathlib.Path,
    dst_apk_root: str | pathlib.Path,
    rel_class_path: str,
    *,
    preferred_dex: Optional[str] = None,
) -> pathlib.Path:
    """Install a smali class file into ``dst_apk_root`` avoiding dex collisions."""
    dst = pathlib.Path(dst_apk_root)
    rel = rel_class_path.lstrip("/")
    if rel.startswith("smali/") or rel.startswith("smali_classes"):
        rel = rel.split("/", 1)[1]

    # Replace existing class in whichever dex owns it, otherwise use preferred_dex or highest dex.
    existing = find_smali(dst, rel, required=False)
    if existing is not None:
        target = existing
    elif preferred_dex:
        target = dst / preferred_dex / rel
    else:
        dex_dirs = _smali_dirs(dst)
        dex_dir = dex_dirs[-1] if dex_dirs else (dst / "smali")
        target = dex_dir / rel

    target.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(src_file, target)
    return target


def install_new_smali_tree(
    src_root: str | pathlib.Path,
    dst_apk_root: str | pathlib.Path,
    *,
    force_new_dex: bool = True,
) -> pathlib.Path:
    """Install a tree of new smali classes into a contiguous dex directory."""
    src = pathlib.Path(src_root)
    dst = pathlib.Path(dst_apk_root)
    if not src.is_dir():
        raise RuntimeError(f"Smali source directory not found: {src}")

    dex_dirs = _smali_dirs(dst)
    if force_new_dex:
        next_idx = len(dex_dirs) + 1
        target_dex = dst / ("smali" if next_idx == 1 else f"smali_classes{next_idx}")
    else:
        target_dex = dex_dirs[-1] if dex_dirs else (dst / "smali")

    for item in src.rglob("*.smali"):
        rel = item.relative_to(src)
        parts = list(rel.parts)
        if parts and (parts[0] == "smali" or parts[0].startswith("smali_classes")):
            rel_class = pathlib.Path(*parts[1:])
        else:
            rel_class = rel
        existing = find_smali(dst, rel_class.as_posix(), required=False)
        out = existing if existing is not None else (target_dex / rel_class)
        out.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(item, out)

    return target_dex


class SmaliFile:
    """Method-scoped, hunk-free editor for a decoded smali file."""

    def __init__(self, path: str | pathlib.Path):
        self.path = pathlib.Path(path)
        self.text = self.path.read_text()

    def _method_span(self, sig: str) -> tuple[int, int, int]:
        """Return (method_start, header_line_end, method_end_exclusive) for ``sig``."""
        pattern = re.compile(
            rf"^[ \t]*\.method\b[^\n]*\b{re.escape(sig)}[ \t]*$",
            re.MULTILINE,
        )
        # Fallback for constructors/special names where \b before <init> fails.
        m = pattern.search(self.text)
        if m is None:
            pattern2 = re.compile(
                rf"^[ \t]*\.method\b[^\n]*[ \t]{re.escape(sig)}[ \t]*$",
                re.MULTILINE,
            )
            m = pattern2.search(self.text)
        if m is None:
            raise RuntimeError(f"{self.path.name}: method not found: {sig}")
        start = m.start()
        header_end = m.end()
        end_m = re.search(r"^[ \t]*\.end method\b[^\n]*", self.text[header_end:], re.MULTILINE)
        if end_m is None:
            raise RuntimeError(f"{self.path.name}: .end method not found for {sig}")
        end = header_end + end_m.end()
        return start, header_end, end

    def has_method(self, sig: str) -> bool:
        try:
            self._method_span(sig)
            return True
        except RuntimeError:
            return False

    def get_method(self, sig: str) -> str:
        start, _, end = self._method_span(sig)
        return self.text[start:end]

    def replace_method(self, sig: str, new_method: str) -> None:
        start, _, end = self._method_span(sig)
        self.text = self.text[:start] + new_method.strip("\n") + self.text[end:]

    def replace_method_body(self, sig: str, new_body: str) -> None:
        start, header_end, end = self._method_span(sig)
        header = self.text[start:header_end]
        replacement = f"{header}\n{new_body.strip(chr(10))}\n.end method"
        self.text = self.text[:start] + replacement + self.text[end:]

    def remove_method(self, sig: str) -> None:
        start, _, end = self._method_span(sig)
        # Trim trailing blank lines right after .end method
        after = self.text[end:]
        while after.startswith("\n\n"):
            after = after[1:]
        self.text = self.text[:start].rstrip("\n") + "\n\n" + after.lstrip("\n")

    def ensure_method(self, sig: str, method_text: str) -> None:
        if self.has_method(sig):
            self.replace_method(sig, method_text)
        else:
            self.append_method(method_text)

    def append_method(self, method_text: str) -> None:
        self.text = self.text.rstrip() + "\n\n" + method_text.strip("\n") + "\n"

    def ensure_locals(self, sig: str, min_locals: int) -> None:
        start, header_end, end = self._method_span(sig)
        segment = self.text[header_end:end]
        m = re.search(r"^([ \t]*\.locals[ \t]+)(\d+)", segment, re.MULTILINE)
        if m and int(m.group(2)) < min_locals:
            segment = segment[:m.start(2)] + str(min_locals) + segment[m.end(2):]
            self.text = self.text[:header_end] + segment + self.text[end:]

    def add_field(self, field_decl: str, section: str = "# instance fields") -> None:
        field_name = field_decl.strip().split(":")[0]
        if field_name in self.text:
            return
        for marker in (section, "# static fields", "# direct methods", "# virtual methods"):
            idx = self.text.find(marker)
            if idx >= 0:
                line_end = self.text.find("\n", idx)
                if line_end < 0:
                    line_end = len(self.text)
                self.text = (
                    self.text[: line_end + 1]
                    + field_decl.strip()
                    + "\n\n"
                    + self.text[line_end + 1 :].lstrip("\n")
                )
                return
        raise RuntimeError(f"{self.path.name}: no suitable section found to insert field {field_decl}")

    def remove_field(self, field_prefix: str) -> None:
        lines = self.text.splitlines(keepends=True)
        out: list[str] = []
        skip_blank = False
        for line in lines:
            if line.lstrip().startswith(field_prefix):
                skip_blank = True
                continue
            if skip_blank and line.strip() == "":
                skip_blank = False
                continue
            skip_blank = False
            out.append(line)
        self.text = "".join(out)

    def edit_method(self, sig: str, fn: Callable[[str], str]) -> None:
        start, _, end = self._method_span(sig)
        segment = self.text[start:end]
        updated = fn(segment)
        if updated == segment:
            raise RuntimeError(f"{self.path.name}: edit_method produced no change in {sig}")
        self.text = self.text[:start] + updated + self.text[end:]

    def replace_in_method(
        self,
        sig: str,
        old: str,
        new: str,
        *,
        count: int = 1,
        label: str = "",
        allow_noop_if_present: bool = False,
    ) -> None:
        start, _, end = self._method_span(sig)
        segment = self.text[start:end]
        if allow_noop_if_present and new in segment and old not in segment:
            return
        found = segment.count(old)
        if count > 0 and found != count:
            raise RuntimeError(
                f"{self.path.name}: {label or old.splitlines()[0]} in {sig}: "
                f"expected {count} match(es), found {found}"
            )
        if found == 0:
            raise RuntimeError(f"{self.path.name}: {label or old.splitlines()[0]} not found in {sig}")
        updated = segment.replace(old, new, count if count > 0 else -1)
        self.text = self.text[:start] + updated + self.text[end:]

    def regex_in_method(
        self,
        sig: str,
        pattern: str,
        repl: str | Callable[[re.Match[str]], str],
        *,
        count: int = 1,
        flags: int = re.MULTILINE,
        label: str = "",
    ) -> None:
        start, _, end = self._method_span(sig)
        segment = self.text[start:end]
        updated, n = re.subn(pattern, repl, segment, count=count if count > 0 else 0, flags=flags)
        if n == 0 or (count > 0 and n != count):
            raise RuntimeError(
                f"{self.path.name}: regex {label or pattern} in {sig}: "
                f"expected {count}, matched {n}"
            )
        self.text = self.text[:start] + updated + self.text[end:]

    def replace(self, old: str, new: str, *, count: int = 1, label: str = "") -> None:
        found = self.text.count(old)
        if count > 0 and found != count:
            raise RuntimeError(
                f"{self.path.name}: {label or old.splitlines()[0]}: expected {count} match(es), found {found}"
            )
        if found == 0:
            raise RuntimeError(f"{self.path.name}: {label or old.splitlines()[0]} not found")
        self.text = self.text.replace(old, new, count if count > 0 else -1)

    def write(self) -> None:
        self.path.write_text(self.text)
