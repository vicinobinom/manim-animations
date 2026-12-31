#!/usr/bin/env bash
# Checks file names, then renders the test scenes and the template to check
# Manim, LaTeX and render.sh.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"

# Names must be kebab-case; the exceptions are listed in CLAUDE.md.
kebab='^\.?[a-z0-9]+(-[a-z0-9]+)*(\.[a-z0-9]+)*$'
snake='^[a-z0-9]+(_[a-z0-9]+)*(\.py)?$'
invalid=0
while IFS= read -r path; do
  case "$path" in .claude/skills/remotion-best-practices/*) continue ;; esac
  IFS=/ read -ra parts <<<"$path"
  for part in "${parts[@]}"; do
    case "$part" in README.md | CLAUDE.md | SKILL.md | __init__.py) continue ;; esac
    [[ $part =~ $kebab ]] && continue
    # Imported Python modules and packages use snake_case.
    [[ $path == *.py && $part =~ $snake ]] && continue
    echo "Not kebab-case: $path"
    invalid=1
    break
  done
done < <(git ls-files --cached --others --exclude-standard)
[ "$invalid" -eq 0 ] || exit 1

for tool in manim latex dvisvgm ffmpeg; do
  command -v "$tool" >/dev/null || { echo "Missing: $tool (run ./commands/setup.sh)"; exit 1; }
done

rm -rf media/tests media/template
manim -ql -a --media_dir media/tests tests/scenes.py
./commands/render.sh template l

for video in \
  media/tests/videos/scenes/480p15/ShapesAndText.mp4 \
  media/tests/videos/scenes/480p15/Latex.mp4 \
  media/template/videos/scene/480p15/MainScene.mp4; do
  [ -s "$video" ] || { echo "FAILED: $video was not created"; exit 1; }
done

echo "All tests passed."
