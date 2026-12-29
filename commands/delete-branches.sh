#!/usr/bin/env bash
# Deletes the claude/* branches on origin that are already merged into main.
# Usage: ./commands/delete-branches.sh [--yes] [branch-to-keep ...]
# Without --yes it only lists what would be deleted.
set -euo pipefail

cd "$(dirname "$0")/.."

delete=false
keep=" "
for arg in "$@"; do
  case "$arg" in
    --yes) delete=true ;;
    -*) echo "Unknown option: $arg" >&2; exit 1 ;;
    *) keep="$keep$arg " ;;
  esac
done

git fetch --quiet --prune origin

git for-each-ref --format='%(refname:lstrip=3)' refs/remotes/origin/claude |
  while read -r branch; do
    if [[ "$keep" == *" $branch "* ]]; then
      echo "Kept (requested):  $branch"
    elif ! git merge-base --is-ancestor "origin/$branch" origin/main; then
      echo "Kept (not merged): $branch"
    elif "$delete"; then
      git push --quiet origin --delete "$branch" </dev/null
      echo "Deleted:           $branch"
    else
      echo "Would delete:      $branch"
    fi
  done
