#!/usr/bin/env bash
set -euo pipefail

CLAUDE_DIR="$HOME/.claude"

remove_symlink() {
    local target="$1"
    local name="$2"
    if [ -L "$target" ]; then
        rm "$target"
        echo "Removed symlink $target"
    else
        echo "Skipping $name (not a symlink)"
    fi
}

echo "Uninstalling claude-dotfiles"

remove_symlink "$CLAUDE_DIR/settings.json" "settings.json"
remove_symlink "$CLAUDE_DIR/skills" "skills/"

# Restore most recent backup if available
LATEST_BACKUP="$(ls -dt "$CLAUDE_DIR/backups/claude-dotfiles-"* 2>/dev/null | head -1)"
if [ -n "$LATEST_BACKUP" ]; then
    echo ""
    echo "Found backup: $LATEST_BACKUP"
    for item in "$LATEST_BACKUP"/*; do
        name="$(basename "$item")"
        if [ ! -e "$CLAUDE_DIR/$name" ]; then
            mv "$item" "$CLAUDE_DIR/$name"
            echo "Restored $name from backup"
        else
            echo "Skipping restore of $name (already exists)"
        fi
    done
else
    echo "No backups found to restore."
fi

echo ""
echo "Done. Restart Claude Code for changes to take effect."
