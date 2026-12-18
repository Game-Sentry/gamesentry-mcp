#!/usr/bin/env bash
# Talk to the public MCP server directly over Streamable HTTP, without an AI app.
# Useful to check that it answers before you add it to your app.
set -euo pipefail
MCP=https://api.gamesentry.gg/v1/public/mcp
H=(-H 'content-type: application/json' -H 'accept: application/json, text/event-stream')

# 1. Handshake
curl -s "${H[@]}" "$MCP" -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18","capabilities":{},"clientInfo":{"name":"example","version":"1.0"}}}'
echo

# 2. List the tools
curl -s "${H[@]}" "$MCP" -d '{"jsonrpc":"2.0","id":2,"method":"tools/list"}'
echo

# 3. Call one: the 5 busiest Rust servers
curl -s "${H[@]}" "$MCP" -d '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"browse_servers","arguments":{"game":"rust","pageSize":5}}}'
echo
