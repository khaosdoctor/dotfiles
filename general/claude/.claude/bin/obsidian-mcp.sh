#!/usr/bin/env bash
# Obsidian mcp-tools plugin server, key read via agent-op so a locked 1Password doesn't hang it.
set -euo pipefail

# Item "Obsidian Local REST API Key" referenced by ID so renaming it doesn't break this.
OBSIDIAN_API_KEY=$("$HOME/.config/agents/agent-op" read 'op://Agents/ketraud4avhpuh3uey66y43bxu/password')
export OBSIDIAN_API_KEY
export OBSIDIAN_HOST=multivac.wallaby-snake.ts.net

exec "$HOME/.claude/bin/find-obsidian" --mcp
