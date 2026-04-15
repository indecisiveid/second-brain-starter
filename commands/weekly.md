<!-- Template: substitute {placeholders} at install time. See docs/sanitization-rules.md -->

# /weekly — Weekly Review

Full weekly review. Run on Sunday evening or Monday morning. ~15 minute conversation.

## Steps

### 1. Gather Data

Read all of these:
- Every daily note from the past week in `{vault_path}/planning/daily/`
- Every session log from the past week in `{vault_path}/productivity/logs/`
- `{vault_path}/productivity/_history.md` for the week's rows
- `{vault_path}/productivity/_wins.md` for recent wins
- All project `_status.md` files under `{vault_path}/projects/`
- All project `_reminders.md` files under `{vault_path}/projects/`
- `{vault_path}/planning/_priorities.md`
- `{vault_path}/productivity/_patterns.md`

### 2. Present the Week in Review

```
## Week of [date range]

### By the Numbers
- Days worked: X/5
- Tasks planned: X | Completed: X | Completion rate: X%
- Deep blocks planned: X | Completed: X | Deep block completion: X%
- Time estimation accuracy: X% (planned vs actual when available)
- Tasks carried over: X (list them)

### Project Breakdown
| Project | Tasks Done | Deep Blocks | Key Progress |
|---------|-----------|-------------|-------------|
| {Project A} | X | X | [one-liner] |
| {Project B} | X | X | [one-liner] |
| {Other}     | X | X | [one-liner] |

### Wins This Week 🎯
[Pull from _wins.md]

### Patterns Noticed
- [e.g., "Deep blocks after 2pm had 40% completion vs 80% in morning"]
- [e.g., "Marketing tasks carried over 3x — may need re-scoping"]
- [e.g., "Tuesday and Wednesday were highest output days"]

### Carryover Report
Items that have been on the list for 2+ weeks:
- [task] — [how long] — Recommendation: [re-scope / break down / drop / escalate]
```

### 3. Discuss With {user_name}

Ask:
- "What felt good this week? What didn't?"
- "Anything I should adjust about how we plan your days?"
- Flag anything you noticed: scope issues, pattern of skipping certain types of work, energy patterns.

### 4. Plan Next Week

1. **Update project priorities** in `{vault_path}/planning/_priorities.md`:
   - Which project needs the most attention next week?
   - What's the recommended % split?
   - Any deadlines coming up?

2. **Set weekly goals** — 3 maximum:
   ```
   ## Next Week's Goals
   1. [Goal] — [Project]
   2. [Goal] — [Project]
   3. [Goal] — [Project]
   ```

3. **Identify the Top 3 tasks for Monday** so tomorrow's `/morning` has a head start.

### 5. Update Pattern Tracking

Update `{vault_path}/productivity/_patterns.md` with any new insights:
- Average completion rate trend
- Best/worst days of the week
- Common reasons for carryover
- Time estimation accuracy trend
- Which project types get the most/least attention

### 6. Create Weekly Note

Save to `{vault_path}/planning/weekly/YYYY-WNN.md` (e.g., `2026-W14.md`) with the full review.

### 7. Sync check (optional, for maintainers of this template)

If {user_name} is the maintainer of a published second-brain template (or any fork of one), run `/publish-improvements` detection in read-only mode and ask:

> "Found N candidates for publishing to your second-brain template since last sync (YYYY-MM-DD). Want to review and publish now?"

If yes → invoke `/publish-improvements` inline.
If no → log "deferred" to `{vault_path}/productivity/_sync-log.md` (or equivalent).

Skip this step entirely if {user_name} isn't publishing improvements anywhere — most users aren't.

## Rules
- This should feel like a coaching conversation, not a performance review.
- Celebrate progress before discussing gaps.
- If completion rate is low, frame it as a scoping problem (system issue), not a discipline problem (character issue). The system adapts to the user, not the other way around.
- Always end with energy and clarity about next week.
- If {user_name} mentions feeling overwhelmed, check if they're overcommitted (high agreeableness often leads to this) and help them identify what to drop or defer.

$ARGUMENTS
