# Sanitization Rules

This repo is a template. It cannot reference any specific person, project, partner, or calendar — only placeholders that get substituted at install time.

If you're a contributor, your PR must pass the maintainer-token grep check. The current forbidden tokens are listed in [CONTRIBUTING.md](../CONTRIBUTING.md) — run that check on your branch before opening a PR. If it returns any matches, the PR will be rejected.

Certain files in this repo intentionally reference the forbidden tokens because they are teaching materials about the sanitization process: `CONTRIBUTING.md`, `docs/sanitization-rules.md` (this file), and `.github/PULL_REQUEST_TEMPLATE.md`. Maintainer-side tooling (`/publish-improvements` and any future CI lint) excludes these paths from the grep. If you're adding a new meta-doc that needs to reference forbidden tokens, add it to the exclusion list.

---

## Placeholders

Every place a command or doc might have said a specific name, use one of these tokens. The wizard substitutes them during setup.

| Placeholder | Substituted with | Example before → after |
|---|---|---|
| `{user_name}` | The user's name from Turn 1 | A real first name → `{user_name}` |
| `{workspace_path}` | Workspace root from Turn 1 | `/Users/yourname/Projects` → `{workspace_path}` |
| `{vault_path}` | Vault location from Turn 2 | `/Users/yourname/Projects/vault` → `{vault_path}` |
| `{calendar_app}` | Calendar app from Turn 7 | "Fantastical" → `{calendar_app}` |
| `{project-a}` / `{project-b}` / `{project-c}` | Example project names in illustrative text | A real product name → `{project-a}` |
| `{partner_name}` | Partner/cofounder name if referenced | A real first name → `{partner_name}` |

Use `{project-a}` / `{project-b}` in **illustrative examples** (docs, README snippets). Use `{project-name}` / `{project-slug}` in **runtime templates** (command files where the wizard will iterate through the user's actual projects).

---

## What Gets Stripped Entirely

These never belong in the template — remove them, don't replace them:

- **Financial figures** — specific dollar amounts, revenue numbers, valuations, fundraising targets
- **Investor / firm names** — any VC or partner firm
- **Specific domain details** — a product's vertical-specific operations (e.g., logistics for a physical-goods product, operations for a hospitality product) that wouldn't generalize to other users
- **Partner names** in contexts where `{partner_name}` is noisy (just describe the relationship, e.g., "the user's partner")
- **Specific calendar names** — replace with a generic calendar-mapping pattern (e.g., "`{project} - {category}`")
- **Big Five scores** — "3% conscientiousness, 96% extraversion" is Christian's. The template should describe the *mechanism* (personality-aware rules) without Christian's specific numbers.
- **Personal anecdotes** — "I realized I'd been spending 90% of time on engineering" is a Christian story, not a template rule. Replace with the abstract pattern.

---

## What Gets Kept

These are universal patterns, not Christian-specific:

- The three-tier project triad (`_overview`, `_status`, `_reminders`)
- Priority markers (🔴🟡🔵)
- Task markers (`[ ]`, `[x]`, `[~]`)
- DEEP / SHALLOW block taxonomy
- The Top 3 / Middle 3 / Nice to Have format
- The Daily Minimums enforcement pattern
- The two-mode architecture (planning mode ↔ focused work mode)
- Balance-check auto-fill logic
- Calibration Log pattern for improving time estimates
- All workflow mechanics (morning/wrap/weekly loop, carryover, session logs)

---

## How to Sanitize a New Command Before Publishing

When porting a command from `~/.claude/commands/` to `commands/` in this repo:

1. Read the source file.
2. Replace every hardcoded path with `{vault_path}` or `{workspace_path}`.
3. Replace every hardcoded name with the matching placeholder.
4. Replace every hardcoded project name. In examples, use `{project-a}` / `{project-b}`. In iterative logic (e.g., "for each project"), use `{project-slug}` as a loop variable.
5. Replace every specific calendar name with the generic pattern.
6. Delete any Christian-specific anecdote or example that doesn't generalize.
7. Run the grep above. Fix any matches.
8. Add a template-note at the top: `<!-- Template: substitute {placeholders} at install time. See docs/sanitization-rules.md -->`
