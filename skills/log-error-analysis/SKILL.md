---
name: log-error-analysis
description: Analyse application or platform logs to find, group and explain errors — cluster by signature, correlate with deploys and traffic, and trace a single request end to end. Use when given logs, asked "what's going wrong in prod", investigating an error spike, or reading cloud logging output.
---

# Log and error analysis

## 1. Bound the window

- Start/end time with timezone, environment, service(s). Get the deploy/config change history for the same window.
- Pull logs with a filter, not everything: severity ≥ WARNING, service name, time range. Note the query you used so it can be rerun.

## 2. Group errors by signature

Normalize each error message — strip IDs, timestamps, numbers, UUIDs — and group. For each group record:

| Signature | Count | First seen | Last seen | Services | Example trace/request ID |
|-----------|-------|------------|-----------|----------|--------------------------|

Sort by count *and* by novelty: a new signature with 50 hits after a deploy beats an old one with 5,000 that has always been there.

## 3. Separate signal from noise

- Baseline: compare with the same window yesterday/last week. Errors that are always present are not today's cause (but may be worth a ticket).
- Cascades: a dependency timing out produces errors in every caller. Find the earliest failing component in time and in the call chain.
- Client vs server: 4xx spikes often mean a client/bot or a contract change; 5xx means us.

## 4. Follow one request end to end

Pick an example from the top group, search by its trace/correlation ID across services, and reconstruct the path: entry → each hop → where it failed and with what input.

## 5. Correlate

- With deploys and config changes (exact times).
- With traffic and latency metrics.
- With dependency health (database, queue, third-party status).

## 6. Report

```
Window: 2026-01-10 09:00–10:00 UTC, prod, checkout + payments
Top issue: "Timeout calling payment-gateway after 5000ms" — 1,284 hits, new since 09:07
Started: 2 min after deploy of payments v2.3 (connection pool reduced 50 → 5)
Impact: ~8% of checkouts failed (5xx)
Evidence: trace abc123 shows pool wait 4.9s before call
Next step: roll back v2.3 or restore pool size; confirm error rate returns to baseline
Other groups: <list, marked pre-existing/noise>
```

Mark inferences as [Likely] when not directly shown by the logs.
