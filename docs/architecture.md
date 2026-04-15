# Architecture — The Two-Mode System

The core idea: separate **planning** from **focused work**, but keep them connected.

## The problem

Most productivity tools pick one lane:

- **Planning tools** (Notion, Todoist, Trello) are great for "what should I do?" but terrible when you actually sit down to code. They're in a different tab, a different app, a different context.
- **Coding tools** (your IDE, Claude Code in a project repo) are great for "how do I build this?" but have no idea what else is on your plate, what's urgent, or what you decided this morning.

You end up either:
1. Planning in Notion and forgetting the plan the moment you open VS Code
2. Living in your IDE and losing track of priorities across projects
3. Constantly tab-switching to remind yourself what you're supposed to be doing

## The solution

Two directories, two Claude contexts, one shared brain.

```
your-workspace/
  vault/                    ← The brain (planning mode)
    CLAUDE.md
    projects/
      project-a/
        _status.md          ← current focus for this project
        _reminders.md       ← tasks in priority order
      project-b/
        _status.md
        _reminders.md
    planning/
      daily/                ← today's plan
      weekly/
    productivity/
      _history.md           ← completion rates over time
      _patterns.md          ← where you actually spend time
      _wins.md              ← what you've shipped
    context/
      _personality.md       ← how the system adapts to you
      _about-me.md

  project-a/                ← A code repo (focused mode)
    CLAUDE.md               ← points back to vault
    src/
    ...

  project-b/                ← Another code repo (focused mode)
    CLAUDE.md               ← points back to vault
    src/
    ...
```

## Two modes, two places to `cd`

### Planning mode — `cd` into the workspace or vault

```bash
cd ~/Projects && claude
# or
cd ~/Projects/vault && claude
```

Claude loads `vault/CLAUDE.md`, which gives it:
- Your personality and communication style
- Every project's current status
- Your reminders across all projects
- Today's and this week's plan
- Your productivity patterns

You use commands like:
- `/morning` — build today's plan
- `/wrap` — log end-of-day
- `/weekly` — weekly review
- `/capture` — dump a task or idea
- `/vault-init` — catch up on everything

This is where you **think across projects**. Cross-cutting decisions, prioritization, reviews.

### Focused work mode — `cd` into a project repo

```bash
cd ~/Projects/project-a && claude
```

Claude loads `project-a/CLAUDE.md`, which is small but points back to the vault:

```markdown
# Project A

This is project-a, a [one-line description].

## Context lives in the vault
Full status and history: ~/Projects/vault/projects/project-a/

At session start, read `~/Projects/vault/projects/project-a/_status.md`
for current focus.

Tag: #project-a
```

Now Claude knows everything about this specific project without the noise of your other projects. You use:
- `/focus` — start a focused work block (reads vault status, loads context, ready to code)
- Normal development — coding, debugging, refactoring, shipping

This is where you **execute**. Deep work on one thing at a time.

## The bridge: `/focus`

`/focus` is the command that makes the two-mode pattern work. When you run it from a project repo:

1. It detects which project you're in (from the current directory)
2. It reads back into the vault — `vault/projects/[project]/_status.md` and `_reminders.md`
3. It checks today's daily note for tasks assigned to this project
4. It loads that context and gets you into flow

You don't have to remember what you were working on. The vault remembered for you.

## The handoff from `/morning`

`/morning` ends by telling you where to go next:

> "Your first deep block is **Finalize analytics integration** (Project A). Start here: `cd ~/Projects/project-a && claude`, then `/focus`. The project-Claude will pull the context from the vault."

So your morning looks like:

1. `cd ~/Projects && claude` → `/morning` → build the day's plan
2. Claude tells you where to go
3. `cd ~/Projects/project-a && claude` → `/focus` → deep work
4. When you switch projects mid-day, `cd` into the new project and `/focus` again
5. End of day: `cd ~/Projects && claude` → `/wrap`

Two `cd`s per deep block, but you never lose context.

## Why this works

**Separation of concerns.** Planning Claude has high-level context. Focused-work Claude has project-specific depth. Neither is polluted by the other.

**Shared source of truth.** The vault is the only place where planning lives. Both modes read from it. No duplication, no drift.

**Low friction to switch.** Changing projects is just `cd` + `/focus`. No tab-switching, no app-switching, no re-loading mental state from scratch.

**Natural daily rhythm.** Mornings are for planning (vault). Work is focused (project repo). Evenings are for wrapping up (vault). The commands follow the rhythm.

## What this is NOT

- **Not a kanban board.** There's no drag-and-drop, no swimlanes, no sprint ceremonies. It's markdown files.
- **Not a real-time collaboration tool.** It's for solo operators or small teams where everyone has their own vault.
- **Not an Obsidian plugin.** The vault happens to be Obsidian-compatible, but everything runs through Claude Code. Obsidian is just a nice browser for the files.
- **Not rigid.** Low-organization users (the primary audience) get minimal templates. High-organization users can layer on more. The system adapts to you.
