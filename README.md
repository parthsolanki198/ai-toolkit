# ai-toolkit

A portable, tool-agnostic kit of AI coding-agent assets: skills, subagents, spec-driven-delivery commands, a safety hook and project templates. Works with **Claude Code** out of the box; the commands and `AGENTS.md` also work in **Cursor**, and `AGENTS.md` is read by Codex, Copilot and others.

## What's inside

```
templates/
  AGENTS.md            project guidance for any agent (fill in the <...> parts)
  CLAUDE.md            Claude Code entry point, imports AGENTS.md
skills/                each folder has a SKILL.md
  code-review          ranked, verified review findings
  pr-gate              pre-merge readiness checklist
  root-cause-analysis  reproduce → evidence → hypothesis → proven fix
  postmortem           blameless incident write-up
  log-error-analysis   group errors, correlate with deploys, trace a request
  performance-analysis baseline → profile → fix one thing → re-measure
  api-contract-design  REST contracts, errors, pagination, versioning
  database-engineering schema, safe migrations, indexes, query plans
  transactions-concurrency  races, locking, idempotency, outbox
  resilience-patterns  timeouts, retries, circuit breakers, queues
  security-review      OWASP-style review with attack-described findings
  observability        logs, metrics, tracing, SLOs, alerts
  kubernetes-config    production-ready manifests and overlays
  java-backend         Spring Boot / Quarkus services
  nextjs-frontend      App Router, Server/Client boundaries, caching
  epic-to-stories      interrogate an epic, slice, write and critique stories
  spec-driven-delivery spec → plan → tasks → implement → acceptance
agents/                Claude Code subagents
  engineer  reviewer  firefighter  planner
commands/              slash commands (Claude Code and Cursor)
  sdd-specify  sdd-plan  sdd-tasks  sdd-implement  sdd-acceptance  sdd-reverse
hooks/
  guard.sh             blocks destructive shell commands (force-push to main, rm -rf /, terraform destroy, ...)
  settings.example.json
```

## Install

Into one project (copies skills, agents, commands, hook, and creates `AGENTS.md`/`CLAUDE.md` if missing):

```bash
./install.sh /path/to/your-project
```

```powershell
.\install.ps1 -Target C:\path\to\your-project
```

Globally for Claude Code (skills, agents and commands available in every project):

```bash
./install.sh --global
```

```powershell
.\install.ps1 -Global
```

Then edit `AGENTS.md` in the project: stack, commands, conventions, domain notes. That file is where most of the value comes from.

## Use

- Claude Code picks skills automatically from their descriptions; you can also ask by name ("use the root-cause-analysis skill").
- Subagents: "ask the reviewer agent to review my branch".
- Spec-driven flow: `/sdd-specify add refunds to orders` → `/sdd-plan specs/001-order-refunds` → `/sdd-tasks ...` → `/sdd-implement ...` → `/sdd-acceptance ...`.

## Guard hook

`guard.sh` runs before every Bash tool call and blocks a short list of destructive commands. It is a seatbelt against accidents, not a security boundary — keep using Claude Code permissions for real control. It needs `bash` (Git Bash on Windows). Extend the patterns for your own risky commands.

## Customising

- Skills are plain markdown. Copy one, rename the folder and the `name:` field, and edit. Keep the `description:` specific — it decides when the skill triggers.
- Add stack-specific skills (your ORM, your cloud provider, your design system) in your own project, not here, to keep this kit generic.

## License

© 2026 Parth Solanki. Licensed under [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) — see [LICENSE](LICENSE).

Free to use and adapt for non-commercial purposes with credit to Parth Solanki; changes must be shared under the same license. Selling it or bundling it into a paid product is not allowed without permission.
