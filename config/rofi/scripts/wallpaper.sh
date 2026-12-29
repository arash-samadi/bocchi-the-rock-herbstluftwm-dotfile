#!/bin/bash
WALL_DIR="$HOME/wallpaper"
THUMB_DIR="$HOME/.cache/wallpaper_thumbs"
mkdir -p "$THUMB_DIR"

BLACK_IMG="$THUMB_DIR/black.png"
[ -f "$BLACK_IMG" ] || convert -size 1920x1080 xc:black "$BLACK_IMG"

ROFI_THEME='
window { width: 1080px; height: 145px; }
listview { padding: 12px 30px; columns: 5; lines: 1; spacing: 14px; }
element { padding: 8px; border-radius: 14px; border: 1px; border-color: transparent; }
element selected { border: 1px; border-color: black; }
element-icon { size: 171px; margin: -37px 0px; border-radius: 10px; horizontal-align: 0.5; vertical-align: 0.5; }
'

SELECTED=$(
    find "$WALL_DIR" -maxdepth 1 -type f | while read -r img; do
        name=$(basename "$img")
        case "$name" in
            *.jpg|*.jpeg|*.png|*.webp|*.JPG|*.PNG)
                thumb="$THUMB_DIR/$name.png"
                [ -f "$thumb" ] || convert "$img" -thumbnail 960x540^ -gravity center -extent 960x540 -quality 100 "$thumb" 2>/dev/null
                printf '%s\0icon\x1f%s\n' "$name" "$thumb"
                ;;
            *.mp4|*.mkv|*.webm|*.avi|*.MP4)
                thumb="$THUMB_DIR/$name.png"
                if [ ! -f "$thumb" ]; then
                    raw="$THUMB_DIR/${name}_raw.png"
                    ffmpegthumbnailer -i "$img" -o "$raw" -s 1024 2>/dev/null
                    convert "$raw" -thumbnail 960x540^ -gravity center -extent 960x540 -quality 100 "$thumb" 2>/dev/null
                    rm -f "$raw"
                fi
                printf '%s\0icon\x1f%s\n' "$name" "$thumb"
                ;;
        esac
    done | rofi -dmenu -i -show-icons -theme-str "$ROFI_THEME" -p "Wallpaper"
)

[ -n "$SELECTED" ] || exit

pkill xwinwrap
pkill mpv

case "$SELECTED" in
    *.mp4|*.mkv|*.webm|*.avi|*.MP4)
        feh --bg-fill "$BLACK_IMG"
        xwinwrap -ov -g 1920x1080+0+0 -- mpv -wid WID --loop --no-audio --hwdec=nvdec --vo=gpu --osc=no --no-input-cursor "$WALL_DIR/$SELECTED" &
        ;;
    *)
        feh --bg-fill "$WALL_DIR/$SELECTED"
        ;;
esac
