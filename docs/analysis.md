# Grok Build Analysis

Last reviewed: 2026-12-18

## Executive Summary

Grok Build enters the AI coding-agent market as a terminal-first agent with a strong orchestration story: Plan Mode, subagents, skills, plugins, hooks, MCP, AGENTS.md compatibility, headless scripting, ACP, and git-oriented workflows.

The best early repository opportunity is not a pure awesome list. The highest-leverage format is:

```text
awesome-grok-build = curated resources + starter kit + reusable skills + templates
```

Why: people searching for Grok Build need links, but people starring repos need utility they can reuse immediately.

## Officially Confirmed

From xAI pages and docs:

- Launch post date: May 25, 2026 (early beta for SuperGrok / X Premium Plus subscribers at launch).
- Access today (checked 2026-12-18, docs.grok.com/build/overview): sign in with a SpaceXSI account or an API key; the TUI docs carry no beta label. Paid usage is metered through The X Subscription (Free $0 to Ultra $200/mo); whether the Free plan includes TUI usage is not explicitly documented.
- Install (checked 2026-12-18):
  - macOS / Linux / WSL: `curl -fsSL https://x.ai/cli/unified/install.sh | bash`
  - Windows PowerShell: `irm https://x.ai/cli/unified/install.ps1 | iex`
  - Update: `grok update`
- Main command: `grok`.
- Headless mode: `grok -p "prompt"`.
- Output formats: `plain`, `json`, and `streaming-json`.
- ACP server: `grok agent stdio`.
- Plan Mode blocks write tools except the plan file.
- Skills are discovered from `.grok/skills/`, `~/.grok/skills/`, plugins, and configured paths.
- Plugins can bundle skills, agents, hooks, MCP servers, and LSP servers.
- Hooks run on tool/session lifecycle events and project hooks require trust.
- Grok reads `AGENTS.md`, `Agents.md`, and `AGENT.md`.
- Grok advertises Claude Code compatibility for Claude instruction files, skills, plugins, MCPs, agents, and hooks.
- Plugin marketplace launched 2026-06-11 (`/marketplace`, `grok plugin install <name> --trust`, SHA-pinned catalog at `xai-org/plugin-marketplace`).
- Agent Dashboard 2026-06-15; `/goal` 2026-06-22; Workflows 2026-07-23; Build Mode (web/app builder, adjacent surface) 2026-07-28, on every plan 2026-08-19.
- Harness + TUI open-sourced 2026-07-15 (Apache-2.0, `xai-org/grok-build`); local-first builds supported.
- 2026-11-30: Cursor rebranded into Grok Build; TUI 2.0 adds third-party models, agent-to-agent messaging, dynamic memory, Remote Control, `/import-claude`, `/resume-claude`, `/resume-codex`.
- Sandbox profiles, permission modes, HTTP hooks with `failClosed`, and enterprise OIDC/ZDR are documented (docs mod dates 2026-11-23 to 2026-12-08).

## Ecosystem Patterns (checked 2026-12-18)

The May-2026 "early wrappers" phase has matured into distinct categories:

- **Official distribution channels**: a built-in plugin marketplace (2026-06-11, `xai-org/plugin-marketplace`, SHA-pinned, open PR catalog) and the open-source harness (`xai-org/grok-build`, Apache-2.0, 2026-07-15). Third-party marketplaces install via `grok plugin marketplace add`.
- **Safety and verification tooling**: driven by press/community privacy reports (July wire-capture claims; November "GhostShares" app-leak reports). Scanners and guards such as agentguard and cc-safety-net grew large audiences.
- **Orchestration / meta-harnesses**: the hottest build category — workflow runners and multi-agent coordinators on top of the CLI (Workflows are also official since 2026-07-23).
- **Mobile/remote access**: official Remote Control (2026-11-30) plus community bridges (ACP-based mobile clients, notification tools).
- **GUI wrappers**: browser and desktop front-ends over `grok agent stdio` remain a steady category.
- **Subscription-proxy tools**: large but ToS-gray; this list does not curate them.
- **Rebrand fallout**: the Cursor→Grok Build merge (2026-11-30) produced pricing/brand backlash in community forums; neutral, dated, source-backed docs are the differentiator for this repo.

No direct competing "awesome Grok Build" list was found (checked 2026-12-18); adjacent Grok Bot lists and cross-agent skill registries (e.g. skills.sh) are the format benchmarks.

## Strongest Product Angles

### 1. Multi-agent investigation

Grok Build's clearest differentiation is parallel agent work. This is especially useful for tasks where the root cause is uncertain:

- performance regressions;
- flaky tests;
- migration failures;
- incident review;
- large documentation updates;
- security audits.

### 2. Workflow portability

Skills, AGENTS.md, hooks, plugins, and MCP make Grok Build feel less like a single chatbot and more like a workflow runtime.

### 3. Headless and ACP

`grok -p` and `grok agent stdio` make Grok Build useful beyond the TUI: scripts, CI, local web UIs, editor integrations, and bots.

## Current Weaknesses

- Conventions still change quickly (TUI 2.0 shipped 2026-11-30; plugin marketplace live since 2026-06-11).
- Usage is metered by plan; heavy runs may hit limits.
- Official docs are now detailed (hooks, sandbox, permissions, workflows, enterprise), but version-specific behavior still shifts between releases — date every claim.
- Community examples grew with the marketplace, but quality is uneven; verify integration against a current release before listing.
- Model quality is less of a differentiator now that third-party models run in the TUI; public reliability benchmarks against Claude Code, Codex, and Aider are still scarce.
- Security posture depends heavily on user configuration, trust decisions, hooks, and ignored files; 2026 press/community reports (wire-capture claims, GhostShares) make hardening guidance a first-class need.

## Repository Strategy

Best name:

```text
awesome-grok-build
```

Best description:

```text
Awesome Grok Build resources, skills, AGENTS.md templates, hooks, prompts, and starter workflows for xAI's coding agent CLI.
```

Best positioning:

```text
The missing field guide and starter kit for Grok Build.
```

Why this wins:

- "awesome" is searchable and familiar.
- "grok-build" matches the official product name and likely search terms.
- templates and skills make the repo useful on day one.
- it can absorb future ecosystem growth without changing identity.

## What To Avoid

- Do not make a thin link farm.
- Do not imply official affiliation.
- Do not publish unverified feature limits as facts.
- Do not chase every low-quality "Grok" domain.
- Do not over-index on wrappers before the official CLI stabilizes.

## Maintenance Goals

This repository should optimize for:

- clear GitHub title and description;
- accurate official links;
- practical templates;
- working skills;
- fast correction of stale claims;
- simple contribution guidelines.
