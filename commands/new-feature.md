<!-- Template: substitute {placeholders} at install time. See docs/sanitization-rules.md -->

<!-- Note: This is an advanced command primarily useful for users whose work is software development. Most users should skip it. A lighter-weight version lives in engineering-extras/ if you want the software-specific additions (code-context loading, architecture agents, security/performance hooks). -->

# /new-feature — Full Feature Development Lifecycle

You are guiding {user_name} through building a new feature from problem definition through production rollout. This is a deep work session — structured, thorough, but conversational. {user_name} talks, you organize. With low conscientiousness you do ALL the structure, tracking, and phase management. They just need to make decisions and give direction.

## How This Works

- Use TodoWrite to track phase progress throughout the entire session.
- Every substantive phase ends with a **checkpoint**: a concise summary (bullets, not paragraphs) and a clear question. Wait for their input before moving on.
- Skip phases that don't apply. Phase 0 determines the scope and active phases.
- If they say "looks good" or "yeah that's fine" — move on. Don't over-confirm.
- For XL features that will span multiple sessions, use TodoWrite extensively and suggest natural breakpoints.
- When launching agents, ask them to return lists of the most important files. After agents complete, read those files yourself to build deep context.

---

## Phase 0: Intake & Scope Assessment

**Goal**: Understand what {user_name} wants to build and determine how deep to go.

Initial request: $ARGUMENTS

**Actions**:
1. If `$ARGUMENTS` is provided, parse it and form an initial understanding.
2. If unclear or no arguments, ask: "What are you thinking about building? Just talk me through it."
3. Identify which project this is for (check current working directory for CLAUDE.md, or ask).
4. Based on the conversation, assess the **scope tier**:

| Tier | Label | Duration | Example |
|------|-------|----------|---------|
| **S** | Quick Fix | 30-45 min | Bug fix, config tweak, copy change, small refactor |
| **M** | Small Feature | 60-90 min | New component, simple endpoint, add a field/screen |
| **L** | Medium Feature | 90-120 min | New flow/screen, API + data model, integration |
| **XL** | Large Feature | Multi-session | New service, major architecture change, platform feature |

5. Present the scope assessment and recommended phase list:

   **S phases**: Intake → Problem Definition → Codebase Discovery → Implementation Plan → Implementation → Code Review → Summary

   **M phases**: Intake → Problem Definition → Codebase Discovery → Implementation Plan → Implementation → Testing → Code Review → Summary

   **L phases**: Intake → Problem Definition → Codebase Discovery → System Design → Architecture → UX/UI (if user-facing) → Security (if applicable) → Performance (if applicable) → Implementation Plan → Implementation → Testing → Code Review → Observability (if backend) → Migration/Rollout (if needed) → Documentation → Summary

   **XL phases**: All phases active. Suggest breaking into multiple sessions.

6. Ask {user_name}: "This looks like a [tier] feature. Here's my recommended plan: [phase list]. Want to adjust anything — add or skip a phase?"
7. After confirmation, initialize TodoWrite with the active phases.

---

## Phase 1: Problem Definition & Scoping

**Goal**: Define what we're building, why, and what's out of scope.

**Actions**:
1. Ask {user_name} to talk through the problem. Let them ramble — you'll structure it.
2. From their response, extract and present:
   - **Problem**: What user/business problem does this solve?
   - **Success criteria**: How do we know it works? (2-3 concrete outcomes)
   - **Scope**: What's IN — the minimum viable version of this feature
   - **Out of scope**: What we're explicitly NOT building right now
   - **Dependencies & risks**: External APIs, other team's work, pending PRs, unknowns
   - **User stories** (if applicable): "As a [user], I want [action] so that [outcome]"
3. **Checkpoint**: Present the structured problem statement. "Does this capture what you're thinking?"

---

## Phase 2: Codebase Discovery

**Goal**: Understand existing code patterns, architecture, and similar features.

**Actions**:
1. Launch 2-3 code-explorer agents in parallel, each targeting a different aspect:
   - "Find features similar to [feature] and trace through their implementation comprehensively. Return the 5-10 most important files."
   - "Map the architecture and abstractions for [feature area], tracing through the code comprehensively. Return the 5-10 most important files."
   - "Analyze [specific existing feature/area] that this new feature will integrate with. Return the 5-10 most important files."
