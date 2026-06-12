#!/bin/bash
# One-time setup for automatic hourly backups of the AI Agentic Future Maintainers
# practice to GitHub. Run this once in Terminal:
#   bash "$HOME/Documents/Climb/Profile_Builder/tech-personal-projects/_backup_setup.sh"
#
# What it does, in order:
#   1. Removes the old jammed .git folder inside ai-agentic-future-maintainers/ (leftover locks)
#   2. Creates a git repo at the root of tech-personal-projects/ that tracks ONLY:
#      the operating manual, the starter template, the backup scripts, and the
#      maintainers directory. Project folders (space-voyage-tracker etc.) are ignored.
#   3. Takes the first snapshot and pushes it to github.com/AarvinGeorge/ai-agentic-future-maintainers
#   4. Installs a background job (launchd) that snapshots + pushes every 9 hours,
#      plus once at every login/startup (so pre-shutdown work is captured at next boot)
#
# Safe to re-run: every step checks before acting.

set -e
ROOT="$(cd "$(dirname "$0")" && pwd)"
REPO_URL="https://github.com/AarvinGeorge/ai-agentic-future-maintainers.git"
SNAP="$ROOT/_backup_snapshot.sh"
PLIST="$HOME/Library/LaunchAgents/com.aarvin.maintainers-backup.plist"
LOG="$ROOT/ai-agentic-future-maintainers/_journal/backup-courier-log.md"

echo "==> Working in: $ROOT"

# 1. Remove the jammed inner .git (the stuck lock files from the sandbox attempt)
if [ -d "$ROOT/ai-agentic-future-maintainers/.git" ]; then
  rm -rf "$ROOT/ai-agentic-future-maintainers/.git"
  echo "==> Removed old jammed .git inside ai-agentic-future-maintainers/"
fi

# 2. Whitelist gitignore: track only the practice, skip all project folders
cat > "$ROOT/.gitignore" <<'EOF'
/*
!/.gitignore
!/README.md
!/_cowork_operating_manual.md
!/_starter_template.md
!/_backup_setup.sh
!/_backup_snapshot.sh
!/ai-agentic-future-maintainers/
.DS_Store
EOF
echo "==> Wrote whitelist .gitignore"

# 3. Init repo at the root (only if not already one)
if [ ! -d "$ROOT/.git" ]; then
  git -C "$ROOT" init -q
  echo "==> Initialized git repo at root"
fi
git -C "$ROOT" config user.name  "Aarvin George"
git -C "$ROOT" config user.email "tomgrg8@gmail.com"

# 4. Connect the remote (idempotent)
if git -C "$ROOT" remote get-url origin >/dev/null 2>&1; then
  git -C "$ROOT" remote set-url origin "$REPO_URL"
else
  git -C "$ROOT" remote add origin "$REPO_URL"
fi

# 5. First snapshot + push
git -C "$ROOT" add -A
if ! git -C "$ROOT" diff --cached --quiet; then
  git -C "$ROOT" commit -q -m "backup: $(date '+%Y-%m-%d %H:%M') initial snapshot"
  echo "==> First snapshot committed"
fi
git -C "$ROOT" branch -M main
echo "==> Pushing to GitHub (a browser or keychain prompt may appear the first time)..."
git -C "$ROOT" push -u origin main
echo "==> Pushed. Check github.com/AarvinGeorge/ai-agentic-future-maintainers"

# 6. Write the hourly snapshot script
cat > "$SNAP" <<EOF
#!/bin/bash
# Backup snapshot (fires every 9 hours). Installed by _backup_setup.sh; runs via launchd.
ROOT="$ROOT"
LOG="$LOG"
cd "\$ROOT" || exit 1
git add -A
if ! git diff --cached --quiet; then
  N=\$(git diff --cached --name-only | wc -l | tr -d ' ')
  git commit -q -m "backup: \$(date '+%Y-%m-%d %H:%M') snapshot (\$N files)"
  if git push -q origin main; then
    echo "- \$(date '+%Y-%m-%d %H:%M') local — pushed \$N changed file(s) to GitHub (Mac auto-backup)" >> "\$LOG"
    git add "\$LOG" && git commit -q -m "backup: log line" && git push -q origin main
  else
    echo "- \$(date '+%Y-%m-%d %H:%M') local — PUSH FAILED, snapshot saved locally only (Mac auto-backup)" >> "\$LOG"
  fi
fi
EOF
chmod +x "$SNAP"
echo "==> Wrote snapshot script (9-hour cadence)"

# 7. Install the hourly launchd job
mkdir -p "$HOME/Library/LaunchAgents"
cat > "$PLIST" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>Label</key><string>com.aarvin.maintainers-backup</string>
  <key>ProgramArguments</key><array>
    <string>/bin/bash</string>
    <string>$SNAP</string>
  </array>
  <key>StartInterval</key><integer>32400</integer>
  <key>RunAtLoad</key><true/>
</dict></plist>
EOF
launchctl unload "$PLIST" 2>/dev/null || true
launchctl load "$PLIST"
echo "==> Auto-backup installed and running (every 9 hours)"
echo ""
echo "ALL DONE. Backups now happen automatically every 9 hours while your Mac is awake."
echo "To uninstall later: launchctl unload \"$PLIST\" && rm \"$PLIST\""
