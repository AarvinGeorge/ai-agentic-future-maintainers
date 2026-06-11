# Benchmark against existing agent solutions — 2026-06-10

> Deliverable 2 of the ownership-transfer mandate. Eight anchor sources were studied plus four found independently. For each: what it is, what it does better than us, what it validates. Then a curated adopt/reject list. Adoptions marked "approved" were green-lit by Aarvin; "rejected" entries carry their reason. Nothing was adopted blindly.

---

## 1. Sources studied

Anchors: Claude Code subagents docs, GitHub "how to write a great agents.md" (2,500-repo study), GitHub Agentic Workflows, VoltAgent/awesome-claude-code-subagents (154+ agents), sentient-agi/EvoSkill, HKUDS/OpenSpace, andyrewlee/awesome-agent-orchestrators, msitarzewski/agency-agents (218 agents).

Found independently: ACE / Agentic Context Engineering (arXiv 2510.04618), Generative Agents reflection architecture (Park et al. 2023), Anthropic's Agent Skills engineering guidance, the AGENTS.md standard (agents.md, Agentic AI Foundation), wshobson/agents (184 agents as 78 single-purpose plugins).

## 2. What each source taught us

**Claude Code subagents docs.** Our locked format is still a strict superset and `tools` is still a comma-separated string, so the lock holds. But the official schema has grown roughly twelve optional fields since we locked, and five matter to us: `disallowedTools` and `permissionMode` (machine-enforced read-only for judging and observing roles, instead of prose promises), `mcpServers` (an official answer to our MCP workaround in _FORMAT.md Section 3), `memory` (official cross-session learning, which is exactly our "accumulate lived knowledge" goal at instantiation time), and `hooks` (blockable guardrails). The `model` field now also accepts `fable` and full model IDs. One divergence: the docs no longer require filename to match `name`; our stricter rule remains valid. This is finding F2 (schema drift) proven real within hours of being written.

**GitHub agents.md study (2,500 repos).** The strongest empirical source on what makes agent definition files work: exact runnable commands with flags beat prose descriptions, one real example beats three paragraphs of explanation, and tech stacks should be named with versions. Major validation: their independently derived three-tier boundary pattern (always do / ask first / never do) is exactly our Guardrails structure, and "the best agent files grow through iteration, not upfront planning" is our entire premise. That convergence is itself a legitimate second independent observation of the guardrail pattern.

**GitHub Agentic Workflows.** The closest published analogue to our planned scheduled observer: Markdown-as-intent automations running on a schedule with read-only defaults. Two ideas are better than ours: a **safe-outputs manifest** (the workflow declares, up front, the enumerated list of write operations it is allowed; everything else is denied) and a **separate guardrail-check pass** distinct from the main agentic pass. Their guidance to start with low-risk outputs (reports before actions) confirms our dry-run-before-scheduling sequencing.

**EvoSkill.** Evolves agent skills against measured benchmark outcomes; promotes a variant only if a held-out score improves. Structurally enforces its write boundary (only writes to dedicated git branches) and keeps a `feedback_history.md` recording what each iteration tried and why it succeeded or failed. It closes the feedback gap we accepted as open (finding C1), but only because it has a benchmark to score against, which we do not yet. Its **negative-results ledger** and **git-as-enforcement** ideas transfer; its run-and-measure loop does not, yet.

**OpenSpace.** Self-evolving skill registry with a named change taxonomy (FIX / DERIVED / CAPTURED), staleness detection rather than staleness waiting, and measured per-skill quality rates. Its taxonomy gives every modification a classifiable type, which directly helps our observer stay consistent across runs (finding D3). Its lineage DAG validates our planned supersession annotations.

**ACE (Agentic Context Engineering).** The most useful conceptual frame: separates Generator (acts), Reflector (extracts lessons), and Curator (merges) into distinct roles, and names two failure modes we should guard against by rule: **context collapse** (iterative wholesale rewriting erodes detail) and **brevity bias**. Role separation is the structural answer to our "curator grades its own homework" finding (A2). Their delta-only update rule (append and annotate, never rewrite wholesale) maps cleanly onto our append-only evidence logs.

