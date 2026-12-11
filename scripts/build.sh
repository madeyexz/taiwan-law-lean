#!/usr/bin/env bash
# Rebuild everything from sources/: data, Lean proofs, Lean export, website data.
# Second-reading verdicts (data/statutes/reviews.json) come from scripts/statutes_review.py.
set -euo pipefail
cd "$(dirname "$0")/.."
python3 scripts/extract.py
# Ordinary statutes: needs sources/moj-statutes (scripts/fetch_statutes.sh); writes
# data/statutes/ and TaiwanLaw/StatuteFaults.lean. Without the download, the committed files stay.
if [ -f sources/moj-statutes/ChLaw.json ]; then python3 scripts/statutes.py > /dev/null; fi
lake build
lake exe export > data/timeline.json
python3 scripts/build_site.py
