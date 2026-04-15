# Time Blocks & Task Duration Reference

The second-brain system organizes the day into time blocks. This doc explains the block types, sample day templates, and — importantly — how the system *learns* your real task durations over time instead of relying on generic estimates.

This doc is a reference. The actual user-specific values (which calendars, which working hours, which projects) live in your vault's `planning/_time-blocks.md`, generated during setup.

---

## Block Types

| Type | Duration | Use for | Why |
|---|---|---|---|
| **DEEP** | 90-120 min | Coding, writing, creative work, architecture | Getting started is the hard part. Once in flow, don't interrupt. |
| **SHALLOW** | 30-45 min | Applications, emails, admin, quick fixes, reviews | Doesn't need deep focus. Short blocks prevent expansion. |
| **BREAK** | 15 min | Movement, phone, snack, social | Built in, not optional. Prevents the overwork crash cycle. |

The core insight: **context-switching is expensive**, especially for people with low conscientiousness. The day is designed to minimize starts, not maximize activity.

---

## Default Day (3 deep starts)

```
08:00-08:30  Morning planning
08:30-10:30  DEEP: [Top priority project]              2h
10:30-10:45  Break
10:45-12:15  DEEP: [Second priority project]            1.5h
12:15-13:15  Lunch
13:15-14:00  SHALLOW: [Applications + admin + quick]   45m
14:00-15:30  DEEP: [Third priority or overflow]         1.5h
15:30-16:00  SHALLOW: [Nice-to-haves, quick wins]       30m
16:00-16:15  End of day review
```

**Total deep work: ~5 hours. Total shallow: ~1.25 hours. 3 context switches.**

---

## Sprint Day (2 deep starts — when one project needs focus)

```
08:00-08:30  Morning planning
08:30-11:30  DEEP: [Sprint project]                     3h
11:30-12:30  Lunch
12:30-14:30  DEEP: [Second project]                     2h
14:30-15:15  SHALLOW: [Everything else]                  45m
15:15-15:30  End of day review
```

**Total deep work: ~5 hours. 2 context switches. Use when a deadline is close or you're on a roll.**

---

## Rules

1. **Deep blocks are 90 min minimum.** Anything less wastes the startup cost.
2. **Max 3 deep starts per day.** Each start costs energy.
3. **Tasks within a block stay in the same project.** No switching mid-block.
4. **Breaks are built in, not earned.** They prevent the overwork crash cycle.
5. **Shallow work goes in the afternoon.** Mornings are for deep focus when energy is highest.
6. **If a project is blocked, give its block to the next priority.** Don't sit there stuck.
7. **Exercise can replace a break or get its own block.** Non-negotiable either way.

---

## Adjustment Rules

- **Deadline this week?** That project gets the first (longest) deep block.
- **Blocked on a project?** Redistribute to next priority. Don't sit stuck.
- **Low energy day?** Start with the easiest high-priority task. Momentum beats willpower.
- **High energy day?** Consider sprint day format — ride the wave.
- **Social plans today?** Compress to 2 deep blocks. Don't cancel the plans.

---

## Task Duration Reference

Recommended timeboxes for common task categories. These are **starting estimates**, not rules — the system updates them over time based on actual times logged in `/wrap`. If the same estimate is consistently off, the Calibration Log (below) surfaces it and the table gets adjusted.

**Format:** `Task type — typical range — notes`

### Content Creation

| Task | Typical | Notes |
|---|---|---|
| Slide deck — outline / rough draft | 1–2h | One sitting. Messy ok. |
| Slide deck — build slides (10–15 slides) | 2–4h | Scales with polish level. Template cuts this in half. |
| Slide deck — practice delivery (1st run) | 45min–1h | First full run-through + notes. |
| Slide deck — refinement pass | 30–45min | Per revision round. |
| Video script (short, 1–3 min) | 1–1.5h | Hook + beats + CTA. |
| Video script (long, 5–15 min) | 2–4h | Outline first, then write. |
| Social post (single) | 15–30min | Including hook iteration. |
| Social post (thread or carousel) | 45min–1.5h | Depends on research needed. |
| Blog post (short, ~500 words) | 1–2h | |
| Blog post (long, ~1500+ words) | 3–5h | |

### Business & Strategy

| Task | Typical | Notes |
|---|---|---|
| Pitch deck iteration | 2–4h | Per major revision. |
| Investor/partner outreach research (per target) | 30–45min | |
| Pitch practice / recording | 1h | |
| Strategy doc (short) | 1–2h | |

### Product & Research

| Task | Typical | Notes |
|---|---|---|
| User survey draft | 45min–1h | |
| Landing page / form questionnaire setup | 30–45min | |
| Product spec (short) | 1–2h | |
| Competitive analysis (light) | 1–2h | |

### Engineering

| Task | Typical | Notes |
|---|---|---|
| Small bug fix | 30–60min | |
| Medium feature (single component) | 2–4h | |
| Large feature (multiple components) | 1–3 days | Break into sub-tasks across blocks. |
| Refactor (single file) | 1–2h | |
| Security fix / audit response | 1–3h | Depends on scope. |
| Analytics event wiring (per event) | 15–30min | |

### Job Search

| Task | Typical | Notes |
|---|---|---|
| Job application (standard) | 20–30min | Resume tweak + cover + form. |
| Job application (custom cover) | 45min–1h | |
| Resume revision | 1–2h | |
| Networking DM batch | 30–45min | |
| Interview prep (per company) | 1–2h | |

### Planning & Admin

| Task | Typical | Notes |
|---|---|---|
| Morning planning | 15–30min | |
| End of day wrap | 10–15min | |
| Weekly review | 30–45min | |
| Inbox / reminders triage | 15–30min | |

---

## Calibration Log

When actual time meaningfully differs from the estimate, `/wrap` logs it here. When a row appears repeatedly for the same task type, update the table above.

| Date | Task | Estimated | Actual | Adjust? |
|---|---|---|---|---|
| | | | | |

---

## Why Not Just Let Users Estimate?

Research (and experience) shows that people systematically under-estimate tasks they haven't done before, and over-estimate tasks they've done many times. A personal calibration log catches both errors and lets the system converge on realistic durations over weeks.

This isn't about discipline. It's about the system learning *you*, so the next morning's plan is based on how you actually work — not how you wish you worked.
