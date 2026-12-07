---
name: spec-driven-delivery
description: Deliver a feature through explicit artifacts — spec, plan, tasks, implementation and acceptance check — stored in the repo so humans and agents share one source of truth. Use for any feature larger than a small fix, or when the user mentions SDD, specs or the /sdd-* commands.
---

# Spec-driven delivery (SDD)

Artifacts live in `specs/<NNN>-<feature-slug>/`. Each phase has a gate: do not start the next phase until the user approves the current artifact.

```
specs/012-order-refunds/
  spec.md     what and why (no implementation)
  plan.md     how: design, files, risks
  tasks.md    ordered, checkable steps
  acceptance.md  evidence that the spec is met
```

## Phase 1 — Specify (`spec.md`)

- Problem, goals, non-goals, users.
- Functional requirements as numbered, testable statements (`FR-1 ...`).
- Acceptance scenarios in Given/When/Then, each linked to FRs.
- Non-functional requirements: performance, security, compliance, accessibility.
- Open questions — mark `[NEEDS CLARIFICATION]` instead of guessing.

No technology choices in the spec.

## Phase 2 — Plan (`plan.md`)

- Current state: relevant modules and how they work today (read the code).
- Approach and the alternatives rejected, with reasons.
- Data model, API and event changes; migration strategy; backward compatibility.
- Failure modes, security considerations, observability.
- Test strategy mapped to acceptance scenarios.
- Rollout and rollback.

## Phase 3 — Tasks (`tasks.md`)

- Small steps (each ≲ half a day), ordered by dependency, each leaving the build green.
- Test-first where practical: the task that adds behaviour starts with its failing test.
- Each task references the FRs it serves. Format: `- [ ] T3 (FR-2) Add refund endpoint validation + tests`.

## Phase 4 — Implement

- Work one task at a time; tick it off in `tasks.md` only after its tests pass.
- If reality diverges from the plan, stop and update `plan.md` (and tell the user) before continuing.

## Phase 5 — Acceptance (`acceptance.md`)

For every acceptance scenario and FR: status (met / not met / partially), and evidence — test name, command output, screenshot or manual check performed. List anything not verified.

## Reverse mode

For existing code with no spec: read the code and tests, write `spec.md` describing *current* behaviour (marking suspected bugs separately), then proceed with changes as normal.
