# .github

Organisation-wide defaults for every [Turing-Council](https://github.com/Turing-Council) repository.

## What applies automatically to every repo

| What | Where it comes from |
|---|---|
| Issue forms, PR template, contributing guide, security policy, code of conduct | This repo. GitHub uses these files for any repo that doesn't have its own |
| `main` protection (no deletion or force-push, linear history, changes only through a PR with resolved threads, plus the **PR Title Check** where the repo has it) | Ruleset **Protect main**, created in each repo by [`scripts/apply-repo-settings.sh`](scripts/apply-repo-settings.sh) |
| Squash-only merges with the PR title as commit, auto-merge, delete branch on merge | Same script |
| Secret scanning, push protection, Dependabot alerts and fixes, private vulnerability reporting | Same script |

The [**Repo baseline**](.github/workflows/repo-baseline.yml) workflow runs the script for every repo each night, so a new repo
is protected within a day. GitHub Free has no org-level rulesets, which is why this is a job.
It needs the org secret `ORG_ADMIN_TOKEN` (a fine-grained token with *Administration: read & write* and *Contents: read*
on all Turing-Council repos). It never overwrites an existing `Protect main` ruleset, so a repo can tighten its own.
Add the topic `no-baseline` to a repo to opt it out.

To apply it right away: Actions → Repo baseline → Run workflow, or locally `scripts/apply-repo-settings.sh <repo>`.

## Starting a new repo

Create it from [**repo-template**](https://github.com/Turing-Council/repo-template) ("Use this template"). It carries the per-repo files: license, `.editorconfig`, Dependabot, release drafter and the PR title check. The baseline job does the rest.

`profile/README.md` is the public org profile.

## Agent skills

[`skills/tc-ops`](skills/tc-ops/SKILL.md) tells AI agents where council things live (Notion, Dokploy, Cloudflare, GitHub), which source wins, what they may change and where to log it. It holds no facts that change, only pointers. Install it by copying the folder to `~/.claude/skills/` (Claude Code) until it is published as a Claude Team org skill. Rules and setup for humans: the Notion page "Agent rules & setup". Change it by PR.
