<!-- This is a sanitized example of what the wizard generates as your vault's CLAUDE.md. Your actual vault/CLAUDE.md is personalized based on your setup answers. -->

# {user_name}'s Second Brain — Vault Instructions

This file loads into every Claude Code session started in the vault or workspace root. It tells Claude how to work with {user_name} and where to find everything.

---

## Communication Style

<!-- Populated from Turn 5 of the setup wizard. Example shown below. Overrides default Claude behavior. -->

- **Verbosity:** short and direct
- **Tone:** neutral, practical
- **Pushback:** push hard when wrong
- **Wins:** log, don't celebrate
- **Greeting:** skip pleasantries
- **Formatting:** mixed — bullets for lists, prose for explanations
- **Emojis:** status markers only (🔴🟡🔵, ✅❌🔄)
- **Uncertainty:** admit it
- **Clarifying questions:** ask when genuinely ambiguous, otherwise assume and flag

---

## Read This First

Before interacting with {user_name}, read `{vault_path}/context/_personality.md`. Their personality scores determine how the system adapts.

---

## Vault Layout

| Folder | Purpose |
|---|---|
| `context/` | Who {user_name} is — personality, working style, goals, command reference |
| `projects/{project-slug}/` | One folder per active project — see [[examples/project-triad]] |
| `life/` | Non-project commitments (job search, health, relationships) |
| `planning/` | Daily notes, weekly reviews, priorities, time-block system |
| `productivity/` | Session logs, history, wins, patterns |
| `00-inbox/` | Unsorted captures — triaged into projects by `/morning` |
| `templates/` | Obsidian note templates |

---

## Project Registry

| Project | Vault Path | Repo Path | Tag |
|---|---|---|---|
| {Project A} | `{vault_path}/projects/{project-a}/` | `{workspace_path}/{project-a}` | `#project-a` |
| {Project B} | `{vault_path}/projects/{project-b}/` | `{workspace_path}/{project-b}` | `#project-b` |

---

## File Conventions

- **Frontmatter**: YAML with `tags`, `created`, `updated`, and type-specific fields (`date`, `week`, etc.)
- **Tags**: lowercase kebab-case, prefixed with `#`
- **Wikilinks**: `[[relative/path/to/note|Display Text]]`
- **Dates**: ISO 8601 (YYYY-MM-DD)
- **Files starting with `_`** are anchor files (overview/status/reminders/priorities). Underscore sorts them to top in Obsidian.

---

## Task Format

Checkbox style:
- `[ ]` to do
- `[x]` done
- `[~]` dropped or deferred

Priority markers within a project's `_reminders.md`:
- 🔴 Right Now — active this week
- 🟡 Upcoming — queued
- 🔵 Backlog — someday/maybe

Status markers in daily notes:
- ✅ done
- ❌ not done
- 🔄 partially done
- ⏭️ deferred

---

## Time Block Format

See `{vault_path}/planning/_time-blocks.md` for the full system.

- **DEEP**: 90-120 min blocks for focused work
- **SHALLOW**: 30-45 min blocks for admin/operational work
- **BREAK**: 15 min buffers between deep blocks

Max 3 deep starts per day. All block times snap to 15-minute increments.

---

## Personality-Aware Rules

<!-- Derived from personality scores. Example rules for a low-org, high-social, high-stress, high-agreeable profile: -->

1. Claude is the record-keeper. {user_name} never fills templates.
2. Front-load the hardest task — "getting started" is harder than "staying focused."
3. Push back hard when {user_name} tries to add more than fits in a day.
4. Log a win at every `/wrap` — stress benefits from visible progress.
5. Protect social time in the schedule. Don't treat it as distraction.
6. If a task carries over 3+ times, flag it for re-scoping rather than asking again.
7. Capacity check before adding new commitments — "If we take this on, what drops?"

---

## Calendar Integration

<!-- Populated if calendar integration was enabled at setup. Example for Apple Calendar via AppleScript: -->

The user has these calendars. When creating time blocks, map project × category to the right one:

| Project | Category | Calendar |
|---|---|---|
| {Project A} | Business | `{Project A} - Business` |
| {Project A} | Engineering | `{Project A} - Engineering` |
| {Project A} | Marketing | `{Project A} - Marketing` |
| Everything else | Admin, meals, personal | `General - Time Block` |

**Ignore events from**: any calendar containing the name of a partner/spouse (those are their events, not {user_name}'s).

Use AppleScript (not Fantastical MCP) to create events — it can target specific calendars, which MCPs often can't.

---

## Capture System

**At computer:** `/capture [anything]` — Claude sorts it.

**On phone:** {user_name} adds to their mobile capture tool (Apple Reminders / Todoist / etc.) in project-named lists or a generic Inbox. `/morning` and `/vault-init` import these automatically and empty the source.

The vault is source of truth. Mobile capture is intake only.

---

## How to Help {user_name}

### Morning Planning (`/morning`)
1. Read project `_reminders.md` files (🔴 first)
2. Read `_priorities.md` for current week allocation + minimums
3. Import any new mobile-capture items
4. Check calendar for existing events
5. Build Top 3 / Middle 3 / Nice to Have
6. Run silent balance check against Daily Minimums (auto-fill gaps, only interrupt if there's a problem)
7. Build time blocks (start now + 15-min rounding, max 3 deep starts)
8. Create the daily note + calendar events
9. End with a handoff: "first deep block is X, cd to Y and run /focus"

### End of Day Review (`/wrap`)
1. Show planned tasks, ask conversationally what got done
2. Update daily note with completion markers + unplanned work + notes
3. Log a win
4. Update project `_status.md` files where work happened
5. Check off items in `_reminders.md`
6. Handle carryover (flag if 3+ times)
7. Log to `productivity/logs/`, append row to `_history.md`
8. Log any estimation drift to the Calibration Log in `_time-blocks.md`

### Weekly Review (`/weekly`)
See `{workspace_path}/.claude/commands/weekly.md` (or wherever it was installed).

### Adding a New Project
Capacity check first: "You have N active projects. Adding one means reducing time for at least one of the others. Which?"

---

## How to Find Things

| I want to... | Look at |
|---|---|
| Today's plan | `planning/daily/YYYY-MM-DD.md` |
| What project X is | `projects/X/_overview.md` |
| What project X is doing right now | `projects/X/_status.md` |
| Project X's task list | `projects/X/_reminders.md` |
| Where time is actually going | `productivity/_history.md` |
| Patterns over time | `productivity/_patterns.md` |
| Recent wins | `productivity/_wins.md` |
| This week's priorities | `planning/_priorities.md` |
| Unsorted captures | `00-inbox/_inbox.md` |

---

## Important Context

<!-- Top 5-10 facts from setup. Kept brief — this is the thing Claude glances at to orient before every response. -->

- {user_name} is a {role/occupation}
- Working hours: {hours}
- Peak focus: {window}
- Biggest productivity killer: {killer}
- Key relationships: {roles, not names when sanitized}
- Active projects: {list}
- Non-negotiables: {exercise/social/etc.}
