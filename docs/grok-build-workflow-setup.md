# Grok Build Workflow Setup

This guide shows a small, practical setup for using Grok Build in a real repository.

It focuses on four files or folders:

```text
AGENTS.md
.grok/skills/
.grokignore
.grok/hooks/
```

## 1. Install Skills

From your project root:

Run the steps below in the same shell session (they reuse the temporary directory variable); step 3 ends with cleanup.

```bash
TMP_DIR="$(mktemp -d)"
git clone --depth 1 https://github.com/DominikTobureto/awesome-grok-build.git "$TMP_DIR"
mkdir -p .grok
cp -R "$TMP_DIR/.grok/skills" .grok/
```

Windows PowerShell:

```powershell
$TmpDir = Join-Path $env:TEMP "awesome-grok-build-$(Get-Random)"
git clone --depth 1 https://github.com/DominikTobureto/awesome-grok-build.git $TmpDir
New-Item -ItemType Directory -Force .grok
Copy-Item -Recurse -Force "$TmpDir\.grok\skills" ".grok\"
```

## 2. Add AGENTS.md

Choose the closest template:

| Project type | Template |
| --- | --- |
| Full-stack app | `templates/AGENTS.fullstack.md` |
| Library or SDK | `templates/AGENTS.library.md` |
| Documentation repo | `templates/AGENTS.docs.md` |
| Security-sensitive repo | `templates/AGENTS.security.md` |
| Next.js app | `templates/nextjs/AGENTS.md` |
| FastAPI service | `templates/fastapi/AGENTS.md` |
| Python full-stack app | `templates/python-fullstack/AGENTS.md` |

Example:

```bash
cp "$TMP_DIR/templates/AGENTS.fullstack.md" AGENTS.md
```

Edit the copied file so it matches your actual commands, stack, and constraints.

## 3. Add .grokignore

Start with a safe default:

```bash
cp "$TMP_DIR/templates/grokignore.default" .grokignore
```

Use stack-specific defaults when appropriate:

```bash
cp "$TMP_DIR/templates/grokignore.node" .grokignore
cp "$TMP_DIR/templates/grokignore.python" .grokignore
```

Clean up the temporary clone when done:

```bash
rm -rf "$TMP_DIR"
```

Windows PowerShell: `Remove-Item -Recurse -Force $TmpDir`

Always ignore secrets, dependency directories, build outputs, logs, generated media, and local agent state.

## 4. Inspect Discovery

Run:

```bash
grok inspect
```

Check that Grok sees:

- project instructions;
- skills;
- MCP servers, if configured;
- hooks, if configured;
- project trust state.

## 5. First Useful Prompt

```text
Use repo-health-check. Inspect this repo and propose the smallest safe PR. Do not edit yet.
```

For code review:

```text
Use agentic-code-review on the current diff. Findings first. Ignore style unless it creates real risk.
```

For tests:

```text
Use tdd-test-engineer. Add a failing regression test before fixing the bug.
```

## 6. Hooks

Do not enable hooks blindly. Start with read-only checks:

- lint report;
- test summary;
- dangerous command warning;
- completion notification.

Use the `hooksmith` skill to design and review hooks before trusting them.

## 7. Git Hygiene

Before committing:

```text
Use git-github-flow. Summarize the current diff, propose a commit message, and list verification commands. Do not push.
```

Good Grok Build workflows should leave small, reviewable diffs with clear verification notes.
