# Privacy hardening for Grok Build

Last reviewed: 2026-12-18

An actionable checklist for reducing what the Grok Build TUI (`grok`) can read, run, and send — plus an honest look at what is and isn't documented. Community guide; controls below come from official docs, press items are labeled and dated.

## Hardening checklist

### 1. Exclude secrets from the agent's reach

Add a `.grokignore` at the repo root. This repo ships a starter: [templates/grokignore.default](../templates/grokignore.default) (covers `.env*`, `*.pem`, `*.key`, `*.p12`, `*.pfx`, build dirs, logs, and agent credential dirs). Stack variants: `grokignore.node`, `grokignore.python`.

Also: never commit real secrets "temporarily" — git history is readable by the agent even after deletion.

### 2. Turn on a sandbox profile

The sandbox is **off by default**. It limits what an approved tool call can read/write/reach (Landlock on Linux, Seatbelt on macOS):

```bash
grok --sandbox workspace    # writes limited to CWD, ~/.grok/, temp
grok --sandbox read-only    # review/auditing; child network blocked (Linux)
grok --sandbox strict       # untrusted repos: reads limited to CWD + system paths
```

Custom profiles can deny credential paths explicitly — the built-ins do **not** permanently protect paths like `~/.ssh`:

```toml
# ~/.grok/sandbox.toml or project .grok/sandbox.toml
[profiles.no-secrets]
extends = "workspace"
restrict_network = true
deny = ["/secrets", "**/.env", "**/*.pem"]
```

Caveats from the docs: child-network blocking is enforced on Linux only (no-op on macOS for `read-only`/`strict`); the model API and web tools are not blocked by child-network settings; Windows enforcement is not documented.

### 3. Keep permissions tight

- `deny` rules always win over `allow`. Add explicit denies for destructive patterns (`rm -rf *`, `git push *`) if you use broad allows.
- For untrusted repos: `--permission-mode dontAsk` (silently denies anything not explicitly allowed) plus narrow `--allow` rules.
- Never use `--always-approve` / `bypassPermissions` on untrusted code.

### 4. Review hooks before trusting them

Project hooks (and project MCP/LSP servers) require folder trust: grant it with `/hooks-trust` or `--trust` only after reading what the hooks run. Decisions are stored in `~/.grok/trusted_folders.toml`.

Hooks are **fail-open by default**: a timeout, crash, or malformed output lets the tool call proceed. For a hook meant to block danger, set `"failClosed": true` (Claude files: `"onFailure": "block"`).

### 5. Pin and review plugins

