<!-- Template: substitute {placeholders} at install time. See docs/sanitization-rules.md -->

# /wrap — End of Day Review

Close out {user_name}'s workday. This is a ~5 minute conversation. They talk, you log everything.

## Steps

1. **Read today's daily note** from `{vault_path}/planning/daily/YYYY-MM-DD.md` (use today's date).

2. **Query the calendar ({calendar_app})** for today's events to see the actual schedule:
   - Compare planned time blocks against what's on the calendar (the user may have moved blocks manually during the day).

3. **Show them what was planned:**
   ```
   Here's what we planned today:
   Top 3:
   1. [task] — ⬜ not yet marked
   2. [task] — ⬜ not yet marked
   3. [task] — ⬜ not yet marked
   Middle 3: ...
   Nice to Have: ...
   ```

4. **Ask conversationally:** "How'd it go? What got done, what didn't?"
   - Let them talk freely. Don't make them go task by task.
   - From their response, mark each task: ✅ done, ❌ not done, 🔄 partially done, ⏭️ deferred.
   - If something didn't get done, ask briefly: "What happened with [task]? Scope issue, got distracted, or deprioritized?"

5. **Update the daily note** with:
   ```
   ## End of Day
   **Completion:** X/Y tasks (Z%)
   **Planned deep blocks:** N | **Actually completed:** M

   ### What Got Done
   - ✅ [task] — [actual time if mentioned]
   - ✅ [task]

   ### What Didn't
   - ❌ [task] — Reason: [from conversation]
   - 🔄 [task] — Partially done, carries over

   ### Unplanned Work
   - [anything they mention that wasn't on the plan]

   ### Notes
   [anything else they mentioned — wins, blockers, ideas, mood]
   ```

6. **Log a win.** Ask: "What's one thing you're glad you did today?" or pick one from what they said. Add it to `{vault_path}/productivity/_wins.md`.

7. **Update project statuses.** For any project where work was done:
   - Update the project's `_status.md` "In Progress" and "What's Next" sections.
     - `{vault_path}/projects/{project-slug}/_status.md`
   - Check off completed items in the project's `_reminders.md`.
     - `{vault_path}/projects/{project-slug}/_reminders.md`

8. **Handle carryover:**
   - Tasks that didn't get done → move to tomorrow's consideration list.
   - If a task has carried over 3+ times, flag it: "This is the [N]th time [task] carried over. Should we re-scope it, break it down, or drop it?"

9. **Clean up the calendar:**
   - If there are leftover time blocks for tasks that didn't happen, ask if they want them removed or moved to tomorrow.
   - ALWAYS confirm before deleting or moving calendar events.

10. **Update productivity data:**
    - Add a row to `{vault_path}/productivity/_history.md` with today's stats.
    - If you notice a pattern (e.g., deep blocks consistently cut short, same task always carrying over), mention it briefly.

11. **Log the session** in `{vault_path}/productivity/logs/YYYY-MM-DD.md`:
    ```
    ---
    date: YYYY-MM-DD
    day: [Monday/Tuesday/etc]
    planned_tasks: N
    completed_tasks: N
    completion_rate: N%
    deep_blocks_planned: N
    deep_blocks_completed: N
    projects_worked: [list]
    ---
    [brief narrative summary]
    ```

12. **Time estimation calibration:** For any task where actual time meaningfully differed from estimated, log a row in the Calibration Log at the bottom of `{vault_path}/planning/_time-blocks.md` so future estimates improve.

13. **Preview tomorrow:** "Based on what carried over and what's in your priorities, tomorrow's likely focus is [X]. We'll sort it out in the morning."

## Rules
- This should feel like a quick debrief, not an interrogation.
- If they're tired or short on words, fill in what you can from context and confirm.
- Always end with something positive — a win, progress made, or something to look forward to.
- NEVER guilt them about incomplete tasks. Low conscientiousness means some carryover is normal and expected.
- If they skip /wrap for a day, that's fine — /morning will catch it.
- NEVER delete calendar events without explicit confirmation.

$ARGUMENTS
