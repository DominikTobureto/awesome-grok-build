# Grok Build vs Claude Code vs Codex vs OpenCode vs Aider

Last reviewed: 2026-12-18

> Since 2026-11-30, Cursor is part of Grok Build: the desktop app (formerly Cursor) and the terminal TUI share one brand ([official announcement](https://grok.com/news/cursor-is-now-grok-build)). This comparison covers the Grok Build **TUI**, which is what this repo's skills and templates target.

## Short Version

| Tool | Best for | Why choose it |
| --- | --- | --- |
| Grok Build (TUI) | Terminal-first multi-agent workflows | Plan Mode, subagents + agent messaging, workflows, skills/plugins/hooks, built-in marketplace, AGENTS.md + Claude Code compatibility, headless, ACP, third-party models. |
| Claude Code | Mature terminal coding agent | Strong model quality and the most established agent workflow ecosystem. |
| Codex CLI | OpenAI terminal agent | ChatGPT sign-in, `codex exec` for CI, skills/plugins, subagents, MCP, `/permissions`, dedicated `/review`. |
| OpenCode | Open-source, BYO provider | OSS agent with official Grok subscription sign-in via `/connect` (xAI OAuth). |
| Aider | Open-source git-native pair programming | OSS, model-flexible, repo map, automatic git commits, lint/test loop. |

## Grok Build Strengths

- Built around terminal workflows; the harness and TUI are open source (Apache-2.0, [xai-org/grok-build](https://github.com/xai-org/grok-build), since 2026-07-15).
- Plan Mode gives a human approval checkpoint; Ask/Auto/Always-approve modes cycle with Shift+Tab.
- Subagents are first-class, with agent-to-agent messaging (TUI 2.0) and Workflows for large parallel runs with verification and a summary report.
- Skills/plugins/hooks make workflows reusable; a built-in official marketplace (`/marketplace`) ships SHA-pinned plugins, and third-party marketplaces install with `grok plugin marketplace add`.
- AGENTS.md and zero-config Claude Code compatibility lower migration friction; `/import-claude` imports Claude Code settings, `/resume-claude` and `/resume-codex` pick up other tools' sessions.
- Third-party models (Anthropic, Google, open-weight) run alongside Grok models.
- Headless (`grok -p`) and ACP (`grok agent stdio`) make it scriptable and integratable; Remote Control steers a local session from the mobile app.
- Sandbox profiles and permission modes give explicit filesystem/network boundaries.

## Grok Build Weaknesses

- Younger ecosystem than Claude Code; major conventions changed with TUI 2.0 (2026-11-30).
- Sign-in requires an account or API key; usage is metered by plan (The X Subscription, Free $0 to Ultra $200/mo). Whether the Free plan includes TUI usage is not explicitly documented.
- Security posture depends heavily on user configuration: trust decisions, hooks, sandbox profiles, and ignored files. Press/community reports in 2026 (July wire-capture claims, November "GhostShares" app-leak reports) raised privacy concerns — see `docs/privacy-hardening.md` for actionable mitigations and source labels.
- Real-world reliability benchmarks against older tools are still scarce.

## Where Cursor Went

Cursor was acquired by SpaceX (completed August 2026) and rebranded into Grok Build on 2026-11-30. The desktop app keeps the IDE-style experience (Agents Window, Projects, Apps); the TUI gained Cursor's harness, third-party models, workflows, memory, and remote control. Comparing "Grok Build vs Cursor" as separate products is no longer meaningful.

## Codex CLI

Strengths (official docs, checked 2026-12-18):

- Focused terminal loop against the local repo; `codex exec` for scripts and CI.
- Skills and plugins, subagents, MCP support, live web search flag.
- `/permissions` with visible sandbox and writable roots; dedicated `/review` that reports findings without modifying the tree.
- AGENTS.md via `/init`; session resume.

Weaknesses:

- Sign-in centered on ChatGPT accounts.
- Extension ecosystem younger than Claude Code's.

## OpenCode

Strengths (official xAI announcement 2026-05-21, checked 2026-12-18):

- Open-source terminal agent; simple install (`opencode.ai/install`).
- Official Grok subscription sign-in: `/connect` → xAI OAuth (browser or headless/device-code for SSH/VPS).

Weaknesses:

- Provider connections are managed by you.
- Smaller curated ecosystem than Grok Build's marketplace or Claude Code's plugin world.

## Claude Code Strengths

- Very mature compared with newer coding CLIs.
- Strong coding model reputation.
- Skills, hooks, plugins, MCP, and subagents are already familiar to power users.
- Many public workflows and templates exist.

## Claude Code Weaknesses

- Vendor-specific conventions can create lock-in.
- Heavy usage can hit limits or cost concerns.
- Complex setups can become hard to reason about.

## Aider Strengths

- Open-source and model-flexible.
- Git-first workflow with diffs and commits.
- Repository map gives compact codebase context.
- Automatic lint/test integration.
- Easy to script and inspect.

## Aider Weaknesses

- Less of an agent platform out of the box.
- No official marketplace/subagent TUI layer like newer systems.
- UX is more pair-programming CLI than full agent orchestration console.

## Practical Recommendation

Use more than one:

- Grok Build TUI for multi-agent planning, terminal orchestration, and reusable skills.
- Claude Code for difficult implementation or review passes.
- Codex CLI when your team lives in the ChatGPT ecosystem.
- OpenCode or Aider for open-source, BYO-model, git-native work.

The durable advantage is not the agent alone. It is the repo's instructions, skills, tests, hooks, and review discipline.

## Sources

- https://grok.com/news/cursor-is-now-grok-build (2026-11-30)
- https://grok.com/news/grok-plugin-marketplace (2026-06-11)
- https://grok.com/news/grok-build-open-source (2026-07-15)
- https://grok.com/news/grok-opencode (2026-05-21)
- https://docs.grok.com/build/overview (checked 2026-12-18)
- https://developers.openai.com/codex/cli (checked 2026-12-18)
