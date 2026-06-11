# Observatory state (machine-maintained)

> Signal cursors for the pattern-observer. The loop reads this file first on every run and rewrites it at the end of every signal-bearing run. Humans edit this only to reset a cursor deliberately. This file and ROSTER.md are the only files the loop may rewrite wholesale.

## Observation root

`tech-personal-projects/` (this directory's parent). Projects observed: every sibling directory containing a `CLAUDE.md` or a `code/` repo, excluding this maintainers directory itself.

## Cursors

| Project | Source | Cursor | Set by |
|---|---|---|---|
| space-voyage-tracker | code/ git log | `4c6b275` (HEAD; advanced from the deliberate `0ff14d1` rewind after the 2026-06-10 dry run observed the replayed 3-commit window. See `_journal/2026-06-10_dry-run.md`.) | 2026-06-10 dry run |
| space-voyage-tracker | decision logs + planning docs | scanned through 2026-06-10 (PRD v1 to v1.4, handoffs, CLAUDE.md; dry run re-checked modification dates, all within cursor) | 2026-06-10 seed run (manual) |
| (new projects) | — | no cursor; first run uses `--since` of the project's creation and establishes one | — |

## Run counters

- Signal-bearing runs completed: 1 (the 2026-06-10 manual dry run; seed and gap-analysis passes were manual, pre-loop)
- Last run: 2026-06-10, manual dry run (loop not yet scheduled)
