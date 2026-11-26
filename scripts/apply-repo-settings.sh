#!/usr/bin/env bash
# Applies the Turing-Council baseline to one repo, or to every repo in the org when none is given.
# Idempotent: safe to run again. Needs a token with admin rights on the repos (GH_TOKEN or gh login).
#   scripts/apply-repo-settings.sh                 # all non-archived repos
#   scripts/apply-repo-settings.sh dtu-compass     # one repo
# Repos with the topic "no-baseline" are skipped.
set -euo pipefail
ORG=Turing-Council
RULESET="Protect main"

apply() {
  local repo=$1 full="$ORG/$1"
  echo "== $full"

  gh repo edit "$full" --enable-squash-merge --enable-merge-commit=false --enable-rebase-merge=false \
    --enable-auto-merge --delete-branch-on-merge >/dev/null
  gh api -X PATCH "repos/$full" -f squash_merge_commit_title=PR_TITLE -f squash_merge_commit_message=PR_BODY \
    -F 'security_and_analysis[secret_scanning][status]=enabled' \
    -F 'security_and_analysis[secret_scanning_push_protection][status]=enabled' >/dev/null \
    || echo "   (security settings need a public repo or GitHub Advanced Security; skipped)"
  gh api -X PUT "repos/$full/vulnerability-alerts" >/dev/null || true
  gh api -X PUT "repos/$full/automated-security-fixes" >/dev/null || true
  gh api -X PUT "repos/$full/private-vulnerability-reporting" >/dev/null || true

  # The PR title check is only required where the workflow exists, so PRs elsewhere aren't blocked.
  local checks='[]'
  if gh api "repos/$full/contents/.github/workflows/pr-title.yml" >/dev/null 2>&1; then
    checks='[{"type":"required_status_checks","parameters":{"do_not_enforce_on_create":false,"strict_required_status_checks_policy":true,"required_status_checks":[{"context":"PR Title Check","integration_id":15368}]}}]'
  else
    echo "   no .github/workflows/pr-title.yml: PR title check not required"
  fi
  local body
  body=$(jq -n --arg name "$RULESET" --argjson checks "$checks" '{
    name: $name, target: "branch", enforcement: "active",
    bypass_actors: [{actor_id: 5, actor_type: "RepositoryRole", bypass_mode: "pull_request"}],
    conditions: {ref_name: {include: ["~DEFAULT_BRANCH"], exclude: []}},
    rules: ([
      {type: "deletion"}, {type: "non_fast_forward"}, {type: "required_linear_history"},
      {type: "pull_request", parameters: {
        allowed_merge_methods: ["merge", "squash", "rebase"], dismiss_stale_reviews_on_push: true,
        require_code_owner_review: false, require_last_push_approval: false,
        required_approving_review_count: 0, required_review_thread_resolution: true}}
    ] + $checks)}')

  local id
  id=$(gh api "repos/$full/rulesets" --jq ".[] | select(.name == \"$RULESET\" or .name == \"Protect default branch\") | .id" | head -1)
  if [[ -n "$id" ]]; then
    echo "   ruleset exists (id $id), left as is"
  else
    gh api -X POST "repos/$full/rulesets" --input - <<<"$body" >/dev/null \
      && echo "   ruleset created" \
      || echo "   ruleset not created (private repos need GitHub Team)"
  fi
}

if [[ $# -gt 0 ]]; then
  for repo in "$@"; do apply "$repo"; done
else
  gh repo list "$ORG" --no-archived --limit 500 --json name,repositoryTopics \
    --jq '.[] | select([.repositoryTopics[]?.name] | index("no-baseline") | not) | .name' |
    while read -r repo; do apply "$repo"; done
fi
