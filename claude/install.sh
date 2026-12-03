#!/bin/sh
#
# Install Claude Code and link the global CLAUDE.md.

npm install -g @anthropic-ai/claude-code

src="$(cd "$(dirname "$0")" && pwd)/global.md"
dst="$HOME/.claude/CLAUDE.md"

mkdir -p "$HOME/.claude"

if [ -e "$dst" ] && [ ! -L "$dst" ]; then
  echo "Skipping $dst: a regular file already exists there (move it aside and re-run)"
else
  ln -sfn "$src" "$dst"
  echo "Linked $dst -> $src"
fi
