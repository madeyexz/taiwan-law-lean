"""Freeze comparison editions from MOJ. Only structured editions support paragraph checks."""
import gzip
import html
import json
import re
import sys
from pathlib import Path
from urllib.request import urlopen

from statutes import art_key

editions = '''G0330010:20170614 G0340001:20200513 G0340003:20240103 G0340004:20180629
G0340051:20180629 G0340072:20210120 G0340073:20170613 G0340080:20170614 G0340087:20180629
G0340095:20171206 G0340096:20150701 G0340097:20140113 G0340102:20140604 G0340106:20070523
G0340108:20021211 G0340110:20161109 G0340115:20170510 G0340142:20161228 G0350005:20220916
G0350027:20210127 J0040051:20230628 L0020030:20200115 P0040002:20090107 J0080001:20150701
G0340076:20171122 G0340078:20170426 G0340081:20170501 G0340082:20180716 G0340040:20170930
G0340116:20170719 G0350001:20170118 G0350002:20171228 G0350029:20130619'''

history = []
for edition in editions.split():
    code, date = edition.split(':')
    url = f'https://law.moj.gov.tw/LawClass/LawOldVer.aspx?pcode={code}&lnndate={date}&lser=001'
    raw = ((Path(sys.argv[1]) / f'{edition}.html').read_bytes() if len(sys.argv) > 1
           else urlopen(url, timeout=30).read())
    page = raw.decode('utf-8-sig')
    roc = f'民國 {int(date[:4])-1911} 年 {date[4:6]} 月 {date[6:]} 日'
    assert roc in page and f'pcode={code}' in page, url
    structured = 'class="law-article"' in page
    articles = []
    for row in page.split('<div class="col-no">')[1:]:
        label, body = row.split('</div>', 1)
        key = art_key(label)
        if not key:
            continue
        if structured:
            body = body.split('</div>\n</div></div>', 1)[0]
            parts = re.findall(r'<div class="line-[^"]*">(.*?)</div>', body, re.S)
            text = '\n'.join(parts)
        else:
            text = body.split('text-pre">', 1)[1].split('</div>', 1)[0].replace('\n', '')
        text = html.unescape(re.sub('<[^>]+>', '', text)).replace('\r', '').strip()
        assert text, (edition, label)
        articles.append([key, text])
    assert articles and len(articles) == len(set(k for k, _ in articles)), edition
    history.append(dict(code=code, date=date, url=url, structured=structured, articles=articles))

with Path('data/tax/history.jsonl.gz').open('wb') as f, gzip.GzipFile(fileobj=f, mode='wb', mtime=0) as z:
    for law in history:
        z.write((json.dumps(law, ensure_ascii=False, separators=(',', ':')) + '\n').encode())
