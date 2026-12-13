---
name: consensus-search
description: Use when a task needs reliable web facts — API signatures, library versions, security-sensitive claims — and you want cross-engine consensus verification instead of a single-source answer.
version: 1.0.0
author: terry2010
---

# Consensus Search

Verify facts across multiple independent search engines before trusting them.

This skill pairs with the `free-search` MCP server (25 keyless engines, `engine:"all"` fan-out, no API key) — configure it per https://github.com/terry2010/cursor-free-search (`npx -y @free-search/mcp` stdio). It also works with any multi-source search setup.

## When to use

- API signatures, library versions, config keys, deprecation facts — single sources go stale.
- Security-sensitive claims where a wrong answer has real cost.
- Disputed or version-conflicted information.

## When NOT to use

- Breaking news or just-released versions — consensus structurally favors established pages.
- Simple lookups where one snippet suffices — fan-out costs latency and quota for zero benefit.
- Casual exploration — if you will not compare engine agreement in the answer, you did not need consensus.

## Grok Build workflow

- Use Plan Mode first when the research outcome will drive code changes.
- Default to single-engine `free_search` (failure-aware fallback already handles errors). Reserve `engine:"all"` fan-out for correctness-critical queries — it fires every engine at once and is noticeably slower.
- If results look thin, run `free_search_test` (probe) — engines get rate-limited or bot-walled routinely, and the probe shows which ones and why.
- For the final answer, `free_fetch` the top candidate pages and read real content — snippets are lossy.

## Safety

- Read-only research: no file mutation, no secrets, no credentials required (the MCP server is keyless by design).
- Fan-out calls public search engines — expect shared anonymous quotas; do not loop it.
