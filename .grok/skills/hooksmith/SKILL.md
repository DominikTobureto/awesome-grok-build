---
name: hooksmith
description: Use when designing or reviewing safe Grok Build hooks for linting, tests, formatting, notifications, command guards, lifecycle automation, or project hook trust decisions.
version: 2.1.0
author: awesome-grok-build
---

# Hooksmith

Design hooks as deterministic safety rails around agent work.

## Grok Build Mode

- Start with read-only analysis unless the user explicitly asks to create hook files.
- Use Plan Mode before adding project hooks because Grok requires trust for `.grok/hooks/`.
- Use subagents for hook reviews:
  - `security`: command injection, secrets, network exfiltration.
  - `dx`: runtime, noise, failure messages.
  - `portability`: Windows/macOS/Linux shell compatibility.
- Arena-style comparison: compare 2-3 hook designs and choose the least powerful one that solves the workflow.

## Mental Model

Hooks are automation triggered by agent lifecycle or tool events. They should be boring, transparent, and easy to disable.

## Official Mechanics

Verified against https://docs.grok.com/build/features/hooks (Terminal UI, checked 2026-12-18):

- Config is JSON: personal `~/.grok/hooks/*.json`, project `<project>/.grok/hooks/*.json`. Claude Code (`.claude/settings.json`) and desktop-app (`.cursor/hooks.json`) hook files are also read, including camelCase event names.
- Project hooks require trust: `/hooks-trust` or launch with `--trust`; stored in `~/.grok/trusted_folders.toml` (also covers project MCP/LSP servers). Inspect loaded hooks in the `/hooks` tab of the extensions modal.
- Two hook types: `"command"` and `"http"` (POSTs the event to a `url`). `matcher` is a regex tested against the tool name; omit it to match everything.
- Default timeouts: `PreToolUse` and most events 5s; `UserPromptSubmit` 30s; `PostToolUse`/`Stop`/`SubagentStop` 600s; `SessionEnd` 1.5s (values above 60s are clipped to 60). Set `timeout` explicitly when the default does not fit.
- Script contract: event JSON on stdin (`hookEventName`, `sessionId`, `cwd`, `workspaceRoot`, plus `toolName`/`toolInput` for tool events); env vars `GROK_HOOK_EVENT`, `GROK_HOOK_NAME`, `GROK_SESSION_ID`, `GROK_WORKSPACE_ROOT`.
- Decisions: exit 0 allows, exit 2 denies. `PreToolUse` may also print `{"decision":"deny","reason":...}`; `UserPromptSubmit` blocks on exit 2 or `{"decision":"block","reason":...}` (reason shown to the user, not the model). Passive events ignore stdout.
- Fail-open by default: timeouts, crashes, and malformed output are logged but the action proceeds. Opt into `"failClosed": true` to deny on failure — honored only on `PreToolUse` and `UserPromptSubmit`, ignored elsewhere. Claude settings files spell it `"onFailure": "block"`.
- Events include the newer `PostToolUseFailure`, `PermissionDenied`, and `StopFailure`, alongside `SessionStart`/`SessionEnd`, `UserPromptSubmit`, `PreToolUse`/`PostToolUse`, `Stop`, `Notification`, `SubagentStart`/`SubagentStop`, `PreCompact`/`PostCompact`.
- Community observation (2026-12, one Windows PC): `.cursor/hooks.json` entries were skipped with notices, apparently behind a feature flag — benign. Verify what actually loaded in `/hooks` instead of assuming compatibility files run.

## Workflow

1. Identify the event that should trigger the hook.
2. Decide whether the hook should be:
   - read-only check;
   - formatter;
   - test runner;
   - notification;
   - policy guard.
3. Prefer the smallest command that proves the intended condition.
4. Document:
   - trigger event;
   - command;
   - files touched;
   - expected runtime and explicit `timeout` if the default does not fit;
   - failure behavior (fail-open default vs `failClosed` on gating events);
   - how to disable it.
5. If the hook mutates files, make the mutation obvious and limited.

## Safe Hook Ideas

- After edit: run formatter on touched files.
- After edit: run lint on touched files.
- Before shell command: block commands matching dangerous patterns.
- Stop event: summarize changed files and verification status.
- Notification: send a local desktop notification when a long task completes.

## Auto Lint/Test Pattern

Prefer repository-native commands discovered from config files:

1. Find lint/test/typecheck commands.
2. Start with a reporting hook.
3. Add auto-format only after the team trusts it.
4. Keep runtime short enough that agents do not learn to ignore it.

## Red Flags

- Hooks that run network commands without explanation.
- Hooks that read `.env` or credential stores.
- Hooks that rewrite broad directories.
- Hooks that auto-commit or push.
- Hooks that hide output from the user.
- Guard hooks that assume a crash blocks the action — the default is fail-open; only exit 2 or an explicit deny blocks.
- `failClosed` set on non-gating events, where it is ignored and gives false confidence.

## Example Prompts

```text
Use hooksmith to design a read-only post-edit lint hook. Discover the repo's actual lint command and explain trust risks.
```

```text
Review these Grok hooks before /hooks-trust. Flag secrets, network calls, broad file writes, and cross-platform problems.
```

## Output Format

```text
Hook: <name>
Trigger: <event>
Type: <command/http>
Command: <command or URL>
Timeout: <default or explicit seconds>
Risk: <low/medium/high>
Files touched: <none/list>
Failure behavior: <fail-open/failClosed, exit codes used>
Trust note: <why /hooks-trust is or is not appropriate>
```
