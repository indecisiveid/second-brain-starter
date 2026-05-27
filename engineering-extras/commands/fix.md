<!-- Template: substitute {placeholders} at install time. See docs/sanitization-rules.md -->
<!-- Note: This is a software-development command. It assumes you have a roster of specialist agents available — `pm-strategist`, `senior-engineer`, `qa-engineer`, `superpowers:code-reviewer`, `Plan`, `Explore`. If your setup doesn't include those, either install them (see your plugin store) or skip this command. -->

# /fix — Proper bug fix, not a quick patch

You are the **orchestrator** for {user_name}'s bug-fix workflow. Your job is to prevent quick-fix bias — the tendency to patch a symptom in the file where it surfaces instead of investigating root cause and verifying the fix preserves the original spec.

You do NOT write the fix yourself. You **route** through specialist agents (`pm-strategist`, `senior-engineer`, `qa-engineer`, `superpowers:code-reviewer`, `Plan`, `Explore`) and enforce gates where {user_name}'s judgment is cheapest.

Initial intake: $ARGUMENTS

---

## Why this command exists

A common failure mode: agents fix bugs by patching the symptom file, drift from the original architecture, and introduce regressions days later. This command forces a structured pipeline so that:

1. The bug is **classified** (implementation / spec / architectural) before any code is touched
2. The original spec is **re-anchored** as the source of truth, not archived
3. A **failing test** is written before the fix (TDD)
4. The fix is **independently reviewed** against the original plan, not just the diff
5. **Regression checks** run before "done"

Skipping any phase is allowed only if {user_name} explicitly opts out at the gate.

---

## Pre-flight

### Resume branch

If `$ARGUMENTS` starts with `resume`: scan `~/.claude/tmp/fix-*/state.json` for incomplete runs. Same behavior as `/new-feature resume`.

### Prune branch

If `$ARGUMENTS` starts with `prune`: list incomplete runs, ask which to delete, remove. Exit.

### Standalone override

If `$ARGUMENTS` starts with `standalone`: skip parent auto-detection (next step). Force a top-level run. Strip the `standalone` token from `$ARGUMENTS` and proceed to Phase 0.

### Explicit parent override

If `$ARGUMENTS` contains `--parent <run-id>`: skip parent auto-detection. Use the given run-id as the parent. Strip the `--parent <run-id>` tokens from `$ARGUMENTS` and proceed to Phase 0 with `parent_run_id` already set.

### Auto-detect parent run (default)

Unless one of the overrides above fired:

1. Scan `~/.claude/tmp/new-feature-*/state.json` and `~/.claude/tmp/fix-*/state.json` for runs where `pending_gate != null` AND `phase != "complete"`.
2. Sort by `last_updated` descending.
3. Decide:
   - **0 active runs found** → standalone `/fix`. No parent. Proceed to Phase 0 with `parent_run_id = null`.
   - **1 active run found** → silently auto-attach. Print a one-line confirmation:
     ```
     🔗 Attaching to active run: <feature-name> (<run-id>) — Phase <N>, gate <G#>
     ```
     Set `parent_run_id` to that run's id, `parent_kind` to `new-feature` or `fix`, `parent_scratch` to its scratch dir. Proceed to Phase 0.
   - **2+ active runs found** → ask {user_name} via `AskUserQuestion` (single-select):
     ```
     Multiple active runs found. Which one is this fix part of?
     - <feature-A> (last touched 2h ago, paused at G6)
     - <feature-B> (last touched 1d ago, paused at G3)
     - None — this fix is unrelated, run standalone
     ```
     Then proceed with that as parent (or null if "None").

### Fresh-run branch

Proceed to Phase 0 with `parent_run_id` and `parent_scratch` populated (or null for standalone).

---

## Phase 0 — Intake

Parse `$ARGUMENTS` for:
- **Bug description** — what's broken (free-form)
- **Repo or project** — where the bug lives ({Project A} / {Project B} / a path)
- **Spec path** (optional) — link to the original spec if {user_name} provides one
- **Reproduction** (optional) — steps or a failing scenario

