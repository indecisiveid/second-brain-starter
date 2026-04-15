# Project Triad — the `_overview` / `_status` / `_reminders` pattern

Every project folder in the vault follows the same three-file convention. Each file has one job and is updated by different commands. This is the most important convention in the whole system — learn this and the rest of the vault makes sense.

```
projects/
  {project-slug}/
    _overview.md      ← what this project IS (changes rarely)
    _status.md        ← what's happening NOW (changes daily)
    _reminders.md     ← the backlog (changes constantly)
```

The underscore prefix sorts them to the top of the folder in Obsidian's file explorer.

---

## `_overview.md` — Identity

**What it answers:** "What is this project, for someone who has never heard of it?"

**Changes:** Rarely. Maybe once a quarter when the project pivots or the stage changes.

**Template:**

```markdown
---
tags:
  - {project-slug}
  - overview
created: "YYYY-MM-DD"
updated: "YYYY-MM-DD"
---

# {Project Name}

## What This Project Is

<!-- Fill in: What is this project? What problem does it solve? -->

## Current Stage

<!-- idea / early dev / MVP / launched / scaling -->

## Core Goal

<!-- The single most important outcome for this project -->

## Key Stakeholders

- **{user_name}** — role

## Repo

- **Path**: `{workspace_path}/{project-slug}`
- **Repo URL** (if hosted): 

## Work Categories

<!-- What kinds of work happen here? These become the sections in _reminders.md -->
- Engineering
- Marketing
- Business
- Product
```

---

## `_status.md` — What's happening right now

**What it answers:** "If I dropped into this project cold today, what's the state of play?"

**Changes:** Every day that work happens on the project. Updated by `/wrap` and `/focus`.

**Template:**

```markdown
---
tags:
  - {project-slug}
  - status
created: "YYYY-MM-DD"
updated: "YYYY-MM-DD"
---

# {Project Name} — Status

> [[_overview|Overview]] | [[_reminders|Reminders]]

## Current Sprint Focus

<!-- One or two sentences. What's the top priority for this week? -->

## In Progress

- [ ] <!-- What are you actively working on? -->

## Blocked

<!-- Anything waiting on an external person, decision, or dependency -->

## What's Next

<!-- Queued up after the current in-progress work -->

## Recently Shipped

<!-- Last few wins (kept short — full history lives in productivity/_wins.md) -->
```

---

## `_reminders.md` — The backlog

**What it answers:** "What could I work on if I had time?"

**Changes:** Constantly. Updated by `/capture`, `/morning` (when auto-filling minimums), and `/wrap` (when checking off completed items).

**Template:**

```markdown
# {Project Name} — Reminders & Tasks

> [[_overview|Overview]] | [[_status|Current Status]] | [[../../planning/_priorities|Priorities]]
> Priority: 🔴 Right Now · 🟡 Upcoming · 🔵 Backlog
> Status: `[ ]` to do · `[x]` done · `[~]` dropped/deferred

---

## {Work Category 1}

### 🔴 Right Now
- [ ] **Task title** — brief note

### 🟡 Upcoming
- [ ] **Task title**

### 🔵 Backlog
- [ ] **Task title**

---

## {Work Category 2}

### 🔴 Right Now
- [ ] 

### 🟡 Upcoming
- [ ]

### 🔵 Backlog
- [ ]
```

---

## Why three files, not one?

**Different lifetimes.** Overview changes rarely. Status changes daily. Reminders change constantly. Keeping them separate means you can glance at the one you need without wading through the other two.

**Different readers.**
- `_overview.md` is for the occasional "what is this project again?" lookup.
- `_status.md` is what `/focus` reads when you `cd` into a project repo.
- `_reminders.md` is what `/morning` reads when building your day.

**Different write patterns.**
- You update `_status.md` at end of day.
- You add to `_reminders.md` whenever you have a new idea.
- You almost never touch `_overview.md`.

If all three lived in one file, you'd have to scroll past the identity section to update the status, and scroll past status to triage reminders. The friction would kill the system for low-conscientiousness users.

---

## When to break the pattern

Sometimes a project accumulates deep-dive docs — pitch decks, architecture notes, research, spec documents. These go in **subfolders named after the work category**:

```
projects/{project-slug}/
  _overview.md
  _status.md
  _reminders.md
  business/
    Pitch Deck.md
    Financial Model.md
  engineering/
    Architecture.md
    Security Audit.md
  marketing/
    Content Calendar.md
```

The triad stays at the top level. Deeper docs go in category folders and are linked from `_reminders.md` with `see [[business/Pitch Deck|Pitch Deck]]` wikilinks.

---

## How the commands use these files

| Command | Reads | Writes |
|---|---|---|
| `/vault-init` | All three, every project | — |
| `/morning` | `_reminders.md` (all projects, 🔴 first), `_status.md` (for context) | `_reminders.md` (check off completed, add imports from mobile capture) |
| `/focus` | `_status.md`, `_reminders.md`, `_overview.md` (for the detected project) | — |
| `/wrap` | Today's daily note | `_status.md` (update In Progress / What's Next), `_reminders.md` (check off completed) |
| `/capture` | `_reminders.md` (to find the right section to append to) | `_reminders.md` (new item) |
| `/weekly` | All three, every project | `_status.md` (archive stale "In Progress" items) |

Each command has a clear contract with the triad. No command touches `_overview.md` automatically — that's user-maintained.
