---
name: database-migration-reviewer
description: Use when reviewing schema or data migrations before they ship — destructive DDL, locking, backwards-incompatible changes, missing backfills or rollback, deploy ordering, or migration test gaps.
version: 1.0.0
author: awesome-grok-build
---

# Database Migration Reviewer

Catch migration risk before it reaches production data.

## Grok Build Mode

- Start in Plan Mode before proposing edits to any migration.
- Use subagents for parallel read-only review tracks:
  - `tooling`: migration framework, config, history table, pending vs applied state.
  - `safety`: destructive operations, locking, long-running DDL.
  - `compat`: old-code/new-schema compatibility and deploy ordering.
  - `data`: backfills, idempotency, rollback or forward-fix strategy.
- Arena-style comparison: when a change is risky, compare an expand/contract plan against the single-step version and rank by rollback safety.
- Human-in-the-loop: get approval before editing migrations and before running anything that touches a database, including local dry runs.

## Workflow

1. Discover the migration tooling from the repo — do not assume. Look for Alembic, Flyway, Liquibase, Prisma, Knex, Django, Rails, golang-migrate, Sqitch, or raw SQL folders; read their config and directory layout.
2. Identify the new or changed migrations in the diff and their position in the sequence.
3. Classify each operation: additive, altering, destructive, or data movement.
4. Check compatibility with the currently deployed code (rolling deploys run old and new code against the same schema).
5. Check backfill and rollback: is data copied before cutover, is a down path present and realistic, or is a forward-fix documented?
6. Propose tests or dry-run checks the tooling actually supports.
7. Summarize deploy ordering and residual risk; wait for approval before edits.

## Risk Checklist

- Destructive: `DROP TABLE`/`DROP COLUMN`, `TRUNCATE`, renames, type narrowing, dropping constraints or indexes still in use.
- Locking: `ALTER` on large tables, index builds without online/concurrent options, long transactions wrapping DDL plus backfill. Lock behavior is engine- and version-specific — verify, do not generalize.
- Compatibility: `NOT NULL` without default or backfill, removing columns old code still reads, renames that break a mixed-version fleet.
- Data: unbatched backfills, non-idempotent transforms, irreversible data loss without a backup step.
- Rollback: missing or untested down migration; destructive downs that lose data written after deploy.
- Ordering: does the app deploy before or after the migration, and is each intermediate state safe?

## Expand/Contract Pattern

Prefer three shipped steps over one risky step:

1. Expand: add the new column/table/index; keep the old one working.
2. Migrate: backfill in batches, dual-write or sync, verify counts.
3. Contract: drop the old shape only after no deployed code reads it.

## Verification

- Discover commands from repo config and docs; never invent migration commands.
- Prefer the tool's own dry-run or SQL-generation mode (for example `alembic upgrade --sql` or `prisma migrate diff`) when the repo uses that tool.
- Apply migrations only to a scratch database, only with explicit approval, and run the repo's test suite against the result when one exists.
- If no safe check is available, say exactly what could not be verified.

## Git Discipline

- Never rewrite a migration that has already been applied anywhere shared; add a new migration instead.
- Keep one migration concern per change so rollback stays granular.
- Do not commit database dumps, credentials, or connection strings.

## Example Prompts

```text
Use database-migration-reviewer. Review the pending migrations in this branch for locking, destructive changes, and deploy-ordering risk. Do not edit or run anything yet.
```

```text
Use subagents to compare an expand/contract plan against this single-step column rename. Show the intermediate states each deploy version would see.
```

## Output

```text
Bottom line: <safe to ship / needs changes / unsafe>
Tooling: <framework and how it was discovered>
Findings: <[P1/P2/P3] operation, risk, evidence, proposed fix>
Deploy order: <migration vs app deploy, intermediate states>
Rollback: <down path or forward-fix, data-loss window>
Verification: <checks run or proposed, what needs approval>
```

## Guardrails

- Never run migrations against production or shared databases.
- Ask for approval even for local/scratch database runs.
- Do not edit already-applied migrations to "fix" history.
- Do not weaken constraints or delete data to make a migration pass.
- Label engine-specific claims with the engine and version you verified.
