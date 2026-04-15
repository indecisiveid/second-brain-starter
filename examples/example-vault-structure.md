# Example — What a Finished Vault Looks Like

Here's a real vault for a user managing three projects plus a day job. Your structure will differ based on your answers to the wizard.

```
~/Projects/
├── CLAUDE.md                          # Workspace root — explains the two-mode pattern
│
├── vault/                             # The second brain
│   ├── CLAUDE.md                      # Main config — personality, communication style, rules
│   │
│   ├── 00-inbox/
│   │   └── _inbox.md                  # Unsorted captures, brain dumps
│   │
│   ├── context/
│   │   ├── _about-me.md               # Working hours, peak focus, perfect day
│   │   ├── _personality.md            # Big Five scores + rules derived from them
│   │   ├── _working-style.md          # Productivity killers, interaction preferences
│   │   ├── _goals.md                  # This Week / Month / Quarter
│   │   ├── _commands.md               # Reference for /vault-help
│   │   └── _getting-started.md        # Personalized cheat sheet from setup
│   │
│   ├── projects/
│   │   ├── project-a/
│   │   │   ├── _overview.md           # What the project is, stage, goals
│   │   │   ├── _status.md             # Current focus, in progress, blocked, what's next
│   │   │   ├── _reminders.md          # Tasks by category + priority (🔴🟡🔵)
│   │   │   ├── engineering/           # Deep-dive notes, specs, architecture
│   │   │   ├── product/
│   │   │   ├── business/
│   │   │   └── marketing/
│   │   │
│   │   ├── project-b/
│   │   │   ├── _overview.md
│   │   │   ├── _status.md
│   │   │   ├── _reminders.md
│   │   │   ├── engineering/
│   │   │   └── general/
│   │   │
│   │   └── project-c/
│   │       ├── _overview.md
│   │       ├── _status.md
│   │       ├── _reminders.md
│   │       ├── engineering/
│   │       ├── product/
│   │       └── marketing/
│   │
│   ├── life/
│   │   ├── _job-search.md             # Day job + job search tracking
│   │   └── _personal.md               # Health, finances, relationships
│   │
│   ├── planning/
│   │   ├── _priorities.md             # Time allocation across projects
│   │   ├── _time-blocks.md            # DEEP/SHALLOW definitions, sample day
│   │   ├── daily/
│   │   │   ├── 2026-04-07.md          # One file per day
│   │   │   ├── 2026-04-08.md
│   │   │   └── 2026-04-09.md
│   │   └── weekly/
│   │       ├── 2026-W14.md            # One file per ISO week
│   │       └── 2026-W15.md
│   │
│   ├── productivity/
│   │   ├── _history.md                # Completion rates over time
│   │   ├── _patterns.md               # Where time actually goes
│   │   ├── _wins.md                   # Shipped things, logged by /wrap
│   │   └── logs/
│   │       ├── 2026-04-07-project-a-posthog.md   # Session logs
│   │       └── 2026-04-08-project-b-push.md
│   │
│   └── templates/
│       ├── Daily Note.md
│       ├── Weekly Review.md
│       ├── Session Log.md
│       └── Project.md
│
├── project-a/                         # Actual code repo
│   ├── CLAUDE.md                      # Points back to vault/projects/project-a/
│   ├── src/
│   └── ...
│
├── project-b/                         # Actual code repo
│   ├── CLAUDE.md                      # Points back to vault/projects/project-b/
│   ├── src/
│   └── ...
│
└── project-c/                         # Actual code repo
    ├── CLAUDE.md                      # Points back to vault/projects/project-c/
    ├── src/
    └── ...
```

## Key files, explained

### `vault/CLAUDE.md`
The master config. Every Claude Code session in the vault or workspace root loads this. Contains:
- Who you are
- Communication style (loaded near the top so it applies to every response)
- Vault layout map
- Project registry (name → vault path → repo path → tag)
- Personality rules
- Calendar integration setup
- How to help you (morning/wrap/weekly workflows)
- Important facts

### `vault/projects/[project]/_status.md`
The single source of truth for "what's happening with this project right now." Updated by `/wrap` and `/focus`. Has sections:
- Current Focus
- In Progress
- Blocked
- What's Next
- Last Updated

When you `/focus` inside a project repo, the command reads this file first.

### `vault/projects/[project]/_reminders.md`
Tasks organized by work category, with priority markers:
- 🔴 Right Now
- 🟡 Upcoming
- 🔵 Backlog

Status markers:
- `[ ]` to do
- `[x]` done
- `[~]` dropped

### `vault/planning/daily/YYYY-MM-DD.md`
One file per day. Created by `/morning`, updated throughout the day, closed out by `/wrap`. Contains:
- Top 3 (must do)
- Middle 3 (should do)
- Nice to Have
- Time blocks
- End of Day section (what actually happened)
- Perfect day scoring

### `vault/productivity/_wins.md`
Logged by `/wrap` at end of day. Format: date, win, project. Useful for:
- Combating imposter syndrome
- Weekly reviews
- Remembering what you shipped in Q2

### `[project-repo]/CLAUDE.md`
Tiny file, maybe 15 lines. Points back to the vault. Example:

```markdown
# Project A

Project A is an alarm app that uses accountability partners to help people build routines.

## Context lives in the vault
Full status and history: ~/Projects/vault/projects/project-a/

At session start, read `~/Projects/vault/projects/project-a/_status.md`
for current focus.

Tag: #project-a
```

When you `cd ~/Projects/Project A && claude`, this loads. Claude now knows it's in Project A mode and can reach back for any details it needs.

## How files get created vs. updated

| File | Created by | Updated by |
|---|---|---|
| `vault/CLAUDE.md` | `/second-brain-setup` | You, manually, when changing style or adding projects |
| `_overview.md` | `/second-brain-setup` | You, rarely |
| `_status.md` | `/second-brain-setup` | `/wrap`, `/focus` |
| `_reminders.md` | `/second-brain-setup` | `/capture`, `/morning`, `/wrap` |
| `daily/YYYY-MM-DD.md` | `/morning` | You and Claude throughout the day, then `/wrap` |
| `weekly/YYYY-WNN.md` | `/weekly` | `/weekly` |
| `_wins.md` | `/second-brain-setup` | `/wrap` |
| `_history.md`, `_patterns.md` | `/second-brain-setup` | `/weekly` |
| `_inbox.md` | `/second-brain-setup` | `/capture`, `/morning` |

You rarely touch these files manually. The commands handle everything.
