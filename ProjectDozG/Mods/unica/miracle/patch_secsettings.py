#!/usr/bin/env python3
import pathlib
import sys


def main() -> int:
    settings_dir = pathlib.Path(sys.argv[1])
    bools = settings_dir / "res/values/bools.xml"
    if bools.is_file():
        text = bools.read_text()
        text = text.replace(
            '<bool name="config_na_enable">false</bool>',
            '<bool name="config_na_enable">true</bool>',
        )
        bools.write_text(text)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
