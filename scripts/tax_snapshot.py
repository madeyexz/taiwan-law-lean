"""Freeze central tax/customs instruments and instruments mentioning 稅. No citation parsing."""
import gzip
import hashlib
import json
import re
from pathlib import Path

from statutes import SRC, art_key, pending

out = Path('data/tax')
out.mkdir(exist_ok=True)
metadata = {}
titles = set()
retired = {}
active = set()
with (out / 'snapshot.jsonl.gz').open('wb') as raw, gzip.GzipFile(fileobj=raw, mode='wb', mtime=0) as f:
    for level in ['Law', 'Order']:
        source = (SRC / f'Ch{level}.json').read_bytes()
        db = json.loads(source)
        stamp = ''.join(f'{int(x):02d}' for x in db['UpdateDate'].split()[0].split('/'))
        metadata[level] = dict(date=stamp, sha256=hashlib.sha256(source).hexdigest(), screened=0)
        for law in db['Laws']:
            name = law['LawName'].strip()
            titles.add(name)
            if law['LawAbandonNote']:
                retired[name] = re.search(r'pcode=(\w+)', law['LawURL'])[1]
            else:
                active.add(name)
            whole, later = pending(law, stamp)
            if law['LawAbandonNote'] or whole:
                continue
            metadata[level]['screened'] += 1
            core = law['LawCategory'] in ('行政＞財政部＞賦稅目', '行政＞財政部＞關務目')
            articles = []
            for a in law['LawArticles']:
                if a['ArticleType'] != 'A':
                    continue
                key = art_key(a['ArticleNo'])
                if key and key not in later:
                    articles.append([key, a['ArticleContent']])
            if core or '稅' in name or any('稅' in t for _, t in articles):
                row = dict(code=re.search(r'pcode=(\w+)', law['LawURL'])[1], name=name,
                           core=core, statute=level == 'Law', articles=articles, pending=sorted(later))
                f.write((json.dumps(row, ensure_ascii=False, separators=(',', ':')) + '\n').encode())
    # Avoid interpreting the end of 中央銀行法 as a reference to 銀行法.
    f.write((json.dumps(sorted(titles), ensure_ascii=False) + '\n').encode())
    f.write((json.dumps(sorted((n, c) for n, c in retired.items() if n not in active), ensure_ascii=False) + '\n').encode())
(out / 'sources.json').write_text(json.dumps(metadata, indent=2) + '\n')
