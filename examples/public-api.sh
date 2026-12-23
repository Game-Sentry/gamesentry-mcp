#!/usr/bin/env bash
# GameSentry public REST API: no key needed. Requires curl; jq is optional for pretty output.
set -euo pipefail
API=https://api.gamesentry.gg/v1/public

# Supported games and their slugs
curl -s "$API/games"

# The 10 busiest Rust servers right now
curl -s "$API/servers/browse?game=rust&pageSize=10"

# Servers in Europe whose owners made the leaderboard public
curl -s "$API/servers/browse?game=rust&region=EU&publicLeaderboard=true&pageSize=10"

# One server's public profile, wipes and leaderboard (use an id from the lists above)
# curl -s "$API/servers/<id>"
# curl -s "$API/servers/<id>/wipes"
# curl -s "$API/servers/<id>/leaderboard"

# Platform status
curl -s "$API/status"
