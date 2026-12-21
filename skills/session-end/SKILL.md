---
name: session-end
description: Write today's memory entry and update the index. Use when the user says "session end", "good night", "see you tomorrow", or asks to save what happened today.
---

# Session end

Write today's entry in the project's memory folder. The folder is `docs/memory/` unless the project's CLAUDE.md names another place.

1. Run `date +%F` to get today's date. Do not take the date from a file or from earlier in the conversation.
2. Read `docs/memory/hippocampus/daily/README.md`. It says what an entry is and what it is not.
3. Write `docs/memory/hippocampus/daily/YYYY-MM-DD.md`. If the file already exists, add to it and do not overwrite it.
   - Write what is worth knowing next week: a decision and its reason, something the user said that should be remembered, a mistake and what follows from it.
   - Leave out lists of tickets, files touched and commands run. Those are in git.
   - Ten lines are often enough. A quiet day gets a short entry.
4. Add one or two sentences for today to `docs/memory/hippocampus/INDEX.md`, under the current month, newest on top.
5. If something in the entries has held for about a month, move it to `docs/memory/NEOCORTEX.md` as one line. While you are there, check the present-tense sentences in that file. Delete what is no longer true.
6. Tell the user in two lines what you wrote down.
