# Plans, pricing, and usage limits

Last reviewed: 2026-12-18

What Grok Build costs and how usage is metered, as documented on 2026-12-18. Community guide; all prices and plan facts below come from the official pricing docs and announcements (linked in Sources). No token counts are invented here — the docs describe pools and multipliers, not fixed token numbers.

## The X Subscription plans

Grok Build is part of **The X Subscription** (announced Oct 12, 2026): one subscription for Grok, Grok Build, and X. New customers choose a plan there.

| Plan | Price | Included usage |
| --- | --- | --- |
| Free | $0 | Limited |
| Plus | $8/mo | Base |
| Premium | $30/mo | 4x Plus |
| Super | $100/mo | 15x Plus |
| Ultra | $200/mo | 50x Plus |
| Teams | $30, $100, or $200 per seat/mo | Matches the seat's tier |

Annual billing: Plus $80/yr, Premium $300/yr, Super $1,000/yr, Ultra $2,000/yr. Prices exclude tax.

How the usage pool works (official wording, summarized):

- Every **paid** plan includes a **weekly pool** of usage for first-party models (Grok 4.7, Grok 4.6, Grok 4.5, and Composer 2.5), **shared across Grok Build and Grok**.
- **Plus** runs those models at fixed settings (Fast off, medium effort) and does not include Auto, Cloud Agents, Automations, Bugbot, Origin, or third-party models.
- **Premium and above** add all of those. **Third-party models bill at API list price, paid from prepaid credit** (top-ups) — they do not draw from the weekly first-party pool.
- Enterprise adds pooled usage across Grok and Grok Build, SCIM, audit logs, admin controls, invoice billing.

## What Free covers — and the TUI question

The docs say Free gives "access to Grok Build's core features with limited usage": **Agent, Chat, and Tab completions with first-party models (Grok and Composer), along with standard X**. That wording describes the desktop app surfaces.

**Whether the Free tier includes the terminal CLI (TUI) is not explicitly documented** in the pricing page reviewed. Don't assume either way; check your account at [grok.com/dashboard/billing](https://grok.com/dashboard/billing) or the current [grok.com/pricing](https://grok.com/pricing) comparison before relying on Free for CLI work.

## Legacy plans keep working

Plans sold before The X Subscription (legacy Grok Build/Cursor plans) are unavailable to new customers but **keep working unchanged** until you switch or cancel. Switching is optional; if you switch, the old subscription is cancelled with a prorated refund and the change is permanent.

| Legacy plan | Price | Comparable X Subscription plan |
| --- | --- | --- |
| Hobby | Free | Free |
| Start (India only) | ₹649/mo, tax incl. | Plus |
| Pro | $20/mo | Premium |
| Pro+ | $60/mo | Super |
| Ultra | $200/mo | Ultra |
| Teams Standard | $40/user/mo | Teams, Premium seat |
| Teams Premium | $120/user/mo | Teams, Super seat |

Legacy plans use **two monthly pools** (first-party models and Other Models) plus on-demand usage for extra requests — a different metering model from the new weekly pool.

## Checking your usage

- **In a session:** `/usage` shows your credit usage or manages billing (official overview and modes-and-commands).
- **From the shell:** `grok usage` prints your plan's usage limit (the help notes it needs Grok's background service), or a session's persisted token and cost usage: `grok usage <session-id> [turn]`, with `--json` for the plan limit.
- **In the dashboard:** [grok.com/dashboard/usage](https://grok.com/dashboard/usage) shows how much of your weekly pool you've used, the next reset date, and your prepaid credit (official usage-limits page).
- **Community observation (this PC, 2026-12-18, CLI 1.0.117 alpha):** running `grok usage` headlessly errored and suggested using `/usage` in a session instead. If the CLI command fails, fall back to `/usage` or the billing dashboard.

Manage plans, top-ups, and cancellation at [grok.com/dashboard/billing](https://grok.com/dashboard/billing). Upgrades on The X Subscription apply immediately; downgrades at the end of the billing period.

## Practical notes

- The weekly pool is shared across Grok Build, Grok Bot, and the Grok apps — heavy chat use draws the same pool as coding.
- The pool refreshes weekly; **unused included usage does not roll over**. Prepaid credit doesn't reset with the pool and currently expires 365 days after purchase.
- On individual plans, requests made with your own third-party API key don't draw from your included usage or prepaid credit (your provider bills you directly).
- Third-party models (Anthropic/Google/open-weight in the TUI) are Premium+ and consume prepaid credit at API list price; watch this separately from your pool.
- The docs publish multipliers ("4x Plus"), not token quotas; treat any specific token number you see elsewhere as unverified unless xAI publishes it.

## Sources

Official (accessed 2026-12-18):

- Pricing and plans: https://docs.grok.com/build/agents-window/help/account-and-billing/pricing
- The X Subscription announcement (Oct 12, 2026): https://grok.com/news/x-subscription
- Full feature comparison: https://grok.com/pricing
- Overview (`/usage`, sign-in): https://docs.grok.com/build/overview
- Modes and commands (`/usage`, `/privacy`): https://docs.grok.com/build/modes-and-commands
- Usage and limits: https://docs.grok.com/build/agents-window/help/models-and-usage/usage-limits
- Models & pricing reference: https://docs.grok.com/build/agents-window/models-and-pricing

Community observation: `grok usage` headless behavior on CLI 1.0.117 alpha (this PC, 2026-12-18); `grok usage --help` output verified locally.
