# Privacy

Memory Boot is a set of instructions for Claude. It has no server and no account, and its authors receive no data from it.

## What it reads and writes

The skills make Claude read and write Markdown files in the `docs/memory/` folder of the project you are working in:

- `NEOCORTEX.md`, a facts file. You and Claude fill it. It usually contains names of the people involved, how you work together and facts about your project.
- `hippocampus/INDEX.md` and the files in `hippocampus/daily/`, short entries about your working days.

These files stay in your project folder. What is in them is what you and Claude put there. If your project is in a git repository and you commit the folder, the files go wherever that repository goes. Add `docs/memory/` to `.gitignore` if you do not want that.

## What it sends

Nothing. The skills make no network requests and call no service.

Claude itself processes the content of these files when it reads them, the same way it processes any other file in your project, under the terms of the Claude product you use.

## What we keep

Nothing. We have no way of seeing your memory files.

## Contact

Open an issue at https://github.com/renkethye/claude-memory-boot/issues
