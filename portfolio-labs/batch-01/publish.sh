#!/usr/bin/env bash
# Run only on your own computer with GitHub CLI authenticated.
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
if [[ "${1:-}" != "--public" && "${1:-}" != "--private" ]]; then
  echo "Usage: bash publish.sh --public (or --private)"
  exit 2
fi
visibility="$1"
account="$(gh api user --jq .login)"
if [[ "${account,,}" != "puchikboom" ]]; then
  echo "Expected Puchikboom; authenticated as $account. No changes."
  exit 1
fi
projects=(wordpress-security-auditor website-qa-auditor typed-api-contract-checker)
for repo in "${projects[@]}"; do
  if [[ -e "$repo/.git" ]]; then
    echo "Existing local repository: $repo. Stop: review before continuing."
    exit 1
  fi
done
printf 'Create three %s GitHub repositories under %s.\n' "${visibility#--}" "$account"
read -r -p "Type PUBLISH to proceed: " answer
[[ "$answer" == PUBLISH ]] || exit 0
for repo in "${projects[@]}"; do
  if gh repo view "$account/$repo" --json name >/dev/null 2>&1; then
    echo "Existing remote $account/$repo; skipped without changes."
    continue
  fi
  git -C "$repo" init -b main
  git -C "$repo" add .
  git -C "$repo" commit -m "Initial implementation, documentation and tests"
  gh repo create "$account/$repo" "$visibility" --source="$repo" --remote=origin --push
done
