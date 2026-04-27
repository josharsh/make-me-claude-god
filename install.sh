#!/usr/bin/env bash
set -euo pipefail

SKILL_DIR="$HOME/.claude/skills/make-me-claude-god"
SOURCE_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Installing Make Me Claude God skill..."

# Create directory
mkdir -p "$SKILL_DIR"

# Copy skill file
cp "$SOURCE_DIR/skills/make-me-claude-god/SKILL.md" "$SKILL_DIR/SKILL.md"

echo ""
echo "Installed successfully!"
echo ""
echo "Usage:"
echo "  /make-me-claude-god          — become a Claude Code power user"
echo "  /make-me-claude-god audit    — review your existing setup"
echo "  /make-me-claude-god status   — show what's installed"
echo ""
echo "Skill is installed at: $SKILL_DIR/SKILL.md"
