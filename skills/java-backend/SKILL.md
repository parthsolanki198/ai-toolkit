---
name: java-backend
description: Build and review Java backend services (Spring Boot, Quarkus) — layering, validation, exception handling, persistence, configuration, testing and production readiness. Use for Java service features, refactors, reviews or new microservices.
---

# Java backend (Spring Boot / Quarkus)

Check the Java and framework versions in the build file before choosing APIs.

## Structure

- Organize by feature/domain, not by technical layer across the whole app.
- Thin controllers/resources: map HTTP ↔ DTOs, call a service. Business rules live in services/domain objects.
- DTOs at the edge, entities inside. Never return JPA entities from controllers (lazy-loading, over-exposure, accidental coupling).
- Constructor injection; final fields; no field injection.

## Validation and errors

- Bean Validation (`@Valid`, `@NotNull`, `@Size`...) on request DTOs; domain invariants enforced in the domain, not only at the edge.
- One global exception mapper (`@ControllerAdvice` / `ExceptionMapper`) producing a consistent error body. Map domain exceptions to 4xx; unknown exceptions to 500 with a generic message and a logged correlation ID.
- Do not catch `Exception` and continue; do not log-and-rethrow (double logs).

## Persistence

- Watch for N+1: check generated SQL; use fetch joins / entity graphs / projections.
- `@Transactional` at the service layer, as narrow as possible; no remote calls inside (see `transactions-concurrency`).
- Optimistic locking with `@Version` on entities updated concurrently.
- Schema via migrations (Flyway/Liquibase), never `ddl-auto=update` outside local dev.

## Configuration

- Typed config (`@ConfigurationProperties` / `@ConfigMapping`); validate at startup; fail fast on missing required config.
- Secrets from the environment or a secret manager, never in `application.*` committed to git.
- Profiles for environments; defaults safe for production.

## Outbound calls

Declarative clients with explicit timeouts; retries and circuit breakers via a resilience library on idempotent calls only (see `resilience-patterns`).

## Observability

- Structured (JSON) logs with correlation/trace IDs (MDC); no PII or secrets.
- Metrics via Micrometer / MicroProfile Metrics; health endpoints split into liveness and readiness.
- Distributed tracing via OpenTelemetry where available.

## Testing

- Unit tests for domain logic (no framework, fast).
- Slice/integration tests for web and persistence layers; Testcontainers for a real database instead of in-memory substitutes.
- Contract tests for APIs consumed by other teams.

## Review checklist

- [ ] No entities leaked over the API
- [ ] Validation on every input DTO
- [ ] Consistent error mapping; no swallowed exceptions
- [ ] Transactions scoped, no N+1
- [ ] Timeouts on all outbound calls
- [ ] Config validated, no secrets committed
- [ ] Tests at the right level, real DB for persistence
