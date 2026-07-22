#!/usr/bin/env bash
set -euo pipefail
SLUG="pain-driven-research"
DEST="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}/$SLUG"
if [ -d "$DEST" ]; then
  echo "Already installed at $DEST. Remove it first or set CLAUDE_SKILLS_DIR." >&2
  exit 1
fi
mkdir -p "$(dirname "$DEST")"
git clone --depth 1 https://github.com/sergeyramas/${SLUG}-skill "$DEST"
echo "Installed → $DEST"
echo "Restart Claude Code / Codex to load."
