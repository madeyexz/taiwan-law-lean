"""Attach sources and rulings to checked results. No tax calculation here."""
import gzip
import json
import re
import zipfile
from pathlib import Path

site = Path('tax-site')
site.mkdir(exist_ok=True)
data = json.loads(Path('.lake/tax.json').read_text())
data.update(json.loads(Path('.lake/plot.json').read_text()))
data['sources'] = json.loads(Path('data/tax/sources.json').read_text())
with gzip.open('data/tax/snapshot.jsonl.gz') as f:
    articles = {(l['code'], f'{n}-{k}' if k else str(n)): s for l in map(json.loads, f)
                if isinstance(l, dict) for (n, k), s in l['articles']}

rules = Path('TaiwanLaw/Tax/Rules.lean').read_text()
data['proofs'] = {m[1]: m[0] for m in re.finditer(r'^theorem (\w+).*?(?=\n\n)', rules, re.M | re.S)}
reviews = data.pop('reviews')
data['proofs'].update({k: v['statement'] for k, v in reviews.items()})
data['cases'] = []
for line in Path('data/tax/cases.txt').read_text().splitlines():
    if not line or line.startswith('#'):
        continue
    kind, zh, en, desc, gloss, proofs, refs = line.split('|')
    quotes = []
    for ref in refs.split():
        code, art, fragment = ref.split(':')
        text = articles[code, art]
        matches = list(dict.fromkeys(s for s in text.splitlines() if fragment in s))
        if len(matches) != 1:
            raise ValueError(f'{ref}: expected one excerpt, found {len(matches)}')
        quotes.append([code, art, matches[0]])
    case = dict(kind=kind, title=[zh, en], body=[desc, gloss], ids=proofs.split(), refs=quotes)
    for ident in case['ids']:
        if ident in reviews and reviews[ident]['archive']:
            case['archive'] = reviews[ident]['archive']
    data['cases'].append(case)
assert sorted(data['proofs']) == sorted(p for case in data['cases'] for p in case['ids'])
assert {code for code, _, core, law, *_ in data['index'] if core and law} <= {
    code for case in data['cases'] for code, *_ in case['refs']}

data['audit'] = Path('data/tax/audit.md').read_text()
(site / 'research.json').write_text(json.dumps(data, ensure_ascii=False, separators=(',', ':')))
(site / 'tax-scan.jsonl').write_bytes(Path('.lake/tax-scan.jsonl').read_bytes())
with zipfile.ZipFile(site / 'tax-lean.zip', 'w', zipfile.ZIP_DEFLATED) as z:
    for file in ['lean-toolchain', 'lakefile.toml', 'lake-manifest.json', 'TaxScan.lean', 'TaxExport.lean',
                 'TaiwanLaw/Basic.lean', 'TaiwanLaw/StatuteText.lean', 'TaiwanLaw/Statutes.lean',
                 'scripts/extract.py', 'scripts/statutes.py', 'scripts/build_tax.sh',
                 *sorted(Path('scripts').glob('tax_*.py')), *sorted(Path('TaiwanLaw/Tax').glob('*.lean')),
                 *sorted(Path('data/tax').glob('*'))]:
        item = zipfile.ZipInfo(str(file))
        z.writestr(item, Path(file).read_bytes(), compress_type=zipfile.ZIP_DEFLATED)
    z.writestr(zipfile.ZipInfo('README.txt'), 'Lean 4 (elan), gzip, Python 3: bash scripts/build_tax.sh\n')
