#!/usr/bin/env bash
set -euo pipefail
export PATH="$HOME/.local/share/mise/installs/node/latest/bin:/usr/bin:/bin:${PATH:-}"
op="$HOME/.config/agents/agent-op"

# Secrets go in env vars, not argv: argv is world-readable via ps, environ is owner-only.
# mcp-remote expands ${VAR} in header values itself, so the placeholders stay single-quoted.
# Coolify API token is per host: rename the item to "Coolify MCP Token ($(uname -n))" when adding a second machine.
COOLIFY_CF_ID=$($op read 'op://Agents/Coolify MCP/CF ID')
COOLIFY_CF_SECRET=$($op read 'op://Agents/Coolify MCP/CF Secret')
COOLIFY_TOKEN=$($op read 'op://Agents/Claude Neumann Coolify MCP Token/password')
export COOLIFY_CF_ID COOLIFY_CF_SECRET COOLIFY_TOKEN

exec npx -y mcp-remote@0.1.38 https://cloud.lsantos.me/mcp \
    --header 'CF-Access-Client-Id: ${COOLIFY_CF_ID}' \
    --header 'CF-Access-Client-Secret: ${COOLIFY_CF_SECRET}' \
    --header 'Authorization: Bearer ${COOLIFY_TOKEN}'
