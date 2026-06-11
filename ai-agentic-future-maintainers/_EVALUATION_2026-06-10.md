# Evaluation and gap analysis — 2026-06-10

> A skeptic's review of the AI Agentic Future Maintainers practice, written by the new steward as the first act of the ownership transfer. This is a standing document: findings stay listed until they are resolved or consciously accepted, and each carries its resolution status. Nothing in this document changes the locked principles or format by itself; where a fix would touch something locked, that is flagged as requiring Aarvin's approval.

---

## Verdict in one paragraph

The foundation is better than most first attempts at this kind of practice: the dormant-by-default stance, the superset format with a clean instantiation transform, evidence entries that carry their own rationale, and the willingness to park roles with stated reasons are all real discipline, not decoration. But the practice has never been run by anything other than the hand that built it, and it shows. The evidence bar is already being applied generously, the bookkeeping is already internally inconsistent, the loop's core mechanism (signal detection) has no defined state, and there is no feedback path that ever tests whether a spec is actually good. None of this is fatal. All of it would compound silently once an autonomous job runs every six hours across multiple projects.

## A. Evidence discipline

**A1. The independence test behind "twice observed" is weak. Severity: high.**
The bar requires two independent occurrences, but the seeds already count codification as a second occurrence. repo-hygiene's "occurrence two" is the operating manual section that was written from occurrence one. design-steward's two entries are the v1.2 drift lesson and the Figma-first workflow, which are one continuous thread. An event and the rule distilled from that event are one observation, not two. A human applying the bar generously is recoverable; an autonomous loop trained by these examples will inherit the generous reading and promote on thin evidence while believing it is being rigorous.
*Fix: write a one-line independence test into the pattern-observer spec: two observations are independent only if removing either one leaves a complete, self-standing reason to believe the pattern, and neither is a document derived from the other. Re-audit the five seeded evidence logs against it.* **Status: open.**

**A2. The curator grades its own homework. Severity: medium.**
Evidence-gated curation is performed autonomously by the same agent that gathers the observations. The safeguard is "written rationale," but a rationale written by the promoter is an argument, not a check. There is no second pass, no audit trail beyond the prose itself, and no mechanism that would ever catch the loop drifting toward leniency.
*Fix: cheap audit mechanisms that do not bloat the loop: every run ends with a self-audit line listing what was NOT promoted and why, and periodically (or on request) a human or separate session re-reads a sample of promotions against the bar. The dry run (step 6) is the first such audit.* **Status: open.**

**A3. Evidence citations are not durable. Severity: low.**
Entries cite "CLAUDE.md Section 7" or "PRD v1.3 E1." Section numbers shift, files get renamed, PRDs accumulate. Years later, a maintainer agent instantiated from a spec cannot verify its own founding evidence.
*Fix: prefer immutable anchors where they exist (commit hashes, dated decision-log entries, frozen versioned PRDs by filename). Versioned PRDs are already frozen, which helps; cite them by full filename.* **Status: open.**

## B. Bookkeeping consistency

