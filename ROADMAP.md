# Roadmap

This document outlines the planned direction for `awesome-grok-build`. Priorities may shift based on Grok Build CLI updates, community contributions, and ecosystem changes.

---

## Q4 2026 – Q1 2027 (Now)

### Community Growth

- [x] Reach 10+ community projects listed in README (13 as of 2026-12-18)
- [ ] Add "Who uses this" section with real project examples
- [ ] Add visual demos and screenshots to README
- [ ] Set up `CONTRIBUTORS.md` Hall of Fame

### New Skills

From the community skill categories listed in README:

- [x] `database-migration-reviewer` — validate schema migrations, flag risky changes (2026-12-18)
- [ ] `playwright-qa` — E2E testing workflows with Playwright (volunteer invited in issue #2)
- [x] `deploy-readiness` — pre-deployment checklist: env vars, migrations, health checks (2026-12-18)
- [ ] `docs-drift-detection` — detect stale docs, missing coverage, broken references

### Templates

- [ ] `templates/rust/` — AGENTS.md + .grokignore for Rust projects
- [ ] `templates/react-native/` — mobile development stack pack
- [ ] `templates/dotnet/` — .NET / C# project template

### Examples & References

- [x] Add `examples/` subdirectories for `repo-health-check`, `agentic-code-review`, and `hooksmith` (2026-05-28)
- [ ] Add real-world audit report samples
- [x] Add hook script examples (lint-on-save, test-on-commit) (2026-05-28, `hooksmith/examples/hook-scripts.md`)

---

## Q3–Q4 2026

### Advanced Patterns

- [ ] Multi-skill pipelines (e.g., `repo-health-check` → `architecture-review` → `tdd-test-engineer`)
- [x] Grok Build headless mode patterns for CI/CD (2026-12-18, `docs/headless-ci-recipes.md`)
- [x] Grok Build + GitHub Actions integration recipes (2026-12-18, `docs/headless-ci-recipes.md`)
- [x] Plugin/marketplace packaging guide for skill bundles (2026-12-18: repo packaged as a marketplace; README install section)

### Tooling

- [ ] `grok-skill` CLI tool for scaffolding new skills with correct structure
- [x] Package this repo as an installable plugin marketplace (`grok plugin marketplace add`) — done 2026-12-18 (`.grok-plugin/`, README install section); official marketplace live since 2026-06-11
- [ ] Automated changelog generation from skill version diffs

### Quality & Trust

- [ ] Skill review board / trusted skill badge
- [ ] Automated regression tests for skill prompts against sample repos
- [ ] Benchmarking: measure skill effectiveness (time-to-solution, diff quality)

---

## 2027+

- [ ] Full i18n support for skills (prompt templates in multiple languages)
- [ ] Submit the repo's skill bundle to the official catalog (xai-org/plugin-marketplace) and cross-agent registries (e.g. skills.sh)
- [ ] Enterprise skill packs with compliance-focused templates
- [ ] Community skill ratings and feedback system

---

## How to Contribute

Pick an unchecked item above, open an issue to discuss, then submit a PR. See [`CONTRIBUTING.md`](CONTRIBUTING.md) for guidelines.

## Feedback

Have a different priority? Open a [discussion](https://github.com/DominikTobureto/awesome-grok-build/issues) with the `roadmap` label.
