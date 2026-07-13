#!/usr/bin/env bash
set -euo pipefail

REPO_NAME="${1:-xlr8-solutions-site}"
OWNER="${2:-ajmandel}"

if ! command -v gh >/dev/null 2>&1; then
  echo "Install GitHub CLI first: brew install gh"
  exit 1
fi

gh auth status >/dev/null 2>&1 || gh auth login

if ! gh repo view "$OWNER/$REPO_NAME" >/dev/null 2>&1; then
  gh repo create "$OWNER/$REPO_NAME" --public --source=. --remote=origin
else
  git remote get-url origin >/dev/null 2>&1 || git remote add origin "https://github.com/$OWNER/$REPO_NAME.git"
fi

git push -u origin main
git push -u origin site/original
git push -u origin site/enterprise-adoption-narrative

gh pr create \
  --repo "$OWNER/$REPO_NAME" \
  --base main \
  --head site/original \
  --title "Add original XLR8 Solutions positioning site" \
  --body "Preserves the original minimal, editorial version of the XLR8 Solutions website for review."

gh pr create \
  --repo "$OWNER/$REPO_NAME" \
  --base main \
  --head site/enterprise-adoption-narrative \
  --title "Add firsthand enterprise AI adoption narrative" \
  --body "Adds the revised version centered on firsthand observation of Fortune 500 AI mandates, delivery culture, legacy operating models, and the gap between strategy and adoption."
