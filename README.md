# Awesome Grok Build 🚀

<p align="center">
  <a href="https://github.com/DominikTobureto/awesome-grok-build/actions/workflows/skill-validate.yml">
    <img src="https://github.com/DominikTobureto/awesome-grok-build/actions/workflows/skill-validate.yml/badge.svg" alt="Skill Validation">
  </a>
  <a href="https://github.com/DominikTobureto/awesome-grok-build/actions/workflows/markdown-check.yml">
    <img src="https://github.com/DominikTobureto/awesome-grok-build/actions/workflows/markdown-check.yml/badge.svg" alt="Markdown Check">
  </a>
  <img src="https://img.shields.io/badge/skills-17-brightgreen" alt="17 skills">
  <img src="https://img.shields.io/badge/version-1.2.0-blue" alt="Version 1.2.0">
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-yellow.svg" alt="MIT License"></a>
  <a href="CONTRIBUTING.md"><img src="https://img.shields.io/badge/PRs-welcome-brightgreen.svg" alt="PRs Welcome"></a>
  <a href="https://grok.com/product/build"><img src="https://img.shields.io/badge/made%20with-Grok%20Build-black" alt="Made with Grok Build"></a>
  <a href="https://awesome.re"><img src="https://awesome.re/badge.svg" alt="Awesome"></a>
</p>

> A practical awesome list, starter kit, and skill library for xAI's Grok Build CLI.

**One repo to learn, configure, extend, and ship with Grok Build.**

Grok Build is xAI's terminal-first coding agent for planning, editing, testing, reviewing, and shipping software from your repo. This repository curates official docs, useful community projects, reusable `.grok/skills`, AGENTS.md templates, `.grokignore` patterns, hook ideas, and practical workflows.

> Independent community project. Not affiliated with, endorsed by, or sponsored by xAI Corp. Grok and xAI are trademarks of their respective owners.

## Demo

![Installing this repo as a Grok Build plugin: repo, then 17 skills, then your agent](assets/awesome-grok-build.gif)

