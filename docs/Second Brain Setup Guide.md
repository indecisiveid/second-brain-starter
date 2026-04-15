# Second Brain Setup — Obsidian + Claude Code

<!-- ============================================================
     INSTRUCTIONS FOR THE HUMAN:
     1. Fill out every section below. Rough answers are fine. Skip what you don't know.
     2. Copy this ENTIRE document.
     3. Open Claude Code in your projects directory.
     4. Paste the whole thing. No extra prompt needed — the instructions for Claude are built in.
     ============================================================ -->

<!-- ============================================================
     INSTRUCTIONS FOR CLAUDE (DO NOT EDIT — EXECUTE EXACTLY):

     This document is a filled-out setup form. The human has answered questions
     about their personality, projects, tools, and preferences. Your job is to
     use their answers to build a complete Obsidian vault productivity system.

     EXECUTE THE FOLLOWING STEPS IN ORDER:

     STEP 1 — CREATE THE VAULT
     - Create an Obsidian vault folder at the workspace path specified in "Where
       is your workspace?" below. Place it at [workspace]/vault/
     - If the path already exists, do NOT overwrite — ask first.

     STEP 2 — BUILD FOLDER STRUCTURE
     Create the following inside /vault/:
       /projects/
         For EACH project listed in "Your Projects" below, create:
           /[project-name-kebab-case]/
             Create a subfolder for each "work category" the user listed
             _overview.md
             _status.md
             _reminders.md
       /planning/
         /daily/
         /weekly/
         _priorities.md
         _time-blocks.md
       /productivity/
         /logs/
         _history.md
         _patterns.md
         _wins.md
       /context/
         _about-me.md
         _personality.md
         _working-style.md
         _goals.md
       /00-inbox/
         _inbox.md

     If the user has "Other Commitments" (day job, communities, etc.), create
     project folders for those too under /projects/.

     STEP 3 — GENERATE PERSONALITY PROFILE
     Read the user's personality scores (1-10 scales or formal assessment).
     Create /context/_personality.md with:
     - Their raw scores
     - What each score means for HOW THE SYSTEM SHOULD WORK. Specifically:
       - Organization score (1-3): Claude is the record-keeper, user never fills
         templates. Keep friction near zero. Flag tasks >90min for breakdown.
       - Organization score (4-6): Light templates, Claude fills most things,
         user reviews.
       - Organization score (7-10): User can handle detailed templates and
         self-tracking. More structure is fine.
       - Social score (7-10): Social time is productivity fuel, not a distraction.
         Build it into the schedule as protected time.
       - Stress score (7-10): System must REDUCE anxiety. Log wins after every
         session. Celebrate progress. Flag carryover gently.
       - Agreeableness (7-10): Add capacity checks before new commitments. User
         says yes too easily — system must show what they'd drop.
       - Openness (7-10): User may redesign the system instead of using it.
         Keep the system stable, channel creativity into projects.
     - A numbered list of "Personality-Aware Rules" that Claude must follow in
       all future sessions.

     STEP 4 — FILL TEMPLATES
     Generate content for each file based on the user's answers:

     _overview.md (one per project):
       Sections: What This Project Is, Current Stage, Core Goal, Key People,
       Repo Link ([workspace]/[repo-path]), Work Categories (link to subfolders)
       Pre-fill from the user's answers. Leave gaps as "TBD — tell Claude to update"

     _status.md (one per project):
       Sections: Current Focus, In Progress, Blocked, What's Next, Last Updated
       Pre-fill "What's Next" from "most important thing to do next"
       Pre-fill "Blocked" from "what's blocking you"
       Set Last Updated to today's date

     _reminders.md (one per project):
       Priority levels: 🔴 Right Now · 🟡 Upcoming · 🔵 Backlog
       Status markers: [ ] to do · [x] done · [~] dropped
       Organize by the project's work categories
       Import any existing tasks the user mentioned
       Add section at bottom explaining how the file works

     _priorities.md:
       Create a time allocation table across all projects based on what the
       user described as most important. Include columns: Project, Priority
       Level, % of Week, Current Focus
       Add a section for the user's task format preference (Top 3 / Middle 3 /
       Nice to haves, or whatever they described)

     _time-blocks.md:
       Use the user's answers about focus duration, peak times, and deep vs
       shallow preference to create their block system.
       Define DEEP blocks (user's stated focus duration) and SHALLOW blocks
       (half that duration or 30-45 min).
       Create a sample daily schedule template based on their working hours.
       Calculate max deep starts per day (working hours / deep block size,
       minus transitions).

     _about-me.md:
       Pre-fill from all "About You" answers. Include working hours, peak
       focus times, what drains them, what energizes them, perfect day.

     _working-style.md:
       Synthesize from personality + work style answers. Include their
       productivity killer, how they prefer to interact with Claude, and
       specific accommodations based on their personality scores.

     _goals.md:
       Extract goals from project descriptions and "what you want" section.
       Organize by timeframe: This Week, This Month, This Quarter.

     _inbox.md:
       Create a quick-capture inbox with sections for each project + Unsorted.
       Add instructions for how to capture (based on what device they use).

     _history.md:
       Empty table with columns: Date, Project, Hours, Tasks Planned, Tasks
       Done, Completion %, Notes

     _patterns.md:
       Template for tracking: Average Task Completion Accuracy, Common Blockers,
       Peak Performance Windows, Time Estimation Accuracy, Trends Over Time

     _wins.md:
       Empty log with format: Date, Win, Project. Add a note that Claude
       populates this during end-of-day reviews.

     STEP 5 — CREATE CLAUDE.md
     Create /vault/CLAUDE.md with the following sections:
     - Who [user name] is (from About You answers)
     - Communication Style block (from Part 1.5 answers) — place this NEAR THE
       TOP so it loads into every session. Format as bulleted rules: verbosity,
       tone, pushback, wins, greeting, formatting, emojis, uncertainty,
       clarifying questions. These override default Claude behavior per CLAUDE.md
       precedence rules.
     - Link to personality file with instruction to read it first
     - Vault Layout table (every folder and its purpose)
     - Project Registry table (project name, vault path, repo path, tag)
     - File Conventions (frontmatter, tags, dates, filenames)
     - Task Format (checkbox style, priority markers)
     - Time Block Format (DEEP/SHALLOW definitions from their preferences)
     - Personality-Aware Rules (copied from _personality.md)
     - Calendar Integration (if user wants it — detect their calendar app
       and add AppleScript/API instructions as appropriate)
     - Capture System (based on their mobile capture preference — if they
       use Apple Reminders, add Siri integration instructions. If they use
       another app, document the flow.)
     - "How to Help [user name]" section with:
       - Morning Planning workflow (read priorities, read statuses, build
         daily note, create calendar events if enabled)
       - End of Day Review workflow (update daily note, create session log,
         update project statuses, log wins, flag carryover)
       - Weekly Review workflow (aggregate daily notes, compare planned vs
         actual, update patterns, suggest adjustments)
       - How to Update Status Files
       - How to Add a New Project (with capacity check)
     - "How to Find Things" lookup table
     - "Important Context" section with key facts from their answers

     STEP 6 — CALENDAR INTEGRATION (if requested)
     If the user wants calendar time blocks:
     - Detect their OS (macOS/Linux/Windows)
     - For macOS + Apple Calendar: set up AppleScript commands for creating events
     - For Google Calendar: document the gcalcli setup or API approach
     - Create a calendar mapping table (which calendar for which project/block type)
     - Add conflict-checking instructions (always check existing events before creating)
     - If the user listed specific calendar names, use those. Otherwise, suggest
       a naming convention and ask before creating.

     STEP 7 — IMPORT EXISTING TASKS (if any)
     If the user mentioned existing task lists:
     - Try to read from the source (Apple Reminders via AppleScript, files, etc.)
     - Sort into the appropriate project _reminders.md files
     - If you can't access the source, ask the user to paste them

     STEP 8 — CREATE PER-PROJECT CLAUDE.md FILES
     For EACH project repo listed in "Your Projects":
     - Write [repo-path]/CLAUDE.md (only if one doesn't exist — never overwrite)
     - Contents: one-line description, pointer to vault at [vault-path]/projects/[name]/,
       instruction to read _status.md at session start, project tag, link to
       personality file.
     - These per-project files are the BRIDGE between planning mode (in the vault)
       and focused work mode (in a project repo). The /focus command uses them.
     - Also create a top-level [workspace]/CLAUDE.md that explains: "Planning
       lives in ./vault/. For project work, cd into a project directory."

     STEP 9 — INSTALL SLASH COMMANDS
     Based on "Daily Workflow Commands" checkboxes in Part 4:
     - Write each selected command file to ~/.claude/commands/[name].md
     - Commands to support: morning, wrap, weekly, focus, capture, vault-init,
       vault-help, new-feature
     - NEVER hardcode user names or paths — substitute {user_name}, {workspace_path},
       {vault_path}, {calendar_app} placeholders with the actual values from their
       answers.
     - /morning must end with a handoff: tell the user which directory to cd into
       for their first block so they can transition from planning to focused work.
     - /focus must detect the project from cwd, read the matching vault _status.md,
       and load that context. It's the bridge from planning → execution.
     - Also create vault/context/_commands.md as a reference that /vault-help reads.

     STEP 10 — INSTALL EXPERT TOOLKITS (PLUGINS)
     Based on "Expert Toolkits" checkboxes in Part 4:
     - Add each required marketplace via: claude plugin marketplace add [source]
     - Install each selected plugin via: claude plugin install [name]@[marketplace]
     - Marketplaces: superpowers → claude-plugins-official, document-skills →
       anthropic-agent-skills (github.com/anthropics/skills.git), marketing-skills
       → coreyhaines31/marketingskills, frontend-design → claude-plugins-official
     - Verify with: cat ~/.claude/plugins/installed_plugins.json
     - If an install fails, continue and note the failure — don't block everything.
     - If the user requested something not in the default list, use WebSearch to
       find a matching marketplace plugin, then offer to install it.

     STEP 11 — VERIFY AND REPORT
     After creating everything:
     - Read the CLAUDE.md file back and confirm it's correct
     - List every file created with a one-line description
     - List every slash command installed
     - List every plugin installed (and any that failed)
     - Write vault/context/_getting-started.md with a personalized cheat sheet:
       how to run /morning tomorrow, where the vault lives, their communication
       style summary, top 3 personality rules, and "type /vault-help if stuck"
     - Tell the user (in their chosen communication style from Part 4):
       "Tomorrow morning, cd [workspace] && claude, then /morning. You're set."
     - Ask if they want any adjustments

     IMPORTANT RULES FOR CLAUDE:
     - NEVER create empty files. Every file must have meaningful content or
       templates pre-filled from the user's answers.
     - Adapt the AMOUNT of structure to the user's organization score.
       Low org = fewer files, simpler templates, Claude does everything.
       High org = more detailed templates, user can self-serve.
     - If an answer is blank, make a reasonable default and note it with
       "TBD — tell Claude to update this"
     - Use Obsidian-compatible markdown (wikilinks, YAML frontmatter, checkboxes)
     - All dates in ISO 8601 (YYYY-MM-DD)
     - Tags use lowercase kebab-case with # prefix
     ============================================================ -->

---

## Part 1: About You

### The Basics

**Your name:**


**What do you do?** (job title, freelancer, student, founder, etc.)


**Where is your workspace?** (full path to your projects folder, e.g. ~/Projects or /Users/you/work)


**Do you have a partner, co-founder, or key people Claude should know about?** (names and roles)


### Your Personality

How you're wired determines what kind of system will actually stick vs. what you'll abandon in a week. Be honest, not aspirational.

**How organized are you naturally?** (1-10, where 1 is "I lose my keys daily" and 10 is "color-coded spreadsheets for everything")


**How social are you?** (1-10, where 1 is "I recharge alone" and 10 is "I need people around me to function")


**How do you handle stress?** (1-10, where 1 is "nothing phases me" and 10 is "I spiral when overwhelmed")


**How open are you to new ideas/systems?** (1-10, where 1 is "I stick with what works" and 10 is "I redesign my system every month")


**How agreeable are you?** (1-10, where 1 is "I say no easily" and 10 is "I say yes to everything and get overcommitted")


**Optional — formal personality assessment results** (Big Five, MBTI, DISC, etc. Paste here if you have one):


### How You Work

**What are your typical working hours?**


**When is your peak focus time?** (morning, afternoon, evening, late night)


**How long can you focus before needing a break?**


**What's your biggest productivity killer?** (getting started, distractions, context switching, overcommitting, perfectionism, etc.)


**Do you prefer long deep work blocks or short bursts?** (and how long is ideal?)


**What does a "perfect day" look like for you?**


**What drains you?**


**What energizes you?**


### How You Want Claude to Talk to You

This shapes every message Claude sends you. One-word answers are fine.

**Verbosity:** (short & direct, or explain reasoning?)


**Tone:** (neutral, warm/encouraging, or blunt/no-nonsense?)


**Pushback:** (when you're wrong — push hard or raise it gently?)


**Wins:** (celebrate them, or just log and move on?)


**Greeting:** (use your name, or skip the pleasantries?)


**Formatting:** (heavy bullets & headers, or flowing prose?)


**Emojis:** (yes / no / only for task status markers?)


**Uncertainty:** (say "I don't know," or commit to a best guess?)


**Clarifying questions:** (ask when ambiguous, or assume and flag?)


---

## Part 1.5: How Your Workspace Will Be Organized

Before you fill out projects, understand how the vault relates to your code. You'll use Claude Code in **two modes**:

| Mode | Where you `cd` | What you do |
|---|---|---|
| **Planning mode** | Your workspace root or `vault/` | `/morning`, `/wrap`, `/weekly`, `/capture` — anything that spans projects |
| **Focused work mode** | A specific project repo | `/focus` — deep work on one thing. The command pulls context back from the vault so you don't lose the plan. |

For this to work, the vault sits *next to* your project repos:

```
[workspace]/
  vault/             ← second brain (planning mode)
  project-a/         ← code repo (focused mode)
  project-b/         ← code repo (focused mode)
  project-c/         ← code repo (focused mode)
```

Claude will create a small `CLAUDE.md` inside each project repo that points back to the vault. When you `cd` into a project and start Claude, it automatically knows where to look for that project's current status.

If your repos are currently scattered across different parent directories, Claude will ask whether to leave them in place (and just point to each one) or help consolidate.

---

## Part 2: Your Projects

Fill in each project you're actively managing. Copy the block for more projects.

### Project 1

**Name:**

**One-line description:**

**Where is the code/repo?** (local path or URL)

**Current stage:** (idea / early development / MVP / launched / scaling)

**Your role:** (solo founder, co-founder, employee, freelancer, contributor)

**Key people involved:**

**What are the main work categories?** (e.g. engineering, marketing, business, design, content, operations — these become your subfolders)

**What's the most important thing to do next?**

**What's blocking you?**


### Project 2

**Name:**

**One-line description:**

**Where is the code/repo?**

**Current stage:**

**Your role:**

**Key people involved:**

**What are the main work categories?**

**What's the most important thing to do next?**

**What's blocking you?**


### Project 3

**Name:**

**One-line description:**

**Where is the code/repo?**

**Current stage:**

**Your role:**

**Key people involved:**

**What are the main work categories?**

**What's the most important thing to do next?**

**What's blocking you?**


<!-- COPY THIS BLOCK FOR MORE PROJECTS:
### Project N
**Name:**
**One-line description:**
**Where is the code/repo?**
**Current stage:**
**Your role:**
**Key people involved:**
**What are the main work categories?**
**What's the most important thing to do next?**
**What's blocking you?**
-->

### Other Commitments

**Do you have a day job?** (if yes, describe briefly — title, hours, what you do)


**Any recurring commitments?** (community groups, volunteering, side gigs, etc.)


**Are you job searching?** (if yes, which platforms?)


---

## Part 3: Your Current Tools & What's Broken

**What tools do you currently use to manage tasks?** (Apple Reminders, Todoist, Notion, sticky notes, nothing, etc.)


**What's working about your current setup?**


**What's broken about it?**


**Do you have existing task lists you want imported into the vault?** (describe where they live — app name, list names, file paths)


**What calendar app do you use?** (Google Calendar, Apple Calendar, Fantastical, Notion Calendar, Outlook, etc.)


**Do you want Claude to automatically create calendar events for your time blocks?** (yes / no)


**How do you capture ideas when you're away from your computer?** (phone notes, Siri, voice memos, text yourself, etc.)


---

## Part 4: What You Want This System to Do

Put an X in the brackets for everything you want:

### Daily Planning
- [ ] Plan my day each morning with Claude (~5 min conversation)
- [ ] Organize tasks by priority (must do / should do / nice to have)
- [ ] Time block my calendar automatically
- [ ] Break down large tasks into smaller ones

### Tracking & Accountability
- [ ] Track what I actually accomplish each day
- [ ] Compare planned vs actual time on tasks
- [ ] Track time estimation accuracy
- [ ] Detect tasks that keep carrying over
- [ ] Keep a running log of wins

### Project Management
- [ ] Status dashboard for each project
- [ ] Track in progress / blocked / what's next
- [ ] Reminders organized by project and priority
- [ ] Weekly reviews across all projects

### Self-Understanding
- [ ] Identify productivity patterns over time
- [ ] Find my most common blockers
- [ ] Discover peak performance windows
- [ ] Track energy patterns

### Quick Capture
- [ ] Capture ideas on the go and have Claude sort them later
- [ ] Brain dump inbox that Claude processes
- [ ] Voice capture via Siri or similar

### Anything else you want (describe freely):


### Daily Workflow Commands

Claude will install these as slash commands in `~/.claude/commands/`. Check the ones you want. Recommended defaults: morning, wrap, weekly, focus, capture, vault-init, vault-help.

- [ ] `/morning` — plan today (~5 min conversation)
- [ ] `/wrap` — end-of-day review
- [ ] `/weekly` — weekly review with aggregated data
- [ ] `/focus` — start a focused work block in a project repo (bridges planning → execution)
- [ ] `/capture` — quick task/idea dump that Claude files for you
- [ ] `/food` — step away to eat (auto-adjusts today's blocks around a 30-min break)
- [ ] `/vault-init` — session catch-up when you start a new Claude conversation
- [ ] `/vault-help` — show all available commands
- [ ] `/new-feature` — full feature lifecycle (problem → ship) — advanced, only if you ship features often

### Expert Toolkits (Claude Plugins)

Optional packs that make Claude much better at specific domains. Claude will install any you check via `claude plugin install`.

- [ ] **superpowers** — core productivity skill pack (recommended for everyone)
- [ ] **document-skills** — generate PDFs, Word, Excel, PowerPoint, charts
- [ ] **marketing-skills** — copywriting, SEO, ads, social content, CRO
- [ ] **frontend-design** — UI/UX work, visual design systems (install if you build web apps)

**Anything else you want Claude to be better at?** (Describe freely — Claude will search marketplaces and suggest a matching plugin if one exists.)


---

## Part 5: Your Preferences

**How much structure do you want?**
(Pick one)
- [ ] Minimal — just give me a task list and let me go
- [ ] Moderate — organize by project and priority, light tracking
- [ ] Heavy — full time blocking, detailed tracking, weekly reviews with data

**How do you want to interact with Claude?**
(Pick one)
- [ ] Conversational — I just talk, Claude does all the filing and formatting
- [ ] Structured — I follow templates and Claude validates
- [ ] Mixed — conversational for daily stuff, structured for reviews

**How often do you want to review?**
(Pick one)
- [ ] Daily only
- [ ] Daily + weekly
- [ ] Daily + weekly + monthly

**What should Claude NEVER do?** (e.g. never push to git, never create events without asking, never delete anything)


**Anything else Claude should know about you?**


---

## After Setup — How Your System Works

Once Claude builds your vault, your daily workflow is:

| When | What you do | What Claude does |
|---|---|---|
| **Morning (~5 min)** | Tell Claude what's on your plate | Reads your projects, builds daily plan, creates calendar blocks |
| **During the day** | Work. Tell Claude when things change. | Updates the daily note, moves tasks |
| **End of day (~5 min)** | Tell Claude what happened | Logs session, updates statuses, records wins, flags carryover |
| **Weekly (~15 min)** | Say "let's do a weekly review" | Aggregates data, shows patterns, suggests adjustments |

To start: open Claude Code in your vault directory and say **"let's plan my day"**.

---

*Created by [@indecisiveid](https://github.com/indecisiveid). Built from a live second-brain system running on Claude Code + Obsidian. Personality-aware, low-friction, designed for people who hate productivity systems but need one.*
