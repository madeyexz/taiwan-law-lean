#!/usr/bin/env bash
# Independent of the daily MOJ download. Run tax_snapshot.py only to change editions.
set -euo pipefail
cd "$(dirname "$0")/.."
lake build TaiwanLaw.Tax.Scan TaiwanLaw.Tax.Rules
gzip -dc data/tax/{snapshot,history}.jsonl.gz | lake env lean --run TaxScan.lean > .lake/tax-scan.jsonl
python3 scripts/tax_proofs.py < .lake/tax-scan.jsonl
lake build TaiwanLaw.Tax.References
lake env lean --run TaxExport.lean > .lake/plot.json
python3 scripts/tax_site.py
