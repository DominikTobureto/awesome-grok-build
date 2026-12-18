# Changelog

All notable changes to the `awesome-grok-build` skill library and templates are documented here.

Format based on [Keep a Changelog](https://keepachangelog.com/).

---

## Skill Versions

| Skill | Current | Notes |
|-------|---------|-------|
| `agentic-code-review` | 2.0.0 | Refined review dimensions, Arena-style guidance, severity levels. |
| `architecture-review` | 1.0.0 | Initial release. |
| `consensus-search` | 1.1.0 | Community skill (PR #25, merged 2026-12-18): cross-engine consensus search; pairs with the free-search MCP server. |
| `database-migration-reviewer` | 1.0.0 | Initial release (2026-12-18, issue #3): migration risk review with expand/contract guidance. |
| `deploy-readiness` | 1.0.0 | Initial release (2026-12-18, issue #4): read-only pre-release checklist. |
| `frontend-ux-engineer` | 1.0.0 | Initial release. |
| `git-github-flow` | 1.0.0 | Initial release. |
| `hooksmith` | 2.1.0 | Official hook mechanics (HTTP hooks, `failClosed`, new events, timeouts); fixed exit-code bug in guard examples — exit 2 denies, exit 1 is fail-open (2026-12-18). |
| `nextjs-fullstack` | 1.0.1 | Added human approval checkpoints (2026-12-18). |
| `performance-optimizer` | 1.0.0 | Initial release. |
| `python-expert` | 1.0.0 | Initial release. |
| `refactor-master` | 1.0.0 | Initial release. |
| `repo-health-check` | 2.0.0 | Expanded workflow, output format, guardrails. |
| `research-agent` | 1.0.0 | Initial release. |
| `security-audit` | 1.0.0 | Initial release. |
| `tdd-test-engineer` | 1.0.0 | Initial release. |
| `workflows-orchestration` | 1.0.0 | Initial release (2026-12-18): Grok Build Workflows design/review grounded in official docs. |

The 2.0.0 skill versions shipped with the 1.0.0 initial release (2026-05-26). Later changes are dated in the Repository log below.

---

## Templates

| Template | Version | Notes |
|----------|---------|-------|
| `AGENTS.fullstack.md` | 1.0.0 | SaaS, dashboards, full-stack repos. |
| `AGENTS.library.md` | 1.0.0 | Open-source packages and SDKs. |
| `AGENTS.docs.md` | 1.0.0 | Docs repos, awesome lists. |
| `AGENTS.security.md` | 1.0.0 | Security-sensitive codebases. |
| `grokignore.default` | 1.0.0 | Universal safe defaults. |
| `grokignore.node` | 1.0.0 | Node.js/TypeScript projects. |
| `grokignore.python` | 1.0.0 | Python projects. |
| `fastapi` stack pack | 1.0.0 | AGENTS.md + .grokignore for FastAPI. |
| `nextjs` stack pack | 1.0.0 | AGENTS.md + .grokignore for Next.js. |
| `python-fullstack` stack pack | 1.0.0 | AGENTS.md + .grokignore for full-stack Python. |

---

## Repository

| Version | Date | Changes |
|---------|------|---------|
| 1.0.0 | 2026-05-26 | Initial release: 13 skills, 4 AGENTS.md templates, 3 stack packs, 3 .grokignore variants, docs, examples, CI |
| 1.0.1 | 2026-05-28 | Skill frontmatter validator + CI, examples for repo-health-check / agentic-code-review / hooksmith, install scripts (install.sh / install.ps1), package.json, ROADMAP (9125e02) |
| 1.1.0 | 2026-12-18 | Merged 10 community PRs (13 projects listed); added consensus-search skill (14 total); fixed Markdown-check CI (4b60034); tightened community acceptance criteria (f0294c5); refreshed official facts (access model, grok.com / docs.grok.com links, unified installer); nextjs-fullstack 1.0.1; CODE_OF_CONDUCT; ESM package type |
| 1.2.0 | 2026-12-18 | Post-rebrand feature overview and comparisons (Cursor is now part of Grok Build); 3 new skills (database-migration-reviewer, deploy-readiness, workflows-orchestration) + hooksmith 2.1.0 — 17 total; six guides (MCP setup, Windows, Claude Code migration, headless CI, privacy hardening, plans/limits); non-interactive installers with flags and skill backups; repo packaged as a plugin marketplace (.grok-plugin/, verified via grok plugin validate/install) |
