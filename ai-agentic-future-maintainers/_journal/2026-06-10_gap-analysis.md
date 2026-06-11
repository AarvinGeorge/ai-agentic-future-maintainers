# Observation journal — 2026-06-10 (gap-analysis pass)

> Triggered by a human prompt: add the design/Figma role, and sweep the workflow for responsibilities nobody has named yet. This is the "notice what I missed" run.

## What prompted this

The seed run named nine roles but missed design entirely, even though the Figma-first workflow has been central since v1.2. That miss is itself a useful signal: roles that are deeply embedded in "how we always work" are the easiest to overlook, because they feel like background rather than a discrete responsibility. So this pass deliberately looked for embedded, taken-for-granted work.

## Gaps found and what was done

1. **design-steward (SEEDED, _common).** The largest miss. The Figma-first workflow, DESIGN.md, the seven approved frames, and the v1.2-drift lesson about transcribing Figma into explicit spec are all one coherent, repeated responsibility with no owner in the seed roster. Clears the twice-observed bar (used across v1.2, v1.3, v1.4). Seeded as a full spec.

2. **repo-hygiene (SEEDED, _common).** Strongly evidenced and unowned. Multiple distinct cleanup operations already happened in real work (gitignore `.claude/`, rename CLAUDE.md to ARCHITECTURE.md, strip Co-Authored-By trailers across 29 commits, install a commit-msg hook), plus the operating manual codifies destructive-action discipline as a standing responsibility. Two independent occurrences. Seeded as a full spec.

3. **narrative-writer (PROPOSED, _common).** The warm, specific, public-facing voice (README, mission framing, footer copy, the no-em-dash rule) is a distinct writing responsibility, separate from the data-curator's 250-word summaries. Operating manual responsibility 8. One clear occurrence so far (the v1.3 README); proposed, not seeded, pending a second.

4. **performance-steward (PROPOSED, _common).** The PRD acceptance criteria carry hard budgets (page load under 2.5s on 4G, Lighthouse 90+, static build, zero runtime calls). No agent owns guarding them. One occurrence (the v1 criteria); proposed.

5. **pattern-observer (PROPOSED, _common).** The sharpest meta-catch: the observation loop we are building is itself a maintainer agent, and a portable one. It deserves its own instantiable spec rather than living only as prose in the README. It will get fully specced when we write the recurring-job prompt (the planned next step), so it is proposed for now.

## Parked, deliberately not created

- **accessibility-specialist:** folded into `design-steward` (ARIA, keyboard nav, focus order were locked as design requirements in v1.3). Splitting it out now would be premature.
- **product-strategist:** scope and version-boundary decisions are deliberately human-held (the "dreamer plus implementer" negotiation). Named so we do not pretend it is automated.

## Discipline note

Two roles seeded (both cleared the twice-observed bar), three proposed (single occurrence, named so they are not lost), two parked with reasons. Nothing was hardened on thin evidence. The instinct to also seed narrative-writer and performance-steward was resisted because each currently rests on one occurrence; they wait for a second.

## Next-run watch list (updated)

- A second instance of public-copy writing would harden `narrative-writer`.
- A Lighthouse or load-time check during a phase would harden `performance-steward`.
- Writing the recurring-job prompt will be the moment to fully spec `pattern-observer`.
