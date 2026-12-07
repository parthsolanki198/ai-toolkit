---
name: api-contract-design
description: Design or review HTTP/REST API contracts — resources, methods, status codes, errors, pagination, versioning, idempotency and OpenAPI. Use when adding or changing an endpoint, designing a new API, or reviewing an API for consistency and compatibility.
---

# API contract design

Design the contract before the implementation. The contract is a promise to clients; changing it later is expensive.

## Resources and methods

- Nouns for resources (`/orders/{id}`), plural collections. Actions that do not fit CRUD become sub-resources (`POST /orders/{id}/cancel`).
- `GET` safe and cacheable; `PUT`/`DELETE` idempotent; `POST` creates or triggers; `PATCH` partial update (document merge semantics).
- Do not expose internal IDs, table structure or enum names you might rename.

## Status codes

| Case | Code |
|------|------|
| Created | 201 + `Location` header |
| Accepted for async processing | 202 + status URL |
| No body | 204 |
| Validation error | 400 (or 422, pick one project-wide) |
| Not authenticated / not allowed | 401 / 403 |
| Not found (or hidden for authz) | 404 |
| Conflict / version mismatch | 409 / 412 |
| Rate limited | 429 + `Retry-After` |

## Errors

One error shape everywhere, e.g. RFC 9457 Problem Details:
```json
{ "type": "https://example.com/errors/validation", "title": "Invalid request",
  "status": 400, "detail": "amount must be positive", "instance": "/orders",
  "errors": [{ "field": "amount", "message": "must be positive" }] }
```
Never return stack traces, SQL or internal hostnames.

## Collections

- Paginate every list endpoint from day one. Prefer cursor pagination for large or changing data; cap `limit`.
- Filtering and sorting via explicit, documented query params; whitelist sortable fields.

## Idempotency and concurrency

- `POST` that creates money movement, orders or messages accepts an `Idempotency-Key` header; store key → response for a retention window.
- Optimistic concurrency with `ETag` + `If-Match`, or a `version` field → 409/412 on mismatch.

## Evolution

- Additive changes only within a version: new optional fields, new endpoints. Clients must ignore unknown fields.
- Breaking changes (removing/renaming fields, changing types or semantics) need a new version and a deprecation period (`Deprecation`/`Sunset` headers).

## Security

- AuthN on every endpoint unless explicitly public; authZ per resource (check ownership, not only role).
- Validate type, range, length and format of every input; reject unknown fields if the framework allows.

## Deliverable

An OpenAPI spec (or the project's equivalent) with examples for success and each error case, plus a list of compatibility impacts for existing clients.
