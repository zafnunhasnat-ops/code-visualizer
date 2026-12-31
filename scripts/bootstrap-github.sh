#!/usr/bin/env bash
# Creates labels, milestones and issues for this repository from the files in issues/.
#
# Run from the repo root:
#   DRY_RUN=1 bash scripts/bootstrap-github.sh     preview, creates nothing
#   bash scripts/bootstrap-github.sh               create for real
#
# Safe to re-run: labels use --force, milestones are skipped if they exist,
# and an issue is skipped if one with the same title already exists.
set -euo pipefail

DRY_RUN="${DRY_RUN:-0}"

if [ "$DRY_RUN" = "1" ]; then
  REPO="(dry-run)"
else
  command -v gh >/dev/null 2>&1 || { echo "GitHub CLI not found. Install it: https://cli.github.com"; exit 1; }
  gh auth status >/dev/null 2>&1 || { echo "Not logged in. Run: gh auth login"; exit 1; }
  REPO="$(gh repo view --json nameWithOwner --jq .nameWithOwner 2>/dev/null)" \
    || { echo "Run this from inside the cloned repository."; exit 1; }
fi
echo "Repository: $REPO"
[ -d issues ] || { echo "No issues/ folder here. Run from the repo root."; exit 1; }

label() { # name color description
  if [ "$DRY_RUN" = "1" ]; then echo "[dry-run] label: $1"; return; fi
  gh label create "$1" --color "$2" --description "$3" --force >/dev/null
  echo "label: $1"
}

echo; echo "== Labels =="
label "type: feature"  "0E8A16" "New functionality"
label "type: learning" "5319E7" "Study task that ends with a note in docs/notes"
label "type: chore"    "BFD4F2" "Setup, tooling, cleanup"
label "type: test"     "F9D0C4" "Tests and quality checks"
label "type: docs"     "0075CA" "Documentation"
label "type: bug"      "D73A4A" "Something is broken"
label "area: tracer"   "1D76DB" "Tracer and trace format"
label "area: frontend" "FBCA04" "React interface"
label "area: backend"  "B60205" "FastAPI, database, API"
label "area: ai"       "D4C5F9" "AI features and AI concepts"
label "area: collab"   "00BCD4" "Live collaboration"
label "area: design"   "B100FF" "Visual design"
label "area: infra"    "C5DEF5" "CI, deployment, repo setup"
label "priority: must-ship"          "D93F0B" "Required for the launch"
label "priority: should-ship"        "FEF2C0" "Planned for the launch after the core"
label "priority: additional-feature" "EDEDED" "Only after the core, AI layer and sharing are polished"

echo; echo "== Milestones =="
MILESTONES="M0 Foundations
M1 Core Visualizer
M2 AI Layer
M3 Sharing and Launch
M4 Additional Features"
EXISTING_MS=""
[ "$DRY_RUN" = "1" ] || EXISTING_MS="$(gh api "repos/$REPO/milestones?state=all&per_page=100" --jq '.[].title')"
while IFS= read -r m; do
  if printf '%s\n' "$EXISTING_MS" | grep -Fxq "$m"; then echo "exists: $m"; continue; fi
  if [ "$DRY_RUN" = "1" ]; then echo "[dry-run] milestone: $m"; continue; fi
  gh api -X POST "repos/$REPO/milestones" -f title="$m" >/dev/null
  echo "milestone: $m"
done <<< "$MILESTONES"

echo; echo "== Issues =="
EXISTING_TITLES=""
[ "$DRY_RUN" = "1" ] || EXISTING_TITLES="$(gh issue list --state all --limit 1000 --json title --jq '.[].title')"
created=0; skipped=0
for f in issues/*.md; do
  title="$(sed -n '1s/^# //p' "$f")"
  labels="$(sed -n '2s/^Labels: //p' "$f")"
  milestone="$(sed -n '3s/^Milestone: //p' "$f")"
  body="$(tail -n +5 "$f")"
  labels="$(printf '%s' "$labels" | sed 's/, /,/g')"
  [ -n "$title" ] || { echo "Bad file (no title): $f"; exit 1; }
  if printf '%s\n' "$EXISTING_TITLES" | grep -Fxq "$title"; then
    echo "skip (exists): $title"; skipped=$((skipped+1)); continue
  fi
  if [ "$DRY_RUN" = "1" ]; then
    echo "[dry-run] $title  [$labels]  ($milestone)"; created=$((created+1)); continue
  fi
  url="$(gh issue create --title "$title" --body "$body" --label "$labels" --milestone "$milestone")"
  echo "created #${url##*/}: $title"
  created=$((created+1))
  sleep 1
done

echo; echo "Done. created=$created skipped=$skipped"
