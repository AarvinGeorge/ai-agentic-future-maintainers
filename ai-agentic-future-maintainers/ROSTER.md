# Roster

Index of every future-maintainer agent across all projects under `tech-personal-projects/`. **This file is a generated view** (rule approved 2026-06-10): spec frontmatter is the single source of truth, and the loop re-derives these tables from the spec files whenever anything changes. Do not hand-edit rows; fix the spec instead. `maturity` counts mutually independent evidence entries that passed the curation bar; `status` is `draft`, `proposed`, or `ready`.

_Last regenerated: 2026-06-10 (dry run: release-deploy seeded from template at maturity 1; all other rows re-derived unchanged from spec frontmatter)._

## _common (transferable across projects)

| Agent | Status | Maturity | Purpose (one line) | When to use |
|---|---|---|---|---|
| `orchestrator` | proposed | 0 | Routes work to the right maintainer agent and enforces the iterative workflow. | A multi-agent task needs sequencing or routing. |
| `architecture-steward` | proposed | 0 | Guards architectural decisions, owns ADRs and the decision log. | A decision changes structure, stack, or a locked constraint. |
| `code-editor` | proposed | 0 | Executes scoped code changes phase by phase. | An approved spec or handoff needs implementing. |
| `design-steward` | draft | 2 | UX + visual design + Figma-first workflow + DESIGN.md. **Seeded.** | Any UX/visual decision, token change, or Figma-to-spec transcription. |
| `qa-gate` | draft | 1 | Visual-diff and acceptance-criteria check after each phase. **Seeded.** | A phase has committed and needs a verdict before the next begins. |
| `repo-hygiene` | draft | 1 | Gitignore discipline, clean history, safe destructive git ops. **Seeded.** | Before/after any repo-shaping or destructive git action. |
| `release-deploy` | draft | 1 | Pushes to main, watches the deploy, runs the production smoke test. **Seeded.** | A version is approved to ship, or the deploy pipeline needs verification. |
| `docs-keeper` | proposed | 0 | Keeps PRDs, decision logs, and ARCHITECTURE.md accurate and current. | Docs have drifted from reality or a version needs its records. |
| `narrative-writer` | proposed | 0 | Public-facing copy: README, mission framing, the warm specific voice. | Any public-facing prose is being written or revised. |
| `performance-steward` | proposed | 0 | Guards load time, bundle size, Lighthouse budgets. | A change could affect load time or bundle size; budget checks. |
| `pattern-observer` | draft | 1 | The observation loop itself, as a portable, instantiable agent. **Seeded.** | The recurring observation run, or a manual observation pass. |

## space-voyage-tracker (project-specific)

| Agent | Status | Maturity | Purpose (one line) | When to use |
|---|---|---|---|---|
| `mission-scout` | draft | 1 | Tracks upcoming spaceflight news and surfaces new missions to add. **Seeded.** | The recurring real-world sweep, or "what's new in spaceflight." |
| `data-engineer` | draft | 2 | Runs the build-time ingestion pipeline (HORIZONS, launch database, summaries). **Seeded.** | An approved mission needs data, or a refresh/regeneration is due. |
| `data-curator` | proposed | 0 | Curates mission metadata, assigns archetypes, generates HUD packets. | Clean mission data needs meaning: archetypes, summaries, HUD packets. |

## Parked candidates (no current home)

| Candidate | Why parked |
|---|---|
| `database-manager` | Space Voyage Tracker is a build-time static site with no runtime database, so there is no job for this agent here yet. Likely real for a future project; revisit when one needs persistent storage. |
| `accessibility-specialist` | Folded into `design-steward` for now (ARIA, keyboard nav, focus order were locked as design requirements in v1.3). Split out into its own agent only if a project's accessibility scope outgrows the design role. |
| `product-strategist` | Scope and version-boundary decisions (the "dreamer plus implementer" negotiation) are deliberately held by the human plus the planning layer. Named here so we do not pretend it is automated; revisit only if it ever should be delegated. |

## Legend

- **Seeded** = a real spec file exists, hand-drafted from real experience.
- **proposed** = the role is named here but has no spec file yet; the loop or a human drafts one when evidence warrants.
- **Proposal lifecycle** _(approved 2026-06-10)_: a proposed role that gains no second observation within 90 days or 10 signal-bearing runs (whichever comes later) is moved to parked with that stated reason. Parked is never deleted.
- **_common placement** _(restated honestly, 2026-06-10)_: a human may seed a role in `_common/` by judgment, as the pilot did. The loop itself may only graduate a role from a project folder into `_common/` with evidence from at least two projects.