*The skill bundle installs as a plugin: `grok plugin marketplace add` → `grok plugin install --trust` → all 17 skills load into your Grok Build agent. Commands and alternatives in [Quick Start](#quick-start).*

## Quick Start

Install Grok Build:

```bash
# macOS / Linux / WSL
curl -fsSL https://x.ai/cli/unified/install.sh | bash

# Windows PowerShell
irm https://x.ai/cli/unified/install.ps1 | iex

# Keep Grok Build up to date
grok update
```

Use this starter kit in a project:

```bash
git clone https://github.com/DominikTobureto/awesome-grok-build.git
cd awesome-grok-build

# Inspect what Grok discovers: instructions, skills, plugins, hooks, MCPs.
grok inspect

# Start the TUI.
grok
```

Copy the parts you need:

```bash
# Skills
cp -R .grok/skills /path/to/your-project/.grok/

# Agent instructions
cp templates/AGENTS.fullstack.md /path/to/your-project/AGENTS.md

# Ignore file
cp templates/grokignore.default /path/to/your-project/.grokignore
```

Then open Grok and try:

```text
/skills
/plan
Use the repo-health-check skill and tell me the smallest safe PR we should ship first.
```

Install all skills into any repo in one command:

```bash
# macOS / Linux / WSL
curl -fsSL https://raw.githubusercontent.com/DominikTobureto/awesome-grok-build/main/install.sh | bash

# Windows PowerShell
irm https://raw.githubusercontent.com/DominikTobureto/awesome-grok-build/main/install.ps1 | iex
```

Or install into a specific directory:

```bash
bash install.sh /path/to/your-project
```

Piped installs run non-interactively: skills are installed (existing versions are backed up to `.grok/skills-backup-<timestamp>/` first), and AGENTS.md/.grokignore are skipped unless you pass flags:

```bash
# bash: pick templates with flags
curl -fsSL https://raw.githubusercontent.com/DominikTobureto/awesome-grok-build/main/install.sh | bash -s -- --agents=fullstack --ignore=default
```

```powershell
# PowerShell (from a local clone)
.\install.ps1 -Target C:\path\to\your-project -Agents fullstack -Ignore default
```

Flags: `--agents=fullstack|library|docs|security|skip`, `--ignore=default|node|python|skip`, `--skills-only`, `--core-only` (skips the consensus-search community skill). PowerShell equivalents: `-Agents`, `-Ignore`, `-SkillsOnly`, `-CoreOnly`.

Or install as a Grok Build plugin — no file copying, skills load from the plugin:

```bash
grok plugin marketplace add DominikTobureto/awesome-grok-build
grok plugin install awesome-grok-build --trust
```

`--trust` skips the confirmation prompt; review the plugin before trusting it. Manage it later with `grok plugin list`, `grok plugin update`, `grok plugin uninstall awesome-grok-build`. The `consensus-search` skill still needs its [free-search MCP server](https://github.com/terry2010/cursor-free-search) configured separately.

Manual install (clone + copy):

```bash
TMP_DIR="$(mktemp -d)" && git clone --depth 1 https://github.com/DominikTobureto/awesome-grok-build.git "$TMP_DIR" && mkdir -p .grok && cp -R "$TMP_DIR/.grok/skills" .grok/ && rm -rf "$TMP_DIR"
```

Windows PowerShell:

```powershell
$tmp = Join-Path $env:TEMP "awesome-grok-build-$(Get-Random)"; git clone --depth 1 https://github.com/DominikTobureto/awesome-grok-build.git $tmp; New-Item -ItemType Directory -Force .grok; Copy-Item -Recurse -Force "$tmp\.grok\skills" ".grok\"; Remove-Item -Recurse -Force $tmp
```

## Contents

- [Why This Repo Exists](#why-this-repo-exists)
- [Official Resources](#official-resources)
- [What Grok Build Does](#what-grok-build-does)
- [Setup Guide](#setup-guide)
- [Ready-to-Use Skills 17](#ready-to-use-skills-17)
- [Skills & Hooks](#skills--hooks)
- [AGENTS.md Templates](#agentsmd-templates)
- [Project Templates](#project-templates)
- [Community Projects](#community-projects)
- [Community Skills](#community-skills)
- [Tips & Tricks](#tips--tricks)
- [Comparison](#comparison)
- [Roadmap](ROADMAP.md)
- [Changelog](CHANGELOG.md)
- [Contributing](#contributing)

## Why This Repo Exists

Grok Build launched into a category already crowded with Claude Code, Cursor, Codex, Aider, Cline, OpenCode, Windsurf, and Devin.

The obvious "awesome list" is useful, but not enough. Builders need:

- official links that stay current;
- copy-pasteable AGENTS.md files;
- small, high-leverage skills;
- `.grokignore` patterns that keep agents away from secrets and junk;
- hook patterns for formatting, testing, and guardrails;
- practical prompts that produce clean diffs instead of chaos.

This repo is a reference set for configuring and extending Grok Build in real projects.

## Official Resources

| Resource | Why it matters |
| --- | --- |
| [Introducing Grok Build](https://grok.com/news/grok-build-cli) | Launch post (2026-05-25), availability, install command, Plan Mode, subagents, workflow positioning. |
| [Grok Build product page](https://grok.com/product/build) | Feature overview: skills, plugins, Q&A, subagents, headless mode, code review, git integration. |
| [Getting Started](https://docs.grok.com/build/overview) | Install, auth (account or API key), `grok`, headless `-p`, custom models, `grok inspect`. |
| [Skills, Plugins & Marketplaces](https://docs.grok.com/build/features/skills-plugins-marketplaces) | Discovery paths for `.grok/skills`, `.grok/plugins`, hooks, marketplace sources, AGENTS.md compatibility. |
| [Modes and Commands](https://docs.grok.com/build/modes-and-commands) | Plan Mode, permission mode, core slash commands, skills as commands. |
| [Headless & Scripting](https://docs.grok.com/build/cli/headless-scripting) | `grok -p`, JSON/streaming JSON output, `grok agent stdio`, ACP integrations. |
| [Enterprise Deployments](https://docs.grok.com/build/enterprise) | Network requirements, managed config, policy controls, proxy support. |
| [Changelog](https://grok.com/product/build/changelog) | Dated TUI release notes; the source of truth for version-specific claims. |

## What Grok Build Does

Based on official docs (`docs.grok.com/build`) and announcements, checked 2026-12-18. Since 2026-11-30 Grok Build is one product family: the desktop app (formerly Cursor) and the terminal TUI. This repo focuses on the TUI and its extension system.

- **Terminal-native TUI** for mouse-interactive coding sessions.
- **Plan Mode** where write tools are blocked until a plan is approved; Ask, Auto, and Always-approve modes cycle with Shift+Tab.
- **Subagents** for parallel investigation, testing, and implementation, with **agent-to-agent messaging** (TUI 2.0).
- **Workflows**: orchestration scripts that split large tasks across many parallel agents, verify the work, and summarize results (2026-07-23).
- **Skills** discovered from `.grok/skills/`, `~/.grok/skills/`, plugins, and configured paths.
- **Plugins and marketplaces**: a built-in official marketplace (`/marketplace`, SHA-pinned installs) plus third-party sources via `grok plugin marketplace add` (2026-06-11).
- **Hooks** that run command or HTTP scripts on tool/session lifecycle events after trust is granted; fail-open by default, `failClosed` opt-in.
- **Sandbox profiles and permission modes** for filesystem/network boundaries.
- **Dynamic memory** across sessions, an **Agent Dashboard** for many sessions, and `/goal` for long-running objectives.
- **Third-party models** (Anthropic, Google, open-weight) alongside Grok models (TUI 2.0).
- **AGENTS.md compatibility** for repo-scoped instructions.
- **Claude Code compatibility**: zero-config reading of Claude instruction/skill/plugin/MCP/hook setups, plus `/import-claude`, `/resume-claude`, `/resume-codex`.
- **Headless mode** via `grok -p` for scripts, CI, bots, and automations.
- **ACP support** via `grok agent stdio` for IDEs and custom agent orchestration.
- **Remote Control**: steer a session running on your machine from the Grok Build mobile app.
- **Open source**: the harness and TUI live at [xai-org/grok-build](https://github.com/xai-org/grok-build) (Apache-2.0, since 2026-07-15); local-first builds are possible.

## Setup Guide

For a practical walkthrough, see [`docs/grok-build-workflow-setup.md`](docs/grok-build-workflow-setup.md).

It covers:

- installing reusable `.grok/skills`;
- choosing an AGENTS.md template;
- adding a safe `.grokignore`;
- checking what Grok Build discovers with `grok inspect`;
- using Plan Mode before risky edits;
- keeping hooks explicit and reviewable.

Focused guides:

- [`docs/mcp-setup.md`](docs/mcp-setup.md) — MCP servers: stdio/remote examples, verification, failure modes.
- [`docs/windows-guide.md`](docs/windows-guide.md) — Windows install, terminals, update/rollback.
- [`docs/migration-from-claude-code.md`](docs/migration-from-claude-code.md) — `/import-claude`, compatibility, what transfers.
- [`docs/headless-ci-recipes.md`](docs/headless-ci-recipes.md) — `grok -p` in CI, guardrails, a GitHub Actions pattern.
- [`docs/privacy-hardening.md`](docs/privacy-hardening.md) — ignores, sandbox, permissions, hook trust, plugin pinning, `/privacy`.
- [`docs/plans-and-limits.md`](docs/plans-and-limits.md) — plans, metering, and what is (not) documented.

## Ready-to-Use Skills 17

These are portable Grok Build skills you can copy into any project under `.grok/skills/`. Each skill includes YAML frontmatter (`name`, `description`, `version`, `author`), Plan Mode guidance, subagent/Arena-style workflows, human approval checkpoints, lint/test verification, and git hygiene.

| Skill | What it does | Best first prompt |
| --- | --- | --- |
| [`repo-health-check`](.grok/skills/repo-health-check/SKILL.md) | Audits an unfamiliar repo and finds the smallest safe first PR. | `Use repo-health-check. Propose the smallest safe PR. Do not edit yet.` |
| [`agentic-code-review`](.grok/skills/agentic-code-review/SKILL.md) | Reviews diffs for correctness, security, tests, perf, and regression risk. | `Use agentic-code-review on the current diff. Findings first.` |
| [`python-expert`](.grok/skills/python-expert/SKILL.md) | Python, FastAPI, Django, Flask, pytest, typing, async, packaging. | `Use python-expert. Add a failing pytest first, then fix.` |
| [`refactor-master`](.grok/skills/refactor-master/SKILL.md) | Behavior-preserving refactors with characterization tests and small diffs. | `Use refactor-master. Plan before editing.` |
| [`git-github-flow`](.grok/skills/git-github-flow/SKILL.md) | Clean commits, PR descriptions, review response, merge readiness. | `Use git-github-flow. Prepare commit and PR text. Do not push.` |
| [`research-agent`](.grok/skills/research-agent/SKILL.md) | Current web/X research, source-backed docs, ecosystem scanning. | `Use research-agent. Verify current facts and cite sources.` |
| [`tdd-test-engineer`](.grok/skills/tdd-test-engineer/SKILL.md) | Test-first implementation, regression tests, flaky test debugging. | `Use tdd-test-engineer. Write the failing test first.` |
| [`architecture-review`](.grok/skills/architecture-review/SKILL.md) | Clean/hexagonal/modular architecture, ADRs, data flow, boundaries. | `Use architecture-review. Compare options and recommend the smallest reversible plan.` |
| [`security-audit`](.grok/skills/security-audit/SKILL.md) | Auth, permissions, injection, secrets, dependencies, hook safety. | `Use security-audit. Review this diff for exploitable paths.` |
| [`performance-optimizer`](.grok/skills/performance-optimizer/SKILL.md) | p95/p99 latency, DB queries, frontend performance, profiling, caching. | `Use performance-optimizer. Measure first, then propose fixes.` |
| [`frontend-ux-engineer`](.grok/skills/frontend-ux-engineer/SKILL.md) | Product UI, accessibility, responsive layout, states, visual QA. | `Use frontend-ux-engineer. Build the actual workflow, not a landing page.` |
| [`nextjs-fullstack`](.grok/skills/nextjs-fullstack/SKILL.md) | Next.js App Router, RSC, server actions, auth, caching, full-stack features. | `Use nextjs-fullstack. Plan server/client boundaries before edits.` |
| [`hooksmith`](.grok/skills/hooksmith/SKILL.md) | Safe hooks for lint, tests, notifications, command guards, trust review. | `Use hooksmith. Design a read-only post-edit lint hook.` |
| [`consensus-search`](.grok/skills/consensus-search/SKILL.md) | Cross-engine web search consensus for correctness-critical facts (community skill; pairs with the [free-search MCP server](https://github.com/terry2010/cursor-free-search)). | `Use consensus-search to verify this API signature across engines.` |
| [`database-migration-reviewer`](.grok/skills/database-migration-reviewer/SKILL.md) | Migration risk review: destructive DDL, locking, old-code/new-schema compatibility, backfill/rollback, deploy ordering. | `Use database-migration-reviewer on this migration diff. Findings first, no edits.` |
| [`deploy-readiness`](.grok/skills/deploy-readiness/SKILL.md) | Read-only pre-release checklist: CI on the exact SHA, env/secret presence, migrations, health checks, flags, rollback. | `Use deploy-readiness. Is this change safe to ship? Read-only checks.` |
| [`workflows-orchestration`](.grok/skills/workflows-orchestration/SKILL.md) | Design and review Grok Build Workflows: decomposition, verification gates, agent budgets, run control. | `Use workflows-orchestration. Plan the decomposition before writing the workflow.` |

The skills are written to be copied into other projects and adapted to local conventions.

## Skills & Hooks

Skills in this repo are designed around Grok Build's strengths:

- **Plan Mode** for ambiguous or risky work.
- **Subagents** for parallel read-only investigation.
- **Arena-style comparison** when multiple implementation/review strategies are plausible.
- **X search and web search** for current information when enabled.
- **Human-in-the-loop** diff approval before risky edits.
- **Lint/test gates** discovered from the repo, not invented.
- **Git discipline**: small diffs, staged intentionally, no secret or generated junk.

Skill best practices:

- Keep `SKILL.md` small and task-specific.
- Put long examples under `references/` or `examples/` instead of bloating the skill entrypoint.
- Give the skill a narrow trigger description so Grok invokes it only when useful.
- Prefer deterministic scripts for repeatable checks.
- Never hide destructive behavior inside a skill.

Hook best practices:

- Treat hooks like CI jobs, not prompt text.
- Start with read-only or formatting hooks.
- Require trust for project hooks and document every command they run.
- Keep secrets out of hook logs.
- Use hooks to surface test/lint output back to the agent, not to silently mutate unrelated files.

See [`docs/best-practices.md`](docs/best-practices.md) and [`examples/hooks.md`](examples/hooks.md).

## AGENTS.md Templates

| Template | Best for |
| --- | --- |
| [`AGENTS.fullstack.md`](templates/AGENTS.fullstack.md) | SaaS apps, dashboards, product builds, full-stack repos. |
| [`AGENTS.library.md`](templates/AGENTS.library.md) | Open-source packages and SDKs. |
| [`AGENTS.docs.md`](templates/AGENTS.docs.md) | Docs-heavy repos, awesome lists, knowledge bases. |
| [`AGENTS.security.md`](templates/AGENTS.security.md) | Security-sensitive codebases and audit workflows. |

Rule of thumb:

- Put stable project rules in `AGENTS.md`.
- Put reusable workflows in `.grok/skills/<name>/SKILL.md`.
- Put generated or private junk in `.grokignore`.
- Put deterministic checks in hooks.

## Project Templates

| File | Purpose |
| --- | --- |
| [`templates/grokignore.default`](templates/grokignore.default) | Safe default ignore patterns for AI coding agents. |
| [`templates/grokignore.node`](templates/grokignore.node) | Node/TypeScript-heavy projects. |
| [`templates/grokignore.python`](templates/grokignore.python) | Python projects, virtualenvs, notebooks, cache folders. |
| [`templates/python-fullstack`](templates/python-fullstack) | Python full-stack starter pack with AGENTS.md and `.grokignore`. |
| [`templates/fastapi`](templates/fastapi) | FastAPI service pack with API, DB, testing, and security rules. |
| [`templates/nextjs`](templates/nextjs) | Next.js App Router pack with server/client and UI rules. |
| [`examples/one-prompt-saas.md`](examples/one-prompt-saas.md) | A production-minded one-prompt SaaS scaffold request. |
| [`examples/prompts.md`](examples/prompts.md) | High-signal prompts for planning, review, migration, tests, and docs. |

## Community Projects

Early ecosystem links worth watching:

| Project | Notes |
| --- | --- |
| [superagent-ai/grok-cli](https://github.com/superagent-ai/grok-cli) | Popular community-built Grok API coding agent. Not official xAI Grok Build, but useful for ecosystem patterns around TUI, subagents, web/X search, media generation, and schedules. |
| [AppleLamps/grok-build-web](https://github.com/AppleLamps/grok-build-web) | Local browser UI that bridges to `grok agent stdio` through ACP. Very early, but exactly the kind of wrapper category that will grow fast. |
| [parallelagents.live](https://parallelagents.live/) | Unofficial "arena" style demo around parallel agents. Treat as inspiration, not documentation. |
| [terry2010/cursor-free-search](https://github.com/terry2010/cursor-free-search) | Community (MIT). Zero-config web search plugin for Grok Build: 25 keyless engines with failure-aware fallback, consensus fan-out, page fetch, and live health probes — no API key. Ships `.cursor-plugin` manifest, `.mcp.json` stdio server, and a `consensus-search` skill. |
| [SuperGrok Mac](https://supergrokmac.com) | Community, freeware (closed source, notarized). Native macOS desk for the Grok coding agent: real project folders, a real shell with approval gates on every command, restorable sessions, ⌘K palette. Needs macOS 14+ on Apple Silicon plus your own SuperGrok subscription or xAI API key. Not affiliated with xAI. |
| [nika-open/nika-plugins](https://github.com/nika-open/nika-plugins) | Community, Apache-2.0. Nika — intent-as-code for AI workflows: author a reviewable DAG in YAML, audit cost/permits before running, keep tamper-evident traces after. Grok Build reads the kit natively (one `grok plugin marketplace add nika-open/nika-plugins` installs skills, slash commands, subagents, hooks and a read-only MCP oracle; maker-verified on grok 0.2.117 — community reported, pre-2.0 CLI). Formerly supernovae-st/nika-agents. |
| [AgentPort](https://agentport.johnstech.in/) | Commercial, with a free tier. Runs Grok Build and Google Antigravity on your own machine or VPS in Docker, and lets you chat with them from any browser, including your phone. Each machine gets its own Cloudflare Tunnel address, so there are no open ports or SSH to set up. Useful if you want long Grok Build runs to keep going after you close your laptop. |
| [yuuichieguchi/Calyx](https://github.com/yuuichieguchi/Calyx) | Community, MIT. Native macOS terminal built on libghostty that runs Grok Build alongside other coding agents in parallel panes and routes the tool calls of always-approve Grok sessions into one approval inbox, with live status and in-terminal diff review. |
| [agentguard](https://github.com/tainguyen091994/agentguard) | Community, Apache-2.0. Scans agent extensions before you install them: `.grok/skills`, hooks, plugin manifests and MCP server configs. Flags prompt injection, credential exfiltration, unpinned sources and insecure transport. Rules are plain YAML, and it runs as a CLI or a GitHub Action. Two rules check Claude Code and Grok Build hook variables against each other, so a shared plugin does not silently break on one platform. |
| [ContextStream](https://contextstream.io) | Commercial. Shared project context for Cursor, Claude Code, Codex, and Grok. Remote MCP: `https://mcp.contextstream.io/mcp`. Public MIT MCP server: [contextstream/mcp-server](https://github.com/contextstream/mcp-server). |
| [Campfire SMS](https://campfiresms.com/) | **Commercial** (free tier: 40 messages; MIT-licensed [connector source](https://github.com/campfiresms/campfire-mcp)). Two-way SMS MCP server: `npx -y @campfiresms/setup YOUR_INSTALLATION_CODE` (a one-time code generated in your Campfire SMS account) registers it with the Grok Build CLI, so a long-running Grok Build session can text you when it finishes or is blocked and read your SMS reply. Useful for walking away from Plan Mode or subagent runs without watching the terminal. |
| [wjgoarxiv/litgrok](https://github.com/wjgoarxiv/litgrok) | Community, MIT. Adds lit to Grok Build so a request is planned, built with tests and recorded checks, reviewed, and closed with a handoff note. Install: `npm exec --yes --package @litfamily/litgrok@latest -- litgrok install`. |
| [carlomanuali/buzz-plugin-grok](https://github.com/carlomanuali/buzz-plugin-grok) | Community, Apache-2.0. A [Buzz](https://buzz.xyz) desktop plugin that runs Grok as a chat agent through `grok agent stdio` (ACP): mention it in a thread and it answers there, with Buzz tools and optional Composio apps. Sessions get a tool allowlist with no shell or file tools, run under `--sandbox strict`, and are read-only by default. Checked with grok 1.0.92. |
| [MartLLM](https://martllm.com/docs/agent-skills#grok-build) | **Commercial** (prepaid, no free tier; the hosted MCP server is closed source, the skills are MIT in [AL-Global-Org/martllm-claude-plugin](https://github.com/AL-Global-Org/martllm-claude-plugin)). Lets a Grok Build session make the images, videos, voice-overs and music an app needs, and turn pictures, video and audio back into text, from one API key. `npx skills add https://martllm.com -a grok` installs the skills into `.grok/skills/`, or `grok mcp add --transport http martllm https://api.martllm.com/mcp --header 'Authorization: Bearer ${MARTLLM_API_KEY}'` adds the MCP server (single quotes keep the key out of Grok's config: it stores the `${MARTLLM_API_KEY}` reference and reads the key from the environment at run time). The skills show the price before anything is spent. A keyless catalog server (`https://api.martllm.com/mcp/public`: `list_models`, `get_model`, `quote`) prices a request with no account. Checked with grok 0.2.118 on 2027-01-01: `grok mcp doctor` on the keyless server, handshake OK, 3 tools. |

Submit via PR only if the project meets the [acceptance criteria](CONTRIBUTING.md#community-project-acceptance-criteria): development utility, public code or demo, activity in the last 90 days, verified integration. Include a one-line description, license, and whether it is official, community, experimental, or commercial. The list is curated; meeting the criteria does not guarantee acceptance.

## Community Skills

To add a skill, open a PR with:

- `.grok/skills/<skill-name>/SKILL.md`;
- frontmatter: `name`, `description`, `version`, `author`;
- a narrow trigger description;
- examples of when to use it;
- safety notes if it runs tools, scripts, hooks, network calls, or shell commands.

Good community skill categories:

- database migration reviewer;
- Playwright QA;
- React Native;
- Rust systems programming;
- data science notebooks;
- deployment readiness;
- docs drift detection;
- issue triage;
- release automation;
- incident postmortems.

## Tips & Tricks

Use Plan Mode first for ambiguous work:

```text
Start in Plan Mode. Inspect the repo, identify the risky files, propose the smallest shippable plan, and wait for approval before edits.
```

Use subagents for independent questions:

```text
Split this investigation into parallel tracks: backend errors, database queries, frontend regressions, and deployment changes. Summarize evidence before proposing a fix.
```

Use headless mode for repeatable checks:

```bash
grok -p "Review this diff for regressions and missing tests" --output-format json
```

Use `grok inspect` after changing config:

```bash
grok inspect
```

Use `AGENTS.md` as the repo contract:

```text
Read AGENTS.md first. Follow the test commands exactly. Do not introduce new frameworks unless the plan explains why.
```

## Comparison

| Tool | Sweet spot | Strengths | Tradeoffs |
| --- | --- | --- | --- |
| **Grok Build** | Terminal-first agent orchestration | Plan approval, subagents + agent messaging, workflows, skills/plugins/hooks, built-in marketplace, AGENTS.md + Claude Code compatibility (`/import-claude`), headless + ACP, third-party models, open-source harness. | Smaller ecosystem than Claude Code; sign-in via account or API key with plan-metered usage; conventions still evolving after TUI 2.0 (2026-11-30). |
| **Claude Code** | Mature terminal agent for deep codebase work | Strong coding model, established skills/hooks/plugins/MCP ecosystem, widely adopted workflows. | Usage limits/cost can bite, vendor-specific conventions, parallel workflows depend on setup. |
| **Codex CLI** | OpenAI terminal agent with ChatGPT sign-in | Local repo loop, `codex exec` for CI, skills/plugins, subagents, MCP, `/permissions` sandbox, dedicated `/review`. | Sign-in centered on ChatGPT accounts; extension ecosystem younger than Claude Code. |
| **OpenCode** | Open-source terminal agent, BYO provider | OSS; official Grok subscription sign-in via `/connect` (xAI OAuth, incl. headless/remote); simple install. | Provider connections managed by you; smaller curated ecosystem. |
| **Aider** | Open-source git-native pair programming | OSS, model-flexible, repo map, excellent git workflow, lint/test loop, scriptable. | Less "agent platform" out of the box, no native marketplace/subagent TUI experience like newer tools. |

Cursor is no longer a separate competitor: it became the Grok Build desktop app on 2026-11-30 ([official announcement](https://grok.com/news/cursor-is-now-grok-build)). Comparison checked 2026-12-18 against official pages; ecosystems evolve fast.

The short version:

- Choose **Grok Build** (TUI) when you want terminal-native multi-agent workflows, reusable skills, and the built-in marketplace.
- Choose **Claude Code** when you want the most battle-tested terminal coding agent ecosystem.
- Choose **Codex CLI** when your team already works in the ChatGPT ecosystem.
- Choose **OpenCode** when you want an open-source agent that accepts your Grok subscription.
- Choose **Aider** when you want open-source, git-first, BYO-model coding assistance.

## Contributing

PRs are welcome. High-signal contributions:

- official xAI links;
- working `.grok/skills`;
- AGENTS.md patterns that improved real projects;
- hook examples with clear safety notes;
- early community repos with working code;
- screenshots, demos, and measured comparisons.

Before opening a PR:

1. Read [`CONTRIBUTING.md`](CONTRIBUTING.md).
2. Verify links.
3. Mark sources as official or community.
4. Keep claims accurate.
