# MCP setup for Grok Build (TUI)

Last reviewed: 2026-12-18

Practical MCP examples for the Grok Build terminal CLI (`grok`): add servers, verify discovery, and fix common failures. Community guide; mechanics below come from the official docs (linked in Sources). Closes the docs request in issue #5.

## Add a server

Everything after `--` is the server command, so flags like `-y` go to the server, not to `grok`.

```bash
# Local stdio server
grok mcp add filesystem -- npx -y @modelcontextprotocol/server-filesystem /path/to/dir

# Remote server over HTTP (OAuth handled automatically on first use)
grok mcp add --transport http linear https://mcp.linear.app/mcp

# Remote server with a static auth header (--header is repeatable)
grok mcp add --transport http api https://mcp.example.com/mcp --header "Authorization: Bearer ${API_TOKEN}"
```

Useful `grok mcp add` options (from `grok mcp add --help`):

| Option | Meaning |
| --- | --- |
| `-t, --transport` | `stdio` (default), `http`, or `sse`; defaults to `http` for an `https://` URL |
| `-s, --scope` | `user` (`~/.grok/config.toml`, default) or `project` (`./.grok/config.toml`) |
| `-e, --env KEY=value` | Environment variable for the server process (repeatable) |
| `-H, --header "NAME: VALUE"` | HTTP header for remote servers (repeatable) |

Manage servers:

```bash
grok mcp list            # configured servers (--json for machine output)
grok mcp doctor          # diagnose config + connectivity (--json supported)
grok mcp doctor linear   # one server
grok mcp remove linear
```

## Example: keyless web search (community)

[terry2010/cursor-free-search](https://github.com/terry2010/cursor-free-search) (community, MIT) ships a zero-key search MCP server. Requires Node.js.

```bash
grok mcp add free-search -- npx -y @free-search/mcp@0.5.4
grok mcp doctor free-search
```

The pinned version matches the install documented in that repo's README (checked 2026-12-18). This repo's `consensus-search` skill pairs with it.

## Example: remote MCP (commercial)

[ContextStream](https://contextstream.io) (commercial; public MIT server at [contextstream/mcp-server](https://github.com/contextstream/mcp-server)) exposes shared project context over remote MCP:

```bash
grok mcp add --transport http contextstream https://mcp.contextstream.io/mcp
```

If the server requires OAuth, Grok opens a browser flow on first use; tokens are stored under `~/.grok/mcp_credentials.json`.

## Config file form

Servers can be declared directly in `~/.grok/config.toml` (or `.grok/config.toml` per project):

```toml
[mcp_servers.free-search]
command = "npx"
args = ["-y", "@free-search/mcp@0.5.4"]
startup_timeout_sec = 30   # default 30; raise for cold npx downloads
tool_timeout_sec = 6000    # default 6000

[mcp_servers.contextstream]
url = "https://mcp.contextstream.io/mcp"
```

`${VAR}` (and `${VAR:-default}`) expands in `url`, `command`, `args`, `env`, and `headers`, so secrets can stay in the environment instead of the config file.

Project scope: `grok mcp add --scope project ...` writes `.grok/config.toml` in the current directory. Grok walks from cwd up to the git root reading each one; a project server with the same name as a user server replaces it entirely.

## Reusing Claude/Cursor MCP configs

Grok also loads MCP configs from `~/.claude.json`, `~/.cursor/mcp.json`, project `.cursor/mcp.json`, and project `.mcp.json`, merged below `config.toml` in priority (the `~/.cursor/mcp.json` support is noted in the Dec 5, 2026 changelog). Disable a vendor with:

```toml
[compat.claude]
mcps = false
# or [compat.cursor] mcps = false
```

## Verify discovery

```bash
grok inspect        # every loaded server and where it came from (--json too)
grok mcp doctor     # connectivity per server
```

In the TUI, `/mcps` opens the MCP tab: `Space` toggles a server, `r` refreshes after config edits, `i` authenticates OAuth servers, `a`/`x` add/remove. Tools appear namespaced as `<server>__<tool>`.

## Common failure modes

- **Server starts but never connects:** check `~/.grok/logs/mcp/<server>.stderr.log` (Grok captures stdio stderr there).
- **Cold `npx` start times out:** first launch downloads packages; raise `startup_timeout_sec`.
- **Project servers not loading:** project hooks/MCP/LSP servers require folder trust — grant it with `/hooks-trust` (or launch with `--trust`). `grok mcp doctor` quotes a working `--trust` command when relevant (Dec 5 changelog).
- **Wrong config winning:** `grok inspect` shows each server's origin; a project server with the same name overrides the user one, and `config.toml` outranks compatibility files.

## Safety notes

- MCP servers are third-party code running with your permissions. Review the source before adding; pin versions (`@0.5.4` above) instead of floating tags.
- Keep tokens in environment variables (`${API_TOKEN}`), not committed config files.
- For untrusted repos, combine a strict sandbox profile with narrow permission allows — see [privacy-hardening.md](privacy-hardening.md).

## Sources

Official (accessed 2026-12-18):

- MCP servers: https://docs.grok.com/build/features/mcp-servers
- CLI reference (`grok inspect`, `grok mcp`): https://docs.grok.com/build/cli/reference
- Hooks/folder trust: https://docs.grok.com/build/features/hooks
- Changelog (Dec 5, 2026 — `.cursor/mcp.json` in inspect/doctor): https://grok.com/product/build/changelog

Community/commercial (accessed 2026-12-18):

- free-search MCP server: https://github.com/terry2010/cursor-free-search
- ContextStream: https://contextstream.io and https://github.com/contextstream/mcp-server
