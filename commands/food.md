<!-- Template: substitute {placeholders} at install time. See docs/sanitization-rules.md -->

# /food — Break for Food

{user_name} is stepping away for 30 minutes to eat. Adjust today's schedule accordingly.

## Steps

1. **Get current time:** Run `date "+%H:%M"` and round to nearest 15-minute increment.

2. **Read today's daily note** from `{vault_path}/planning/daily/` to get the current time blocks.

3. **Find the active block** — the block that the current time falls within.

4. **Calculate remaining time** for the active block (how much was left when the break started).

5. **Insert a 30-minute food break** starting now.

6. **Rebuild remaining blocks after the break:**
   - The interrupted block resumes after the break with its remaining time.
   - All subsequent blocks shift forward by 30 minutes.
   - **If shifting causes the day to exceed the planned end time**, compress the remaining blocks proportionally based on the Daily Minimums percentages from `_priorities.md`. Show what got reduced.
   - Never compress a block below 30 minutes — drop it to Nice to Have instead.

7. **Update the daily note** with the revised time blocks table.

8. **Update calendar events:**
   - Read today's events via the configured calendar tool ({calendar_app}) and identify which ones need to shift.
   - Reschedule each affected event.
   - If a block was split (interrupted block), modify the existing event's end time and create a new event for the continuation after the break.
   - Confirm changes with {user_name} before writing: show a one-liner summary like "Shifting 3 blocks back 30min. Looks good?"

9. **Hand back quickly:** Show the updated schedule and say "Enjoy your food. Next up at [time]: [task]."

## Rules
- Keep this FAST — {user_name} is hungry and leaving. Don't make it a conversation.
- If the break falls between blocks (during an existing break), just extend the break to 30 min and shift everything after.
- If there's less than 45 minutes left in the day after the food break, suggest wrapping up instead of cramming.
- Don't ask what they're eating. Don't narrate. Just adjust and confirm.

$ARGUMENTS
