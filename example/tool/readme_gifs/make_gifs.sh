#!/usr/bin/env bash
# Records the example app and encodes the README GIFs into screenshots/readme/.
#
# Requirements: flutter, ffmpeg.
# Usage (from anywhere): example/tool/readme_gifs/make_gifs.sh [name ...]
#   With names (e.g. "toggle loops"), only those GIFs are re-encoded.
set -euo pipefail

cd "$(dirname "$0")/../.."  # example/

FLUTTER_ROOT="$(flutter --version --machine | sed -n 's/.*"flutterRoot": *"\([^"]*\)".*/\1/p')"
export FONTS_DIR="$FLUTTER_ROOT/bin/cache/artifacts/material_fonts"
export GIF_FRAMES_DIR="${GIF_FRAMES_DIR:-$PWD/build/readme_gif_frames}"
OUT="$PWD/../screenshots/readme"

rm -rf "$GIF_FRAMES_DIR"
flutter test tool/readme_gifs/record_test.dart

mkdir -p "$OUT"
names=("$@")
if [ ${#names[@]} -eq 0 ]; then
  names=()
  for dir in "$GIF_FRAMES_DIR"/*/; do names+=("$(basename "$dir")"); done
fi

for name in "${names[@]}"; do
  case "$name" in
    gallery|syntax|toggle|manual_trigger|on_finish|loops) width=360 ;;
    *) width=760 ;;
  esac
  ffmpeg -y -v error -framerate 25 -i "$GIF_FRAMES_DIR/$name/frame_%05d.png" \
    -vf "scale=$width:-1:flags=lanczos,split[a][b];[a]palettegen=max_colors=128:stats_mode=diff[p];[b][p]paletteuse=dither=bayer:bayer_scale=4:diff_mode=rectangle" \
    -loop 0 "$OUT/$name.gif"
  printf '%-20s %s\n' "$name.gif" "$(du -h "$OUT/$name.gif" | cut -f1)"
done
