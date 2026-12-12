#!/usr/bin/env bash
# Registers nl-image-gen-mcp with Claude Code on this machine (user scope, so it's
# available in every project, not just this repo). Run on any LAN machine that has
# Claude Code installed; the MCP server itself must already be running (see
# nl-image-gen/docker-compose.vm.yml), on VM 200 behind Caddy at imagegen-mcp.homelab.
#
# Usage: ./register.sh [url]
#   url  defaults to http://imagegen-mcp.homelab/mcp
set -euo pipefail

URL="${1:-http://imagegen-mcp.homelab/mcp}"

claude mcp add --transport http nl-image-gen "${URL}" --scope user

echo "Registered nl-image-gen at ${URL} (user scope)."
echo "Run 'claude mcp list' to confirm, or 'claude mcp remove nl-image-gen' to undo."
