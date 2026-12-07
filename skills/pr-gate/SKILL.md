---
name: pr-gate
description: Pre-merge checklist that decides whether a branch is ready to open or merge as a PR — build, tests, scope, migrations, config, docs and rollback. Use before opening a PR, before merging, or when asked "is this ready?".
---

# PR gate

Run every check; report each as PASS / FAIL / N/A with evidence. Any FAIL means "not ready" and must say what to do.

## Checks

| # | Check | How |
|---|-------|-----|
| 1 | Builds cleanly | Run the project build. Paste the last lines of output. |
| 2 | Tests pass | Run the full test suite, not just new tests. |
| 3 | New behaviour is tested | Each behaviour change has a test that fails without the change. |
| 4 | Lint / format / type-check | Run the configured tools. |
| 5 | Scope is tight | Diff contains only what the PR title describes. No drive-by refactors, debug code, commented-out code, stray files. |
| 6 | No secrets | Grep the diff for keys, tokens, passwords, private URLs, `.env` content. |
| 7 | Backward compatibility | API, event, DB and config changes are additive, or the breaking change is versioned and announced. |
| 8 | Migrations are safe | Reversible or explicitly one-way; no long table locks; expand → migrate → contract for renames/drops. |
| 9 | Config & env | New env vars/flags documented and set for every environment; safe defaults. |
| 10 | Observability | New failure modes are logged/metered; no sensitive data in logs. |
| 11 | Docs | README / API docs / changelog updated when user-visible behaviour changed. |
| 12 | Rollback | You can say how to roll back: revert, flag off, or migration down. |

## Output

```
PR gate: READY | NOT READY
1 Build ........ PASS  (mvn verify: BUILD SUCCESS)
2 Tests ........ FAIL  (OrderServiceTest.refund fails: expected 2, got 0) → fix before merge
...
Rollback: revert commit; migration V12 is additive, no down needed.
```

Do not mark READY on anything you did not actually run.
