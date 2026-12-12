#!/usr/bin/env bash
# Rebuild everything from sources/: data, Lean proofs, Lean export, website data.
# Second-reading verdicts (data/statutes/reviews.json) come from scripts/statutes_review.py.
set -euo pipefail
cd "$(dirname "$0")/.."
python3 scripts/extract.py
# Ordinary statutes: needs sources/moj-statutes (scripts/fetch_statutes.sh); writes
# data/statutes/ and TaiwanLaw/StatuteFaults/. Without the download, the committed files stay.
if [ -f sources/moj-statutes/ChLaw.json ]; then python3 scripts/statutes.py > /dev/null; fi
# Interpretations: needs sources/jy (scripts/fetch_interpretations.sh sources/jy); writes
# data/interpretations.json and TaiwanLaw/InterpretationData.lean.
if [ -f sources/jy/813.html ]; then python3 -I scripts/interpretations.py > /dev/null; fi
# Health insurance rule books: needs sources/nhi (see README); writes data/nhi/ and
# TaiwanLaw/NhiFaults.lean. -I: the script reads downloaded files.
if [ -f sources/nhi/drug-full/drug-rules-full.pdf ]; then python3 -I scripts/nhi.py > /dev/null; fi
# The large files one at a time: Lean checks files in parallel, and these need 2 to 3 GB each.
for target in TaiwanLaw.StatuteNumerals TaiwanLaw.InterpretationData TaiwanLaw.StatuteFaults; do
  lake build "$target"
done
lake build
lake exe export > data/timeline.json
python3 scripts/build_site.py
