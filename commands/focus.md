<!-- Template: substitute {placeholders} at install time. See docs/sanitization-rules.md -->

# /focus — Start a Project Work Block

You're starting a focused work session. Auto-detect which project from cwd, load context, and get {user_name} into flow as fast as possible.

## Project Detection (do this FIRST, silently)

1. Run `pwd` to get the current working directory.
2. Verify it lives under `{workspace_path}`. If it does NOT, stop and tell {user_name}: "I'm not under the workspace root — I can't auto-detect a project. cwd: {pwd}." Do not guess.
3. Find the **first path segment under `{workspace_path}`** — that's the project directory name. Examples:
   - `{workspace_path}/{project-a}` → `{project-a}`
   - `{workspace_path}/subdir/nested-thing/app` → `subdir`
4. **Normalize to a vault slug:** lowercase, then replace `_` with `-`.
5. **Verify the vault folder exists** at `{vault_path}/projects/{slug}/`.
   - If it does NOT exist, list the directories under `{vault_path}/projects/` and ask {user_name}: "I detected `{slug}` from cwd but there's no vault folder for it. Available: [list]. Which one should I focus on?" — then use their choice as the slug.

For the rest of this command, `{slug}` refers to the resolved vault project slug.

## Steps

1. **Read project context from the vault:**
   - `{vault_path}/projects/{slug}/_status.md` — current state
   - `{vault_path}/projects/{slug}/_reminders.md` — task list with priorities
   - `{vault_path}/projects/{slug}/_overview.md` — project overview

2. **Read today's daily note** from `{vault_path}/planning/daily/` (find latest by date).
   - Pull out only the `{slug}` tasks for today.
   - Check which ones are already marked done (checkboxes in the daily note).

3. **Read codebase context:**
   - This repo's `CLAUDE.md` (if present in cwd or any ancestor up to the project root) for architecture and patterns.
   - `{vault_path}/projects/{slug}/code-context/` for any architecture decision docs (skip silently if it doesn't exist).

4. **Present a focused briefing (keep it short):**

   ```
   ## {Project} Focus Block

   Today's {project} tasks:
   - [ ] [task 1] — [DEEP/SHALLOW] — [estimated time]
   - [x] [task 2] — done ✅
   - [ ] [task 3] — [DEEP/SHALLOW] — [estimated time]

   Current status: [one line from _status.md]
   🔴 Right Now items not on today's plan: [list any if relevant]
   ```

5. **Ask:** "Where do you want to start?" or if there's an obvious first task, suggest it.

6. **Then work.** You're now in coding/building mode. Help {user_name} with whatever the task requires — writing code, debugging, reviewing, brainstorming features, writing copy, etc.

## Rules
- Get to work FAST. People with low conscientiousness have "getting started" as their biggest obstacle — don't make them wait through a long briefing.
- Do the project detection silently. Don't narrate "I'm running pwd, I'm checking the vault..." — just do it and present the briefing.
- If the daily note doesn't exist yet or has no {slug} tasks, read from `_reminders.md` 🔴 items instead and suggest what to work on.
- Stay in the current cwd's codebase. You have full access to the repo from this directory.
- When a task is done, remind {user_name} to check it off in the daily note, or offer to update `_reminders.md` directly.
- If they finish early or want to switch, suggest running `/wrap` to capture what was done.

$ARGUMENTS
