# Contributing to Turing Council projects

Thanks for helping. These are student projects, so the process is deliberately light: a few rules, enforced by GitHub where possible. A repo may add its own `CONTRIBUTING.md` with project-specific details.

## Workflow

1. **Issue first** for anything non-trivial. Typos and small doc fixes can go straight to a PR.
2. **Branch** from `main` as `type/short-slug`, e.g. `feat/search-facets`, `fix/login-redirect`.
3. **Open a PR** early (draft is fine) and fill in the template. `main` can't be pushed to directly.
4. **Squash merge.** The PR title becomes the commit on `main`, so it must follow [Conventional Commits](https://www.conventionalcommits.org/): `type(scope): summary`. Types: `feat`, `fix`, `docs`, `refactor`, `perf`, `test`, `build`, `ci`, `chore`, `revert`. The scope is optional. A check enforces this.
5. **Merging your own PR is allowed** once checks are green and review threads are resolved. Ask for a review when the change is risky (auth, infra, anything touching personal data) or when you're unsure.

Keep PRs small: aim for under ~400 changed lines, excluding generated files.

## AI coding agents

Allowed, but you are responsible for every line. If the repo has an `AGENTS.md`, the agent must follow it.

## Security issues and conduct

Don't open a public issue for a vulnerability: see [`SECURITY.md`](SECURITY.md). Be decent: see [`CODE_OF_CONDUCT.md`](CODE_OF_CONDUCT.md).
