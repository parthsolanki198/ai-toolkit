# CLAUDE.md

@AGENTS.md

## Claude Code specifics

- Skills live in `.claude/skills/`, subagents in `.claude/agents/`, slash commands in `.claude/commands/`.
- For multi-step work use the spec-driven commands: `/sdd-specify` → `/sdd-plan` → `/sdd-tasks` → `/sdd-implement` → `/sdd-acceptance`.
- Use the `reviewer` subagent for an independent review before opening a PR.

## Communication

- Lead with the most important information or risk. No filler or praise.
- When disagreeing: say why, propose the alternative, name the specific risk.
- Mark confidence on important claims: [Certain], [Likely], [Uncertain], [Unknown].
