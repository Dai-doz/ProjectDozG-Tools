#!/usr/bin/env python3
import pathlib
import sys

from smali_patcher import SmaliFile, find_smali


S26_TRANSITION_INFO = (
    "AOD LOCK 0 179 1500 0.17 0.17 0.1 1\\n"
    "AOD HOME 0 479 3000 0.33 0 0.1 1\\n"
    "LOCK HOME_LEFT 180 479 3000 0.17 0.17 0.1 1\\n"
    "LOCK HOME_UP 480 779 3000 0.17 0.17 0.1 1\\n"
    "LOCK HOME_RIGHT 780 1079 3000 0.17 0.17 0.1 1\\n"
    "LOCK TOUCH_LEFT 180 346 3000 0.17 0.17 0.1 1\\n"
    "LOCK TOUCH_UP 480 646 3000 0.17 0.17 0.1 1\\n"
    "LOCK TOUCH_RIGHT 780 946 3000 0.17 0.17 0.1 1"
)

S25_TRANSITION_INFO = (
    "AOD AOD 0 150 1200 0.17 0.17 0.1 1\\n"
    "AOD LOCK 0 350 1000 0.33 0 0.1 1\\n"
    "AOD HOME 0 1020 2500 0.33 0 0.1 1\\n"
    "LOCK HOME 350 1020 1500 0.17 0.17 0.1 1\\n"
    "LOCK TOUCH 350 875 1500 0.17 0.17 0.1 1"
)


def patch_sprite_wallpaper(apk_dir: str) -> None:
    s26_smali = find_smali(apk_dir, "com/samsung/android/wallpaper/live/infinity/c.smali", required=False)
    if s26_smali is not None:
        sf = SmaliFile(s26_smali)
        sf.replace_method_body(
            "<clinit>()V",
            f"""    .locals 1

    const-string v0, "{S26_TRANSITION_INFO}"

    sput-object v0, Lcom/samsung/android/wallpaper/live/infinity/c;->q:Ljava/lang/String;

    return-void""",
        )
        sf.write()
        return

    s25_smali = find_smali(apk_dir, "C1/b.smali", required=False)
    if s25_smali is not None:
        sf = SmaliFile(s25_smali)
        sf.replace_method_body(
            "<clinit>()V",
            f"""    .locals 1

    const-string v0, "{S25_TRANSITION_INFO}"

    sput-object v0, LC1/b;->i:Ljava/lang/String;

    return-void""",
        )
        sf.write()
        return

    raise RuntimeError("Unsupported SpriteWallpaper.apk: neither S26 nor S25 motion class found")


def patch_wallpaper_res(apk_dir: str) -> None:
    info_path = pathlib.Path(apk_dir) / "res/raw/resources_info.json"
    if not info_path.is_file():
        raise RuntimeError(f"Missing {info_path}")
    text = info_path.read_text()

    # S26 90fps -> 60fps metadata
    if '"thumbnail_system_frame_no" : 270' in text:
        text = text.replace('"thumbnail_system_frame_no" : 270', '"thumbnail_system_frame_no" : 180')
        text = text.replace('"thumbnail_lock_frame_no" : 270', '"thumbnail_lock_frame_no" : 180')
        text = text.replace('"thumbnail_frame_no" : 270', '"thumbnail_frame_no" : 180')
        text = text.replace('"frame_no": 270', '"frame_no": 180')
        text = text.replace(
            '"AOD LOCK 0 269 1500 0.17 0.17 0.1 1\\nAOD HOME 0 719 3000 0.33 0 0.1 1\\nLOCK HOME_LEFT 270 719 3000 0.17 0.17 0.1 1\\nLOCK HOME_UP 720 1169 3000 0.17 0.17 0.1 1\\nLOCK HOME_RIGHT 1170 1619 3000 0.17 0.17 0.1 1\\nLOCK TOUCH_LEFT 270 519 3000 0.17 0.17 0.1 1\\nLOCK TOUCH_UP 720 969 3000 0.17 0.17 0.1 1\\nLOCK TOUCH_RIGHT 1170 1419 3000 0.17 0.17 0.1 1"',
            f'"{S26_TRANSITION_INFO}"',
        )
    # S25 120fps -> 60fps metadata
    elif '"thumbnail_system_frame_no" : 2042' in text:
        text = text.replace('"thumbnail_system_frame_no" : 2042', '"thumbnail_system_frame_no" : 1021')
        text = text.replace('"thumbnail_lock_frame_no" : 700', '"thumbnail_lock_frame_no" : 350')
        text = text.replace('"thumbnail_frame_no" : 700', '"thumbnail_frame_no" : 350')
        text = text.replace('"frame_no": 700', '"frame_no": 350')
        text = text.replace(
            '"AOD AOD 0 300 1200 0.17 0.17 0.1 1\\nAOD LOCK 0 700 1000 0.33 0 0.1 1\\nAOD HOME 0 2040 2500 0.33 0 0.1 1\\nLOCK HOME 700 2040 1500 0.17 0.17 0.1 1\\nLOCK TOUCH 700 1750 1500 0.17 0.17 0.1 1"',
            f'"{S25_TRANSITION_INFO}"',
        )
    info_path.write_text(text)


def main() -> int:
    apk_dir = sys.argv[1]
    target = sys.argv[2]
    if target == "sprite":
        patch_sprite_wallpaper(apk_dir)
    elif target == "res":
        patch_wallpaper_res(apk_dir)
    else:
        raise RuntimeError(f"Unknown target: {target}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
