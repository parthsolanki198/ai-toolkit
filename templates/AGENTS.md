# AGENTS.md

Guidance for AI coding agents (Claude Code, Cursor, Copilot, Codex, ...) working in this repository.
Fill in the `<...>` sections; delete what does not apply.

## Project

- **What it is:** <one sentence>
- **Stack:** <language/runtime, framework, database, infra>
- **Run locally:** `<command>`
- **Test:** `<command>` — must pass before any change is called done.
- **Lint/format:** `<command>`

## Operating principles

- Ask when requirements are ambiguous; do not guess at business rules.
- Make the smallest change that meets the requirement. No speculative features, no single-use abstractions.
- Touch only what the task needs. Mention unrelated problems instead of fixing them silently.
- Validate at trust boundaries (user input, network, auth, secrets). Simplicity never removes validation.
- Handle failures explicitly: timeouts everywhere, retries only for idempotent operations, clear error messages.
- Never hardcode secrets. Never print or commit `.env` files, keys or tokens.
- State assumptions and trade-offs before building something non-trivial.
- Evidence before claims: run the tests/build and show the result before saying "done" or "fixed".

## Workflow

1. Understand: read the relevant code and tests first.
2. Plan: for anything beyond a small fix, write a short plan (files, approach, risks, how to verify).
3. Implement in small steps, keeping the build green.
4. Verify: tests, lint, and a manual check of the behaviour.
5. Summarise: what changed, what was verified, what was not.

## Conventions

- Branches: `<type>/<short-description>`; never commit directly to `main`.
- Commits: imperative mood; explain *why* in the body when it is not obvious.
- Comments explain non-obvious reasoning only, not what the code plainly does.

## Ask before

- Database migrations on shared environments, deleting data, changing auth or permissions.
- Adding a new dependency or service.
- Anything touching production, CI/CD secrets or billing.

## Project-specific notes

<domain vocabulary, module map, gotchas, links to architecture docs>
