#!/usr/bin/env python3
import pathlib
import sys

from smali_patcher import copy_overlay_tree


def main() -> int:
    framework_dir = sys.argv[1]
    mod_dir = pathlib.Path(__file__).resolve().parent
    copy_overlay_tree(mod_dir / "files/framework.jar", framework_dir)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
