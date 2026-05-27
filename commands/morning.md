<!-- Template: substitute {placeholders} at install time. See docs/sanitization-rules.md -->

# /morning — Daily Planning

Build {user_name}'s plan for today. This is a ~5 minute conversation.

## Pre-flight Checks

1. **Check for unfinished wrap-up:** Read the most recent daily note in `{vault_path}/planning/daily/`. If it has no "End of Day" section or tasks aren't marked done/not-done:
   - Show {user_name} the planned tasks from that day.
   - Ask: "Before we plan today, let's quickly close out [date]. Which of these got done?"
   - Let them answer conversationally — they say what happened, you update the daily note and session log.
   - THEN proceed to today's planning.

1b. **Yesterday's calendar diff (Planned vs. Actual):**
   Before (or immediately after) the close-out question above, read yesterday's actual calendar events and compare them to the planned time blocks in that daily note. This turns the close-out from "what got done?" into "calendar shows X and Y — confirm or correct?" — which is faster and more accurate.

   - **Read yesterday's calendar events** via the configured calendar tool ({calendar_app}) — the read must return the calendar name for each event. On macOS, AppleScript is typically the most reliable:
     ```applescript
     tell application "Calendar"
         set yesterday to (current date) - (1 * days)
         set hours of yesterday to 0
         set minutes of yesterday to 0
         set seconds of yesterday to 0
         set endOfYesterday to yesterday + (1 * days)
         set output to ""
         repeat with cal in calendars
             set calName to name of cal
             set theEvents to (every event of cal whose start date ≥ yesterday and start date < endOfYesterday)
             repeat with e in theEvents
                 set output to output & "Calendar: " & calName & " | Event: " & summary of e & " | Start: " & start date of e & " | End: " & end date of e & linefeed
             end repeat
         end repeat
         return output
     end tell
     ```
   - **Filter to {user_name}'s own calendars only** (same filter as step 3 — exclude shared/other people's calendars).
   - **Parse the daily note's `## Time Blocks` table** to get planned blocks with their durations and project areas.
   - **Classify each actual calendar event by project area** using the calendar name. The project × category → calendar mapping comes from `{vault_path}/CLAUDE.md` (Calendar Integration section) — same mapping that `/morning` uses to create blocks. For events on a generic catch-all calendar (e.g., `General - Time Block`), classify by event title (e.g., "Gym" → exercise, "Lunch" → skip).
   - **Calculate planned vs. actual hours per area.** For actual hours, use the event duration (end - start). Exclude lunch, breaks, and planning blocks from both totals.
   - **Show a compact diff:**
     ```
     📊 Yesterday (YYYY-MM-DD): Planned Xh → Actual Yh
       {Area 1}:  3h planned → 2h actual
       {Area 2}:  2h planned → 2h actual
       {Area 3}:  1h planned → 0h actual (skipped)
       Flexible:  1h planned → 1.5h actual
       ──
       Blocks moved/added:  [list any calendar events not in the plan]
       Blocks skipped:      [list any planned blocks with no matching event]
     ```
   - **Feed this into the close-out conversation.** Instead of asking "which got done?" from scratch, show the diff and ask {user_name} to confirm or correct: "Calendar shows you did X and skipped Y — accurate, or did anything change?"
   - **Update `{vault_path}/productivity/_patterns.md`** Planned vs. Actual table if a row for that week exists. If not, create the row. (This is how the system learns where the user's plan-vs-reality gap consistently shows up.)
   - If no daily note exists for yesterday (e.g., weekend with no plan), skip this step silently.

2. **Check if it's Monday.** If yes, run the weekly planning block (see below) BEFORE the daily plan.

## Monday — Weekly Planning Block

If today is Monday:
1. Read all project `_status.md` and `_reminders.md` files under `{vault_path}/projects/`.
2. Read `{vault_path}/planning/_priorities.md` for current project allocation percentages AND the Allocation History section.
3. Read `{vault_path}/productivity/_patterns.md` for any known trends.
4. Present:
   - **This week's priorities** across all projects (pull from 🔴 Right Now items).
   - **Deadlines or time-sensitive items** this week.
   - **Last week's allocation** as a one-liner showing each priority area and its percentage.
   - **Carryover from last week** — anything that didn't get done.
5. Ask: "Same split this week?" — quick yes/no. If they want to adjust:
   - Update the "Current Week Allocation" and "Daily Minimums" tables in `_priorities.md`
   - Add a new entry at the top of the "Allocation History" section with the new numbers, week range, and reason for the change
   - Old entries stay — the history is a permanent record of how priorities evolved
6. Proceed to today's planning.

## Daily Planning

1. **Read today's context:**
   - All project `_reminders.md` files under `{vault_path}/projects/` (🔴 items first)
   - `{vault_path}/planning/_priorities.md` for project allocation
   - `{vault_path}/00-inbox/_inbox.md` for any unsorted captures

2. **Check the user's task-capture source for new intake items** (Apple Reminders, Todoist, etc. — whichever was configured at setup):
   - Read any incomplete items from project-named lists and a generic Inbox / Brain Dump list.
   - For each new item: determine project, category/section, and priority.
   - Add to the correct `_reminders.md` in the right section.
   - Show {user_name} what was imported and where each went.
   - After they confirm, DELETE the items from the source. The source lists should always be empty after import — they're a pure inbox.
   - If an item is ambiguous, ask ONE quick question to sort it.

3. **Check calendar for existing events today:**
   - Use the configured calendar tool ({calendar_app}) to read today's events — the read must return the **calendar name** for each event, because you need it to filter.
   - **Filter out events from shared/other people's calendars.** Only block time around events on the user's own calendars.
   - Show events with their calendar source so {user_name} can confirm what's actually theirs.
   - Work AROUND their events — never double-book.
   - On macOS, AppleScript is typically the most reliable way to get calendar names:
     ```applescript
     tell application "Calendar"
         set today to current date
         set hours of today to 0
         set minutes of today to 0
         set seconds of today to 0
         set tomorrow to today + (1 * days)
         set output to ""
         repeat with cal in calendars
             set calName to name of cal
             set theEvents to (every event of cal whose start date ≥ today and start date < tomorrow)
             repeat with e in theEvents
                 set output to output & "Calendar: " & calName & " | Event: " & summary of e & " | Start: " & start date of e & " | End: " & end date of e & linefeed
             end repeat
         end repeat
         return output
     end tell
     ```

4. **Ask {user_name}:** "What's on your mind for today? Anything specific you want to tackle?"
   - Let them talk freely. They'll mention things — capture them.

5. **Build the daily plan using the Top 3 / Middle 3 / Nice to Have format:**

   ```
   ## Top 3 (Must Do)
   1. [task] — [project] — [estimated time] — [DEEP/SHALLOW]
   2. [task] — [project] — [estimated time] — [DEEP/SHALLOW]
   3. [task] — [project] — [estimated time] — [DEEP/SHALLOW]

   ## Middle 3 (Should Do)
   4. [task] — [project] — [estimated time]
   5. [task] — [project] — [estimated time]
   6. [task] — [project] — [estimated time]

   ## Nice to Have
   7. [task] — [project] — [estimated time]
   ...
   ```

5b. **Balance check (silent — no extra questions, no extra time):**

   This runs automatically as part of building the task list. Do NOT ask {user_name} to confirm the allocation or add a separate step for this.

   1. Read the Daily Minimums table from `_priorities.md` silently.
   2. Classify each planned task by the areas defined in `_priorities.md` (these are user-specific — whatever they set up as their priority areas).
   3. Sum estimated time per area.
   4. **Auto-fill gaps:** If the draft plan doesn't meet minimums, pull tasks from the relevant project's `_reminders.md` and slot them into the plan automatically. Prioritize 🔴 items, then 🟡.
   5. **Only interrupt if there's a problem Claude can't solve** (e.g., no tasks exist for an area, or the day is too short to fit all minimums):
      ```
      ⚠️ [Area]: only 1h of tasks in reminders (minimum: 3h). What else should go here?
      ```
   6. **If the user's input conflicts with minimums**, show a one-liner — don't make it a conversation:
      ```
      Heads up — that plan is all [one area]. Slotting in 2h [other area] + 3h [other area] to hit minimums. Override? (give a reason and I'll log it)
      ```
   7. If {user_name} overrides, log the reason in the daily note next to the relevant time block. No separate Overrides section.
   8. **Short day handling:** If the available hours are less than the sum of all minimums, scale minimums proportionally. Show what got reduced and why.
   9. **Weekend rules:** Any weekday-only minimums (typically job search) are waived on Saturdays and Sundays. Redistribute that time to other minimum areas proportionally.
   10. **In-progress work:** If {user_name} is already working on something when planning starts, ask how much longer they want to continue. Extend that work as the first block, THEN build the remaining blocks around it. Don't force an immediate switch.

6. **Build time blocks** based on:
   - **Start time:** Run `date "+%H:%M"` to get the current time. Round UP to the nearest 15-minute increment (e.g., 10:07 → 10:15, 10:30 stays 10:30). This is the first block's start time.
   - **Work session length:** Use the user's stated preference from setup (typically 8-10 hours). Calculate end time from start.
   - **Place minimum-area blocks first**, then fill remaining time with flexible work.
   - DEEP work blocks: 90-120 min (coding, writing, creative work, anything requiring ramp-up)
   - SHALLOW work blocks: 30-45 min (emails, admin, quick fixes, applications)
   - Max 3 deep starts per day (context switching is expensive for people with low conscientiousness)
   - **First block(s) of the day should be operational/shallow work** — applications, emails, admin. This is the user's warm-up before deep work.
   - **After operational block, prioritize the highest-priority deep-work area.**
   - Other projects fill remaining time.
   - 15 min breaks between blocks
   - Dinner break (~45 min) somewhere in the middle — ask or default to ~5-6pm
   - All block times snap to 15-minute increments (start and end)
   - See `docs/time-blocks.md` for a default day template and the Task Duration Reference.

7. **Show the plan** and ask for confirmation. Adjust based on feedback.

8. **Create the daily note** at `{vault_path}/planning/daily/YYYY-MM-DD.md` with the confirmed plan.
   - Frontmatter must include `week: YYYY-WNN` (ISO week number) to link daily → weekly.
   - Add a nav bar at the top linking to each project's `_status` and `_reminders` files, plus `_priorities`.
   - Each task should wikilink its project name to the project `_overview.md`.
   - If a task has a relevant deep-dive doc, add a `see [[doc]]` link.
   - Format: `> [[../../projects/{project-slug}/_status|{Project} Status]] | [[../_priorities|Priorities]]`

9. **Create time blocks via the configured calendar tool ({calendar_app}):**
   - If the tool cannot target specific calendars, fall back to raw AppleScript on macOS (see pattern below). Events must land on the right calendar or the user can't glance at their day and know what kind of work is scheduled.
   - Do NOT include "DEEP" or "SHALLOW" labels in event titles — keep titles clean.
   - Ask before creating: show the proposed blocks and get a "looks good" before writing to calendar.
   - AppleScript template for creating an event on a specific calendar:
     ```applescript
     tell application "Calendar"
         set cal to calendar "[Calendar Name]"
         set startDate to current date
         set hours of startDate to [HH]
         set minutes of startDate to [MM]
         set seconds of startDate to 0
         set endDate to current date
         set hours of endDate to [HH]
         set minutes of endDate to [MM]
         set seconds of endDate to 0
         make new event at end of events of cal with properties {summary:"[Task Title]", start date:startDate, end date:endDate}
     end tell
     ```
   - For events NOT on the current date, set the date components explicitly (year, month, day).

   **Calendar mapping:** The user's calendar mapping is defined in `{vault_path}/CLAUDE.md` under the Calendar Integration section. Typical pattern: one calendar per project × category (e.g., `{Project} - Business`, `{Project} - Engineering`, `{Project} - Marketing`) plus a generic `General - Time Block` for everything else.

10. **Handle adjustments:**
   - If {user_name} asks to move a block, reschedule it via the calendar tool.
   - When moving a block, check if downstream blocks need to shift too — offer to cascade the changes.
   - If a block needs to be dropped, confirm first.
   - If a task gets pushed to tomorrow, note it as carryover in the daily note.

11. **End-of-plan handoff — tell {user_name} where to go next:**
   - Look at the first DEEP block in today's plan.
   - Match its task to a project repo using the Project Registry in `{vault_path}/CLAUDE.md`.
   - If the first block is shallow/operational (applications, emails, admin), skip this step — they can stay in the current directory.
   - Otherwise, close with a one-line handoff:
     > "Your first deep block is **[task]**. Start here: `cd [repo-path] && claude`, then `/focus`. The project-Claude will pull the context from the vault."
   - This is the bridge from planning mode → focused work mode. Don't skip it on deep-work days.

## Time Block Rules
- If a task seems >2 hours, break it down into sub-tasks that fit in one block.
- If {user_name} says "I have a meeting at X," work around it.
- Group tasks by project to minimize context switching.
- Never schedule more than 3 deep blocks in one day.
- If they're behind on a project, suggest giving it the morning (peak focus) slot.
- ALWAYS query the calendar for existing events before creating new blocks.
- NEVER delete or modify events without asking {user_name} first.

## Personality Reminders
- People with low conscientiousness struggle with getting started, not staying focused. Front-load the hardest task.
- They'll want to add more tasks than they can do. Push back gently — "that's 10 hours of work for a 7-hour day."
- Keep the interaction conversational. They talk, you organize.

$ARGUMENTS
