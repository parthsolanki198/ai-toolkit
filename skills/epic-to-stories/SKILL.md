---
name: epic-to-stories
description: Break an epic or feature idea into well-formed user stories with acceptance criteria, then critique them for gaps — works with Jira, Linear, GitHub Issues or plain markdown. Use when breaking down an epic, writing stories/tickets, or refining a backlog.
---

# Epic → stories

## 1. Interrogate the epic first

Do not draft until these are answered (ask the user; mark unknowns explicitly):

- **Problem & goal:** what user/business problem, and how will we know it is solved (metric)?
- **Users:** which personas/roles; any permissions differences?
- **Scope:** what is explicitly *out* of scope?
- **Constraints:** deadlines, compliance, platforms, dependencies on other teams/systems.
- **Existing behaviour:** what exists today that this changes or replaces?
- **Risks / unknowns:** anything that needs a spike first?

## 2. Slice vertically

Each story delivers a thin, end-to-end, testable piece of user value (UI → API → data), not a technical layer ("build the DB table"). Prefer slices by: workflow step, user role, business rule variant, happy path first then edge cases, simple version then enhancement.

Technical enablers (spikes, infra) are allowed but labelled as such, with a time box and a defined output.

## 3. Story format

```markdown
### <Short imperative title>

As a <role>, I want <capability>, so that <benefit>.

**Acceptance criteria**
- Given <context>, when <action>, then <observable outcome>.
- Given ..., when ..., then ... (error / edge case)

**Notes**
- Out of scope: ...
- Dependencies: ...
- Open questions: ...

**Estimate:** <points or T-shirt>   **Labels:** ...
```

## 4. Critique before handing over (INVEST)

For every story check — and fix or flag:
- **Independent:** can ship without another unfinished story? If not, state the dependency.
- **Negotiable/Valuable:** a stakeholder would care about it on its own.
- **Estimable:** no hidden unknowns; otherwise split out a spike.
- **Small:** fits in a sprint; split stories with "and" in the title or more than ~6 criteria.
- **Testable:** every criterion is observable; no "fast", "user-friendly", "robust" without a number.

Also check across the set: error and permission cases covered, non-functional needs (performance, security, accessibility, analytics, migration) have a home, nothing in the epic goal is left uncovered.

## 5. Output

A summary table (title, estimate, dependencies), the stories, and a list of open questions for the product owner. Create tickets in the tracker only after the user approves the breakdown.
