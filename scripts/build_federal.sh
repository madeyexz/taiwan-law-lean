#!/usr/bin/env bash
# The usual build is offline once elan has installed the pinned Lean toolchain.
set -euo pipefail
cd "$(dirname "$0")/.."
lake build federalScan Federal.Rules
gzip -dc data/federal/{index,checks}.tsv.gz | .lake/build/bin/federalScan > .lake/federal-scan.jsonl
lake env lean --run FederalExport.lean > .lake/federal-plot.json
python3 scripts/federal_site.py
