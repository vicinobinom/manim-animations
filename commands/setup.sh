#!/usr/bin/env bash
# Installs Manim Community, its system libraries and LaTeX (Ubuntu/Debian).
# Safe to run more than once.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
venv="${MANIM_VENV:-/opt/manim-venv}"
export DEBIAN_FRONTEND=noninteractive

sudo=""
[ "$(id -u)" -eq 0 ] || sudo="sudo"

packages=(
  build-essential pkg-config python3-dev python3-venv libcairo2-dev libpango1.0-dev ffmpeg
  texlive-latex-base texlive-latex-extra texlive-fonts-recommended
  texlive-science cm-super dvisvgm
)

if ! dpkg -s "${packages[@]}" >/dev/null 2>&1; then
  # A failing third-party source must not stop the installation.
  $sudo apt-get update -qq || true
  $sudo apt-get install -y -qq --no-install-recommends "${packages[@]}"
fi

[ -x "$venv/bin/python" ] || $sudo python3 -m venv "$venv"
$sudo "$venv/bin/pip" install -q -r "$root/requirements.txt"
$sudo ln -sf "$venv/bin/manim" /usr/local/bin/manim

echo "Manim is ready: $("$venv/bin/python" -W ignore -c 'import manim; print(manim.__version__)')"
