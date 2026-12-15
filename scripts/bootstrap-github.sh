#!/usr/bin/env bash
# Sets up the GitHub project for Happenings from docs/roadmap/issues.tsv:
#   - labels phase-1 … phase-5 and "tracking"
#   - one milestone per phase (with its gate)
#   - one tracking issue per phase
#   - one issue per task, labeled, in its milestone, linked as sub-issue of the tracking issue
#
# Safe to run twice: existing labels, milestones and issues (by exact title) are reused.
# Requires only the GitHub CLI, logged in with repo access (`gh auth login`).
#
# Usage: scripts/bootstrap-github.sh [owner/repo]
set -euo pipefail

REPO="${1:-strhwste/happenings}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TSV="$ROOT/docs/roadmap/issues.tsv"

phase_title() {
  case "$1" in
    1) echo "Phase 1 · MVP" ;;
    2) echo "Phase 2 · Agent" ;;
    3) echo "Phase 3 · Personal" ;;
    4) echo "Phase 4 · Network" ;;
    5) echo "Phase 5 · Instagram" ;;
  esac
}

phase_gate() {
  case "$1" in
    1) echo "Gate: runs stable for 4 weeks with your 10 key venues." ;;
    2) echo "Gate: spot checks show hardly any duplicates in the feed." ;;
    3) echo "Gate: more accepts than declines on invitations." ;;
    4) echo "Gate: a second instance syncs in both directions." ;;
    5) echo "Optional and ongoing. Lives in happenings-instagram." ;;
  esac
}

# Returns the number of an issue with exactly this title, or nothing.
find_issue() {
  gh issue list -R "$REPO" --state all --limit 500 --json number,title \
    --jq ".[] | select(.title == \"$1\") | .number" | head -n 1
}

echo "== Labels"
for n in 1 2 3 4 5; do
  gh label create "phase-$n" -R "$REPO" --color "0e8a16" --description "$(phase_title "$n")" --force >/dev/null
done
gh label create "tracking" -R "$REPO" --color "5319e7" --description "Tracking issue for a phase" --force >/dev/null

echo "== Milestones"
for n in 1 2 3 4 5; do
  title="$(phase_title "$n")"
  exists=$(gh api "repos/$REPO/milestones?state=all&per_page=100" --jq ".[] | select(.title == \"$title\") | .number")
  if [[ -z "$exists" ]]; then
    gh api "repos/$REPO/milestones" -f title="$title" -f description="$(phase_gate "$n")" --silent
    echo "created: $title"
  else
    echo "exists:  $title"
  fi
done

echo "== Tracking issues"
TRACKING_1="" TRACKING_2="" TRACKING_3="" TRACKING_4="" TRACKING_5=""
for n in 1 2 3 4 5; do
  title="$(phase_title "$n")"
  num="$(find_issue "$title")"
  if [[ -z "$num" ]]; then
    body="Tracking issue for $title. See PLAN.md.

$(phase_gate "$n")

The tasks are linked as sub-issues."
    url=$(gh issue create -R "$REPO" --title "$title" --body "$body" --label "phase-$n" --label tracking --milestone "$title")
    num="${url##*/}"
    echo "created #$num $title"
  else
    echo "exists  #$num $title"
  fi
  eval "TRACKING_$n=$num"
done

echo "== Task issues"
tail -n +2 "$TSV" | while IFS=$'\t' read -r phase title body; do
  [[ -z "$phase" ]] && continue
  milestone="$(phase_title "$phase")"
  num="$(find_issue "$title")"
  if [[ -n "$num" ]]; then
    echo "exists  #$num $title"
    continue
  fi
  url=$(gh issue create -R "$REPO" --title "$title" --body "$(printf '%b' "$body")" --label "phase-$phase" --milestone "$milestone")
  num="${url##*/}"
  parent_var="TRACKING_$phase"
  parent="${!parent_var}"
  id=$(gh api "repos/$REPO/issues/$num" --jq .id)
  gh api -X POST "repos/$REPO/issues/$parent/sub_issues" -F sub_issue_id="$id" --silent || echo "  (could not link #$num to #$parent)"
  echo "created #$num $title -> #$parent"
done

echo "Done."
