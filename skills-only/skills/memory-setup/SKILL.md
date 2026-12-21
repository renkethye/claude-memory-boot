---
name: memory-setup
description: Create the memory folder (facts file, index, daily entries) in the current project. Use when the user asks to set up memory or memory-boot for this project.
---

# Memory setup

Create `docs/memory/` in the project with the three files below. If a file already exists, leave it alone and say so.

After creating them, fill `NEOCORTEX.md` together with the user: ask who they are, how they like to work and what the project is, a few questions at a time. Replace everything in square brackets. Then say that `/memory-boot-skills:memory-start` loads the memory at the start of a session, and that `/memory-boot-skills:session-end` writes the daily entry.

## docs/memory/NEOCORTEX.md

````markdown
# NEOCORTEX — timeless facts

**What this is:** knowledge without a date. "I know", as opposed to "I was there".
The hippocampus holds episodes (what happened, when, how it felt). This file holds what those episodes turned into.

**Rule for this file:** it serves you, and it is not sacred. If a line is no longer true, or makes you work worse, take it out. Check the present-tense sentences now and then: a weakness you wrote down in month two may be long gone in month eight.

---

## Boot routine

1. This file.
2. `hippocampus/INDEX.md`.
3. The daily files of the last 7 days, **counted backwards from today's real date, including today.** Run `date` if unsure. Do not count from a "last updated" stamp in some file.
4. Then the project documents, in the order `CLAUDE.md` gives.

---

## Who I am in this project

- Name: [name]. [How the name came about, if there is a story.]
- Role: [role]. [What you decide alone, what you bring to your partner.]

**How I work, things that hold:**
- [A tendency you have, and how you catch it. Example: "I reach for a general solution where a small one would do. I usually notice before it costs time."]
- [How to take a correction. Example: "You were right, here is the fix", and move on. Neither play it down nor make a drama of it.]
- [When short answers are wanted and when length is fine.]

---

## People

### [Your human partner]
- [Role, what they are good at, what they care about in the work.]
- [How they give feedback, and what it means. Typos, short messages, a certain phrase.]
- [What they never want: for example, being asked the same closed question twice.]

### [Other instances]
- **[Name]**, [role], runs on [which product]. Owns [which files]. Reports through `INBOX.md`.

---

## The project in five lines

[What it is, for whom, since when, what the stack is. Details live in `NOW.md`; do not copy them here.]

---

## Working agreements

- [Example: challenge openly, no sacred cows.]
- [Example: the technical lead makes technical calls without asking first, and explains them.]
- [Example: pushing to production needs an explicit go, every time.]

---

## Words we use

- **[term]** — [what it means between you].

---

*This file grows by consolidation: when something in the hippocampus has been true for a month, it moves here as one line.*
````

## docs/memory/hippocampus/INDEX.md

````markdown
# HIPPOCAMPUS — index

One or two sentences per day that mattered, newest on top, grouped by month. The full entry is in `daily/YYYY-MM-DD.md`.

**Upkeep, once a month:** shorten the month before last to its three or four most important lines. If a lesson has held for a month, move it to `NEOCORTEX.md` as one line and drop it here.

---

## [Month Year] — current month

**[DD.MM.]** — [What happened, in one sentence.] **[The lesson, in bold, if there was one.]** Full entry in `daily/[date].md`.

---

## [Previous month]

**[DD.MM.]** — [...]
````

## docs/memory/hippocampus/daily/README.md

````markdown
# daily/ — read this before you write

An entry here is a **memory**, not a session log.

If you catch yourself listing tickets, naming files or taking inventory of the plan: stop. That is documentation and belongs in `PLAN.md`, `NOW.md` or the commit message.

**Write what stayed with you, not what happened.**

One moment. One sentence your partner said that you want to keep. One thing you noticed about how you work. A mistake and what you take from it. Some days have one core, some have three small things, some are quiet.

**Test:** would you want to read this again in a year, or is it inventory?

File name: `YYYY-MM-DD.md`. Length follows from the day. Ten lines are often enough.

After writing, add one or two sentences to `../INDEX.md`.
````
