# Instant Screenshot To Text — Linux

Select any area of your screen and instantly copy the text to your clipboard via OCR.

**Shortcut:** `Super + Shift + T`

## How it works

1. Press `Super + Shift + T`
2. Draw a selection around any text on screen
3. Tesseract OCR extracts the text
4. Text is copied to your clipboard
5. A notification confirms what was copied

## Requirements

- GNOME desktop (uses `gnome-screenshot` for area selection)
- `tesseract-ocr`
- `xclip`
- `notify-send` (usually pre-installed on Ubuntu)

## Install

### 1. Install dependencies

```bash
sudo apt install tesseract-ocr xclip
```

### 2. Install the script

```bash
cp screenshot-to-text.sh ~/.local/bin/screenshot-to-text.sh
chmod +x ~/.local/bin/screenshot-to-text.sh
```

### 3. Add the GNOME keyboard shortcut

Open **Settings → Keyboard → Custom Shortcuts** and add:

| Field | Value |
|-------|-------|
| Name | Screenshot to Text |
| Command | `/home/YOUR_USERNAME/.local/bin/screenshot-to-text.sh` |
| Shortcut | `Super + Shift + T` |

Or via terminal (replace `YOUR_USERNAME` and adjust the slot number `custom0` if already taken):

```bash
dconf write /org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/name "'Screenshot to Text'"
dconf write /org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/command "'/home/YOUR_USERNAME/.local/bin/screenshot-to-text.sh'"
dconf write /org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/binding "'<Shift><Super>t'"
dconf write /org/gnome/settings-daemon/plugins/media-keys/custom-keybindings \
  "['/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/']"
```

> If you already have custom shortcuts, append the new entry to the existing list rather than replacing it.

## Notes

- Works on both X11 and Wayland (via XWayland)
- Temp files are written to `/tmp/` and cleaned up automatically
- If no text is detected, a notification will tell you
- For French or other languages, install the extra Tesseract language pack: `sudo apt install tesseract-ocr-fra`

## Related

- [Windows version](https://github.com/TimVanLeemput/Instant-Screenshot-To-Text-App) — C# / .NET 8 version using Greenshot + Tesseract
