#!/usr/bin/env bash
# Installs the agy skills, agents and commands into your opencode config.
set -euo pipefail

CONFIG_DIR="${OPENCODE_CONFIG_DIR:-$HOME/.config/opencode}"
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p "$CONFIG_DIR/skills" "$CONFIG_DIR/agent" "$CONFIG_DIR/command"

# Skills (sync into a fresh dir so re-installs don't nest folders)
for skill in agy-compress agy-commit agy-review agy-debt agy-shrink agy-memory; do
  rm -rf "$CONFIG_DIR/skills/$skill"
  cp -R "$REPO_DIR/skills/$skill" "$CONFIG_DIR/skills/$skill"
done

# Agents (primary + subagent)
cp "$REPO_DIR/agent/agy.md"          "$CONFIG_DIR/agent/"
cp "$REPO_DIR/agent/agy-reviewer.md" "$CONFIG_DIR/agent/"

# Commands
cp "$REPO_DIR/command/agy.md"         "$CONFIG_DIR/command/"
cp "$REPO_DIR/command/agy-commit.md"  "$CONFIG_DIR/command/"
cp "$REPO_DIR/command/agy-review.md"  "$CONFIG_DIR/command/"
cp "$REPO_DIR/command/agy-audit.md"   "$CONFIG_DIR/command/"
cp "$REPO_DIR/command/agy-debt.md"    "$CONFIG_DIR/command/"
cp "$REPO_DIR/command/agy-shrink.md"  "$CONFIG_DIR/command/"
cp "$REPO_DIR/command/agy-memory.md"  "$CONFIG_DIR/command/"
cp "$REPO_DIR/command/agy-help.md"    "$CONFIG_DIR/command/"

echo "agy installed in $CONFIG_DIR"
echo ""
echo "  opencode --agent agy            # start with agy agent (terse prose + lazy code)"
echo "  /agy lite|full|ultra            # change intensity (prose + code) in any session"
echo "  /agy off                        # back to normal"
echo "  /agy-commit                     # generate a commit message"
echo "  /agy-review                     # review the current diff (bugs + over-engineering)"
echo "  /agy-audit                      # audit the whole repo for over-engineering"
echo "  /agy-debt                       # harvest deferred agy: shortcuts into a ledger"
echo "  /agy-shrink <file>              # compress a memory file (saves input tokens)"
echo "  /agy-memory save|recall|forget  # persistent project memory in your Obsidian vault"
echo "  /agy-help                       # quick reference card"

command -v opencode >/dev/null 2>&1 || echo "
note: 'opencode' not found on PATH. Install it from https://opencode.ai"
