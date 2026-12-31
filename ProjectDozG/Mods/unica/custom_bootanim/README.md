# Custom boot animation

By minhmc2007, from [ProjectUI9](https://github.com/minhmc2007/ProjectUI9) (release v9.0-rc14).

## Notes
- Choose it in the UI settings page: Custom bootanimation. A change shows on the next boot.
- The build downloads the worker scripts, ffmpeg, ffprobe and openqmg from the pinned release and checks its SHA-256.
- The service runs as root in its own SELinux domain, `unica_bootanim`, which is **permissive**. It also decodes the media you pick as root, so only use files you trust.
- Custom files live in `/data/unica_bootanim`. Nothing under `/system/media` is overwritten; the files are bind mounted at boot.
- Restore in the same page brings back the ROM animation after a reboot.
