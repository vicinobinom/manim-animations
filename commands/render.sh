#!/usr/bin/env bash
# Usage: ./commands/render.sh <project> [quality: l|m|h|k]
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
project="${1:?Usage: $0 <project> [l|m|h|k]}"
quality="${2:-l}"

cd "$root"
PYTHONPATH="$root${PYTHONPATH:+:$PYTHONPATH}" \
  manim "-q$quality" -a --media_dir "media/$project" "projects/$project/scene.py"
