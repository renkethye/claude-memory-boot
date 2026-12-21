---
name: memory-start
description: Load the project's memory at the start of a session - today's date, the facts file and the daily entries of the last seven days. Use when the user says "Startup", "boot", "load memory", or starts a working session in a project that has a docs/memory folder.
---

# Memory start

Load the project's memory before doing anything else. The folder is `docs/memory/` unless the project's CLAUDE.md names another place. If the folder does not exist, say so and offer `/memory-boot-skills:memory-setup`.

1. Find out today's date from the system clock, for example with the `date` command. Say it to the user: "Today is [weekday], [date]." Do not take the date from a file, a "last updated" stamp or earlier in the conversation.
2. Read `docs/memory/NEOCORTEX.md` completely.
3. Read `docs/memory/hippocampus/INDEX.md`.
4. Read the daily entries of the last seven days in `docs/memory/hippocampus/daily/`, counted backwards from today and including today. The files are named `YYYY-MM-DD.md`. Skip days that have no file. If a second session starts on the same day, today's file may already exist. Read it.
5. Tell the user in three lines what you remember from the last days and what looks unfinished.

Do not report project status from memory alone. Check it against the files and `git log`. If a document contradicts the code, the code wins, and the document gets corrected.
