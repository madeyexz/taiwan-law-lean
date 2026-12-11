#!/usr/bin/env bash
# Download every law and regulation from the open data of the Laws & Regulations Database
# (law.moj.gov.tw). The database changes daily; data/statutes/summary.json records the date used.
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p sources/moj-statutes
for kind in Law Order; do
  curl -sSfL --retry 3 -m 600 -o "sources/moj-statutes/Ch$kind.zip" "https://law.moj.gov.tw/api/Ch/$kind/json"
  unzip -o -q -j "sources/moj-statutes/Ch$kind.zip" "Ch$kind.json" -d sources/moj-statutes
done