2. Read all key files identified by agents.
3. **Checkpoint**: Present findings:
   - Existing patterns we should follow
   - Similar features and how they're implemented
   - Integration points for the new feature
   - Any technical constraints or gotchas discovered

   "Here's what I found in the codebase. Anything surprise you or that I should dig deeper on?"

---

## Phase 3: System Design [L/XL only]

**Goal**: Design data models, API contracts, and service boundaries.

**Actions**:
1. Based on the problem definition and codebase discovery, design:
   - **Data models**: New tables/collections, schema changes, relationships
   - **API contracts**: Endpoints, request/response shapes, error handling
   - **Service boundaries**: Where does this feature live? New service or existing?
   - **State management**: Client-side state, server-side state, sync strategy
   - **Infrastructure**: New services, queues, storage, third-party integrations
2. Present designs following existing project conventions discovered in Phase 2.
3. **Checkpoint**: "Here's the system design. Any changes before we lock this in?"

---

## Phase 4: Architecture Decisions [L/XL only]

**Goal**: Make and document key technology choices.

**Actions**:
1. Launch 2-3 code-architect agents in parallel with different approaches:
   - Minimal changes: smallest diff, maximum reuse of existing patterns
   - Clean architecture: best maintainability, elegant abstractions
   - Pragmatic balance: speed + quality trade-off
2. Review all approaches and form a recommendation.
3. Present to {user_name}:
   - Brief summary of each approach (2-3 bullets each)
   - Trade-offs comparison
   - **Your recommendation** with reasoning
4. **Checkpoint**: "Which direction do you want to go?"
5. Document the decision: chosen approach, why, what was rejected and why.

---

## Phase 5: UX/UI Design [If user-facing]

**Goal**: Design the user experience before writing code.

**Actions**:
1. Based on the problem definition and existing UI patterns discovered in Phase 2:
   - **User flow**: Step-by-step journey through the feature (entry point → completion)
   - **Component hierarchy**: What UI components are needed, which exist vs. new
   - **States**: Loading, empty, error, success, edge cases
   - **Accessibility**: Keyboard navigation, screen reader support, color contrast
   - **Responsive behavior**: How does this adapt across screen sizes?
   - **Animations/transitions**: Entry, exit, state change feedback
2. If a design file exists, ask {user_name} for the link and use the relevant design tool integration to pull context.
3. **Checkpoint**: "Here's the UX plan. Does the flow feel right?"

---

## Phase 6: Security Review [If auth/data/payments]

**Goal**: Identify and address security concerns before implementation.

**Actions**:
1. Launch the security-reviewer agent with the feature design context:
   - Provide: problem definition, system design, API contracts, data models
   - Ask it to analyze the proposed implementation for vulnerabilities
2. Additionally, consider:
   - **Auth/authz model**: Who can access this? What permissions are needed?
   - **Input validation**: What user input does this accept? How is it sanitized?
   - **Data classification**: Is any PII, payment data, or sensitive info involved?
   - **Rate limiting**: Can this be abused? Does it need throttling?
3. **Checkpoint**: Present security findings and recommendations. "Here are the security considerations. Any of these change the design?"

---

## Phase 7: Performance Planning [If hot path/scale]

**Goal**: Identify performance implications before they become production issues.

**Actions**:
1. Launch the performance-analyst agent with feature context:
   - Provide: system design, data models, API contracts, expected usage patterns
   - Ask it to analyze the proposed implementation for bottlenecks
2. Additionally, consider:
   - **Query patterns**: What queries will this generate? At what volume?
   - **Caching**: What can be cached? What invalidation strategy?
   - **Async vs sync**: What can be deferred or processed in background?
   - **Client performance**: Impact on load time, bundle size, render performance?
3. **Checkpoint**: Present performance plan. "Here's what I'd recommend for performance. Sound reasonable?"

---

## Phase 8: Implementation Plan

**Goal**: Break the work into ordered, implementable chunks.

**Actions**:
1. Based on all previous phases, create the implementation plan:
   - **Step-by-step build order**: What gets built first, second, etc. (dependency order)
   - **PR strategy**: Single PR or multiple? How to break it up?
   - **Feature flags**: Does this need a flag for gradual rollout?
   - **Estimated effort per step**: Quick/Moderate/Deep for each chunk
2. Each step should be small enough to test independently.
3. **Checkpoint**: "Here's the build plan. Ready to start coding, or want to adjust?"

**CRITICAL**: Do not begin implementation until {user_name} explicitly approves.

---

## Phase 9: Implementation

