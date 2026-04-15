# Engineering Extras (Opt-In)

The base template is discipline-agnostic — useful whether you're a marketer, a writer, a designer, or a founder who wears all of those hats.

This folder holds patterns and additions that are **specifically useful for software developers**: things like TDD integration, repo-level CLAUDE.md conventions, code-review agent hooks, and deeper git awareness in session logs.

They're **not installed by default** by the wizard. If you want them, copy the relevant file(s) from here into the matching location in your vault or commands directory.

---

## What's here (will grow over time)

Currently: placeholder. As the maintainer's engineering-specific patterns mature enough to be generic, they'll land here.

Likely additions:

- **`new-feature.md` extensions** — TDD-driven implementation phases, security/performance agent hooks, code-review consolidation
- **Per-project CLAUDE.md templates** — for software repos, what should the project-level CLAUDE.md say to bridge back to the vault?
- **`wrap.md` additions** — pull git diff stats into session logs, auto-summarize commits made during deep blocks
- **Code-context loading patterns** — how `/focus` should read `code-context/` architecture docs in the project's vault folder

---

## How to adopt a file

1. Read the file in `engineering-extras/`.
2. Copy it to the corresponding location in your setup (`~/.claude/commands/` for commands, your vault for patterns).
3. Substitute `{placeholders}` with your actual values (same convention as base commands).
4. Restart your next Claude session — the new command or pattern is live.

---

## Why opt-in and not default?

Two reasons:

1. **Most users aren't developers.** Loading code-review agents and TDD scaffolding into a marketer's `/new-feature` command would be noise. Better to keep the base lean and let devs opt in.
2. **Developer conventions drift fast.** Keeping these separate means you can adopt them on your own cadence rather than getting pushed updates that assume your stack.

---

## Contributing engineering-extras

Same bar as the main template: sanitize personal/project names (see [`../docs/sanitization-rules.md`](../docs/sanitization-rules.md)), classify clearly, and explain the user problem you're solving. Open a PR with the `engineering-extras` box checked.
