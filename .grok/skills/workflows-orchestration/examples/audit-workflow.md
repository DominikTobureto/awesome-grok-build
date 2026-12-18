# Example: Verified Audit Workflow

Annotated example adapted from the official docs sample (`survey.js`) at
https://docs.grok.com/build/features/workflows (checked 2026-12-18).
Uses only the documented API: front-matter comment, default async export,
`host.agent(prompt, options).wait()` with `label`, `readonly`, and `schema`.

Save as `.grok/workflows/auth-audit.js` in a trusted repo, then launch with a budget:

```text
/auth-audit --agent-budget 12 audit the route handlers under src/routes
```

```javascript
/**
 * ---
 * name: auth-audit
 * description: Audit route handlers for missing auth checks, verify each finding, report once
 * phase: Audit -- One readonly agent per shard finds candidate gaps
 * phase: Verify -- One readonly agent re-checks each candidate finding
 * phase: Report -- One agent merges verified findings into one report
 * ---
 */

export default async function authAudit(args) {
  const scope = args?.query ?? "all route handlers in this repository";

  // Shards must be independent. Adjust to the repo's actual layout.
  const shards = ["src/routes/admin", "src/routes/api", "src/routes/public"];

  const findingSchema = {
    type: "object",
    properties: {
      findings: {
        type: "array",
        items: {
          type: "object",
          properties: {
            file: { type: "string" },
            handler: { type: "string" },
            issue: { type: "string" },
            evidence: { type: "string" },
          },
          required: ["file", "handler", "issue", "evidence"],
        },
      },
    },
    required: ["findings"],
  };

  // Phase 1: parallel readonly auditors. readonly means no writes, no commands.
  const audits = await Promise.all(
    shards.map((shard, i) =>
      host
        .agent(
          `Read the route handlers under ${shard} (scope: ${scope}). ` +
            `List handlers with missing or bypassable auth checks. ` +
            `Cite file paths and the exact code as evidence.`,
          { label: `Audit/shard-${i + 1}`, readonly: true, schema: findingSchema },
        )
        .wait(),
    ),
  );

  // Failed or cancelled shards are coverage gaps, not clean results.
  const gaps = audits
    .map((a, i) => ({ a, shard: shards[i] }))
    .filter(({ a }) => a.status !== "completed");
  const candidates = audits
    .filter((a) => a.status === "completed")
    .flatMap((a) => a.structured?.findings ?? []);

  // Phase 2: verification gate — a second agent re-checks every candidate.
  const verified = await host
    .agent(
      `Re-check each candidate finding below against the actual code. ` +
        `Keep only findings you can confirm, with evidence. ` +
        `Candidates:\n${JSON.stringify(candidates, null, 2)}`,
      { label: "Verify/recheck", readonly: true, schema: findingSchema },
    )
    .wait();

  const confirmed =
    verified.status === "completed" ? (verified.structured?.findings ?? []) : [];

  // Phase 3: one merge agent produces the single report the run returns.
  const report = await host
    .agent(
      `Write one short report of confirmed auth gaps with file paths, ` +
        `plus a coverage-gaps section for: ${JSON.stringify(
          gaps.map(({ shard, a }) => ({ shard, status: a.status })),
        )}.\n\nConfirmed findings:\n${JSON.stringify(confirmed, null, 2)}`,
      { label: "Report/merge", readonly: true },
    )
    .wait();

  return report.text;
}
```

## Review checklist for this script

- [ ] Front matter first in the file; only `name`, `description`, `when_to_use`, `phase` keys; `name` matches the file name.
- [ ] Shards are independent and cover the stated scope; adjust `shards` to the real repo layout.
- [ ] All agents `readonly: true` — this workflow never edits or runs commands.
- [ ] Launched with `--agent-budget N`; a budget pause is a review checkpoint (`/workflow resume <run> --agent-budget M`).
- [ ] Failed/cancelled shards surface in the report as gaps.
- [ ] Human approved the shard plan and budget before launch.
