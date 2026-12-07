---
name: observability
description: Add or review logging, metrics, tracing, dashboards and alerts so a service's failures are visible and diagnosable — structured logs, RED/USE metrics, SLOs and actionable alerts. Use when building a new service, adding a feature with new failure modes, or after an incident revealed a visibility gap.
---

# Observability

Aim: when something breaks, an on-call engineer can tell *what*, *where* and *since when* within minutes, without adding code.

## Logs

- Structured (JSON), one event per line, consistent field names: `timestamp`, `level`, `service`, `trace_id`, `span_id`, `message`, plus context (`order_id`, `user_id` hashed if sensitive).
- Levels mean something: ERROR = needs a human; WARN = degraded but handled; INFO = business-relevant events; DEBUG off in prod.
- Log once, at the boundary that handles the error, with the cause and context. No log-and-rethrow.
- Never log secrets, tokens, passwords, full card numbers or unnecessary PII.

## Metrics

- Requests (RED): **R**ate, **E**rrors, **D**uration (histograms, not averages) per endpoint/consumer.
- Resources (USE): **U**tilization, **S**aturation, **E**rrors for pools, queues, CPU, memory.
- Business metrics: orders created, payments failed, messages processed — often the first signal.
- Keep label cardinality bounded: no user IDs or raw URLs as labels.

## Tracing

- OpenTelemetry instrumentation for inbound and outbound calls; propagate trace context across HTTP and messaging.
- Put the `trace_id` in every log line so logs and traces join.

## SLOs and alerts

- Define SLIs from the user's perspective (availability, latency at p95/p99, freshness for pipelines) and an SLO target.
- Alert on symptoms (SLO burn rate, error rate, queue age), not on every cause (CPU 80%).
- Every alert is actionable and links to a runbook: what it means, how to check, how to mitigate. Delete alerts nobody acts on.

## Dashboards

One overview per service: traffic, errors, latency, saturation, dependencies, recent deploys marked. Drill-down dashboards are secondary.

## Review checklist

- [ ] New failure paths produce a log with context and a metric increment
- [ ] Trace context propagated through new calls and messages
- [ ] No sensitive data in logs or metric labels
- [ ] Alert + runbook for any new critical path
