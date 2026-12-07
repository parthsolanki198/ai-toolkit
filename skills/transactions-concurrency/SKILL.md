---
name: transactions-concurrency
description: Get transactions, locking, isolation and concurrent updates right — lost updates, double processing, race conditions, outbox pattern. Use when code updates shared state, handles payments/inventory/counters, processes messages, or when a bug looks like a race.
---

# Transactions and concurrency

## Classic failure modes

| Problem | Example | Fix |
|---------|---------|-----|
| Lost update | Two requests read balance 100, both write 100−10 | Atomic update (`SET x = x - 10`), optimistic version check, or `SELECT ... FOR UPDATE` |
| Check-then-act | "If no row exists, insert" from two threads | Unique constraint + handle the duplicate-key error |
| Double processing | Message redelivered after a crash | Idempotent consumer: dedupe table keyed by message ID in the same transaction |
| Dual write | Save to DB then publish event; crash in between | Transactional outbox |
| Long transaction | HTTP call inside a DB transaction | Do remote calls outside; keep transactions short |

## Rules

- Let the database enforce invariants (unique, check, FK) — application checks alone race.
- Keep transactions short and free of network calls, sleeps and user interaction.
- Prefer optimistic locking (version column → retry on conflict) for low-contention data; pessimistic locks for hot rows where retries would storm.
- Know your isolation level. Postgres default is READ COMMITTED: two transactions can both pass a check. Use SERIALIZABLE (and retry on serialization failure) or explicit locks when correctness depends on reads.
- Lock rows in a consistent order to avoid deadlocks; retry on deadlock errors.
- Retries must be safe: only retry idempotent operations, with backoff and a cap.

## Transactional outbox

1. In the same transaction as the business write, insert an `outbox` row (event payload, key, created_at).
2. A relay polls (or uses CDC) and publishes, marking rows sent.
3. Consumers dedupe by event ID — delivery is at-least-once.

## Framework notes

- Spring: `@Transactional` only works on public methods called through the proxy (not self-invocation); checked exceptions do not roll back by default.
- Async/reactive code: a transaction is bound to a thread/context — do not assume it follows a callback.

## Testing

Write a test that runs the operation concurrently (e.g. 20 threads, same entity) and asserts the invariant (final balance, single row, one email sent).
