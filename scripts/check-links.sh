#!/usr/bin/env bash
# Checks every URL in issues/ and README.md and prints the ones that do not answer with a success code.
# Some sites block scripts and answer 403 or 429 even though the link works in a browser.
# Open those in a browser before deciding the link is broken.
#
# Run from the repo root:  bash scripts/check-links.sh
set -uo pipefail
UA="Mozilla/5.0 (compatible; link-check)"
grep -rhoE 'https?://[^ )>"`]+' issues README.md 2>/dev/null \
  | sed 's/[.,;]$//' | sort -u > /tmp/links.txt
total=$(wc -l < /tmp/links.txt | tr -d ' ')
echo "Checking $total links..."
bad=0
while IFS= read -r url; do
  code=$(curl -s -o /dev/null -L -A "$UA" --max-time 20 -w '%{http_code}' "$url" || echo 000)
  case "$code" in
    2*|3*) ;;
    *) echo "$code  $url"; bad=$((bad+1)) ;;
  esac
done < /tmp/links.txt
echo "Done. $bad link(s) need a look."