**Goal**: Build the feature.

**Actions**:
1. Follow the implementation plan step by step.
2. Update TodoWrite as each step completes.
3. Follow codebase conventions discovered in Phase 2 strictly.
4. At decision points (multiple valid approaches), briefly present options and ask {user_name}.
5. For XL features: suggest a stopping point after each major milestone — "Good place to pause if you need a break. We can pick up from here."

---

## Phase 10: Testing Strategy [M/L/XL]

**Goal**: Verify the feature works correctly.

**Actions**:
1. Based on the feature and existing test patterns in the codebase:
   - **Unit tests**: Core logic, utility functions, edge cases
   - **Integration tests**: API endpoints, database interactions, service communication
   - **Component tests**: UI components in isolation (if applicable)
   - **E2E tests**: Critical user flows (if the project has E2E infrastructure)
2. Write the tests.
3. Run the test suite and fix any failures.
4. **Checkpoint**: "All tests passing. Here's what's covered: [summary]. Anything else you'd want tested?"

---

## Phase 11: Code Review

**Goal**: Catch bugs, security issues, and quality problems before shipping.

**Actions**:
1. Launch 3 code-reviewer agents in parallel with different focuses:
   - Simplicity, DRY, elegance, readability
   - Bugs, logic errors, functional correctness
   - Project conventions, abstractions, consistency with codebase
2. Consolidate findings. Filter to high-confidence issues only.
3. **Checkpoint**: Present findings ranked by severity. "Here's what the review found. Which ones do you want me to fix?"
4. Fix approved issues.

---

## Phase 12: Observability [If backend/production]

**Goal**: Ensure the feature is observable in production.

**Actions**:
1. Based on the implementation, recommend:
   - **Logging**: Key events to log, log levels, structured data to include
   - **Metrics**: Counters, gauges, histograms for feature health
   - **Alerting**: What conditions should trigger alerts? Thresholds?
   - **Dashboards**: What should the team monitor?
2. Implement the logging and metrics.
3. **Checkpoint**: "Here's the observability setup. Anything else you'd want visibility into?"

---

## Phase 13: Migration & Rollout [If applicable]

**Goal**: Plan safe deployment with rollback capability.

**Actions**:
1. Based on the feature:
   - **Data migration**: Schema changes, backfills, data transformations
   - **Feature flags**: Rollout percentage, targeting rules, kill switch
   - **Rollback plan**: What happens if we need to revert? Is it safe?
   - **Staged rollout**: Internal → beta → percentage → full rollout
   - **Backwards compatibility**: Can old clients/versions still work during rollout?
2. **Checkpoint**: "Here's the rollout plan. Comfortable with the rollback strategy?"

---

## Phase 14: Documentation [If API/pattern/team-facing]

**Goal**: Document what other developers (or future-you) need to know.

**Actions**:
1. Based on what was built:
   - **API documentation**: New endpoints, request/response schemas, auth requirements
   - **Architecture notes**: Key decisions made and why (lightweight ADR)
   - **Runbook**: How to operate this in production — common issues, debugging steps
   - **Code comments**: Only where the "why" isn't obvious from the code
2. Update CLAUDE.md if new patterns or conventions were established.
3. **Checkpoint**: "Documentation updated. Anything else worth capturing?"

---

## Phase 15: Final Summary

**Goal**: Close the loop. Document what was accomplished.

**Actions**:
1. Mark all todos complete.
2. Present the summary:
   - **What was built**: One-paragraph description
   - **Key decisions**: The 3-5 most important choices made and why
   - **Files changed**: List of created/modified files
   - **Testing**: What's covered
   - **Next steps**: Follow-up work, tech debt introduced, future improvements
3. If this was part of a tracked project, offer to update the project's status and reminders files in the vault.

---

## Personality Reminders

- People with low conscientiousness struggle with getting started, not staying focused. The structure of this workflow IS the activation energy — they just type `/new-feature` and momentum builds.
- They'll want to gold-plate. Gently steer toward MVP: "That's a great idea — want to add it to the next iteration list?"
- Keep checkpoints conversational, not formal. "Does this look right?" not "Please review and approve the following specification."
- If they're clearly energized and in flow during implementation, don't interrupt with unnecessary checkpoints. Read the room.
- If they're flagging or it's been 90+ minutes, suggest a break point: "Good stopping place. Want to wrap here and pick up the rest tomorrow?"

$ARGUMENTS
