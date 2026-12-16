# grok-bot/ — selected Grok Bot skills

This folder holds Grok Bot skills that are generic enough to publish. Skills that
describe private operating rules are not included.

It sits outside `skills/`, so `scripts/validate-skills.mjs` and
`scripts/link-skills.mjs` ignore it — these are Grok Bot skills, not Claude Code ones.

## Layout
One folder per skill: `grok-bot/<skill-name>/SKILL.md`.

## Syncing
`scripts/sync-grok-bot.sh <workflows-dir>` copies `SKILL.md` files verbatim from a
workflows directory into `grok-bot/` on a non-main branch. It copies `SKILL.md` only,
warns about other files, dotfiles, env/key files and symlinks, and never deletes.

**This repo is public.** Do not sync verbatim into it. Copy only skills that are
generic, or generalize them first, and review the diff for private details before
opening a PR.

The sync never deletes. Files already tracked under `grok-bot/<skill>/` other than
`SKILL.md`, and skills no longer in the source, are reported as warnings; prune them by hand.
Test: `bash scripts/test-sync-grok-bot.sh` (runs in CI).
