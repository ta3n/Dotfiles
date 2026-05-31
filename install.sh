#!/usr/bin/env bash
# Bootstrap dotfiles on a new machine
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

symlink() {
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -L "$dst" ]; then
    echo "  skip (already symlinked): $dst"
  elif [ -f "$dst" ]; then
    echo "  backup: $dst → $dst.bak"
    mv "$dst" "$dst.bak"
    ln -s "$src" "$dst"
    echo "  linked: $dst"
  else
    ln -s "$src" "$dst"
    echo "  linked: $dst"
  fi
}

echo "=== Claude Code ==="
symlink "$DOTFILES_DIR/claude/settings.json" "$HOME/.claude/settings.json"

echo ""
echo "=== Installing Claude Code skills ==="
bash "$DOTFILES_DIR/claude/install-skills.sh"

echo ""
echo "Bootstrap complete."
