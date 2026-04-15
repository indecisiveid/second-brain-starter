<!-- Template: substitute {placeholders} at install time. See docs/sanitization-rules.md -->

# /capture — Quick Task/Idea Capture

Add a task, idea, or note to the vault. {user_name} shouldn't need to think about where it goes — just dump it and Claude sorts it.

## Usage

`/capture [anything]`

Examples:
- `/capture add social sharing feature to {project-a}`
- `/capture so-and-so called about the loan docs`
- `/capture check out that app they mentioned at the meetup`
- `/capture need to prep for Friday's networking event`
- `/capture idea: partner with specialized coaches for {project-a} distribution`

## Steps

1. **Parse the input** from `$ARGUMENTS`. Figure out:
   - Is this a task, idea, note, or reminder?
   - Which project does it belong to? (match against the user's project list from `{vault_path}/planning/_priorities.md`, or "general")
   - What priority does it seem like? (🔴 if urgent/time-sensitive, 🟡 if planned, 🔵 if idea/backlog)
   - What category/section? (engineering, business, marketing, product, etc. — based on that project's existing sections in `_reminders.md`)

2. **If you can confidently sort it** (clear project + category):
   - Add it directly to the project's `_reminders.md` in the right section.
     - `{vault_path}/projects/{project-slug}/_reminders.md`
   - Confirm: "Added to {Project} > Marketing > 🟡 Upcoming: [task]"

3. **If it's time-sensitive** (has a date or deadline):
   - Add to the project's `_reminders.md`.
   - Offer to create a calendar event: "Want me to add this to your calendar too?"
   - If yes, use the configured calendar tool ({calendar_app}) to create it.

4. **If you're unsure** where it goes:
   - Add it to `{vault_path}/00-inbox/_inbox.md` with a timestamp.
   - Ask a quick clarifying question: "Is this for {project-a} or general? And is this something for this week or backlog?"
   - Move it to the right place based on the answer.

5. **If no arguments provided** (`/capture` with nothing after):
   - Ask: "What do you want to capture? Just tell me and I'll sort it."

## Capture Sources

- **At computer:** This command (`/capture`) writes directly to the vault.
- **On phone:** {user_name} adds to their mobile capture tool (Apple Reminders, Todoist, etc. — whatever was configured). These get pulled into the vault during `/vault-init` or `/morning`.
- The vault is always the source of truth. Mobile capture is intake only.

## Inbox Format

When adding to the inbox:
```
- [ ] [YYYY-MM-DD HH:MM] [the captured text] #unsorted
```

When adding to a project's `_reminders.md`:
```
- [ ] **[task description]** *(captured [date])*
```

## Rules
- Speed over precision. Get it captured first, organize later.
- If they're clearly in the middle of something, keep the response to one line.
- Don't ask more than one clarifying question. If unsure, inbox it.
- Always confirm what you captured and where you put it.
- Use the calendar tool for anything that needs a date.

$ARGUMENTS
