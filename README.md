# second-brain-starter

A personality-aware, low-friction second-brain system built on Obsidian + Claude Code. Designed for people who hate productivity systems but need one.

Run one command. Answer nine questions. Get a vault, slash commands, and a Claude that already knows how you work.

---

## What you get

- **An Obsidian vault** — markdown files tracking your projects, daily plans, wins, and patterns. You can browse it in Obsidian, but you'll mostly just talk to Claude about it.
- **Slash commands** — `/morning`, `/wrap`, `/weekly`, `/focus`, `/capture`, `/food`, `/vault-init`, `/vault-help` (and optional `/new-feature` for software projects). How you'll use the system day-to-day.
- **A personality-aware config** — the system adapts to how *you* work. Low-organization users get Claude-driven everything. High-organization users get detailed templates. Stressed users get aggressive win-logging. You don't fill forms — the system fills them for you.
- **A communication style block** — you tell Claude how to talk to you once (terse? warm? no emojis? push back hard?) and it honors that in every session.
- **Expert toolkits** — optional Claude plugins for document generation, marketing, frontend design, and general productivity. Installed automatically if you want them.

---

## Install

### Option 1 — One-line install (recommended)

```bash
curl -sL https://raw.githubusercontent.com/indecisiveid/second-brain-starter/main/install.sh | bash
```

Then open Claude Code in your projects folder and run `/second-brain-setup`.

### Option 2 — Manual

