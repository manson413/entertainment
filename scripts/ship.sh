#!/usr/bin/env bash

set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: npm run ship -- \"commit message\""
  exit 1
fi

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "Git is not initialized. Run: git init -b main"
  exit 1
fi

if ! git remote get-url origin >/dev/null 2>&1; then
  echo "GitHub remote is missing. Add it with: git remote add origin <repo-url>"
  exit 1
fi

commit_message="$1"
branch_name="$(git branch --show-current)"

git add .

if git diff --cached --quiet; then
  echo "No staged changes. Skipping commit."
else
  git commit -m "$commit_message"
fi

git push origin "$branch_name"
npx firebase-tools deploy --only hosting
