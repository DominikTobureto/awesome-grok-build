---
name: consensus-search
description: Use when a task needs reliable web facts — API signatures, library versions, security-sensitive claims — and you want a cross-engine consensus workflow instead of a single-source answer.
version: 1.1.0
author: terry2010
---

# Consensus Search

Check facts across multiple independent search engines, then verify them by reading the sources.

This skill pairs with the `free-search` MCP server (25 keyless engines, `engine:"all"` fan-out, no API key) — configure it per https://github.com/terry2010/cursor-free-search (`npx -y @free-search/mcp` stdio). It also works with any multi-source search setup.

## When to use

- API signatures, library versions, config keys, deprecation facts — single sources go stale. These cases are correctness-critical: run `engine:"all"`, not a single-engine search.
- Security-sensitive claims where a wrong answer has real cost.
- Disputed or version-conflicted information.

## When NOT to use

- Breaking news or just-released versions — consensus structurally favors established pages.
- Simple lookups where one snippet suffices — fan-out costs latency and quota for zero benefit.
- Casual exploration — if you will not fetch and compare sources for the answer, you did not need consensus.

## What consensus is — and what it is not

Fan-out ranks URLs returned by several independent engines first. That is a prioritization signal, not proof: engines can all surface the same popular page, and a popular but outdated page then looks corroborated. Engine agreement alone never verifies a claim.

Verification is a workflow, not a ranking. When an answer must be right:

1. Run `engine:"all"` and take the top consensus candidates.
2. `free_fetch` at least two of them — prefer primary sources (official docs, the repository, the spec) over aggregators, and prefer pages from different sites over two mirrors of the same text.
3. In your answer, name the fetched sources that support each key claim.
4. When sources disagree, or no independent source confirms a claim, say so — and do not present the claim as verified.

## Grok Build workflow

- Use Plan Mode first when the research outcome will drive code changes.
- Default to single-engine `free_search` (failure-aware fallback already handles errors). Reserve `engine:"all"` fan-out for the correctness-critical cases listed above — it fires every engine at once and is noticeably slower.
- If results look thin, run `free_search_test` (probe) — engines get rate-limited or bot-walled routinely, and the probe shows which ones and why.
- For the final answer, `free_fetch` the top candidate pages and read real content — snippets are lossy.

## Safety

- Read-only research: no file mutation, no secrets, no credentials required (the MCP server is keyless by design).
- Fan-out calls public search engines — expect shared anonymous quotas; do not loop it.
