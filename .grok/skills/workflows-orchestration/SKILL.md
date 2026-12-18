---
name: workflows-orchestration
description: Use when designing, writing, or reviewing Grok Build Workflows (.grok/workflows/*.js) for large parallel multi-agent tasks — decomposition, verification gates, agent budgets, run control, or deciding whether a workflow is the right tool.
version: 1.0.0
author: awesome-grok-build
---

# Workflows Orchestration

Split big work into parallel agents that end in one verified report.

Mechanics below are from the official docs: https://docs.grok.com/build/features/workflows (checked 2026-12-18). Workflows launched 2026-07-23 per https://grok.com/news/workflows. Do not invent API beyond what the docs describe.

## Grok Build Mode

- Use Plan Mode to design the decomposition before writing or launching a workflow.
- Get human approval before launching a large run: state the shard count, agent budget, and which agents (if any) are not readonly.
- A workflow is itself the subagent layer: prefer one workflow with labeled phases over ad-hoc nested delegation.
- Arena-style comparison: compare 2-3 decompositions (per-file, per-feature, per-risk-track) and pick the one with independent shards and a cheap merge step.

## What a Workflow Is (official)

- One JavaScript module that starts subagents in the background and returns one result; the session stays free while it runs.
- Location: `.grok/workflows/<name>.js` in a trusted repo, or `~/.grok/workflows/<name>.js` for every project. Name precedence: built-in, then project, then personal.
- Opens with a front-matter comment block: `name` (must match the file name), `description` (required), `when_to_use`, and repeated `phase: <title> -- <detail>` keys. Unknown keys stop the file from loading.
- Default export: `async function (args)`; args are `null`, a JSON object, or `{ query, objective }` from plain text.
- `host.agent(prompt, options).wait()` resolves to `{ status, text }` (`status`: `completed`/`failed`/`cancelled`); options: `label` (`"Phase/name"`), `readonly` (reads only, no commands or git), `schema` (JSON Schema; parsed answer in `structured`), `model`.
- Non-readonly agents ask the user for approval before commands/edits.
- `.rhai` workflows are auto-converted to `.js` beside the original; with an agent budget under 1,024 the first command only converts — run it again to start.
- Workflows start only in agent mode. Disable via `[workflows] enabled = false` in `~/.grok/config.toml` or `GROK_WORKFLOWS=0`.

## Design Workflow

1. Decide fit: many independent pieces plus one clear report. If not, use a normal session or plain subagents.
2. Decompose into independent shards; each shard prompt names its scope and required evidence (file paths, line refs).
3. Default every agent to `readonly: true`; add write/command agents only where the task demands them, and say so in the approval request.
4. Add a verification gate: use `schema` for machine-checkable findings, and/or a second agent that re-checks each finding before the merge.
5. Merge phase: one agent combines verified results into a single report; filter out `failed`/`cancelled` outcomes and report them as gaps.
6. Cap the run: launch with `--agent-budget N` (1–1,024). A run that needs more agents pauses until resumed with a higher budget.
7. Review the script (or `/create-workflow` output) with the user before launching; see `examples/audit-workflow.md` for an annotated script.
8. Launch, then monitor via `/workflow runs` or the dock run view; `x` or `/workflow stop <run>` stops a run.

## Run Commands (official)

- `/<name> [args]` or `/workflow <name> [args]` — start; `/workflows` browses and rescans folders.
- `/workflow list` — all workflows plus skipped files and why; `/workflow runs` — this session's runs.
- `/workflow stop <run>`; `/workflow resume <run> --agent-budget N` — continue a budget-paused run.
- Plain-language requests make Grok write and run an unsaved script (an `Execute` row under Tasks, not in `/workflow runs`); ask Grok to save it to reuse it.

## When NOT to Use Workflows

- Small or tightly coupled tasks where a single session is cheaper.
- Sequential edits to the same files — parallel writers conflict.
- Work needing continuous interactive steering: a stopped run cannot be resumed, runs cannot be paused, and quitting Grok stops every unfinished run.

## Example Prompts

```text
Use workflows-orchestration. Design a workflow that audits every route handler for missing auth checks, verifies each finding with a second readonly agent, and returns one report. Propose the shard plan and agent budget before writing the script.
```

```text
Review .grok/workflows/audit.js against the official workflows docs: front-matter keys, readonly defaults, budget behavior, and failed-agent handling. Do not launch it.
```

## Guardrails

- Approval before launching large or non-readonly runs; never blanket-approve agent permission prompts.
- Budget every run; treat a budget pause as a checkpoint to review, not an obstacle.
- Report `failed`/`cancelled` shards as coverage gaps, never as clean results.
- Keep scripts to the documented API (`host.agent`, front matter, options above); if a capability is not in the docs, say so instead of guessing.
- Do not save workflows into untrusted repos; project workflows require repo trust.
