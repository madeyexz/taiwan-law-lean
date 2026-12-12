#!/usr/bin/env bash
# Download J.Y. Interpretations No. 1 to 813 from the Ministry of Justice (mojlaw.moj.gov.tw).
# Usage: scripts/fetch_interpretations.sh sources/jy    (about 15 minutes; a file that is present is not downloaded again)
set -uo pipefail
out="$1"
mkdir -p "$out"
for n in $(seq 1 813); do
  f="$out/$n.html"
  if [ -s "$f" ]; then continue; fi
  curl -s -m 30 -A "Mozilla/5.0 (taiwan-law-lean research)" -o "$f.tmp" "https://mojlaw.moj.gov.tw/LawContentExShow.aspx?id=D%2C$n&type=c" && mv "$f.tmp" "$f"
  sleep 0.4
done
echo finished