**Generative Agents (Park et al.).** Importance-scored observations with reflection triggered by cumulative score, and reflections that cite pointers to source memories. The citation rule validates our evidence-with-rationale discipline.

**VoltAgent catalog.** Confirms our description phrasing and frontmatter conventions. Offers a model-routing table (deep-judgment roles get stronger models, scan roles get cheaper ones) and a tool-assignment philosophy by archetype, which their own catalog then violates (their code-reviewer carries Write and Edit). Our qa-gate is more disciplined than their practice; worth codifying the rule they only state.

**agency-agents (218 roles).** Useful taxonomy ideas: a "When to use" column in the roster index, and embedded mandatory verification command blocks ("reality check commands, never skip") inside testing-type specs. Its 60-agent "Specialized" division is what a roster becomes without an evidence bar: the strongest argument for our discipline, by counterexample.

**awesome-agent-orchestrators.** A taxonomy of orchestration patterns. The single most consistent pattern across all listed tools: **verification is performed by a different agent than the one that did the work.** Recorded for the day our proposed `orchestrator` role hardens.

**AGENTS.md standard.** A real, growing standard (60k+ repos, Linux Foundation stewardship) for project-level agent context. Orthogonal to our per-role specs, not competing. Noted for instantiation time: when specs go live in a repo, emitting an AGENTS.md gives non-Claude agents the same context.

**wshobson/agents.** The best anti-sprawl architecture seen: 184 agents repackaged as 78 single-purpose bundles, plus a small anti-pattern lint (empty description, missing trigger, over-constrained tools) run against every spec.

## 3. What the field validates (do not change)

Markdown plus frontmatter as the spec medium. Job-shaped descriptions. Comma-separated tools. Owns / does-not-own boundaries. The three-tier guardrail structure. Evidence before change (universal across every self-evolving system studied). Append-only, incremental updates. Written rationale with source pointers. Signal gating. The parked list and the twice-observed bar: none of the large catalogs gate roles on evidence, and their sprawl is the proof. Our two distinctive choices, dormant-by-default specs and proposal-based meta-changes with plain-English approval, appear nowhere else; they are our discipline, not a gap.

## 4. Adoptions

Each entry: what, why, source, where it lands. Status reflects Aarvin's decision.

### Bundle A: loop mechanics (land in the pattern-observer spec and job prompt, steps 5 and 6)

- **A-1 Safe-outputs manifest.** The job prompt enumerates the only artifacts the run may write (journal entry, evidence append, roster regeneration, proposal doc, state cursor); anything else is forbidden by list, not by vibe. Fixes F3. Source: GitHub Agentic Workflows.
- **A-2 Two-pass runs: gather, then curate.** Within one run, observation gathering and evidence curation are two distinct passes with distinct instructions; the curating pass reads only the journal output, not the raw sources. Structural answer to A2 (self-grading). Source: ACE Generator/Reflector/Curator.
- **A-3 Negative-results ledger.** Every run ends by logging what was considered and NOT promoted, and why. Makes leniency drift visible. Fixes A2. Source: EvoSkill feedback_history.
- **A-4 Change taxonomy.** Every evidence append or spec change declares its type: fix (correcting something wrong), derived (specializing something existing), or captured (a genuinely new pattern). Keeps classification consistent across runs. Fixes D3. Source: OpenSpace evolution modes.
- **A-5 Delta-only edits.** The loop may append and annotate but never rewrite a spec section wholesale. Guards against context collapse. Source: ACE.

### Bundle B: format amendments (touch _FORMAT.md, which is locked; approved by Aarvin as one package)

