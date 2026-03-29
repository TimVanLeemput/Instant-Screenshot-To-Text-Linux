#!/bin/bash

TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
TMP_IMG="/tmp/screenshot-to-text-${TIMESTAMP}.png"
TMP_BASE="/tmp/screenshot-to-text-${TIMESTAMP}"

gnome-screenshot -a -f "$TMP_IMG"

if [ ! -f "$TMP_IMG" ]; then
    exit 0  # user cancelled
fi

tesseract "$TMP_IMG" "$TMP_BASE" 2>/dev/null

TXT_FILE="${TMP_BASE}.txt"

if [ ! -f "$TXT_FILE" ] || [ ! -s "$TXT_FILE" ]; then
    notify-send "Screenshot to Text" "No text found in selection." \
        --icon=dialog-warning --expire-time=3000
else
    TEXT=$(sed '/^[[:space:]]*$/d' "$TXT_FILE")
    if [ -z "$TEXT" ]; then
        notify-send "Screenshot to Text" "No text found in selection." \
            --icon=dialog-warning --expire-time=3000
    else
        printf '%s' "$TEXT" | xclip -selection clipboard
        PREVIEW=$(printf '%s' "$TEXT" | head -c 80)
        notify-send "Screenshot to Text" "Copied: ${PREVIEW}…" \
            --icon=edit-copy --expire-time=4000
    fi
fi

rm -f "$TMP_IMG" "$TXT_FILE"
