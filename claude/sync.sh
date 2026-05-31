#!/usr/bin/env bash
# Auto-sync dotfiles from GitHub and apply changes
# Called by the macOS LaunchAgent every 30 minutes
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LOG="$HOME/.claude/dotfiles-sync.log"

log() { echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*" | tee -a "$LOG"; }

cd "$DOTFILES_DIR"

# Pull latest from GitHub
BEFORE=$(git rev-parse HEAD)
git fetch origin main --quiet 2>&1 | tee -a "$LOG"
git merge origin/main --ff-only --quiet 2>&1 | tee -a "$LOG" || {
  log "Merge failed — skipping (manual intervention needed)"
  exit 0
}
AFTER=$(git rev-parse HEAD)

if [ "$BEFORE" = "$AFTER" ]; then
  log "Already up to date."
  exit 0
fi

log "Updated $BEFORE → $AFTER"

# Re-apply symlinks if settings.json changed
if git diff "$BEFORE" "$AFTER" --name-only | grep -q "claude/settings.json"; then
  log "settings.json changed — re-linking..."
  ln -sf "$DOTFILES_DIR/claude/settings.json" "$HOME/.claude/settings.json"
  log "✓ ~/.claude/settings.json symlink refreshed"
fi

log "Sync complete."
