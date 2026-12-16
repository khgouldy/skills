---
name: api-and-interface-design
description: Use when designing or changing an API, endpoint, SDK, webhook contract, or module boundary — REST routes, a new API version, TypeScript types shared across apps, Go handler contracts — especially anything clients retry or that must stay backward compatible. Triggers include "design the API", "add an endpoint", "new API version", "idempotency key", "breaking change", "pagination".
---

# API and Interface Design

An interface is a promise to callers you don't control. Design the contract
first, keep it consistent, and change it by adding, not by breaking.

## Principles

1. **Contract first.** Write the request and response shapes (typed schemas) and the error format before the handler. Generate docs or client types from the same source.
2. **Hyrum's law.** With enough callers, every observable behavior gets depended on, including undocumented fields and ordering. Treat behavior changes as contract changes.
3. **One error format everywhere.** Same envelope, stable machine-readable `code`, human message, and the right HTTP status. Don't return different shapes per condition.
4. **Validate at the boundary.** Parse once into typed values; internal code trusts them.
5. **Add, don't modify.** New fields are optional and additive. Renames, removals, and type changes are breaking: version them or migrate callers first.
6. **Predictable naming.** Nouns for resources, consistent casing, no verbs in paths.

## REST patterns

- Resources as plural nouns (`/v1/events/:id/rsvps`); nesting only for real ownership.
- **Pagination** on every list endpoint (cursor preferred); cap page size.
- Filtering and sorting through explicit query params with allowlisted fields.
- PATCH updates only the fields sent; document null vs absent.

## Versioning and migrations

- Put the version where callers can see it (path or header) and keep old versions working until clients move.
- Mobile clients update slowly: an app release in the field may call the old contract for months. Plan deprecation windows around store releases and OTA adoption, and log which version each client calls.

## Idempotency for retried writes

Accepting an `Idempotency-Key` is the contract; honouring it is the work.

- **Key from the intent, not the attempt.** The client creates it once and reuses it on retry. A new UUID per attempt, or a timestamp, defeats it.
- **Claim atomically.** Insert the key with a unique constraint; the constraint picks the winner. A SELECT followed by an INSERT is a race.
- **Guard the payload.** Same key with a different body is a client bug: fail loudly (422), don't replay the first response.
- **Decide the in-flight duplicate response:** 409, bounded wait, or 202 with a status URL. Never let the second caller through because the first "seems stuck".
- **Record intent before calling out.** A timeout means the outcome is unknown, not failed; leave evidence so a retry or a job can resolve it.
- Keep keys at least as long as the longest retry path, including dead-letter replay.

## TypeScript interfaces

- Discriminated unions for variants instead of optional-field soup.
- Separate input types from output types.
- Branded types for ids (`UserId`, `EventId`) so they can't be swapped.

## Verify

- [ ] Every endpoint has typed input and output schemas and uses the shared error format
- [ ] List endpoints paginate; new fields are additive
- [ ] Breaking changes are versioned or callers are migrated
- [ ] Retried writes honour an idempotency key claimed atomically, reject key reuse with a different payload, and define the in-flight response
- [ ] Contract or types committed alongside the implementation

---

_Inspired by Addy Osmani's api-and-interface-design skill (https://github.com/addyosmani/agent-skills, MIT License, © 2025 Addy Osmani). Rewritten in our own prose._
