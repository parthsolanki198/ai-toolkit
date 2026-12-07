---
name: postmortem
description: Write a blameless incident postmortem with timeline, impact, root cause, contributing factors and owned action items. Use after an outage, incident, failed deploy or near miss, or when asked for a postmortem / incident report / RCA document.
---

# Postmortem

Blameless: describe what the *system* allowed to happen. Name roles, not people, when describing mistakes.

## Gather first

- Alert / detection time, first user report, mitigation time, resolution time (with timezone).
- Deploys, config changes and traffic events in the window before the incident.
- Logs, dashboards, chat transcripts. Every timeline entry needs a source.

## Template

```markdown
# Postmortem: <short title> (<YYYY-MM-DD>)

**Status:** draft | reviewed   **Severity:** SEV1–4   **Duration:** <start → resolved>

## Summary
Two or three sentences: what broke, who was affected, how it was fixed.

## Impact
- Users/requests affected (numbers, %), regions, features.
- Data loss or corruption: yes/no, details.
- SLO/error budget consumed.

## Timeline (UTC)
| Time | Event | Source |
|------|-------|--------|
| 09:02 | Deploy v1.42 to prod | CI log |
| 09:07 | Error rate alert fires | Monitoring |

## Root cause
The defect, and the mechanism by which it caused the impact.

## Contributing factors
Why it was not caught earlier or contained faster: missing test, alert gap, unclear runbook, risky deploy process...

## What went well / what went poorly
Short bullets each.

## Action items
| Action | Type (prevent/detect/mitigate) | Owner | Due | Ticket |
|--------|-------------------------------|-------|-----|--------|
```

## Quality bar

- Detection time and time-to-mitigate are explicit.
- Every action item is specific, owned and dated; "be more careful" is not an action.
- At least one action addresses detection, not only prevention.
- Facts you could not confirm are marked `[Unverified]`.
