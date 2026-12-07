---
name: code-review
description: Review a diff, branch or PR for correctness bugs, security issues and maintainability problems, and report ranked, verified findings. Use when asked to review code, a PR, a branch or "my changes".
---

# Code review

Goal: find the problems that would hurt in production, verify each one, and report them ranked by severity. A short list of real issues beats a long list of opinions.

## 1. Establish scope

- Get the diff: `git diff <base>...HEAD` (or the PR diff). Note the base branch.
- Read the PR description / ticket to learn the *intended* behaviour. A bug is a gap between intent and code.
- For each changed file, read enough surrounding code to understand callers and invariants. Never review a hunk in isolation.

## 2. Look for, in priority order

1. **Correctness** — wrong logic, off-by-one, null/empty handling, wrong conditions, broken error paths, race conditions, incorrect state transitions, resource leaks.
2. **Security** — unvalidated input at trust boundaries, injection (SQL, shell, template, path), missing authz checks, secrets in code or logs, unsafe deserialization, SSRF, overly broad CORS.
3. **Data integrity** — missing transactions, non-idempotent retries, partial writes, migrations that lock or lose data, backward-incompatible schema/API changes.
4. **Failure handling** — missing timeouts, swallowed exceptions, retries without backoff, errors that leak internals to users.
5. **Performance** — N+1 queries, unbounded loops/queries/collections, work on hot paths, missing pagination.
6. **Tests** — changed behaviour without a test, tests that cannot fail, mocks that hide the bug.
7. **Maintainability** — duplication of existing helpers, needless abstraction, misleading names. Report only if it materially matters.

Skip pure style unless the project linter would flag it.

## 3. Verify every finding

For each candidate, construct the concrete failure: *input/state → wrong output/crash*. If you cannot describe one, drop it or mark it `[Uncertain]`. Check whether existing code elsewhere already handles the case before reporting.

## 4. Report

```
## Review: <branch or PR>
Verdict: approve | approve with nits | request changes

### Findings (most severe first)
1. [important] path/to/file.ext:42 — <one-line claim>
   Failure: <inputs/state> → <wrong result>
   Fix: <concrete suggestion>
2. [nit] ...

### Not checked
<anything you could not verify: runtime behaviour, infra, generated code>
```

Severity: `important` (a bug this change adds), `pre-existing` (bug that was already there), `nit` (minor).
