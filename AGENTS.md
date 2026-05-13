# Agent instructions (this repository)

Agents working in this repo should follow the **Linear-driven autonomous development** workflow below. Authoritative behavior lives in:

- `.cursor/skills/autonomous-linear-dev/SKILL.md` — **read first** with the Read tool when executing the workflow (kept compact for performance).
- `.cursor/skills/autonomous-linear-dev/reference.md` — skill routing tables, pre-gate checklists, Phase 6 vs DoD, execution modes, quick-plan / PR templates.

Optional Cursor rule (attach when useful): `.cursor/rules/autonomous-linear-dev.mdc`

## When this workflow applies

Use it whenever the user:

- Provides a **Linear issue id** (e.g. `TEAM-123`), or  
- Asks for **autonomous / end-to-end implementation from a ticket**, or  
- References **autonomous-linear-dev** or **AGENTS** in the context of shipping a ticket.

## Phase 1 — Linear intake (MCP)

1. Call Linear MCP **`get_issue`** with the issue `id`; set **`includeRelations: true`**.
2. Call **`list_comments`** for the same `issueId`; paginate if there are more comments.
3. Synthesize: summary, description, acceptance criteria (from fields or body), decisions from comments, and impact of related/blocked issues.

## Phase 2 — Pre-gate (before quick plan; no implementation yet)

Still **no** feature code, branch churn, broad refactors, schema changes, or new dependencies.

In **order**, read and follow each skill under `.cursor/skills/heaptrace-skills-main/` (full table in `reference.md`):

1. `repo-analysis/SKILL.md`  
2. `context-management/SKILL.md`  
3. `project-memory/SKILL.md`  
4. `task-decomposition/SKILL.md`  
5. `impact-analysis/SKILL.md`  

After this block, output **`Skills read this phase:`** with every `SKILL.md` path read (see verification section below).

## Phase 3 — Quick plan + mandatory stop

1. Write the **quick implementation plan** using the template in `reference.md`.
2. End with this **exact** line (verbatim):

   `This is the quick plan I will proceed with. Reply **approve** (or list changes) to continue.`

3. **Stop** and wait for the user. Continue only after clear approval (`approve`, `approved`, `proceed`, `lgtm`, `continue`) or after incorporating plan changes and repeating the same closing line.

## Phase 4 — After approval (automated continuation)

Follow the **post-approval pipeline** in `SKILL.md` in order. For each step, **read** the corresponding `SKILL.md` under `.cursor/skills/heaptrace-skills-main/` (and `lead-engineer/pr-strategy` when useful) — do not replace with a generic checklist. Use `reference.md` for conditional skills (API, DB, e2e, cloud, UX, load).

Summary:

1. Branch aligned to ticket; scope tight to AC.  
2. **feature-plan** — detailed plan mapped to AC.  
3. **feature-work** — implement in slices; run tests and linters.  
4. **find-fix** loop until validations are stable.  
5. **code-review** → **sec-audit**; add **arch-review** / **scalability-review** / **perf-audit** when warranted.  
6. **test-gen** and other **qa/** / **automation-qa/** skills as the ticket needs; **regression-check** before done. Phase 6 breadth is **ticket-scoped**; Definition of Done in `SKILL.md` is **mandatory per repo commands** (see `reference.md` if unclear).  
7. **smart-commit**; **pr-strategy** when the PR needs structured messaging; **release-notes** only if needed.

## Quality bar (explicit every time)

Cover in review: correctness, architecture consistency, scalability, security, edge cases, performance, maintainability, error handling, observability, and test coverage vs acceptance criteria.

## Principles

- Staff-level judgment: risks, failure modes, and validation before shipping.  
- Prefer existing project patterns; respect “ask before adding” rules inside **feature-plan** / **feature-work**.  
- No AI attribution in commits or PRs (per skills).  
- Iterate until AC and quality bar are met, not after a single pass.

## How the user starts you

Include the Linear id in the first message, for example: `Implement TEAM-123 using the repo agent workflow.` You may also @ the **autonomous-linear-dev** skill for stronger routing.

## How the user can verify skills were used

1. **Tool trace** — Look for **Read** actions on paths under `.cursor/skills/heaptrace-skills-main/` or `.cursor/skills/autonomous-linear-dev/`.  
2. **Mandatory report** — After each major phase, output **`Skills read this phase:`** listing every `SKILL.md` read in that phase (repo-relative paths). Phases: Linear intake → pre-gate block → quick plan only → after **feature-plan** → after **feature-work** → after validation → after review+security → after QA/regression → before final PR/commit summary. If none read, `Skills read this phase: none` plus one-line reason.
