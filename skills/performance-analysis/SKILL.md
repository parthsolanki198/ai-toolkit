---
name: performance-analysis
description: Measure, locate and fix performance problems in APIs, databases and web frontends — baseline first, profile to find the bottleneck, change one thing, re-measure. Use for "it's slow", latency or throughput issues, load testing, Core Web Vitals or before/after performance comparisons.
---

# Performance analysis

Never optimize without a measurement. Guessing the bottleneck is usually wrong.

## 1. Define the target

- Which operation, under what load, measured how? e.g. "`GET /orders` p95 < 300 ms at 50 rps with 1M orders".
- Percentiles (p50/p95/p99), not averages. Throughput and error rate alongside latency.

## 2. Baseline

- Reproducible environment and data volume close to production.
- Backend: a load test script (k6, Gatling, JMeter, Locust) with warm-up, steady state and a fixed duration. Record p50/p95/p99, rps, errors, and CPU/memory/DB metrics during the run.
- Frontend: Lighthouse / WebPageTest on a throttled profile, plus field data (LCP, INP, CLS) if available.
- Save the results; every later change is compared against this.

## 3. Find the bottleneck

Work top-down — where does the time go?

- **Tracing:** break a slow request into spans; the biggest span or the longest serial chain is the target.
- **Database:** slow-query log, `EXPLAIN ANALYZE`, query counts per request (N+1), lock waits, connection pool wait time.
- **Application:** CPU profiler / flame graph (async-profiler, JFR, clinic, py-spy); GC pauses; thread or event-loop blocking; serialization cost.
- **External calls:** latency of each dependency; calls that could be parallel or cached.
- **Saturation:** pools, queues, thread counts, rate limits — latency jumps when a resource hits 100%.
- **Frontend:** bundle size, render-blocking resources, large images, long tasks on the main thread, request waterfalls.

## 4. Fix one thing at a time

Typical high-yield fixes: add the missing index, remove N+1, paginate, cache a hot read (with an invalidation story), parallelize independent calls, reduce payload size, move work off the request path (queue), lazy-load frontend code.

## 5. Re-measure and report

```
Target:   GET /orders p95 < 300 ms @ 50 rps
Baseline: p95 1,840 ms, 0.4% errors (DB CPU 95%)
Cause:    sequential scan on orders.customer_id (EXPLAIN attached)
Change:   composite index (customer_id, created_at)
After:    p95 210 ms, 0% errors, DB CPU 30%
Risks:    index adds ~3% write cost; created concurrently, no lock
```

Report the trade-offs (memory, complexity, staleness for caches) of every optimization.
