#!/usr/bin/env bash
# Install orch-skills by symlinking the six skills into an agent skills directory.
# Usage: ./install.sh [target-skills-dir]
#   Default target: ~/.agents/links (shared across agent harnesses)
#   OpenCode users may also want: ./install.sh ~/.config/opencode/skills
set -euo pipefail

REPO="$(cd "$(dirname "$0")" && pwd)"
TARGET="${1:-$HOME/.agents/links}"
SKILLS=(orch orch-ask orch-takeover orch-outclass orch-ship orch-review)

mkdir -p "$TARGET"

for s in "${SKILLS[@]}"; do
  src="$REPO/skills/$s"
  dst="$TARGET/$s"
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    if [ -L "$dst" ] && [ "$(readlink -f "$dst")" = "$(readlink -f "$src")" ]; then
      echo "✔ $dst already up to date"
      continue
    fi
    backup="$dst.bak.$(date +%Y%m%d%H%M%S)"
    mv "$dst" "$backup"
    echo "! moved existing $dst -> $backup"
  fi
  ln -s "$src" "$dst"
  echo "✔ linked $dst -> $src"
done

echo
echo "Installed ${#SKILLS[@]} skills into $TARGET"
echo "Try: orch | orch-ask | orch-takeover | orch-outclass | orch-ship | orch-review"
