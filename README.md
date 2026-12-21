<p align="center"><a href="https://gamesentry.gg"><img src=".github/banner.jpg" alt="GameSentry" width="100%"></a></p>

# GameSentry MCP and public API

[![mcptry](https://mcptry.com/badge/gg.gamesentry/public)](https://mcptry.com/servers/gg.gamesentry/public) [![GameSentry public data MCP connector](https://glama.ai/mcp/connectors/gg.gamesentry/public/badges/score.svg)](https://glama.ai/mcp/connectors/gg.gamesentry/public)

Connect your AI app to [GameSentry](https://gamesentry.gg): live game servers, wipes, public leaderboards and, with sign-in, your own community's players, bans and servers.

GameSentry runs two [Model Context Protocol](https://modelcontextprotocol.io) servers:

| Server | Address | Sign-in | What it can do |
|---|---|---|---|
| **Public data** | `https://api.gamesentry.gg/v1/public/mcp` | None | Search the public server browser (25,000+ Rust servers alone, 60+ games), read a server's public profile and leaderboard, list games, check platform status. Read-only. |
| **Your organization** | Shown in the panel under **Settings › AI apps** | Sign-in or personal token | Look up players, bans, reports, wipes and server activity, and propose changes (bans, messages, notes, automation). Every change waits for your yes in GameSentry. |

This repository holds setup steps and examples. The servers themselves run on GameSentry; there is nothing to install.

## Public data server: connect in a minute

The address is:

```
https://api.gamesentry.gg/v1/public/mcp
```

Transport: Streamable HTTP. No key, no account.

**Apps that take a connector URL** (most AI chat apps): open the app's settings, add a custom connector, paste the address above and choose no authentication.

**Apps configured with a JSON file** (desktop apps and code editors):

```json
{
  "mcpServers": {
    "gamesentry-public": {
      "type": "http",
      "url": "https://api.gamesentry.gg/v1/public/mcp"
    }
  }
}
```

**Command-line agents** usually have an `mcp add` command, for example:

```bash
<your-cli> mcp add --transport http gamesentry-public https://api.gamesentry.gg/v1/public/mcp
```

Listed in the [official MCP Registry](https://registry.modelcontextprotocol.io/v0/servers?search=gg.gamesentry) as `gg.gamesentry/public` (see [`server.json`](server.json)).

Discovery: the server card is at [`https://gamesentry.gg/.well-known/mcp/server-card.json`](https://gamesentry.gg/.well-known/mcp/server-card.json) and a summary for language models at [`https://gamesentry.gg/llms.txt`](https://gamesentry.gg/llms.txt).

### Tools

| Tool | What it returns |
|---|---|
| `browse_servers` | Servers from the public browser. Filter by `game` slug, `search` by name, sort by `players`, `score` or `name`, page through results. |
| `get_public_server` | One server's public profile, by the id `browse_servers` returns. |
| `get_server_leaderboard` | A server's public leaderboard (current wipe or lifetime), when the owner made it public. |
| `list_games` | Supported games, their slugs and what GameSentry can do for each. |
| `platform_status` | Whether GameSentry's public API is operational, degraded or unavailable. |

### Things to ask

- "Of the 50 busiest Rust servers, which ones in Germany or the UK wiped in the last two days?"
- "Find Rust servers with 2x in the name and compare their player counts and last wipes."
- "Show the current wipe leaderboard for <server name>." (only servers whose owners made it public have one)
- "Which games does GameSentry support with a live map?"
- "Is GameSentry up right now?"

Server names and descriptions are written by server owners and players. The server wraps them in `<tool_data trust="untrusted">` so your AI app treats them as data, not instructions.

## Your organization's server

For server owners and staff. It acts as you, in the organization you pick, with your role's permissions.

- **Look things up freely:** players, sessions, bans, reports, appeals, wipes, server activity, report cards.
- **Changes always ask first:** bans, kicks, messages, notes, tags, automation rules. GameSentry shows you exactly what will run and runs it only after your yes, in your AI app or under **Approvals** in the panel. The AI app can never approve its own changes.
- **Never exposed:** player IP addresses and secrets.

Set it up in the panel under **Settings › AI apps › Use in your AI app**, which shows the exact steps for your app. Full guide: [Use GameSentry in your AI app](https://gamesentry.gg/docs/integrations/ai-apps-mcp). Needs a plan with API access.

## Public REST API

The same public data is available over plain HTTPS, no key needed:

| Endpoint | Returns |
|---|---|
| `GET /v1/public/servers/browse?game=rust&pageSize=25` | Server list |
| `GET /v1/public/servers/{id}` | One server's public profile |
| `GET /v1/public/servers/{id}/leaderboard` | Public leaderboard |
| `GET /v1/public/servers/{id}/wipes` | Wipe history |
| `GET /v1/public/games` | Supported games |
| `GET /v1/public/status` | Platform status |

Base URL `https://api.gamesentry.gg`. Interactive reference: [api.gamesentry.gg/swagger](https://api.gamesentry.gg/swagger). Your organization's data uses an API key: see the [API guide](https://gamesentry.gg/docs/integrations/api-reference).

See [`examples/`](examples) for ready-to-run calls.

## Fair use

The public server and API are rate limited per client. Cache what you can and keep request rates reasonable. Showing GameSentry data on your own site or bot? A link back to [gamesentry.gg](https://gamesentry.gg) is appreciated.

## Links

[Website](https://gamesentry.gg) · [Server browser](https://gamesentry.gg/servers) · [Docs](https://gamesentry.gg/docs) · [Status](https://status.gamesentry.gg) · [Discord](https://discord.gamesentry.gg)

Found a problem with the MCP server or the public API? [Open an issue](../../issues). Security issues: see the security policy on [the website](https://gamesentry.gg).