1. Install [Claude Code](https://claude.ai/code)
2. Download [`commands/second-brain-setup.md`](commands/second-brain-setup.md) and save it to `~/.claude/commands/second-brain-setup.md` (create the folder if it doesn't exist)
3. Open a terminal in your projects folder, run `claude`
4. Type `/second-brain-setup` and hit enter

### Option 3 — No wizard, just paste the form

If you'd rather fill out a form offline and hand it to Claude all at once, use [`docs/Second Brain Setup Guide.md`](docs/Second%20Brain%20Setup%20Guide.md) instead. Fill it out, paste the whole thing into Claude Code, and it builds everything in one shot. No slash command install needed.

---

## How the wizard works

Nine short turns, ~5 minutes total. Claude asks one thing at a time. You answer conversationally. Then Claude builds everything in one pass.

| Turn | What it asks |
|---|---|
| 0 | Orientation — ready to start? |
| 1 | Name, workspace path, key people |
| 2 | Vault location (iCloud/local/custom), Obsidian install, git — plus an explanation of the two-mode workspace architecture |
| 3 | Personality — org, social, stress (1-10 each) |
| 4 | Work style — hours, peak focus, biggest productivity killer, perfect day |
| 5 | **Communication style** — 9 dimensions that shape how Claude talks to you forever |
| 6 | Projects — free-form, Claude extracts and reads back for confirmation |
| 7 | Tools — calendar, task app, mobile capture |
| 8 | Workflows & toolkits — which slash commands and plugins to install |
| 9 | Summary + confirm + build |

The key trick: **from Turn 6 onward, Claude switches into the communication style you chose.** If you said "terse, no emojis, skip greetings," the rest of the setup happens in that style. You see it working before the system is even built.

---

## The two-mode architecture

Once installed, you'll use Claude Code in two modes:

| Mode | Where you `cd` | What you do |
|---|---|---|
| **Planning mode** | Your workspace root or `vault/` | `/morning`, `/wrap`, `/weekly`, `/capture` — anything that spans projects |
| **Focused work mode** | A specific project repo | `/focus` — deep work on one thing. Pulls context back from the vault so you don't lose the plan. |

The vault sits next to your project repos so both modes share context:

```
your-workspace/
  vault/             ← second brain (planning mode)
  project-a/         ← code repo (focused mode)
  project-b/         ← code repo (focused mode)
```

Each project repo gets its own small `CLAUDE.md` that points back to the vault. When you `cd` into a project and start Claude, it automatically knows where to find that project's current status, reminders, and today's plan.

See [`docs/architecture.md`](docs/architecture.md) for more detail.

---

## The communication style bit

Most productivity tools assume everyone wants the same experience. This one asks. Nine questions, one-word answers:

- Verbosity — short or explain?
- Tone — neutral, warm, or blunt?
- Pushback — hard or gentle?
- Wins — celebrate or just log?
- Greeting — use your name or skip it?
- Formatting — bullets or prose?
- Emojis — yes, no, or only for status?
- Uncertainty — admit it or commit to a guess?
- Clarifying questions — ask or assume and flag?

Your answers get written into the top of `vault/CLAUDE.md`, which loads into every Claude session. They override Claude's defaults. See [`docs/communication-style.md`](docs/communication-style.md) for why this matters.

---

## Requirements

- **[Claude Code](https://claude.ai/code)** installed and working
- **A folder where you keep your projects** (e.g. `~/Projects`, `~/code`, `~/work`)
- **Optional but recommended:** [Obsidian](https://obsidian.md/) for browsing the vault. On macOS, the wizard will offer to install it via `brew install --cask obsidian` if missing.
- **macOS for full features** — calendar integration (Apple Calendar / Fantastical) and Apple Reminders capture only work on Mac. Linux and Windows users still get the vault and commands, but skip the calendar/reminders parts.

---

## What actually gets installed

After you run the wizard, your machine will have:

1. **A vault** at the location you chose (iCloud-synced, local to your workspace, or custom)
2. **Slash commands** in `~/.claude/commands/` — one per workflow you selected
3. **Per-project `CLAUDE.md` files** in each of your project repos, pointing back to the vault
4. **A workspace-root `CLAUDE.md`** explaining the two-mode pattern
5. **Claude plugins** (optional) — any toolkits you selected, installed via `claude plugin install`
6. **A getting-started cheat sheet** at `vault/context/_getting-started.md` with your personalized quickstart

Nothing else touches your system. No daemons, no background processes, no hidden state.

---

## FAQ

**Do I need Obsidian?**
No, but it's the easiest way to browse and edit the vault manually. The vault is just markdown files — any editor works. The wizard will offer to install Obsidian if you don't have it.

**Do I need the plugins?**
No. All expert toolkits in Turn 8 are optional. The core system works without any of them.

**What if I'm on Linux or Windows?**
The vault and slash commands work fine. You'll skip the macOS-specific pieces (Apple Calendar, Fantastical, Apple Reminders integration). The wizard detects your OS and adjusts.

**Is my data private?**
Everything lives on your machine. The vault is a folder of markdown files. Claude Code runs locally. Nothing gets sent anywhere unless you explicitly ask Claude to (e.g., push to git, deploy somewhere).

**Can I uninstall it?**
Yes. Delete the vault folder, delete the command files from `~/.claude/commands/`, and uninstall plugins via `claude plugin uninstall`. Nothing else persists.

**Can I share it with multiple machines?**
Yes. If you chose the iCloud-synced vault option during setup, the vault syncs to Obsidian mobile automatically. For multiple Macs, keep the vault in iCloud or git and the slash commands will work on each machine once you install them in `~/.claude/commands/`.

**What if I already have a productivity system?**
The wizard asks what you currently use and offers to import existing task lists (Apple Reminders, files, or paste). It won't overwrite existing files without asking.

**What if I want to change my communication style later?**
Edit `vault/CLAUDE.md` directly. The Communication Style block is near the top. Changes apply to the next Claude session.

---

## Credits

Built by [@indecisiveid](https://github.com/indecisiveid) on top of Claude Code + Obsidian. Designed from the perspective of a solo operator with very low conscientiousness and very high extraversion — aka the exact kind of person who normally abandons productivity tools after a week.

If this helps you, star the repo. If it doesn't, open an issue and tell me why.
