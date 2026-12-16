---
name: write-agent-prompt
description: >-
  Use when asked for a prompt for another agent or a dispatch job, or when
  writing any dispatch task file; it sets the scope, hard rules, gates and the
  exact bare DISPATCH-DONE final line that job checkers require.
---
# Write an agent prompt

Include, in under one page:
- Repo and absolute worktree path; base `origin/main` sha; bead id and title.
- The goal in one sentence; exact files in scope and out of scope.
- Hard rules: dev mode or not per the repo's AGENTS.md, reuse running services, no simulators unless needed, small PR, no `--admin`, no force-push, no `--no-verify`.
- Gate commands from the repo's AGENTS.md; run targeted tests first and the full suite once.
- PR description: short human-approved opener, agent write-up in a collapsed `<details>` block whose summary is the model and effort.
- Done criteria: tests added, PR not draft, roborev clean.
- Report: put details on the second-to-last line as `pr=<url> sha=<sha> tests=<summary>`, then make the very last line exactly `DISPATCH-DONE` with nothing after it, then stop. Job checkers accept only a bare `DISPATCH-DONE` final line; anything appended to it makes the job look unfinished.

Quote the user's words where they set scope.
