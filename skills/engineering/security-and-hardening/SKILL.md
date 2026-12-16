---
name: security-and-hardening
description: Use when building, changing, or reviewing code that handles untrusted input, auth, sessions, secrets, payments, personal data, webhooks, file uploads, server-side URL fetches, or new dependencies — threat-model the trust boundaries first, then apply the hardening controls and check the result. Triggers include "is this secure", "security review", "harden", "auth change", "Stripe webhook", "npm audit".
---

# Security and Hardening

Treat every external input as hostile, every secret as something to protect, and
every authorization check as required. Security is a constraint on each change
that touches user data, auth, money, or outside systems, not a phase at the end.

## 1. Threat-model first (five minutes)

1. **List the trust boundaries.** HTTP bodies and params, deep links, file
   uploads, webhooks, third-party API responses, queue messages, LLM output, and
   values that only *look* internal: another process's arguments or env, a path
   in a job payload, a filename on shared storage. Trust depends on who wrote a
   value, not which channel delivered it.
2. **Name the assets.** Credentials, sessions, PII, payment and payout flows,
   admin actions.
3. **Walk STRIDE per boundary:** spoofing, tampering, repudiation, information
   disclosure, denial of service, elevation of privilege. For each, name the
   mitigation or note that none exists.
4. **Write one abuse case per use case** ("can user A read user B's roster by
   changing the id?") and make it the first test.

## 2. Always / ask first / never

**Always**
- Validate input at the boundary with a schema; pass only the parsed value on.
- Parameterize every query; never build SQL or shell commands from strings.
- Check **authorization per resource** on every request, not just login (IDOR).
- Keep secrets in the environment or a secret store; never commit them. A secret
  that reached a remote is compromised: rotate first, then clean history.
- Verify webhook signatures (Stripe, Telnyx, GitHub) before acting on the body.
- Run the package manager's audit against the committed lockfile before release.

**Ask first** (a human decides): new or changed auth flows, storing a new kind of
sensitive data, new external integrations, CORS changes, file-upload handlers,
rate-limit changes, granting elevated roles.

**Never**
- Commit secrets or log tokens, passwords, full card numbers, or full PII.
- Trust client-side validation as a security boundary.
- Store auth tokens in plain client storage when the platform offers secure storage.
- Return stack traces or internal errors to clients.

## 3. Controls by area

- **Sessions and cookies:** httpOnly, secure, SameSite lax/strict, bounded lifetime. Mobile tokens go in the platform secure store.
- **Headers and CORS:** security headers on every response; CORS limited to an explicit origin list; never `*` with credentials.
- **Responses:** strip sensitive fields; generic error bodies, details to logs only.
- **Uploads:** allowlist types, cap size, check content when it matters.
- **Server-side fetches (SSRF):** for any URL a user influences, allowlist scheme and host, reject private, loopback, link-local and metadata addresses after DNS resolution, and don't follow redirects blindly.
- **Rate limits:** strict on auth and OTP endpoints; back the counter with shared storage when more than one instance or a Worker serves traffic.
- **Destructive operations on derived paths:** resolve symlinks, require the target to sit below an allowlisted root, and require ownership evidence before deleting or overwriting.
- **Dependencies:** review new packages and lockfile diffs; block install scripts until inspected; triage audit findings by reachability; never run forced fixes automatically.
- **Personal data:** collect only for a stated purpose, classify fields as added, keep PII out of logs and analytics, set retention and a working delete path.
- **LLM features:** treat model output as untrusted input; never let it pick privileged actions without a check.

## 4. Verify

- [ ] Trust boundaries and abuse cases written down; each abuse case has a test or a noted gap
- [ ] Authorization tested with a second user's resource
- [ ] Webhook signature checks tested with a bad signature
- [ ] No secrets in the diff (`git diff --cached` grep) or in logs
- [ ] Dependency audit run; critical/high findings triaged
- [ ] Anything in "ask first" was actually asked

---

_Inspired by Addy Osmani's security-and-hardening skill (https://github.com/addyosmani/agent-skills, MIT License, © 2025 Addy Osmani). Rewritten in our own prose; reference files were not copied._
