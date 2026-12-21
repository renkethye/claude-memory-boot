#!/bin/bash
# memory-boot: prints today's date and the last seven days of memory entries.
# Claude Code adds this output to the model's context at session start.
# Output above 10,000 characters is cut to a preview, so this script stays
# under a budget and names the files it could not print in full.
set -u

ROOT="${CLAUDE_PROJECT_DIR:-$PWD}"
MEM_REL="${MEMORY_BOOT_DIR:-docs/memory}"
MEM="$ROOT/$MEM_REL"
BUDGET="${MEMORY_BOOT_BUDGET:-7000}"

# Stay silent in projects that have no memory folder.
[ -d "$MEM" ] || exit 0

day_minus() { # $1 = days back, prints YYYY-MM-DD on macOS and Linux
  date -v-"$1"d +%F 2>/dev/null || date -d "-$1 day" +%F 2>/dev/null
}

echo "MEMORY BOOT"
echo "Today is $(date '+%A, %Y-%m-%d'). Say this date to the user before you report anything."
echo

if [ -f "$MEM/NEOCORTEX.md" ]; then
  echo "Facts file: read $MEM_REL/NEOCORTEX.md now, before you answer."
fi
if [ -f "$MEM/hippocampus/INDEX.md" ]; then
  echo "Index of past days: $MEM_REL/hippocampus/INDEX.md (read it when you need something older than seven days)."
fi
echo

used=0
found=0
skipped=""
for i in 0 1 2 3 4 5 6; do
  d="$(day_minus "$i")"
  [ -n "$d" ] || continue
  f="$MEM/hippocampus/daily/$d.md"
  [ -f "$f" ] || continue
  found=$((found + 1))
  size=$(wc -c < "$f" | tr -d ' ')
  if [ $((used + size)) -le "$BUDGET" ]; then
    echo "--- $d ---"
    cat "$f"
    echo
    used=$((used + size))
  else
    skipped="$skipped $MEM_REL/hippocampus/daily/$d.md"
  fi
done

if [ "$found" -eq 0 ]; then
  echo "No daily entries in the last seven days."
fi
if [ -n "$skipped" ]; then
  echo "Not printed here because of the size limit. Read these files now:$skipped"
fi
echo
echo "Do not report project status from memory. Check it against the files and git log."