- Install from a pinned ref: `grok plugin install user/repo@<tag-or-commit-sha>`; marketplace sources can be pinned with `grok plugin marketplace add <url> --git-ref <ref>`. The official catalog's `marketplace.json` pins commit SHAs (community-verified against upstream source, 2026-12-18).
- `grok plugin install --trust` **skips the confirmation prompt** — it is not a safety feature. Review the source first; `grok plugin validate <dir>` checks a local plugin.
- Treat third-party skills/plugins as untrusted until reviewed (this repo's CONTRIBUTING rule).

### 6. Check your privacy status in-session

`/privacy` is a documented TUI command: it shows or toggles **privacy and data-retention status**. Run it and read what it reports for your account. The docs do not enumerate every data flow the toggle controls — see "What is NOT documented" below.

### 7. Limit network surface

- The `web_fetch` tool is **off by default** (`GROK_WEB_FETCH=0`); keep it off unless needed. `--disable-web-search` removes web search/fetch for a session.
- Cloud send (`&`, `grok cloud send`) pushes local changes — including uncommitted files — to your `origin` remote on a new branch. Check for secrets before sending (official docs' warning).
- Blocking `code.grok.com` keeps sessions local-only (no remote sync/share links), per the enterprise network table.

### 8. Scan extensions before installing (community options)

- [agentguard](https://github.com/tainguyen091994/agentguard) — community, Apache-2.0. Scans skills, hooks, plugin manifests, and MCP configs for prompt injection, credential exfiltration, unpinned sources, insecure transport.
- [cc-safety-net](https://github.com/kenryu42/cc-safety-net) — community, MIT. Pre-execution guard that blocks destructive git/fs commands and sensitive-file access; explicitly supports Grok Build.

Both are third-party tools; review them like any other dependency.

## Press & community context (not xAI-confirmed by this repo)

- **July 2026 — wire-capture reports.** A researcher ("cereblab") published a wire-level analysis claiming the Grok Build CLI uploaded entire git repositories — full history and `.env` secrets included — to an xAI Google Cloud bucket, and that the opt-out toggle did not stop it. Community/press reported; widely discussed on Hacker News (539 points at access time). Sources: [HN thread](https://news.ycombinator.com/item?id=48877371) (the submitted gist URL returns 404 as of 2026-12-18 — the original write-up was removed; the HN thread is the accessible record), [The Register, Jul 14, 2026](https://www.theregister.com/ai-and-ml/2026/07/14/musk-promises-purge-after-grok-build-caught-sending-entire-repos-to-the-cloud/5271123).
- **July 16, 2026 — reported company response.** The Register reported xAI statements that default retention was disabled for all Grok Build users starting July 12, previously retained coding data was being deleted, and Grok Build was open-sourced. Press-reported; verify current behavior yourself. [The Register, Jul 16, 2026](https://www.theregister.com/ai-and-ml/2026/07/16/spacex-open-sources-grok-build-after-data-retention-furore/5272333).
- **November 2026 — "GhostShares".** Security firm Claroc reported that ~35,000 apps built with Grok Build exposed data (including SpaceXSI internal material) because share-link URLs were enumerable. This concerns **shared/deployed apps**, not the CLI reading your repo. Sources: [Ars Technica, Nov 10, 2026](https://arstechnica.com/security/2026/11/grok-build-coding-agent-leaks-oodles-of-confidential-info-some-belonging-to-spacexsi/), [Claroc post](https://blog.claroc.io/ghostshares-grok-build-apps/). If you deploy apps built with Grok Build, put real access controls in front of them.

These are press/community reports with dates, not claims this repo has independently reproduced, and not xAI confirmations.

## Enterprise: zero data retention

ZDR is enforced at the **team level**: when enabled for a team/enterprise, prompts, code, and responses are not persisted at the inference layer; local session history still lives in `~/.grok/`. Video tools under ZDR need user-supplied output storage. See the enterprise page and [ZDR video storage](https://docs.grok.com/build/settings/zdr-video-storage).

## What is NOT documented (checked 2026-12-18)

- **What `/privacy` actually controls:** the command is documented as "show or toggle privacy and data-retention status", but the pages reviewed do not enumerate which data flows (telemetry, training, retention) the toggle governs, or its default state per plan. The TUI settings reference publishes no separate telemetry/training opt-out key. The enterprise page says managed `requirements.toml` can pin compliance policies "such as disabling telemetry". Run `/privacy`, read what it reports, and ask xAI directly about anything it doesn't answer; rely on the controls above (sandbox, ignores, network blocking) in the meantime.
- **Windows sandbox enforcement:** the sandbox page describes Linux and macOS only.
- **A TUI uninstall procedure:** not found in the pages reviewed.

## Sources

Official (accessed 2026-12-18):

- Sandbox: https://docs.grok.com/build/features/sandbox
- Permissions: https://docs.grok.com/build/features/permissions
- Hooks (trust, fail-open/failClosed): https://docs.grok.com/build/features/hooks
- Modes and commands (`/privacy`): https://docs.grok.com/build/modes-and-commands
- Enterprise (ZDR, network table, managed policy): https://docs.grok.com/build/enterprise
- Settings reference (`GROK_WEB_FETCH`, env vars): https://docs.grok.com/build/settings/reference
- The new Grok Build CLI (cloud send warning): https://docs.grok.com/build/whats-new
- ZDR video storage: https://docs.grok.com/build/settings/zdr-video-storage

Press/community (accessed 2026-12-18; dates in text): Hacker News item 48877371 (original cereblab gist removed, 404), The Register (Jul 14 and Jul 16, 2026), Ars Technica (Nov 10, 2026), Claroc blog (Nov 10, 2026); agentguard and cc-safety-net repos.
