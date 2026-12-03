#!/bin/sh
#
# Install Splitwise (work) dependencies.
# To enable on a work machine: touch ~/.splitwise

if [ -f "$HOME/.splitwise" ]; then
  echo "~/.splitwise detected — installing Splitwise work dependencies..."
  brew bundle install --file="$(dirname "$0")/Brewfile"

  # Work-specific global Claude Code instructions, loaded alongside ~/.claude/CLAUDE.md
  src="$(cd "$(dirname "$0")" && pwd)/claude-rules.md"
  dst="$HOME/.claude/rules/splitwise.md"

  mkdir -p "$HOME/.claude/rules"

  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    echo "Skipping $dst: a regular file already exists there (move it aside and re-run)"
  else
    ln -sfn "$src" "$dst"
    echo "Linked $dst -> $src"
  fi
else
  echo "Skipping Splitwise dependencies (no ~/.splitwise marker found)"
fi
