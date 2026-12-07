---
name: resilience-patterns
description: Make service-to-service calls and background jobs survive failures — timeouts, retries with backoff, idempotency, circuit breakers, bulkheads, fallbacks and graceful degradation. Use when adding an outbound call, a queue consumer, a scheduled job, or reviewing failure handling.
---

# Resilience patterns

Assume every dependency will be slow, down or wrong at some point. Decide in advance what your code does then.

## For every outbound call

1. **Timeout** — connect and read timeouts, always explicit. Total budget must fit inside your own caller's timeout.
2. **Retry** — only if the operation is idempotent (or carries an idempotency key). Exponential backoff with jitter, max 2–3 attempts, retry only transient errors (timeouts, 502/503/504, 429 honouring `Retry-After`). Never retry 4xx validation errors.
3. **Circuit breaker** — stop calling a dependency that is failing; fail fast and probe periodically.
4. **Bulkhead** — separate pools/limits per dependency so one slow service cannot exhaust all threads/connections.
5. **Fallback** — cached value, default, degraded feature, or a clear error. Decide which explicitly; do not silently return wrong data.

## Retry storms

Retries multiply at each layer (3 layers × 3 retries = 27 calls). Retry at one layer only, usually the one closest to the failing dependency.

## Idempotency

- Operations with side effects (charge, send, create) accept a client-generated key; the server stores key → result.
- Consumers are idempotent: dedupe by message ID, or make the write naturally idempotent (upsert, set-state rather than increment).

## Queues and background jobs

- At-least-once delivery is the norm; design for duplicates and reordering.
- Dead-letter queue after N failures, with alerting and a replay path.
- Poison messages must not block the queue.
- Jobs are restartable: checkpoint progress, process in batches, tolerate a crash at any line.

## Graceful degradation and shutdown

- Rank features by importance; non-critical ones (recommendations, analytics) fail open.
- On shutdown: stop accepting work, finish in-flight requests within a deadline, then exit.
- Health checks: liveness = process is not stuck; readiness = can serve traffic (do not fail liveness because a dependency is down).

## Review checklist

- [ ] Every remote call has a timeout
- [ ] Retries only on idempotent operations, with backoff + jitter + cap
- [ ] Failure of each dependency has a defined behaviour
- [ ] Duplicate messages/requests are harmless
- [ ] Failures are logged with correlation IDs and counted in metrics