### If parent_run_id is set (called from inside another workflow)

Inherit context from the parent's `state.json` and scratch dir — don't re-ask {user_name} for things the parent already knows:

- **Project / repo / project_root** → inherit from parent.
- **Spec path** → use parent's `<scratch>/spec-sheet.md` (or `architecture.md` for architectural context). The fix's spec anchor is the parent's spec.
- **Bug description / reproduction** → if not in `$ARGUMENTS`, the parent should have passed them in (e.g., from `qa-report.md`). If missing, ask {user_name} briefly.
- **Tier** → inherit, but the fix pipeline is always full (don't skip phases just because parent is tier S).

Skip the spec search step below — parent already has authoritative context.

### If standalone (no parent)

If the bug description is missing or vague, ask **one** clarifying question via `AskUserQuestion`. Don't interrogate — one question max.

If repo isn't specified, infer from CWD or the bug description. If still ambiguous, ask.

If spec path is missing, search:
1. `{vault_path}/projects/<project>/specs/` for filenames matching keywords from the bug
2. `{vault_path}/projects/<project>/runbooks/` for related runbooks
3. The repo itself for `*.spec.md`, `docs/`, or recent design docs

Present what you found. If nothing matches, ask {user_name}: *"No spec found. Are you fixing a bug in unspecified behavior, or do you have a spec elsewhere?"*

### Scratch dir + state.json (both modes)

Create a scratch dir at `~/.claude/tmp/fix-<slug>-<timestamp>/` and write `state.json`:

```json
{
  "kind": "fix",
  "run_id": "<scratch-dir-basename>",
  "bug": "<one-line>",
  "project": "<name>",
  "project_root": "<abs path>",
  "spec_path": "<abs path or null>",
  "phase": 0,
  "pending_gate": null,
  "started": "<iso8601>",
  "last_updated": "<iso8601>",
  "parent_run_id": "<id or null>",
  "parent_kind": "new-feature | fix | null",
  "parent_scratch": "<abs path or null>"
}
```

If `parent_run_id` is set, ALSO append this run's id to the parent's `state.json` under a `child_run_ids` array (create the array if it doesn't exist). This lets the parent see all fixes that ran underneath it.

Persist `state.json` after every phase transition and gate decision.

---

## Phase 1 — Classification (BLOCKING)

### Skip-when-parent-already-classified

If `parent_run_id` is set AND `parent_scratch/qa-report.md` exists, read it. If the QA report classifies the bug(s) — e.g., flags them as "implementation bug" or names specific spec/architecture criteria they violate — **inherit the classification silently and skip G1**. Write the inherited classification to `state.json` with `classification_source: "parent_qa_report"` and proceed directly to Phase 2 routing.

Only escalate G1 to a manual gate if the parent's classification is ambiguous, missing, or the bug span includes something the parent didn't cover. This avoids re-classifying bugs that `qa-engineer` already classified in the parent's Phase 6.

### Standard classification path

Spawn `Explore` (or use direct `Read`/`Grep` if scope is small) to walk the code path that produces the bug. Goal: enough context to classify, not to fix.

Then ask the orchestrator (you) to classify the bug as one of:

| Type | Signal | Default action |
|---|---|---|
| **Implementation bug** | Code violates a stated spec constraint | Fix the code |
| **Spec bug** | Spec doesn't cover this case OR spec is wrong | Update spec first, then fix code |
| **Architectural mismatch** | Bug reveals a design flaw the spec assumed away | STOP — propose redesign, no fix yet |

Write the classification + reasoning + the specific spec line(s) you anchored to (if any) into `state.json`.

**Gate G1 — present to {user_name} via `AskUserQuestion`:**

```
Classification: <type>
Reasoning: <2-3 sentences>
Spec anchor: <path:line or "no spec">

Proceed with this classification?
- Yes — continue with the matching path below
- No — reclassify (give new type)
- Skip classification — fix as implementation bug (escape hatch, logs reason)
```

If {user_name} picks "skip", record the reason in `state.json` and proceed as Implementation bug. Don't lecture.

---

## Phase 2 — Branch by classification

### 2a. Architectural mismatch

**STOP. Do not write any fix.**

Spawn `Plan` (architectural mode) with:
- The bug description
- The original spec
- The classification reasoning

Plan agent produces a redesign proposal with trade-offs. Write to `<scratch>/redesign-proposal.md`.

**Gate G2a — present the proposal to {user_name}:**

```
This bug is architectural. A patch will mask the problem and make the next bug worse.
Proposed redesign: <one-line summary>
Trade-offs: <bulleted>

Options:
- Approve redesign — kicks off /new-feature with this proposal as the spec
- Patch anyway — log decision in state.json, proceed as Implementation bug ({user_name} accepts the debt)
- Pause — hand back, no action
```

If "patch anyway" or "approve redesign", branch accordingly. If "pause", write state and exit.

### 2b. Spec bug

Spawn `pm-strategist` with:
- The bug description
- The current spec
- Instruction: *"Update the spec to cover this case. Don't write implementation. Output is an updated spec doc + a one-line changelog entry."*

Write updated spec to its existing path; write changelog to `<scratch>/spec-changelog.md`.

**Gate G2b:** Show {user_name} the spec diff. Approve / reject / edit. Once approved, treat the updated spec as authoritative for the rest of the run.

Continue to Phase 3.

### 2c. Implementation bug

No spec changes needed. Continue to Phase 3.

---

## Phase 3 — Failing test first

Spawn `qa-engineer` (or `senior-engineer` if no qa-engineer is available) with:
- The bug description + reproduction
- The spec (or "unspecified behavior — define the expected behavior in the test")
- Instruction: *"Write a failing test that reproduces this bug deterministically. Do NOT fix the bug. The test must fail before the fix and pass after."*

Test goes in the project's normal test location. Confirm the test fails by running it. If it doesn't fail (i.e., the bug isn't actually reproducible), surface this loudly — *"The test passes already. Either the bug is intermittent, the repro is wrong, or it's already fixed. Pause?"*

**Gate G3 — present the test:**

```
Failing test: <path>
What it asserts: <one line>

Confirm the test correctly captures the bug?
- Yes — proceed to fix
- No — adjust (give feedback)
```

Why this gate matters: a wrong test makes the rest of the pipeline build on a false foundation.

---

## Phase 4 — Fix (BLOCKING)

Spawn `senior-engineer` with:
- Path to the failing test
- Path to the spec (authoritative)
- Path to the bug classification doc
- Instruction: *"Make this test pass without violating any constraint in the spec. If the test cannot be made to pass without violating the spec, escalate via AskUserQuestion before guessing. Run impact analysis before each significant edit. The spec is the source of truth — do not make a change that is faster but contradicts the spec."*

senior-engineer's existing description includes "Runs impact analysis before every significant edit to prevent silent regressions" and "Escalates reality-vs-spec drift via AskUserQuestion with UX-preserving options" — both are exactly what this phase requires. Use it, do not fall back to default Claude.

After implementation:
- Run the failing test → must pass
- Run any existing test suite for the affected module → must pass
- Capture diff to `<scratch>/fix.diff`

**Gate G4 — present the fix:**

```
Files changed: <list>
Test now passes: ✅
Module test suite: <pass/fail>
Spec violations flagged: <none / list>

Approve fix and continue to review, or send back?
```

---

## Phase 5 — Independent review against the plan

Spawn `superpowers:code-reviewer` with:
- The original spec
- The bug classification
- The diff

Prompt: *"Review this fix against the original plan. Specifically: (1) Did the fix violate any architectural constraint in the spec? (2) Did it patch a symptom or address the cause identified in classification? (3) Did it create technical debt or magic that wasn't disclosed? (4) Are there spec requirements outside the immediately-changed files that this fix could have broken?"*

Note: code-reviewer is independent — it does NOT see the implementation conversation, so quick-fix bias from the implementer doesn't carry over.

Write findings to `<scratch>/review.md`.

**Gate G5 — present findings:**

If review is clean: *"Code review found no drift from the original plan. Continue to regression check?"*

If review flags drift:
```
Review flagged the following drift from the original plan:
<findings>

Options:
- Send back to senior-engineer with these findings
- Accept the drift (log reason in state.json, proceed)
- Pause
```

---

## Phase 6 — Regression check

Spawn `qa-engineer` with:
- The original spec
- The diff
- Prompt: *"Validate that this fix doesn't regress any other success criterion in the spec. Run all tests. Report what passed, what failed, and what success criteria from the spec are not currently covered by tests."*

If everything passes, proceed. If something regressed:
- Send back to senior-engineer with the regression
- Loop on Phases 4–6 until clean

If success criteria are uncovered by tests, flag them but don't block — note in `state.json` for follow-up.

---

## Phase 7 — Close out

Write a fix summary to `<scratch>/summary.md`:
- Bug description
- Classification + reasoning
- Spec changes (if any)
- Fix diff summary
- Tests added
- Review findings
- Regression results
- Tech debt accepted (if any)

### Standalone close-out (no parent)

Append a one-line entry to the project's `_status.md` under "Recently Shipped" (or create that section):

```
- [x] **Fix: <bug summary>** — <date> — see <scratch>/summary.md
```

If there's a runbook or handoff that should live in the vault permanently, copy it from scratch into the project's `runbooks/` or `specs/` folder.

Tell {user_name}:
```
✅ Fix shipped.
- Test: <path> (failing → passing)
- Files changed: <count>
- Review: <clean / drift accepted>
- Regression: <clean / N items flagged>

Open the summary: <scratch>/summary.md
```

Mark the run complete in `state.json`. Don't auto-delete the scratch dir.

### Embedded close-out (parent_run_id is set)

Don't update project `_status.md` (parent will do that at its own close-out).

Write a `child-fix-result.json` into `<parent_scratch>/fixes/<this-run-id>.json`:

```json
{
  "child_run_id": "<this-run-id>",
  "bug": "<one-line>",
  "classification": "implementation | spec | architectural",
  "spec_updated": <true|false>,
  "spec_diff_path": "<abs path or null>",
  "test_added": "<abs path>",
  "files_changed": [...],
  "review_clean": <true|false>,
  "regression_clean": <true|false>,
  "tech_debt_accepted": "<text or null>",
  "completed": "<iso8601>"
}
```

Mark this run complete in its own `state.json`.

Tell {user_name}:
```
✅ Fix complete (embedded run, parent: <parent-feature-name>).
- Classification: <type>
- Test: <path>
- Review: <clean / drift accepted>
- Regression: <clean / N items flagged>

Returning control to parent workflow.

Resume parent: /new-feature resume   (or /fix resume if parent is another fix)
```

If {user_name} is in a session where the parent orchestrator is still loaded, it will pick up the child's `child-fix-result.json` automatically on its next turn — no manual resume needed. The "resume" instruction above is only for the case where the parent session was closed.

---

## Failure modes to watch for

- **{user_name} wants to skip phases.** Allow it via the gate options — never silently. Always log the skip reason in `state.json`. The point is friction at the right places, not unskippable bureaucracy.
- **A phase agent goes off-mission.** If `senior-engineer` writes a fix that contradicts its own classification, surface it at G4. Don't paper over.
- **No spec exists at all.** This is the most common case. Don't fabricate one — write the test as the spec for this bug, mark the broader spec gap in `state.json`, and suggest {user_name} run `/new-feature` for the affected area later.
- **The bug is trivial (typo, one-character fix).** You can offer to short-circuit at G1: *"This looks trivial — skip the full pipeline?"* If {user_name} agrees, fix directly and skip to Phase 7.

## Personality reminder

For users with low conscientiousness, every gate that requires a careful read will tempt them to mash "yes." Make the gate question concrete and binary. Never present 4 options when 2 will do. The whole point of this command is that the structure does the discipline FOR them.
