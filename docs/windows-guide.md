# Grok Build on Windows

Last reviewed: 2026-12-18

Running the Grok Build terminal CLI (`grok`) natively on Windows with PowerShell. Community guide; install and support facts come from the official docs (linked in Sources).

## Install

In PowerShell:

```powershell
irm https://x.ai/cli/unified/install.ps1 | iex
```

The installer downloads the latest stable release and adds `grok` to your `PATH`. If your shell can't find `grok` afterwards, open a new terminal (the official docs' fix for a stale `PATH`).

Official requirements: on Windows, use PowerShell or WSL. (The glibc ≥ 2.28 / no-musl requirement applies to Linux, not native Windows.) You need a SpaceXSI account to sign in with, or an API key.

## First run and sign-in

```powershell
cd your-project
grok
```

First launch opens your browser to sign in and keeps you signed in. Alternatives:

| Situation | Command |
| --- | --- |
| No browser on this machine | `grok login --device-auth` |
| Scripts / CI | `$env:XAI_API_KEY = "xai-..."` |

Sanity checks:

```powershell
grok --version    # a version starting with 2. means the unified CLI
grok doctor       # checks terminal, clipboard, color, and input support without starting Grok
```

Inside a session, `/terminal-setup` (same check as `/doctor`) reports what was detected and suggests fixes.

## Terminal quirks worth knowing

From the official terminal-support page:

- **Colors look wrong:** set `COLORTERM=truecolor` in your shell profile.
- **VS Code integrated terminal** (also the Grok Build editor, Windsurf, Zed): it cannot distinguish `Shift+Enter` from `Enter`; use `Alt+Enter` for newlines.
- **Fullscreen problems:** run with `--no-alt-screen` to stay inline.
- Shell completions: `grok completions powershell`.

## Update and rollback

```powershell
grok update                 # update to the latest on your channel
grok update --check         # check without installing
grok update --version 2.0.13   # install a specific version
grok update --alpha         # alpha channel (faster updates, may have bugs)
grok update --stable        # back to the stable channel (default)
```

Going back to the legacy Grok CLI is documented as `grok update --legacy-stable`. The docs note: if that fails with `unexpected argument`, run `grok update --stable` instead. (Community observation, 2026-12-18: a local 1.0.117-alpha build's `grok update --help` lists `--alpha`/`--stable`/`--version` but not `--legacy-stable`, consistent with that fallback.) Settings, sessions, and sign-ins stay on disk when switching.

## Where things live

`GROK_HOME` defaults to `~/.grok` — on Windows that is `%USERPROFILE%\.grok` — and holds config, auth, sessions, skills, plugins, and logs. This is documented in the settings reference; no registry edits are needed or documented.

## WSL

The official docs list WSL as a supported way to run Grok on Windows. This guide covers native PowerShell; if you choose WSL, use the Linux install command (`curl -fsSL https://x.ai/cli/unified/install.sh | bash`) inside your distribution. We don't recommend one over the other.

## Uninstall

An official uninstall procedure for the TUI is **not documented** in the pages reviewed (overview, CLI reference, settings reference, whats-new). We don't invent one here; check the docs or ask via `/feedback` in the TUI.

## Community report: locked-down work PCs

Community reported (r/cursor, Dec 16, 2026): after the Cursor → Grok Build update, the **desktop app's** agent wrapped each terminal command in a temporary `.ps1` file, which corporate `AllSigned` PowerShell execution policy blocked ("The file is not digitally signed"), and the Legacy Terminal Tool setting no longer helped. This report is about the desktop app / Agents Window, not the TUI; if your employer enforces script signing, test command execution before relying on either surface.

- Thread: https://www.reddit.com/r/cursor/comments/1ymlwqa/legacy_terminal_tool_no_longer_avoids_powershell/

## Sources

Official (accessed 2026-12-18):

- Install, requirements, sign-in, update: https://docs.grok.com/build/overview
- Terminal support: https://docs.grok.com/build/cli/terminal-support
- CLI reference (update flags, `--legacy-stable`): https://docs.grok.com/build/cli/reference
- The new Grok Build CLI (version check, rollback fallback): https://docs.grok.com/build/whats-new
- Settings reference (`GROK_HOME`): https://docs.grok.com/build/settings/reference

Community (accessed 2026-12-18):

- r/cursor Windows/AllSigned thread (Dec 16, 2026): https://www.reddit.com/r/cursor/comments/1ymlwqa/legacy_terminal_tool_no_longer_avoids_powershell/
- Local CLI help output, grok 1.0.117 alpha (this PC, 2026-12-18).
