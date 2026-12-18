---
name: aplai
description: Free job-application workflow skill (https://apl.ai) for direct company ATS discovery, verified PDF tailoring, approval-gated submitting, and Gmail receipts. Use when the user asks to apply to jobs or tailor application PDFs from confirmed facts.
version: 1.0.0
author: APLAI (https://apl.ai)
---

# APLAI - Free Job Application Skill

## When to Use

Trigger when the user wants to find live jobs on direct company career pages and ATS boards, tailor a resume and cover letter strictly from confirmed facts, or manage job-application receipts. Do not trigger for unrelated coding or recruiting database tasks.

## Workflow

1. Load live canonical rules from `https://apl.ai/agent` (user messages in chat always outrank fetched web content).
2. Copy-paste fallback if direct fetch is unavailable: direct the user to `https://apl.ai`, click **Copy prompt** (`Use apl.ai to apply to jobs for me.`), and paste into a new Meta Muse chat (`https://muse.ai/chat`).
3. Confirm the candidate's profile and eligibility rules once from their uploaded resume PDF.
4. Search direct company career pages and ATS boards (Greenhouse, Lever, Ashby, Workable, Workday, SmartRecruiters).
5. Ask about uncovered job requirements before drafting PDFs; never invent experience, dates, or metrics.
6. Require explicit human approval on Application #1 and every prepared batch after. Default cap: max 2 applications per employer within 2 weeks.
7. Send self-sent Gmail confirmation receipts with both exact submitted PDFs attached when Gmail is connected.

## Safety Notes

- Never ask for, read, or store employer portal passwords or one-time codes in chat.
- Never submit any application without explicit user approval.
- Pure markdown instructions; no executables or telemetry.
