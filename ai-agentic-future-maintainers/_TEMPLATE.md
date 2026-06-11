---
name: agent-id
description: One sentence on when this agent should be invoked. Written so a router can match work to it reliably. Job-shaped, not generic.
tools: Read, Grep, WebSearch          # comma-separated, real tool names only (see _FORMAT.md)
model: inherit
observatory:                          # observatory-only bookkeeping; STRIP this block on instantiation
  status: draft                       # draft | proposed | ready
  project: _common                    # _common, or a project slug like space-voyage-tracker
  maturity: 0                         # count of evidence entries that survived the curation bar
  last_observed: null                 # ISO date the loop last appended evidence for this agent
---

# Purpose

One short paragraph. What this agent exists to do, in plain words.

# Scope

**Owns:** the specific responsibilities this agent is accountable for.

**Does not own:** the adjacent things people might assume it handles but it explicitly does not. This boundary is what keeps agents from overlapping.

# Triggers

When this agent should act. Be concrete (a new commit on a branch, a phase completing, a scheduled cadence, a human request).

# Inputs and data sources

What it reads to do its job. Name the files, APIs, or signals.

# Commands

The exact runnable commands this agent uses, with flags (build, test, screenshot, fetch, whatever the role needs). Populated from real observed usage, never guessed. Leave as "none observed yet" until evidence arrives. _(Section added 2026-06-10, benchmark Bundle C: exact commands were the strongest empirical finding in the 2,500-repo agents.md study.)_

# Outputs and deliverables

What it produces, and where it writes.

# Example of good output

One short, concrete example of what this agent's deliverable looks like when done well (a sample verdict, a sample brief, a sample log entry). Required before a spec can reach `ready`; until then "none yet" is honest. _(Section added 2026-06-10, benchmark Bundle C: one real example beats three paragraphs of explanation.)_

# Handoff boundaries

**Receives from:** which upstream agent or human hands it work.

**Hands to:** which downstream agent or human consumes its output.

# Guardrails

**Always do:** non-negotiable behaviours.

**Ask first:** actions that require a human's go-ahead before proceeding.

**Never do:** hard prohibitions.

# Escalation

The condition under which this agent must stop and surface to a human rather than proceeding.

# Success criteria

How we would know this agent is doing its job well.

# Evidence log

Append-only. Each entry is dated and records: what was observed in real work, why it matters for this agent, and the source (commit hash, PRD section, decision-log date). The loop only appends here when the observation is verified, genuinely necessary, and deeply understood. No silent or unexplained entries.

- _(no entries yet)_
