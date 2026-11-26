# .github

Organisation-wide defaults for every [Turing-Council](https://github.com/Turing-Council) repository.

## What applies automatically to every repo

| What | Where it comes from |
|---|---|
| `main` protection: no deletion or force-push, linear history, changes only through a PR with resolved review threads | Org ruleset **Protect default branch** (Settings → Repository → Rulesets) |
| PR title must follow Conventional Commits (`feat(scope): …`), because it becomes the squash commit | [`.github/workflows/pr-title.yml`](.github/workflows/pr-title.yml), required by the same org ruleset |
| Issue forms, PR template, contributing guide, security policy, code of conduct | This repo. GitHub uses these files for any repo that doesn't have its own |
| Secret scanning, push protection, Dependabot alerts | The org's default code security configuration, applied to new repos |

A repo can add its own rules on top, for example a required CI check.

## Starting a new repo

Create it from [**repo-template**](https://github.com/Turing-Council/repo-template) ("Use this template"). It carries the per-repo files: license, `.editorconfig`, Dependabot, release drafter. Then run this once to set the merge settings, which GitHub can't inherit:

```bash
gh repo edit Turing-Council/<repo> --enable-squash-merge --enable-merge-commit=false --enable-rebase-merge=false --enable-auto-merge --delete-branch-on-merge
gh api -X PATCH repos/Turing-Council/<repo> -f squash_merge_commit_title=PR_TITLE -f squash_merge_commit_message=PR_BODY
```

`profile/README.md` is the public org profile.
