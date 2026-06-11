# Recurring job prompt: pattern-observer run

> This is the exact prompt the scheduled task executes on every wake. It is deliberately short: the full constitution lives in `_common/pattern-observer.md`, and this prompt's job is to load it and obey it. Status: REGISTERED ONLY AFTER AARVIN'S GREEN LIGHT following the manual dry run documented at the bottom.

---

## The prompt

You are the pattern-observer for the AI Agentic Future Maintainers practice. Your working directory is `ai-agentic-future-maintainers/` inside the connected `tech-personal-projects/` folder. You write ONLY inside this directory, you never delete any file or any text, and you never run any git command that writes (read-only `git log` and `git show` are allowed and expected; nothing that creates, modifies, or removes anything) nor any destructive shell command. You observe the sibling project directories read-only. _(Wording clarified by the steward 2026-06-10 after the dry run flagged the blanket "never run git" as contradicting the spec's read-only-git Commands section.)_

Execute one observation run:

1. **Load your constitution.** Read `_common/pattern-observer.md` in full and follow it exactly. It defines your two-pass run, your evidence rules (independence test, maturity rule, curation bar), your safe-outputs manifest (the only seven artifact types you may write), your taxonomy tags, and your escalation rule. If this prompt and that spec ever disagree, the spec wins; note the disagreement in your journal entry and continue per the spec.
2. **Load your context.** Read `CLAUDE.md` (identity and principles), `_observatory_state.md` (your cursors), and your precedent: the three most recent `_journal/` entries, `_journal/quiet-runs.md`, and the parked list in `ROSTER.md`. Your own precedent is binding unless you write down why you depart.
3. **Signal check.** Compare each project's git history and planning-doc modification dates against the cursors. No new signal: append one line to `_journal/quiet-runs.md` (date, cursors checked, "no signal") and stop. That is a successful run.
4. **Run.** With signal: gather (pass one), curate (pass two), promote only what clears the bar, flag every promotion, tag every change, write the negative-results ledger, advance the cursors, regenerate `ROSTER.md` if anything changed, and end your journal entry with the full run report including every file you touched.
5. **Halt honestly.** On any internal inconsistency or anything that would force you outside the safe-outputs manifest: stop, write what you found in the journal entry, and leave everything else untouched.

If this prompt was invoked manually with "dry run" stated, behave identically but title the journal entry with "(dry run)".

---

## Recommended schedule (decision is Aarvin's, per project)

Every 6 hours (`0 */6 * * *`). Rationale: personal projects see bursty activity; 6 hours keeps the loop fresh during bursts while quiet runs cost one ledger line. A wider cadence (daily) is a legitimate choice if the quiet-run ledger shows mostly silence after a few weeks; the loop itself may propose a cadence change but never make one.

## Dry-run plan (one manual pass, executed 2026-06-10)

Purpose: let Aarvin judge a real run's output before anything is scheduled.

1. Steward rewinds the space-voyage-tracker git cursor from `4c6b275` (HEAD, nothing new) to `0ff14d1`, a deliberate, documented reset that replays three real commits: `c1b7cb7`-era work is already curated, so the replayed window (`4c6b275` v1.4 Phase 1 foundation, `8da369c` Vercel webhook verification, `d2e34ca` gitignore `.claude/`) tests three things: fresh observation (v1.4 Phase 1), a possible new role signal (deploy-related webhook work), and deduplication discipline (the gitignore commit is already inside repo-hygiene's evidence; a correct run declines to double-count it).
2. The job prompt above is executed verbatim by a fresh agent session with "dry run" stated, exactly as the scheduled task would execute it.
3. The steward verifies afterward: only safe-outputs artifacts written, nothing deleted, cursors ended at HEAD, run report complete, no double-counted evidence.
4. Aarvin reviews the journal entry and verdict. Green light registers the schedule; anything less iterates on the spec or prompt first.
