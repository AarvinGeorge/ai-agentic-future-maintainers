# AI Agentic Future Maintainers

> A staging ground for the autonomous agents that will one day maintain the projects under `tech-personal-projects/`. The agents defined here are **dormant**. Nothing in this directory runs anything today. These files are blueprints, drafted from real lived experience, so that when a project is ready for agentic auto-maintenance the specs already exist and are ready to instantiate.
>
> **For the mission, vision, intentions, and operating principles, read `CLAUDE.md`.** This README covers how the directory and the observation loop work mechanically.

---

## 1. What this is

As Aarvin builds projects under `tech-personal-projects/`, the work generates hard-won experience: how a project gets built, who owns which responsibility, where the seams are between roles, what the recurring patterns are. Today that experience is scattered across commits, PRDs, decision logs, and the operating manual.

This directory captures that experience as a set of **future-maintainer agent specs**. Each `.md` file describes one autonomous agent that will eventually own one slice of maintaining a project. A mission scout that tracks upcoming spaceflight news. A QA gate that visual-diffs the dashboard. A data engineer that runs the ingestion pipeline. And so on, per project.

This is the meta-layer of Space Voyage Tracker's own v3 vision ("agentic auto-maintenance: AI agents add new missions and archetypes autonomously"), generalized so it applies to every project under this root.

## 2. What this is NOT

- It does **not** run any agents. Every spec here is dormant.
- It does **not** edit project code. The observation loop reads project history; it never writes into a project's `code/`.
- It does **not** invent roles to look busy. A role or an evidence entry is recorded only when it is verified, genuinely necessary, and deeply understood, with its reasoning written down.

## 3. Why the format is what it is

Every spec is written as a **drop-in Claude Code subagent file**: YAML frontmatter (`name`, `description`, `tools`, `model`) plus a system-prompt body. This is the de-facto standard for defining a specialized agent. Writing the specs this way means that when a project reaches agentic maintenance, each file is a copy-paste away from running inside `.claude/agents/`, with no translation pass. The directory is a roster of real, instantiable agents that simply happen to be asleep.

The frontmatter is a documented **superset**: the fields Claude Code reads are strictly valid, and the observatory's own bookkeeping (status, maturity, and so on) lives under a single `observatory:` block that is stripped on instantiation. The format is locked in `_FORMAT.md`, and `_TEMPLATE.md` is the reference shape every spec is copied from. The observation loop must conform to `_FORMAT.md` whenever it creates or edits a spec.

## 4. How the observation loop works (data gathering)

A recurring Cowork job is the engine that keeps this directory alive. Its primary job is **data gathering**, not authorship. The intended behaviour:

1. **Signal-gated.** It wakes on a cadence, but only acts if there is genuinely new signal since its last run (new commits in a project's `code/`, new decision-log entries, new handoff docs). No new signal, it writes a one-line "nothing to observe" note in `_journal/` and goes back to sleep. This protects the "observed twice" bar against churn.
2. **Gathers first.** When there is signal, it records structured observations into `_journal/`: what work happened, which responsibility it maps to, where two responsibilities are tangling, where a new specialty is emerging.
3. **Curates with a high bar.** Only an observation that is verified, genuinely necessary, and deeply understood is promoted to a dated entry in the relevant agent's **Evidence Log**. Every appended entry carries its reasoning in plain words: what was observed, why it matters for that agent, and the source commit or doc. No silent or unexplained additions.
4. **Promotes rarely.** The canonical spec body of an agent changes only when its evidence log has crossed the twice-observed threshold, and the change is written with its full justification so a human can read why it happened.

The loop is **not yet scheduled.** This is a hand-built pilot. The job gets wrapped in a schedule only after a manual dry run proves its output is worth automating.

## 5. Layout

```
ai-agentic-future-maintainers/
  CLAUDE.md            identity: mission, vision, principles, status, decision log
  README.md            this file (how the directory and loop work)
  ROSTER.md            GENERATED index of every agent (derived from spec frontmatter)
  _FORMAT.md           the LOCKED spec-format rule (superset + instantiation transform)
  _TEMPLATE.md         the reference shape every agent file is copied from
  _observatory_state.md  the loop's signal cursors (machine-maintained)
  _journal/            PRIMARY data-gathering output: dated raw observations per run
  _journal/quiet-runs.md one-line ledger for runs that found no signal
  _proposals/          the loop's plain-English improvement proposals awaiting approval
  _common/             roles that generalize across every project
  space-voyage-tracker/  roles specific to this project
```

`_common/` holds roles that recur on any software project (QA, code edits, architecture, release, docs, orchestration). Project folders hold roles that only make sense for that project (Space Voyage Tracker's mission scout, for example). Placement rule _(restated 2026-06-10)_: a human may seed a role in `_common/` by judgment; the loop itself graduates a role from a project folder to `_common/` only with evidence from at least two projects.

ROSTER.md is a generated view _(rule approved 2026-06-10)_: spec frontmatter is the single source of truth and the loop re-derives the roster from the spec files; nobody hand-edits roster rows.

## 6. Maturity states

Each spec carries an `observatory.status` in its frontmatter:

- `draft` — seeded from experience, not yet evidence-hardened.
- `proposed` — the loop is proposing this role exists but it has not crossed the twice-observed bar.
- `ready` — evidence-hardened and instantiable. Could be copied into `.claude/agents/` and run.

The rules behind the counters _(approved 2026-06-10, defined in full in `_common/pattern-observer.md`)_: `maturity` counts mutually independent evidence entries that passed the curation bar. Two observations are independent only if removing either leaves a complete, self-standing reason to believe the pattern, and neither is a document derived from the other (an event and the rule written from that event are ONE occurrence). `ready` requires maturity 2 or higher AND a real Example-of-good-output section. Old evidence is never deleted; it is superseded with a dated annotation.

## 7. Portability

The whole practice travels by paste. The bootstrap prompt at `tech-personal-projects/_future_maintainers_bootstrap.md` (to be written after the pilot is validated) sets up this directory structure, seeds a project's roster, and registers the signal-gated job for any new project. Same spirit as `_starter_template.md`.

## 8. Status

**Hand-built pilot, 2026-06-10.** Seeded by Cowork-Claude from Space Voyage Tracker v1 through v1.4 experience. Awaiting Aarvin's review before the observation loop is dry-run, and before anything is scheduled.
