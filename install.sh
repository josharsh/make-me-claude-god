#!/usr/bin/env bash
set -euo pipefail

SKILL_DIR="$HOME/.claude/skills/setup-my-claude-code"
SOURCE_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Installing Setup My Claude Code skill..."

# Create directory
mkdir -p "$SKILL_DIR"

# Copy skill file
cp "$SOURCE_DIR/skills/setup-my-claude-code/SKILL.md" "$SKILL_DIR/SKILL.md"

echo ""
echo "Setup My Claude Code installed successfully!"
echo ""
echo "Usage:"
echo "  /setup-my-claude-code          — run the full setup wizard"
echo "  /setup-my-claude-code audit    — review your existing setup"
echo "  /setup-my-claude-code status   — show what's installed"
echo ""
echo "Skill is installed at: $SKILL_DIR/SKILL.md"
