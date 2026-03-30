#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="$HOME/.claude"
BACKUP_DIR="$CLAUDE_DIR/backups/claude-dotfiles-$(date +%Y%m%d-%H%M%S)"

backup_if_needed() {
    local target="$1"
    if [ -e "$target" ] && [ ! -L "$target" ]; then
        mkdir -p "$BACKUP_DIR"
        echo "Backing up $target -> $BACKUP_DIR/"
        mv "$target" "$BACKUP_DIR/"
    elif [ -L "$target" ]; then
        echo "Removing existing symlink $target"
        rm "$target"
    fi
}

echo "Installing claude-dotfiles from $SCRIPT_DIR"

# Ensure ~/.claude exists
mkdir -p "$CLAUDE_DIR"

# settings.json
backup_if_needed "$CLAUDE_DIR/settings.json"
ln -s "$SCRIPT_DIR/settings.json" "$CLAUDE_DIR/settings.json"
echo "Linked settings.json"

# skills/
backup_if_needed "$CLAUDE_DIR/skills"
ln -s "$SCRIPT_DIR/skills" "$CLAUDE_DIR/skills"
echo "Linked skills/"

echo ""
echo "Done. Restart Claude Code for changes to take effect."
if [ -d "$BACKUP_DIR" ]; then
    echo "Backups saved to: $BACKUP_DIR"
fi
