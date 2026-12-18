# Headless & CI recipes for Grok Build

Last reviewed: 2026-12-18

Running `grok` non-interactively in scripts and CI. Flags and modes below are from the official docs and verified CLI help; the GitHub Actions workflow is a **community pattern** assembled from those official pieces.

## Headless basics

```bash
grok -p "List TODO comments"                          # one prompt, prints to stdout, exits
grok -p "Explain the architecture" --output-format json
grok -p "Refactor the parser" --output-format streaming-json
```

Output formats: `plain`, `json` (one object at the end), `streaming-json` (newline-delimited events) are documented on the headless page; current CLI help also lists `stream-json` and `streaming-messages-json` (`stream-json` landed Dec 1, 2026 per the changelog).

Useful automation flags (official docs / CLI reference / verified `grok --help`):

| Flag | Purpose |
| --- | --- |
| `-m, --model <MODEL>` | Choose a model |
| `--cwd <PATH>` | Working directory |
| `--max-turns <N>` | Cap agent turns (budget guard) |
| `--no-subagents`, `--no-plan` | Disable subagent spawning / plan mode |
| `--json-schema <SCHEMA>` | JSON Schema for structured output (verified in CLI help) |
| `--no-auto-update` | Skip background update checks in scripts/CI |
| `-s`, `-r`, `-c` | Session id / resume / continue most recent |

For persistent CI images you can also set `auto_update = false` under `[cli]` in `~/.grok/config.toml`, or `GROK_DISABLE_AUTOUPDATER` per process.

## Authentication

For CI and scripts, use an API key — no browser, no config file:

```bash
export XAI_API_KEY="xai-..."
```

## Permission modes for automation

Beyond the interactive modes, two headless modes matter (documented on the enterprise page):

| Mode | Behavior |
| --- | --- |
| `dontAsk` | Silently **deny** anything without an explicit allow rule — safest for CI |
| `acceptEdits` | Auto-approve file edits; still prompt for shell commands |

Official example of a guarded headless run:

```bash
grok -p "Review the API changes" \
  --permission-mode dontAsk \
  --allow 'Bash(git *)' \
  --allow 'Bash(gh *)' \
  --allow 'Read' \
  --allow 'Grep' \
  --deny 'Bash(rm -rf *)' \
  --sandbox strict
```

`deny` always wins over `allow`. Sandbox profiles (`workspace`, `read-only`, `strict`, custom) limit what an approved call can do: the docs describe Landlock on Linux and Seatbelt on macOS; child-network blocking is enforced on Linux only. **Windows sandbox enforcement is not documented** — don't assume it in Windows runners.

**Never use `--always-approve` (alias `--yolo`) or `--permission-mode bypassPermissions` on untrusted code** such as fork PRs: they auto-approve tool executions, and a malicious diff can instruct the agent to run anything.

## GitHub Actions recipe (community pattern)

Read-only PR review on `ubuntu-latest`, built from the official install command, API-key auth, `dontAsk`, allow rules, and the `read-only` sandbox. Not an official xAI workflow; adapt and test before relying on it.

```yaml
name: grok-review
on:
  pull_request:
    types: [opened, synchronize]

jobs:
  review:
    runs-on: ubuntu-latest
    permissions:
      contents: read
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0

      - name: Install Grok Build CLI
        run: curl -fsSL https://x.ai/cli/unified/install.sh | bash

      - name: Review diff (read-only)
        env:
          XAI_API_KEY: ${{ secrets.XAI_API_KEY }}
        run: |
          # The installer adds grok to PATH for new shells. If this step can't
          # find grok, add the install directory the installer printed to PATH.
          grok --no-auto-update -p "Review the changes in this PR vs origin/${{ github.base_ref }}. Report bugs and security risks only." \
            --permission-mode dontAsk \
            --allow 'Read' --allow 'Grep' \
            --allow 'Bash(git diff *)' --allow 'Bash(git log *)' \
            --sandbox read-only \
            --max-turns 20 \
            --output-format json > review.json

      - uses: actions/upload-artifact@v4
        with:
          name: grok-review
          path: review.json
```

Notes:

- The checkout is untrusted PR code: keep the agent read-only (`dontAsk` + narrow allows + `read-only` sandbox), and don't give the job write permissions or extra secrets.
- The installer adds `grok` to `PATH` for new shells; in a non-login CI step you may need to extend `PATH` as above (community pattern — check the installer's output).
- Store `XAI_API_KEY` as a repository secret; never echo it.

## Parsing JSON output

The exact JSON shape is not documented field-by-field, so discover it instead of guessing:

```bash
grok -p "Summarize this repo" --output-format json > out.json
jq 'keys' out.json        # see the top-level fields
jq '.' out.json           # pretty-print the whole result
```

For event streams, `streaming-json` / `stream-json` emit newline-delimited JSON — pipe through `jq -c` line by line.

## Sources

Official (accessed 2026-12-18):

- Headless & scripting: https://docs.grok.com/build/cli/headless-scripting
- CLI reference: https://docs.grok.com/build/cli/reference
- Enterprise (auth, `dontAsk`/`acceptEdits`, guarded example): https://docs.grok.com/build/enterprise
- Sandbox profiles: https://docs.grok.com/build/features/sandbox
- Permissions (allow/deny): https://docs.grok.com/build/features/permissions
- Settings reference (`GROK_DISABLE_AUTOUPDATER`): https://docs.grok.com/build/settings/reference
- Changelog (Dec 1, 2026 — `stream-json`): https://grok.com/product/build/changelog

Community: the GitHub Actions workflow above is a community pattern built from these official flags; verified `grok --help` on CLI 1.0.117 alpha (2026-12-18) for `--json-schema`, `--max-turns`, and format values.
