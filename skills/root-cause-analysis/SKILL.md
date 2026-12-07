---
name: root-cause-analysis
description: Systematic root-cause investigation for bugs, failing tests, errors and production incidents — reproduce, gather evidence, form and test hypotheses, then fix the cause rather than the symptom. Use for "why does this fail", "root cause", stack traces, flaky tests or unexpected behaviour.
---

# Root-cause analysis

Rule: no fix until the cause is proven. A fix that makes the symptom disappear without an explanation is a guess.

## 1. Define the problem precisely

- Expected vs actual behaviour, in one sentence each.
- When did it start? What changed around then (deploys, config, dependencies, data, traffic)?
- Scope: every user or some? every environment? every request or a pattern?

## 2. Reproduce

- Find the smallest reliable reproduction: a failing test, a curl, a script.
- If it is intermittent, find what varies: timing, ordering, data, concurrency, environment. Run it in a loop to get a failure rate.
- Cannot reproduce? Collect more evidence (step 3) before theorising.

## 3. Gather evidence

- Read the *full* error and stack trace; the first exception is usually the real one, later ones are fallout.
- Logs around the failure time, correlated by request/trace ID.
- `git log` / `git bisect` between last-good and first-bad.
- Inputs and state at the moment of failure (DB rows, payloads, config values).

## 4. Hypothesise and test

- List 2–4 candidate causes, most likely first, each with the evidence for and against.
- Design a test that distinguishes them (one that would *fail* if the hypothesis is wrong). Change one variable at a time.
- Keep a short log: hypothesis → experiment → result.

## 5. Confirm the root cause

Ask "why?" until you reach something that, if changed, prevents the whole class of failure — not just this instance. Stop at a cause you can act on.

## 6. Fix and prove

1. Write a test that reproduces the bug and fails.
2. Make the minimal fix at the root.
3. Test passes; full suite passes.
4. Check for the same bug pattern elsewhere in the codebase.

## Report

```
Symptom:     <what users saw>
Root cause:  <the actual defect, file:line>
Evidence:    <log lines, repro, bisect result>
Fix:         <change, and why it addresses the cause>
Prevention:  <test added, guard, alert, follow-up>
```
