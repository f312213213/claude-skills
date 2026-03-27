#!/bin/bash
# Symlinks claude-skills repo files into ~/.claude/
# Run once after cloning on a new machine.

set -e

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
CLAUDE_DIR="$HOME/.claude"

echo "Linking claude-skills from $REPO_DIR into $CLAUDE_DIR..."

# Ensure target directories exist
mkdir -p "$CLAUDE_DIR/commands"
mkdir -p "$CLAUDE_DIR/skills"

# Commands
for f in "$REPO_DIR"/commands/*.md; do
  name="$(basename "$f")"
  target="$CLAUDE_DIR/commands/$name"
  if [ -e "$target" ] && [ ! -L "$target" ]; then
    echo "  Backing up existing $target → ${target}.bak"
    mv "$target" "${target}.bak"
  fi
  ln -sf "$f" "$target"
  echo "  Linked commands/$name"
done

# Skills
for dir in "$REPO_DIR"/skills/*/; do
  name="$(basename "$dir")"
  target="$CLAUDE_DIR/skills/$name"
  if [ -e "$target" ] && [ ! -L "$target" ]; then
    echo "  Backing up existing $target → ${target}.bak"
    mv "$target" "${target}.bak"
  fi
  ln -sf "$dir" "$target"
  echo "  Linked skills/$name"
done

echo "Done."
