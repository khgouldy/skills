#!/usr/bin/env bash
# bootstrap-vps.sh — link this repo's skills into ~/.claude/skills on a Linux host.
#
#   bash scripts/bootstrap-vps.sh            # link skills into ~/.claude/skills
#
# Idempotent. Does not touch repo checkouts, systemd, or any existing ~/.claude/CLAUDE.md.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CLAUDE_DIR="$HOME/.claude"

command -v node >/dev/null || { echo "error: node is required (link-skills.mjs)" >&2; exit 1; }

mkdir -p "$CLAUDE_DIR/skills"

echo "==> linking skills into $CLAUDE_DIR/skills"
node "$REPO_DIR/scripts/link-skills.mjs"

echo
echo "Done. Sanity check:"
echo "  ls -la $CLAUDE_DIR/skills | head          # symlinks into this repo"
echo
echo "Keep fresh with: git -C $REPO_DIR pull && bash $REPO_DIR/scripts/bootstrap-vps.sh"
