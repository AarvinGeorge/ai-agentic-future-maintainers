# Spec format rule (LOCKED)

> Every agent spec in this directory must follow this format. It exists so the specs are dormant today but **drop-in instantiable** the moment a project is ready for agentic maintenance. The format is enforced on `_TEMPLATE.md` and on every seeded spec, and the observation loop must conform to it when it creates or edits a spec.

---

## 1. The principle: a documented superset

Each spec's YAML frontmatter is a **superset** of the official Claude Code subagent schema. It has two layers:

1. **Instantiable layer** — the fields Claude Code actually reads. These must be strictly valid at all times.
2. **Observatory layer** — bookkeeping the observation loop and ROSTER need. This lives under a single `observatory:` key and is **stripped on instantiation**.

This is the bridge between "gather data now" and "run later": the loop reads the observatory layer; Claude Code reads the instantiable layer; instantiation is one deterministic transform.

## 2. The canonical frontmatter

```yaml
---
name: agent-id                        # required. kebab-case, matches the filename.
description: One sentence on when to invoke this agent.   # required. job-shaped.
tools: Read, Grep, Bash               # optional. COMMA-SEPARATED string, real tool names only.
model: inherit                        # optional. inherit | sonnet | opus | haiku.
observatory:                          # observatory-only. STRIP this whole block on instantiation.
  status: draft                       # draft | proposed | ready
  project: _common                    # _common, or a project slug
  maturity: 0                         # count of evidence entries past the curation bar
  last_observed: null                 # ISO date the loop last appended evidence
---
```

## 3. Rules for the instantiable layer

- **`name`** is required, kebab-case, and matches the filename (minus `.md`).
- **`description`** is required and job-shaped, written so a router matches work to it reliably. Avoid generic names and vague descriptions.
- **`tools`** is a **comma-separated string**, never a YAML array. Use only real tool names (`Read`, `Write`, `Grep`, `Bash`, `WebSearch`, `WebFetch`, etc.). Omit the field entirely to inherit all tools.
- **Tool archetype rule** _(added 2026-06-10, benchmark Bundle B)_: judging and observing roles (qa-gate, pattern-observer, and kin) never carry `Write` or `Edit` over the thing they judge. Where enforcement matters, prefer the official `disallowedTools` field over trusting prose.
- **MCP dependencies** _(amended 2026-06-10, benchmark Bundle B; replaces the earlier workaround)_: use the official `mcpServers` frontmatter field to declare which MCP servers a role needs, by name reference. Do not invent tool names like `mcp__figma`. The servers are connected at instantiation time in the target environment.
- **`model`** is optional; `inherit` is the default. Current accepted values: `inherit | sonnet | opus | haiku | fable` or a full model ID. Tier guidance _(added 2026-06-10)_: judgment-heavy roles justify a stronger model; scan-and-report roles default to a cheaper one; everything else inherits.
- **Other official optional fields** _(added 2026-06-10, benchmark Bundle B)_: the upstream schema also supports `disallowedTools`, `permissionMode`, `memory`, `hooks`, and more. Specs may use them when a role genuinely needs them (for example `permissionMode: plan` or `disallowedTools: Write, Edit` to machine-enforce read-only on an observer). Do not add them speculatively.

## 4. Rules for the observatory layer

- All observatory bookkeeping lives under the single `observatory:` key. No bookkeeping keys at the top level of the frontmatter.
- The loop updates `maturity` and `last_observed`; it never edits the instantiable layer as part of routine evidence-gathering.
- `status` moves `draft -> proposed -> ready` only with the evidence to justify it (see README Section 6).

## 5. The instantiation transform (when a spec goes live)

When a spec reaches `ready` and is copied into a project's `.claude/agents/`:

1. Delete the entire `observatory:` block from the frontmatter.
2. Delete the entire **Evidence log** section from the body _(added 2026-06-10, benchmark Bundle B)_. The evidence log is observatory bookkeeping; shipping it inside a system prompt is bloat. The log stays behind in the spec's home copy, which remains the spec's source of truth.
3. If any MCP servers are needed, confirm the `mcpServers` declarations resolve in the target environment.
4. Everything else (name, description, tools, model, and the rest of the body) ships unchanged. The body minus the evidence log is the agent's system prompt.

Those are the only edits. If instantiation ever needs more than this, the format has drifted and this rule must be revisited.

## 6. The body

Below the frontmatter, every spec uses the section structure in `_TEMPLATE.md`: Purpose, Scope (owns / does not own), Triggers, Inputs and data sources, Outputs and deliverables, Handoff boundaries, Guardrails (always do / ask first / never do), Escalation, Success criteria, Evidence log (append-only). The body doubles as the agent's system prompt, so it must read as instructions to the agent, not notes about it.

## 7. Enforcement

- `_TEMPLATE.md` is the reference; new specs are copied from it.
- The observation loop must produce and edit specs in this exact format.
- A spec that violates this rule is a format regression and gets fixed before any other change to it.
- **Anti-pattern lint** _(added 2026-06-10, benchmark Bundle B)_: a spec fails the format check if its description is empty or generic ("helps with code"), if it names no concrete trigger, or if its tool list is over-constrained for its stated job. Run this lint on every spec the loop creates or edits.
- **Schema review trigger** _(added 2026-06-10, benchmark Bundle B)_: this format is re-verified against the published Claude Code subagent schema at every instantiation, and at most quarterly. The lock means no drift without review, not no review. (The trigger earned its place immediately: the upstream schema gained roughly twelve optional fields between the 2026-06-10 lock and the same day's benchmark.)

_Locked 2026-06-10; amended 2026-06-10 with Aarvin's approval (benchmark Bundle B: official optional fields, evidence-log strip on instantiation, tool archetype rule, model-tier guidance, anti-pattern lint, schema review trigger). Portable: this rule travels with the practice into any project under `tech-personal-projects/`._
