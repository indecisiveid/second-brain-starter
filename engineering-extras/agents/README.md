<!-- Template: substitute {placeholders} at install time. See ../../docs/sanitization-rules.md -->

# /new-feature & /fix agent roster

These are the **custom specialist agents** the `/new-feature` orchestrator (and `/fix`) dispatch by name. They don't exist in any plugin — they're authored here. Copy them to `~/.claude/agents/` to make the workflow runnable.

## What's here (custom — copy these)

| Agent | Phase | Role |
|---|---|---|
| `pm-strategist.md` | 1 | Turns a rambly request into a structured spec sheet |
| `ui-inventory.md` | 2 | Scans the codebase for reusable UI; reuse/refactor/create-new verdict |
| `ui-designer.md` | 2b | Designs new components in Figma against the brand book |
| `senior-engineer.md` | 5 | Implements step-by-step with impact analysis to prevent regressions |
| `qa-engineer.md` | 6 | Validates spec coverage + catches regressions |

## Not here — they come from elsewhere

The orchestrator also calls these. Don't author them; install or rely on built-ins:

| Agent | Phase | Source |
|---|---|---|
| `code-architect` | 3 | `feature-dev` plugin (claude-plugins-official marketplace) |
| `code-reviewer` | 7 | `superpowers` plugin (`superpowers:code-reviewer`) |
| `security-reviewer` | 4, 7 | Built into Claude Code |
| `performance-analyst` | 4, 7 | Built into Claude Code |
| `Plan`, `Explore` | various | Built into Claude Code |

## Install

```sh
# 1. Custom agents (from this folder)
cp engineering-extras/agents/{pm-strategist,ui-inventory,ui-designer,senior-engineer,qa-engineer}.md ~/.claude/agents/

# 2. Commands
cp commands/new-feature.md ~/.claude/commands/
cp engineering-extras/commands/fix.md ~/.claude/commands/

# 3. Plugin agents (from the plugin store)
#    - feature-dev   → provides code-architect
#    - superpowers   → provides code-reviewer

# 4. Substitute {placeholders} (user_name, vault_path) in the copied files.
```

After copying, restart your Claude session so the new agents register.
