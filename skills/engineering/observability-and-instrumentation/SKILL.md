---
name: observability-and-instrumentation
description: Use when adding or reviewing logging, metrics, tracing, error reporting, or alerts for code that runs in production — APIs, Workers, background jobs, cron, mobile clients — or when a production problem took too long to diagnose because the data wasn't there. Triggers include "add logging", "instrument", "why can't we tell what happened", "set up alerts", "observability".
---

# Observability and Instrumentation

Write telemetry with the feature, the way tests are written with it. If a
feature ships without telemetry, the first bug report becomes archaeology.

## 1. Start from the questions

Before adding any signal, write 2–4 questions on-call will ask about this
feature (did it succeed, why did it fail, is the dependency slow, which path
triggered it). Every log, metric, or span must help answer one of them.

## 2. Pick the signal

| Signal | Answers | Use for |
|---|---|---|
| Structured log | what happened in this case | failures, business events, decisions |
| Metric | how often / how fast | rates, error ratio, latency percentiles |
| Trace | where time went across hops | slow requests spanning services or Workers |
| Error report | what broke and where in code | exceptions with stack and release |

Metrics show **that** something is wrong, traces **where**, logs **why**.

## 3. Structured logs

- Log events, not sentences: a stable `event` name plus fields (`event: "payout_failed", provider, errorCode, attempt`).
- Levels: `error` = broken, someone may act; `warn` = degraded but handled; `info` = significant business event; `debug` = off in production.
- **Correlation id:** accept or create a request/run id at the entry point and carry it through logs, outbound calls, and queue messages.
- **Entry point:** when a scheduler, a replay endpoint, and a CLI can run the same job, record which one started the run next to the id.
- **Never log secrets, tokens, or full PII.** Allowlist fields; don't dump request bodies.

## 4. Metrics

- Request paths: rate, errors, duration (RED). Resources like queues and pools: utilization, saturation, errors (USE).
- Report percentiles (p50/p95/p99), not averages.
- **Keep label cardinality low:** route templates, status class, provider name. Never user ids, raw URLs, request ids, or error text as labels.

## 5. Tracing

Use OpenTelemetry where the platform supports it (Node, Go). Cloudflare Workers
can emit traces and logs through Workers observability. Add manual spans only
around meaningful units of work, and propagate context across every async hop.

## 6. Alerts

- Alert on **symptoms users feel** (error rate, p99 latency, queue age), not causes (CPU, restarts).
- Every alert is actionable, has a threshold justified by data, and links to a short runbook: what it means, first check, who to escalate to.
- Two severities only: page now, or fix this week.
- Update the runbook when closing any incident that used it.

## 7. Check the telemetry itself

- Force an error in staging and find it by correlation id; fields are structured.
- Send test traffic and confirm metrics appear with the expected labels.
- Follow one request end to end; no broken spans.
- Fire each new alert once and confirm it reaches the right channel.

---

_Inspired by Addy Osmani's observability-and-instrumentation skill (https://github.com/addyosmani/agent-skills, MIT License, © 2025 Addy Osmani). Rewritten in our own prose._
