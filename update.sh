#!/usr/bin/env bash
# Daily mirror: fetch live CSV, commit+push only if changed.
set -euo pipefail
cd "$(dirname "$0")"
curl -fsS https://claimday.96ssg.com/data/open-settlements.csv -o open-settlements.csv.new
[ "$(head -1 open-settlements.csv.new | tr -d "\r")" = "name,category,payout,proof_required,claim_deadline,official_claim_site,claimday_page" ] || { rm -f open-settlements.csv.new; exit 1; }
mv open-settlements.csv.new open-settlements.csv
git diff --quiet -- open-settlements.csv && exit 0
git add open-settlements.csv
git -c user.name=96ssg -c user.email=96ssg@users.noreply.github.com commit -qm "data: $(date -u +%F)"
git push -q origin HEAD
