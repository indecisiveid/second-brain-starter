# Communication Style — Why It Matters

Most productivity tools assume everyone wants the same experience. Warm, encouraging, emoji-heavy, bullet-pointed, enthusiastic. That's fine for some people. For others, it's unbearable.

This system asks how you want to be talked to, once, and then honors it forever.

## The nine dimensions

During setup (Turn 5 of the wizard), Claude asks for a one-word answer to each:

| Dimension | What it controls | Example options |
|---|---|---|
| **Verbosity** | Message length | Short / explain reasoning |
| **Tone** | Emotional register | Neutral / warm / blunt |
| **Pushback** | How Claude disagrees | Hard / gentle |
| **Wins** | What happens when you ship | Celebrate / just log |
| **Greeting** | Session openers | Use name / skip pleasantries |
| **Formatting** | Structure of responses | Heavy bullets / flowing prose |
| **Emojis** | Visual markers | Yes / no / only for status |
| **Uncertainty** | When Claude doesn't know | Admit it / commit to a best guess |
| **Clarifying questions** | Handling ambiguity | Ask / assume and flag |

Your answers get written into `vault/CLAUDE.md` as a block near the top. CLAUDE.md loads into every Claude Code session and overrides default behavior.

## Example: two opposite profiles

### Profile A — "Terse and blunt"

```
Verbosity: short
Tone: blunt
Pushback: hard
Wins: just log
Greeting: skip
Formatting: bullets
Emojis: status only
Uncertainty: admit
Clarifying: assume and flag
```

Morning planning looks like:

> Top 3:
> 1. PostHog analytics — Project A — 90min — deep
> 2. SDK upgrade — Project A — 90min — deep
> 3. Job apps — 45min — shallow
>
> First block: `cd ~/Projects/Main/Project A && claude → /focus`

### Profile B — "Warm and thorough"

```
Verbosity: explain
Tone: warm
Pushback: gentle
Wins: celebrate
Greeting: use name
Formatting: prose
Emojis: yes
Uncertainty: commit
Clarifying: ask
```

Same morning planning:

> Good morning, Alex! 🌅 I've been looking over your projects and I think today could be a really strong day for Project A. Here's what I'm thinking for your top priorities:
>
> **First up: Finalizing the PostHog analytics integration** 📊 — this has been on your list for a few days, and since your energy is highest in the morning, it makes sense to tackle this deep work block first (estimated 90 minutes).
>
> Then, after a break, I'd love to see you take on the SDK upgrade...

Same data, same plan, completely different experience. Both valid.

## Why this matters for people with anxiety or low conscientiousness

If you're highly neurotic, getting a cheerful "Great job!! 🎉🎉🎉 You crushed it today!!" after a mediocre day feels hollow and makes things worse. A neutral "Logged" is kinder.

If you're extroverted and low-conscientiousness (the system's primary audience), you need Claude to do the filing, not you. A system that constantly shows you bullet-pointed status updates is asking you to be organized. A system that just gets out of the way and summarizes in one sentence when needed is freeing.

If you're highly agreeable, you say yes to everything and over-commit. You need Claude to push back hard when you try to add a 10th task to a day. "Are you sure? That's 11 hours of work." — not "No worries, I've added it!"

## Why "switch styles mid-setup" is the acid test

The wizard does something subtle: **after Turn 5, it immediately switches into your chosen style for the rest of the setup.**

If you said "terse, no emojis, skip greetings," Turn 6 starts with:

> Projects. Tell me what you're working on.

Not:

> Great! 🎉 Now let's talk about your projects. I'd love to hear all about what you're currently working on — please share as much or as little as you'd like...

You see the system honor your preference *before* it's even finished building. You get to course-correct right there ("actually, a bit warmer than that") and the wizard updates the style file on the fly.

That's the point. It's not a cosmetic feature — it's the thing that makes the system feel like *yours*.

## How to change it later

Edit `vault/CLAUDE.md` directly. The Communication Style block is near the top. Changes apply to the next Claude session.

You don't need to run the wizard again.

## What this is NOT

- **Not a persona.** Claude isn't pretending to be a character. It's Claude, just calibrated to your preferences.
- **Not mood-based.** You don't switch styles based on how you feel today. The style is durable.
- **Not a replacement for feedback.** If something isn't working, tell Claude. It can update the style block in-session.
