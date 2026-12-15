#!/usr/bin/env bash
# Creates one GitHub milestone per phase and assigns every issue with the
# matching "phase-N" label to it. Requires the GitHub CLI, logged in (`gh auth login`).
#
# Usage: scripts/create-milestones.sh [owner/repo]
set -euo pipefail

REPO="${1:-strhwste/happenings}"

declare -A TITLES=(
  [1]="Phase 1 · MVP"
  [2]="Phase 2 · Agent"
  [3]="Phase 3 · Personal"
  [4]="Phase 4 · Network"
  [5]="Phase 5 · Instagram"
)
declare -A GATES=(
  [1]="Gate: runs stable for 4 weeks with your 10 key venues."
  [2]="Gate: spot checks show hardly any duplicates in the feed."
  [3]="Gate: more accepts than declines on invitations."
  [4]="Gate: a second instance syncs in both directions."
  [5]="Optional, ongoing. Lives in happenings-instagram."
)

for n in 1 2 3 4 5; do
  title="${TITLES[$n]}"
  number=$(gh api "repos/$REPO/milestones?state=all" --jq ".[] | select(.title == \"$title\") | .number")
  if [[ -z "$number" ]]; then
    number=$(gh api "repos/$REPO/milestones" -f title="$title" -f description="${GATES[$n]}" --jq .number)
    echo "created milestone $number: $title"
  else
    echo "milestone exists: $number $title"
  fi

  for issue in $(gh issue list -R "$REPO" --label "phase-$n" --state all --limit 200 --json number --jq '.[].number'); do
    gh api -X PATCH "repos/$REPO/issues/$issue" -F milestone="$number" --silent
    echo "  #$issue -> $title"
  done
done
