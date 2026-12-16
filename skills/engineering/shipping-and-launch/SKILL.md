---
name: shipping-and-launch
description: Use when preparing a production release or launch — a backend or Worker deploy, a web deploy, an EAS build or OTA update, a store submission, a migration — to check readiness, plan a staged rollout, set rollback triggers, and verify after release. Triggers include "ready to ship", "release checklist", "deploy to prod", "roll out", "rollback plan", "launch".
---

# Shipping and Launch

Ship so the release is reversible, observable, and gradual. Production releases
and store/OTA publishes still need the owner's approval; this skill prepares the
release and the evidence for that decision.

## 1. Pre-launch checklist

- **Code:** tests, typecheck, lint and build pass; reviewed; no debug logs or unresolved launch TODOs.
- **Security:** no secrets in code; dependency audit triaged; auth and input validation on new endpoints; webhook signatures verified.
- **Data:** migrations tested on a copy, backward compatible with the currently deployed code, and reversible or explicitly marked irreversible.
- **Config:** production env vars and secrets set; feature flags in the intended state.
- **Observability:** logs, error reporting and alerts cover the new paths (see observability-and-instrumentation).
- **Clients:** API changes compatible with app versions already in the field.
- **Docs:** changelog or release notes, and any runbook updates.

## 2. Mobile specifics (Expo / EAS)

- Know what ships where: a native build goes through the stores; JS-only changes can go out as an OTA update on a channel (development, preview, production).
- Check the runtime version: an OTA update only reaches builds with a matching runtime.
- Roll out OTA updates gradually where supported, and keep the previous update available to republish.
- Store review adds delay; plan server changes so old app versions keep working.

## 3. Staged rollout

1. Deploy to staging or preview; run smoke tests on the critical flows.
2. Deploy to production with the feature off (flag) or to a small share of traffic or users.
3. Widen in steps, checking error rate, latency and key flows at each step.
4. Remove flags and dead paths within about two weeks of full rollout.

## 4. Rollback plan (write it before deploying)

- **Triggers:** error rate above X, p95/p99 latency above Y, a critical flow failing.
- **Steps:** the exact command or action to revert code, redeploy the previous version, or republish the previous OTA update.
- **Data:** whether the migration can be rolled back, and what happens to data written by the new version.
- **Time:** how long a rollback takes.

## 5. After release

- Watch the metrics for a set window; run the critical flows in production.
- Confirm the release shows up in error reporting with its version.
- Record what shipped and anything deferred.

## Verify

- [ ] Checklist complete or each gap noted with an owner
- [ ] Rollout steps and rollback triggers written down
- [ ] Owner approval obtained for the production release or OTA publish
- [ ] Post-release checks done and recorded

---

_Inspired by Addy Osmani's shipping-and-launch skill (https://github.com/addyosmani/agent-skills, MIT License, © 2025 Addy Osmani) and Anthropic's deploy-checklist (https://github.com/anthropics/knowledge-work-plugins, Apache-2.0). Rewritten in our own prose._
