# <Project Name> — Project Context for Cowork-Claude

> Read `../_cowork_operating_manual.md` first for cross-project workflow, principles, and user communication preferences. Then read the rest of this file for project-specific context (identity, status, constraints, decision log).
>
> Update this file when a major decision changes the project's identity, workflow, or strategic constraints. Update the relevant PRD's Section 12 decision log for tactical / version-specific decisions.

---

## 1. Project one-liner

<One paragraph: what this project is, who it's for, why it exists, where it's deployed.>

## 2. What's been built (as of <date>)

- **v0 / forked baseline:** <If this project forked from somewhere, what was inherited.>
- **v1 (current):** <First shipped version's scope.>
- **Currently working on:** <Active version + which phase.>

**Up next after current version:**
- **v1.x / v2 / etc.:** <Deferred items captured here.>

## 3. Tech stack (locked)

- **Framework:** <e.g., React 18 + TypeScript + Vite>
- **Styling:** <e.g., Tailwind CSS v4 + shadcn/ui>
- **State:** <e.g., Zustand>
- **Backend:** <e.g., Vercel Serverless Functions, none, etc.>
- **Deploy:** <e.g., Vercel from main branch on example.vercel.app>
- **Repo:** <github.com/AarvinGeorge/example>

## 4. Strategic constraints (always in play)

- **<Constraint 1>** — <description>
- **<Constraint 2>** — <description>
- **<Constraint 3>** — <description>

Common constraints to consider naming explicitly:
- Cost model (free forever vs. paid tier vs. usage-based)
- Build-time vs. runtime data pipeline
- Honest data disclosure (where applicable)
- Aesthetic / visual language commitments
- Naming conventions (project-specific rules)
- Privacy / data handling rules

## 5. Cowork-Claude's role on this project

Inherited from `../_cowork_operating_manual.md` Section 2. Specific emphases for THIS project:

- <Which of the 9 roles matter most here? E.g., "Heavy on storyteller because this is a public-facing project" or "Heavy on QA gate because this project has strict visual fidelity requirements">

## 6. The user's communication preferences

Inherited from `../_cowork_operating_manual.md` Section 1. No project-specific overrides unless noted.

<If project has unique preferences, add them here. Otherwise delete this whole subsection.>

## 7. The workflow we use

Inherited from `../_cowork_operating_manual.md` Section 3 (the 12-step iterative pattern with evolution rule). No project-specific overrides unless noted.

<If project has a unique workflow variation, document it here. Otherwise delete this whole subsection.>

## 8. Files and folder structure

**Planning folder (this directory):**
- `CLAUDE.md` (this file) — project-specific context
- `README.md` — quick-orientation for human readers
- `DESIGN.md` — design tokens, if applicable
- `01_prd_<project>_v<N>_<date>.md` — versioned product requirements
- `02_handoff_to_claude_code_v<N>_<date>.md` — paste-ready briefs for Claude Code
- <other planning artifacts>

**Code (subdirectory at `code/`):**
- Own git repo, points at <github URL>
- Branches: <main + any active feature branches>
- Deploy target: <Vercel / etc.>

## 9. Working defaults for Cowork-Claude on this project

Inherited from `../_cowork_operating_manual.md`. Project-specific defaults:

- <e.g., "Save planning artifacts to this folder, not workspace scratchpad">
- <e.g., "All public-facing copy goes through warm-storyteller voice (see operating manual responsibility #8)">
- <other project-specific defaults>

## 10. Open strategic questions

- <What's currently unresolved that affects future decisions?>
- <What experiments are pending?>
- <What user research / validation is queued?>

## 11. Decision log

For project-level decisions (identity, workflow, strategic constraints). For version-specific decisions, see the relevant PRD's Section 12.

- **<YYYY-MM-DD>** — Project created. Copied from `_starter_template.md`. Initial scope: <description>.
