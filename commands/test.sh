#!/usr/bin/env bash
# Renders the test scenes and the template to check Manim, LaTeX and render.sh.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"

for tool in manim latex dvisvgm ffmpeg; do
  command -v "$tool" >/dev/null || { echo "Missing: $tool (run ./commands/setup.sh)"; exit 1; }
done

rm -rf media/tests media/_template
manim -ql -a --media_dir media/tests tests/scenes.py
./commands/render.sh _template l

for video in \
  media/tests/videos/scenes/480p15/ShapesAndText.mp4 \
  media/tests/videos/scenes/480p15/Latex.mp4 \
  media/_template/videos/scene/480p15/MainScene.mp4; do
  [ -s "$video" ] || { echo "FAILED: $video was not created"; exit 1; }
done

echo "All tests passed."
