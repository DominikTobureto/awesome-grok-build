# Migrating from Claude Code to Grok Build

Last reviewed: 2026-12-18

What carries over from Claude Code to the Grok Build TUI (`grok`), what you can import explicitly, and what is not documented. Community guide based on official docs and the Nov 30, 2026 announcement (linked in Sources).

## TL;DR

Most Claude Code setup works with zero configuration: Grok reads Claude instruction files, skills, plugins, hooks, and MCP configs alongside `.grok/`. For an explicit one-step import, run `/import-claude` in a session.

## Explicit import commands

From the official Nov 30, 2026 announcement ("Cursor is now Grok Build"):

- `/import-claude` — opens the Claude settings import modal; brings over Claude Code settings in one step, including **permissions, environment variables, MCP servers, and hooks**.
- `/resume-claude [session]` — continue from a Claude Code session: the newest one for this folder, or one you name by description or ID.
- `/resume-codex [session]` — same for a recent Codex session.

From the CLI reference: `grok import [targets...]` imports sessions from Claude Code from the shell.

## Zero-config compatibility (official)

Grok automatically reads, alongside `.grok/`:

| Claude Code asset | Where Grok looks |
| --- | --- |
| Instruction files | `CLAUDE.md`, `Claude.md`, `CLAUDE.local.md`, `.claude/rules/` |
| Skills, plugins, marketplaces, agents | Claude directories (no extra setup documented as needed) |
| Hooks | `.claude/settings.json` (Claude tool names like `Bash`, `Read`, `Edit` are mapped to Grok's automatically) |
| MCP servers | `~/.claude.json` (merged below `config.toml` in priority) |

Hook semantics carry over too: a Claude settings file's `"onFailure": "block"` is the same as Grok's `"failClosed": true`.

Flag aliases are accepted where they overlap: `--allowedTools`, `--disallowedTools`, `--append-system-prompt`, `--system-prompt`, `--dangerously-skip-permissions`.

## AGENTS.md as the shared contract

Grok reads the `AGENTS.md` family (`AGENTS.md`, `Agents.md`, `AGENT.md`) walked from cwd to the repo root, plus user-level `~/.agents/skills/` and `~/.agents/commands/`. If you maintain one repo contract for several agents, `AGENTS.md` is the portable place for it; keep `CLAUDE.md` for Claude-specific extras or let Grok read it as-is. This repo's [templates](../templates/) include copy-pasteable `AGENTS.md` starters.

## Turning compatibility off

Grok reads Claude/Cursor configs **by default**. To stop scanning a vendor:

```toml
# ~/.grok/config.toml
[compat.claude]
mcps = false      # per-category keys exist; see settings reference
[compat.cursor]
mcps = false
```

Environment switches such as `GROK_CLAUDE_HOOKS_ENABLED` / `GROK_CURSOR_MCPS_ENABLED` (all default on) are listed in the settings reference.

**Community observation (this PC, 2026-12-18, CLI 1.0.117 alpha):** a startup banner like "Hooks loaded with 12 errors" can be benign compatibility noise from other tools' configs, not your repo. `grok inspect --json` (field `hookLoadErrors`) showed warnings for an unsupported `async` field in `~/.claude/settings.json` and skipped Cursor hook entries — nothing broken. Don't edit `.claude/` or `.cursor/` configs just to silence the banner; they configure other tools.

## Enterprise policy mapping

If you manage Claude Code via `managed-settings.json`, Grok reads a subset (permission rules, MCP allowlists, some telemetry/feedback flags, marketplace restrictions). Documented mappings:

| Claude policy | Grok equivalent |
| --- | --- |
| `forceLoginMethod` | `disable_api_key_auth` |
| `forceLoginOrgUUID` | `force_login_team_uuid` (takes team UUIDs) |

**Important gap:** Claude's `disableBypassPermissionsMode: "disable"` is **not** applied to Grok's always-approve. To lock it off in Grok, set `disable_bypass_permissions_mode = true` under `[ui]` in Grok's own root-owned `requirements.toml`.

## What does NOT transfer (or is unknown)

The docs do not publish a full exclusion list for `/import-claude`, so treat anything beyond the four named categories (permissions, env vars, MCP servers, hooks) as unverified:

- Claude-specific UI/UX settings (output styles, status line scripts, keybindings): transfer behavior is **not documented** — test after importing.
- Session history: use `/resume-claude` or `grok import` rather than assuming automatic migration.
- Claude plugin manifests: Grok's plugin loader also accepts `.claude-plugin/plugin.json` manifests (community-verified against upstream source, 2026-12-18), but review third-party plugins before trusting them — see [privacy-hardening.md](privacy-hardening.md).
- Anything Anthropic-account-bound (billing, usage dashboards) stays with Anthropic; Grok usage is separate — see [plans-and-limits.md](plans-and-limits.md).

After migrating, run `grok inspect` to see exactly which rules, skills, hooks, and MCP servers loaded and where they came from.

## Sources

Official (accessed 2026-12-18):

- Announcement (`/import-claude`, `/resume-claude`, `/resume-codex`), Nov 30, 2026: https://grok.com/news/cursor-is-now-grok-build
- Skills, plugins & marketplaces (Claude compatibility): https://docs.grok.com/build/features/skills-plugins-marketplaces
- Hooks (Claude settings, tool-name mapping, `onFailure`): https://docs.grok.com/build/features/hooks
- MCP servers (compat configs): https://docs.grok.com/build/features/mcp-servers
- CLI reference (`grok import`, flag aliases): https://docs.grok.com/build/cli/reference
- Modes and commands (`/import-claude`, `/resume-claude`, `/resume-codex`): https://docs.grok.com/build/modes-and-commands
- Enterprise (policy mapping, bypass lock gap): https://docs.grok.com/build/enterprise
- Settings reference (compat scanners): https://docs.grok.com/build/settings/reference

Community observations (2026-12-18, this PC): hook-banner diagnosis via `grok inspect --json`; plugin manifest search order verified against `xai-org/grok-build` source.