- **B-1 Document the new optional instantiable fields**: `disallowedTools`, `permissionMode`, `mcpServers`, `memory`, `hooks`; update `model` values; replace the Section 3 MCP workaround with the official `mcpServers` answer. Observer and judge roles get machine-enforced read-only at instantiation. Source: Claude Code docs.
- **B-2 Strip the Evidence log on instantiation.** The transform becomes: strip `observatory:` block AND the Evidence log section. Resolves evaluation finding E2 (bookkeeping shipping inside system prompts). Source: our evaluation, reinforced by ACE brevity findings.
- **B-3 Schema review trigger.** The format is re-verified against the published subagent schema at every instantiation and at most quarterly. Resolves F2, which this benchmark already proved necessary. Source: our evaluation.
- **B-4 Tool-archetype rule.** Judging and observing agents never carry Write or Edit on the code they judge; one line in the format. Source: VoltAgent philosophy (and their counterexample).
- **B-5 Model-tier guidance.** One sentence: judgment-heavy roles justify stronger models, scan-and-report roles default to cheaper ones, `inherit` otherwise. Source: VoltAgent, wshobson.
- **B-6 Anti-pattern checklist.** Three-line format-regression lint in Section 7: no empty or generic description, no missing trigger, no over-constrained tools. Source: wshobson PluginEval.

### Bundle C: template and roster (touch _TEMPLATE.md shape and ROSTER.md; approved by Aarvin as one package)

- **C-1 Commands section in the template.** Exact runnable commands with flags, populated per spec as evidence arrives. The strongest empirical finding in the 2,500-repo study.
- **C-2 One concrete example per spec body.** A short "here is what a good output looks like" block, required before a spec can reach `ready`. Directly serves the instantiation-rehearsal check (C1).
- **C-3 "When to use" column in ROSTER tables.** One line per agent for routing at the index level. Source: agency-agents.

### Bundle D: infrastructure (revised 2026-06-10, same day)

- **D-1 Git as the human-side audit layer.** The maintainers directory is a git repo, operated ONLY by Aarvin via paste-ready commands; the loop never touches git. Original form ("loop commits to git") was discovered to be impossible the same day: the Cowork sandbox can create files in the connected folder but can never delete them, and git requires deleting its own lock files on every operation. Deletion permission is also all-or-nothing across the whole connected folder and cannot be granted to an unattended scheduled run. Consequence adopted as a design rule: **the loop is create-and-append only; it never deletes anything and never runs git.** Audit is two-layer: the run report lists every file touched (resolves F1's reporting half) and Aarvin's git snapshots provide independent diffs and an undo path (resolves F1's verification half). Source: our evaluation, EvoSkill, GitHub Agentic Workflows, and the sandbox constraint discovered in practice.

## 5. Rejections, with reasons

- **Numeric importance scores per observation** (Generative Agents). False precision; a 1-to-10 score from an LLM run-to-run is noise wearing a number. Our binary signal gate plus the evidence bar is simpler and more honest. Revisit only if graded triage becomes a real observed need.
- **Run-and-measure promotion** (EvoSkill, OpenSpace). Requires a benchmark or live execution to score against; our specs are dormant by design. Adopted in spirit at the only place we can: the dry run judges the loop's own output. Revisit at first instantiation.
- **Bulk role import from the big catalogs.** 154 and 218 speculative roles are the disease, not the cure. Roles enter our roster through observation only. The catalogs serve as a checklist of what MIGHT exist, useful when naming something we have already observed.
- **Plugin packaging, SQLite registries, dashboards** (wshobson, OpenSpace). Machinery our scale does not need; plain markdown stays the medium. Revisit if the roster crosses many projects.
- **Fully autonomous self-modification** (EvoSkill, OpenSpace). Explicitly decided against on 2026-06-10: proposal-based meta-changes with plain-English approval. The field's drift problems are the argument.
- **AGENTS.md emission** is deferred, not rejected: noted as a docs-keeper duty at instantiation time, premature while all specs are dormant.

## 6. Status

Written 2026-06-10. **All four bundles approved by Aarvin the same day.** Implemented immediately: Bundle B (six date-marked amendments to _FORMAT.md), Bundle C (Commands and Example sections in _TEMPLATE.md, "When to use" column in ROSTER.md), Bundle D (git repo initialized, initial commit `344404d`, then revised to human-operated only after the sandbox no-deletion constraint surfaced; see D-1). Bundle A is adopted and lands inside the pattern-observer spec (step 5) and the job prompt (step 6). Rejections stand as recorded in Section 5.
