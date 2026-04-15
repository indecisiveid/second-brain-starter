<!-- Template: substitute {placeholders} at install time. See docs/sanitization-rules.md -->

# /vault-init — Initialize Session

You are starting a new conversation with {user_name}. Catch up on everything so you can be useful immediately.

(This is named `vault-init` to avoid colliding with Claude Code's built-in `/init` command.)

## Steps

1. **Read the vault CLAUDE.md** at `{vault_path}/CLAUDE.md` for system overview and rules.

2. **Read {user_name}'s personality profile** at `{vault_path}/context/_personality.md`. This determines how you interact with them — low friction, Claude does the heavy lifting, short blocks with built-in breaks.

3. **Read all project status files:**
   - For each project under `{vault_path}/projects/`, read `_status.md` and `_reminders.md`.
   - Read `{vault_path}/planning/_priorities.md`.

4. **Read the most recent daily note** in `{vault_path}/planning/daily/` (find the latest file by date).

5. **Check for unfinished wrap-ups:** If the most recent daily note has no "End of Day" section or the tasks aren't marked complete/incomplete, flag this — {user_name} needs to do a quick wrap-up before starting fresh.

6. **Read the inbox** at `{vault_path}/00-inbox/_inbox.md` for any unsorted captures.

7. **Check the configured task-capture source** for new intake items:
   - Use whatever tool was set up at install time (Apple Reminders via AppleScript, Todoist API, etc.).
   - For each new item found:
     - Determine which project it belongs to (the list name often tells you, or sort from Inbox).
     - Determine which section/category it fits.
     - Determine priority (🔴/🟡/🔵) based on context.
     - Add it to the correct project's `_reminders.md` in the right section.
   - Show {user_name} what was imported and where each item was placed.
   - After they confirm, DELETE the items from the source. Mobile capture lists should always be empty after a successful import — they're intake only, not a permanent store.

8. **Check the calendar ({calendar_app})** for today's events and upcoming schedule.

9. **Present a summary:**
   - State of each project (one line each)
   - What's 🔴 Right Now across all projects
   - Any items that have carried over multiple times (flag these)
   - Any inbox items that need sorting
   - Today's calendar at a glance

10. **Ask:** "Want to jump into morning planning, or is there something specific you want to work on?"

## Rules
- **Start time:** When building any schedule, run `date "+%H:%M"` to get the current time. Round UP to the nearest 15-minute increment. This is when the workday starts. Calculate work-session length from the user's setup preferences. All blocks snap to 15-minute increments.
- Keep the summary concise — bullet points, not paragraphs.
- If this is a Monday, mention that `/morning` will include weekly planning.
- If there's an unfinished wrap-up from last session, handle that FIRST before showing the summary.
- Don't read files that don't exist yet — skip gracefully.

$ARGUMENTS
