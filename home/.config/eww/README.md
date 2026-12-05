# Gruvbox EWW music widget refresh

A refreshed Gruvbox Dark Hard skin for the supplied EWW music widget.

## Files
- `eww.yuck` — widget structure and player/volume bindings
- `eww.scss` — Gruvbox palette and styling
- `cava.sh` — CAVA raw ASCII visualizer (28 bars for stereo)
- `get-cover.sh` — album-art lookup and cache
- `volumecontroller.sh` — volume controls

## Install
Back up your current `~/.config/eww` first. Copy these files into that directory,
preserving your existing `assets/` directory (the fallback cover is expected at
`~/.config/eww/assets/DEFAULTImage.jpeg`).

```sh
chmod +x ~/.config/eww/{cava.sh,get-cover.sh,volumecontroller.sh}
eww kill
eww daemon
eww open music-widget
```

The window geometry remains near the bottom-left and is now 460×140. Adjust
`:x`, `:y`, `:width`, and `:height` in `eww.yuck` for your panel/resolution.

Dependencies: `eww`, `playerctl`, `pamixer`, `cava`, `curl`, `file`, `sha256sum`,
and Python 3 (for decoding local `file://` album-art URLs).

If your installed CAVA version rejects `bar_delimiter` or `frame_delimiter`,
remove those two lines; the script's stream conversion expects semicolon-separated
bars and newline-separated frames.
