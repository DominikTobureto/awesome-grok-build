---
name: deploy-readiness
description: Use when checking whether a change is safe to release — pre-deploy checklists, CI status, env/secret presence, migrations, health checks, feature flags, rollback plans, or observability gaps. Read-only by default.
version: 1.0.0
author: awesome-grok-build
---

# Deploy Readiness

Answer "is this safe to ship?" with evidence, not optimism.

## Grok Build Mode

- Start in Plan Mode when the release touches multiple services, infra, or data.
- Use subagents for parallel read-only tracks:
  - `ci`: build/test/lint status, release scripts, pipeline gates.
  - `config`: env vars, secrets references, config drift between environments.
  - `data`: pending migrations, feature flags, backwards compatibility.
  - `ops`: health checks, rollback path, observability for the changed surface.
- Arena-style comparison: for risky releases, compare rollout strategies (flag-gated, canary, all-at-once) and rank by rollback speed.
- Human-in-the-loop: never deploy, push, merge, tag, or run any mutating command without explicit approval. Checks are read-only by default.

## Workflow

1. Define the release: what diff, which service, which environment.
2. Discover release mechanics from the repo: CI workflows, release/deploy scripts, Procfile/Dockerfile/manifests, platform config. Do not assume a platform.
3. Verify CI is green for the exact commit being shipped; note skipped or flaky jobs.
4. Check config: every new env var the diff reads exists in the target environment's config/secret references (names only — never print secret values).
5. Check data: pending migrations reviewed (pair with database-migration-reviewer), deploy ordering safe, feature flags default to the old behavior.
6. Check operations: health/readiness endpoints cover the change, dashboards/alerts exist for the touched surface, logs will show the new code path.
7. Confirm a rollback plan: previous artifact redeployable, migration/flag reversal path, and who executes it.
8. Check docs/changelog updates when the repo convention requires them.
9. Report readiness with the exact commands run and residual risk; stop and wait for approval.

## Readiness Checklist

- [ ] CI green on the shipped commit; no unreviewed skips.
- [ ] New env vars/secrets present in target config (presence only, values never echoed).
- [ ] Migrations reviewed, ordering safe, rollback or forward-fix defined.
- [ ] Feature flags default off/old behavior; kill switch identified.
- [ ] Health checks and smoke-test path defined for after deploy.
- [ ] Observability: metric/log/alert coverage for the changed behavior.
- [ ] Rollback: previous version deployable, data compatibility confirmed.
- [ ] Changelog/docs updated if the repo expects it.

## Verification

- Discover check commands from repo config (CI files, package scripts, Makefile); never invent them.
- Prefer read-only commands: status queries, dry runs, config lint, `--check` modes.
- Any command that mutates state (deploy, migrate, flag flip, restart) requires explicit approval first, one command at a time.
- If a check cannot run safely, mark that item "unverified" instead of guessing.

## Git Discipline

- Do not push, merge, or tag as part of a readiness check.
- Report the exact commit SHA the assessment applies to; a new commit invalidates it.

## Example Prompts

```text
Use deploy-readiness. Assess whether main is safe to release to staging. Read-only checks only; list every command you ran and what remains unverified.
```

```text
Use subagents for ci, config, data, and ops tracks. Produce the readiness checklist and a rollback plan before I approve the deploy.
```

## Output

```text
Bottom line: <ready / ready with conditions / not ready>
Commit: <SHA assessed>
Checklist: <pass/fail/unverified per item, with evidence>
Commands run: <exact list, all read-only>
Rollback plan: <steps and data caveats>
Residual risk: <what could still go wrong>
Approval needed: <mutating commands proposed, if any>
```

## Guardrails

- Never deploy, push, merge, or flip flags without explicit approval.
- Never print secret values; check presence and reference names only.
- Do not touch production systems for "quick checks" without approval.
- Do not mark an item verified without evidence from a command or file.
- A readiness report is a snapshot: re-check after any new commit or config change.
