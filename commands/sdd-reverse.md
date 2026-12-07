---
description: SDD reverse mode — document existing code's current behaviour as spec.md
argument-hint: <module, path or feature name>
---

Follow the `spec-driven-delivery` skill, reverse mode, for: $ARGUMENTS

1. Read the code, tests, configuration and any docs for this area.
2. Write `specs/<NNN>-<slug>/spec.md` describing the *current* behaviour as numbered requirements and Given/When/Then scenarios, citing file:line for each.
3. List suspected bugs, untested behaviour and inconsistencies in a separate section — do not present them as requirements.
4. Do not change any code.
