# claude-dotfiles

Syncs Claude Code `settings.json` and `skills/` across machines using symlinks.

## Setup

```bash
git clone <this-repo> ~/claude-dotfiles
cd ~/claude-dotfiles
bash install.sh
```

This will:
- Back up any existing `~/.claude/settings.json` and `~/.claude/skills/` (if not already symlinks)
- Create symlinks from `~/.claude/` pointing into this repo

Restart Claude Code after installing for changes to take effect.

## Uninstall

```bash
bash uninstall.sh
```

Removes symlinks and restores the most recent backup if available.

## What's synced

- `settings.json` — tool permissions, allowed commands
- `skills/` — custom Claude Code skills (e.g. research-log)