**B1. The maturity counter contradicts the evidence logs today. Severity: high (because it is the loop's main dial).**
repo-hygiene's evidence log claims two occurrences at the bar; its frontmatter says `maturity: 0`. design-steward likewise. There is no written rule for whether seed entries count toward maturity, what exactly increments the counter, or what `maturity` must equal for `status` to move. An autonomous loop cannot apply an unwritten rule.
*Fix: define the rule once, in the pattern-observer spec: maturity = number of evidence entries that individually pass the curation bar; seeds count if they pass; status moves draft to ready only when at least two independent (per A1) entries exist. Then correct the five frontmatter blocks in one audited pass.* **Status: open.**

**B2. ROSTER.md duplicates spec frontmatter and will drift. Severity: medium.**
Status, maturity, and purpose live in both the roster table and each spec's frontmatter. Two sources of truth always diverge; with an autonomous writer they diverge silently.
*Fix: declare frontmatter canonical and the roster a generated view. The loop re-derives the roster table from the spec files on every run that changes anything, rather than editing both by hand.* **Status: open.**

## C. The missing feedback loop

**C1. No spec has ever been run, so nothing tests spec quality. Severity: high, accepted as a known blind spot for now.**
Evidence flows in; nothing flows out. The practice can accumulate confident, well-cited specs that fail on first contact with reality, because "well-evidenced" and "good system prompt" are different properties. The format mitigates this (the body is written as instructions), but writing instructions and instructions working are not the same.
*Fix available now: a cheap "instantiation rehearsal" check at promotion time: would a fresh agent reading only this body know what to do first? Real fix arrives only when the first spec is instantiated against a real task; until then this is an honest open risk.* **Status: accepted, revisit at first instantiation.**

**C2. Nothing ever expires. Severity: medium.**
Evidence logs are append-only and spec bodies harden, but projects pivot, stacks change, and a locked aesthetic can be retired. There is no staleness mechanism: no review trigger when a spec's underlying project changes identity, no way to mark an evidence entry as superseded (append-only forbids deletion but says nothing about supersession).
*Fix: allow a dated "superseded by" annotation appended to an old entry (append-only is preserved), and have the loop flag any spec whose project has had identity-level decisions since the spec last changed.* **Status: open.**

## D. Loop mechanics

**D1. Signal detection has no defined state. Severity: high.**
"Acts only on new signal since its last run" requires a cursor: last-seen commit per repo, last-read decision-log date per project. Nothing defines where that state lives or what it covers. Without it, every run re-reads everything and "signal-gated" is a vibe, not a gate.
*Fix: a small `_observatory_state.md` (or per-project state block) recording, per source, the last cursor: commit hash, file mtime or dated entry. The pattern-observer spec defines it; the journal's signal-check section reads from and updates it.* **Status: open.**

**D2. The journal will drown in "nothing to observe." Severity: medium.**
At a six-hour cadence on personal projects that see bursts of activity, most runs find nothing. One file per run means hundreds of one-line files per year, and the meaningful entries get buried.
*Fix: quiet runs append a single line to a monthly `_journal/quiet-runs.md` ledger instead of creating a file. Only runs with signal get a dated journal file. Cadence itself is revisited in step 6.* **Status: open.**

**D3. The observer has no memory of its own judgment. Severity: medium.**
Each run is a fresh context. Two runs can classify the same kind of work differently, phrase responsibilities differently, or re-propose a role that a previous run parked. The parked list helps, but nothing instructs the loop to read its own previous outputs as precedent.
*Fix: the pattern-observer spec must require reading the previous N journal entries, the parked list, and the next-run watch list before gathering, and treating its own precedent as binding unless it writes down why it departs.* **Status: open.**

## E. Scale failure modes

**E1. The roster only ever grows. Severity: medium.**
The operating manual's "bias toward over-proposing" is right for a human-reviewed manual and wrong for an autonomous roster. Proposed roles have no expiry, no demotion path, and no merge rule. At ten projects the roster becomes a graveyard of plausible-sounding proposals that cost attention on every run.
*Fix: a lifecycle for proposals: a proposed role that gains no second observation within some window (say, 90 days or 10 signal-bearing runs) gets moved to parked with that reason. Parked is not deleted; nothing is lost, but the active surface stays small.* **Status: open.**

**E2. Spec bodies bloat into their own system prompts. Severity: high, touches the locked format.**
The body doubles as the agent's system prompt, and the evidence log lives in the body. The instantiation transform strips only the `observatory:` frontmatter block. So a mature spec with thirty evidence entries ships thirty entries of historical bookkeeping inside its system prompt. That contradicts the format's own promise that instantiation needs exactly one edit and the result is a clean agent.
*Fix options, both touching the locked format and therefore requiring Aarvin's approval: (a) move the evidence log out of the body into a sibling file per spec, or (b) amend the transform to also strip the Evidence log section. Option (b) is the smaller change and keeps one file per agent.* **Status: open, needs Aarvin's decision.**

**E3. The _common graduation rule is untestable with one project. Severity: low.**
"Graduates to _common after proving transferable across two projects" is sound, but three of five seeded specs were placed in _common with evidence from a single project. The placement may well be right; the stated rule was not followed, which teaches the loop that placement rules are soft.
*Fix: either re-state the rule honestly (placement in _common may be seeded by judgment, but graduation by the loop requires two projects) or move single-project-evidenced specs under the project folder. Recommend the first; reshuffling files now costs more than it buys.* **Status: open.**

## F. Safeguard weaknesses

**F1. "No silent edits" is unenforceable as written. Severity: medium.**
The directory is not a git repo (it lives inside the planning tree). There are no diffs, so a silent edit by a buggy run is undetectable except by memory.
*Fix: either init a git repo for the maintainers directory (cheap, gives diffs and history for free, aligns with the hygiene discipline) or require every run to end its journal entry with an explicit list of every file it touched. Recommend both; the second is already nearly implied.* **Status: open, git init needs Aarvin's nod since it shapes the directory.**

**F2. The locked format tracks an upstream schema that moves. Severity: low.**
The frontmatter is a superset of the Claude Code subagent schema as of 2026-06-10. That schema is Anthropic's and will evolve. The lock has no review trigger.
*Fix: add one line to _FORMAT.md's enforcement section: the format is re-verified against the current published subagent schema whenever a spec is instantiated, and at most quarterly. A lock with a scheduled inspection is still a lock.* **Status: open, touches a locked file, needs approval.**

**F3. Read-mostly write-narrow is convention, not enforcement. Severity: low for now.**
The scheduled job will run with whatever tools its session has. Nothing technically prevents a confused run from writing into a project's `code/`. The principle is stated, and stated principles usually hold for LLM agents, but the blast radius of a violation is someone's repo.
*Fix: the job prompt makes the write-boundary explicit and first ("you may write only under <maintainers dir>"), and the dry run verifies behavior. True sandboxing is not available at this layer; accept with eyes open.* **Status: accepted with mitigation.**

## G. Portability gaps (preview of step 4)

**G1. The root is hardcoded everywhere.** CLAUDE.md, README, ROSTER, and even _FORMAT.md's closing line assume `tech-personal-projects/`. Generalizing is step 4, but note that the lock line in _FORMAT.md ("travels with the practice into any project under tech-personal-projects/") will itself need an approved amendment to become location-agnostic. **Status: deferred to step 4.**

**G2. Signal sources assume the operating-manual world.** Decision logs, versioned PRDs, and handoff docs exist because Aarvin's workflow produces them. An arbitrary external codebase has none of these; it has git history, maybe a changelog, maybe PRs. The observation loop must degrade gracefully: git history alone is a valid (if poorer) signal source, and the bootstrap must say what the loop does when the richer artifacts are absent. **Status: deferred to step 4.**

## What is sound and should not be touched

The dormant-by-default stance. The superset format and the single deterministic instantiation transform (modulo E2). Evidence entries that carry their own plain-words rationale. Signal gating as a concept. The park-with-reason discipline, which the gap-analysis pass executed honestly. The decision log. The refusal to schedule before a dry run proves value. These are the bones; everything above is corrections to soft tissue.

## Resolution map

| Finding | Resolved by | Needs Aarvin's approval |
|---|---|---|
| A1 independence test | pattern-observer spec (step 5) + evidence re-audit | re-audit outcome, yes |
| A2 self-grading | run self-audit line (step 5), dry run (step 6) | no |
| A3 citation durability | pattern-observer spec curation rules | no |
| B1 maturity rule | pattern-observer spec + one corrective pass | the rule, yes |
| B2 roster drift | roster becomes generated view (step 5) | yes (changes README mechanics) |
| C1 no feedback loop | accepted; rehearsal check at promotion | no |
| C2 staleness | supersession annotation rule (step 5) | yes (touches append-only rule) |
| D1 signal cursor | `_observatory_state.md` (steps 5, 6) | no |
| D2 journal noise | quiet-run ledger (steps 5, 6) | no |
| D3 observer memory | precedent-reading requirement (step 5) | no |
| E1 proposal lifecycle | expiry-to-parked rule (step 5) | yes |
| E2 evidence log in prompt | format amendment | yes, locked format |
| E3 _common rule | honest restatement in README | yes |
| F1 no diffs | RESOLVED 2026-06-10: human-side git (Aarvin operates via paste-ready commands) + mandatory touched-files list per run. Loop is create-and-append only, never deletes, never runs git (sandbox cannot delete files). | approved |
| F2 schema drift | review trigger in _FORMAT.md | yes, locked format |
| F3 write boundary | job prompt + dry-run verification | no |
| G1, G2 portability | step 4 | yes |

---

_Written 2026-06-10 by the steward space, as deliverable 1 of the ownership-transfer mandate. Findings will be marked resolved in place as the mandate proceeds._
