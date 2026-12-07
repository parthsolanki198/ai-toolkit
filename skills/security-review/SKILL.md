---
name: security-review
description: Security review of code changes or a codebase, covering OWASP Top 10 risks, authentication and authorization, secrets, injection, dependencies and data exposure, with verified, exploit-described findings. Use for security reviews, before releasing auth/payment/PII features, or when asked "is this secure?".
---

# Security review

Report only issues you can describe as an attack: *attacker does X → gains Y*. Theoretical issues go under "hardening".

## 1. Map the attack surface

- Entry points: HTTP routes, message consumers, file uploads, webhooks, CLI args, scheduled jobs reading external data.
- Trust boundaries: where untrusted data enters, where privileges change.
- Sensitive assets: credentials, tokens, PII, payment data, admin functions.

## 2. Check

**Authentication & sessions**
- Every non-public route requires auth; tokens verified (signature, issuer, audience, expiry); no `alg: none`.
- Session cookies `HttpOnly`, `Secure`, `SameSite`; logout/rotation invalidates sessions.

**Authorization** (most common real bug)
- Object-level: user can only access *their* records (`WHERE owner_id = :currentUser`), not just "is logged in".
- Function-level: admin endpoints check role server-side. Client-side hiding is not authz.
- Mass assignment: request bodies cannot set `role`, `ownerId`, `price`.

**Injection**
- SQL/NoSQL: parameterized queries only; no string-built queries, no user input in `$where`/operators.
- Command: no shell with user input; use arg arrays.
- Path traversal: normalize and confine file paths.
- XSS: output encoding by default; review every `dangerouslySetInnerHTML`/`v-html`/`innerHTML`.
- SSRF: user-supplied URLs fetched server-side need an allowlist; block internal ranges and metadata endpoints.

**Secrets & data**
- No secrets in code, config committed to git, logs, error messages or client bundles.
- PII minimized in logs; encrypted in transit; at rest where required.
- Errors to clients are generic; details go to logs.

**Dependencies & config**
- Run the ecosystem's audit (`npm audit`, `mvn dependency-check`, `pip-audit`, `trivy`) and triage criticals that are reachable.
- CORS not `*` with credentials; security headers (CSP, HSTS, X-Content-Type-Options).
- Rate limiting on login, signup, password reset, expensive endpoints.

## 3. Report

```
### [HIGH] IDOR on GET /api/invoices/{id} — src/invoices/controller.ts:31
Attack: authenticated user iterates ids → reads other customers' invoices (PII, amounts).
Evidence: handler loads by id without owner check.
Fix: scope query by session user id; add test for cross-tenant access → 404.
```

Severity: CRITICAL (remote, unauthenticated, high impact) / HIGH / MEDIUM / LOW. End with "Not reviewed" for areas you did not cover.
