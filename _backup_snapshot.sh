#!/bin/bash
# Hourly backup snapshot. Installed by _backup_setup.sh; runs via launchd.
ROOT="/Users/aarvingeorge/Documents/Climb/Profile_Builder/tech-personal-projects"
LOG="/Users/aarvingeorge/Documents/Climb/Profile_Builder/tech-personal-projects/ai-agentic-future-maintainers/_journal/backup-courier-log.md"
cd "$ROOT" || exit 1
git add -A
if ! git diff --cached --quiet; then
  N=$(git diff --cached --name-only | wc -l | tr -d ' ')
  git commit -q -m "backup: $(date '+%Y-%m-%d %H:%M') snapshot ($N files)"
  if git push -q origin main; then
    echo "- $(date '+%Y-%m-%d %H:%M') local — pushed $N changed file(s) to GitHub (Mac auto-backup)" >> "$LOG"
    git add "$LOG" && git commit -q -m "backup: log line" && git push -q origin main
  else
    echo "- $(date '+%Y-%m-%d %H:%M') local — PUSH FAILED, snapshot saved locally only (Mac auto-backup)" >> "$LOG"
  fi
fi
