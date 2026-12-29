#!/usr/bin/env bash
# Uso: ./comandos/renderizar.sh <projeto> [qualidade: l|m|h|k]
set -euo pipefail

raiz="$(cd "$(dirname "$0")/.." && pwd)"
projeto="${1:?Uso: $0 <projeto> [l|m|h|k]}"
qualidade="${2:-l}"

cd "$raiz"
PYTHONPATH="$raiz${PYTHONPATH:+:$PYTHONPATH}" \
  manim "-q$qualidade" -a --media_dir "media/$projeto" "projetos/$projeto/cena.py"
