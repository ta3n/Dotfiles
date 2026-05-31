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
echo "=== Setting up auto-sync (macOS LaunchAgent) ==="
PLIST_SRC="$DOTFILES_DIR/claude/com.tanguyen.dotfiles-sync.plist"
PLIST_DST="$HOME/Library/LaunchAgents/com.tanguyen.dotfiles-sync.plist"
if [ -f "$PLIST_DST" ]; then
  launchctl unload "$PLIST_DST" 2>/dev/null || true
fi
cp "$PLIST_SRC" "$PLIST_DST"
launchctl load "$PLIST_DST"
echo "  ✓ LaunchAgent registered — syncs every 30 min + at login"
echo "  Log: ~/.claude/dotfiles-sync.log"

echo ""
echo "Bootstrap complete."
