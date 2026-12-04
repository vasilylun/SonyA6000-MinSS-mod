# How to take screenshots on the A6000

The Sony A6000 renders its UI into physical RAM buffers managed by `grm_ma.ko` (visible via `cat /proc/udm/ma_memspace_info`):
- **Native Sony shooting HUD / menus:** `640×480` little-endian **`RGBA4444`** (`0x96000` bytes, double-buffered at `0x92ec0000` / `0x92f56000`).
- **Android apps (e.g. `A6000 Min.SS`):** `640×480` **`RGBA8888`** inside `ws_image_space` (`0x131080` bytes with a `0x5080`-byte header, triple-buffered at `0x91eb8900` / `0x91fe9a00` / `0x924adf00`).

*(Note: Live camera sensor video is composited in hardware by the ISP, so shooting HUD dumps contain the crisp OSD overlay with transparency where the live view sits.)*

---

## 1. Dump the framebuffer on camera (via telnet)

```sh
# Native Sony shooting HUD / menus (640x480 RGBA4444):
dd if=/dev/mem of=/android/data/local/tmp/fb_a.raw bs=4096 skip=601792 count=150
# Android app UI (640x480 RGBA8888; if black, try the other two triple-buffers below):
dd if=/dev/mem of=/android/data/local/tmp/fb_b.raw bs=4096 skip=597688 count=306
```

*(If `fb_a.raw` shows the previous frame, try the second HUD buffer: `skip=601942`. For `fb_b.raw`, the other two triple-buffers are `skip=597993` [offset `0x5a80`] and `skip=599213` [offset `0x5f80`]. You can always confirm live physical addresses with `cat /proc/udm/ma_memspace_info`.)*

---

## 2. Pull the `.raw` files to your PC and convert them

```bash
# Pull the files from A6000 to PC
adb pull /data/local/tmp/fb_a.raw /tmp/fb_a.raw
adb pull /data/local/tmp/fb_b.raw /tmp/fb_b.raw

# Native Sony HUD -> /tmp/hud_dark.png and /tmp/hud_transparent.png
python3 extras/screenshots/convert_hud.py /tmp/fb_a.raw ./screenshots/hud
# Android app UI -> /tmp/app.png
python3 extras/screenshots/convert_app.py /tmp/fb_b.raw ./screenshots/app.png
```

Optional cleanup on camera via telnet: `rm -f /android/data/local/tmp/fb_*.raw`

Options for `convert_app.py`:
- `--offset 0x5a80` (if dumped with `skip=597993`) or `--offset 0x5f80` (if dumped with `skip=599213`)
- `--swap-rb` (if red and blue channels appear inverted)
