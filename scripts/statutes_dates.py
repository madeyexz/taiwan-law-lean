"""Date the reference faults in data/statutes/faults.json from the amendment history (沿革) that the
Laws & Regulations Database prints in its open data (the LawHistories field of ChLaw.json and ChOrder.json).

usage: python3 scripts/statutes_dates.py ChLaw.json ChOrder.json data/statutes/faults.json \
           data/statutes/reviews.json data/statutes/dates.json [SAMPLE]

For each confirmed fault whose target ended or is missing, it gives two dates, both read from the history text only:
written, the last entry that set the words of the citing article (or wrote the whole law), and ended, the entry that
repealed the cited law or deleted the cited article (for a missing paragraph or item, the last entry that set the cited
article). No old version of any law is read, so the words are never compared with an earlier text. Dates are the
promulgation days the entries print; the effective day is kept where an entry states one. SAMPLE (default all) draws
that many rows with random.Random(20261216). Reads no network.
"""
import json, random, re, sys

KINDS = ['mentions-repealed-law', 'repealed-law', 'deleted-article', 'no-article', 'no-paragraph', 'no-item', 'no-subitem']
NUM = r'[〇零一二三四五六七八九十百\d]+'
DATE = re.compile(rf'(?:中華民國)?({NUM})年({NUM})月({NUM})日')
DIGIT = dict(zip('〇零一二三四五六七八九', [0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9]))
BASIS = '日期取自沿革文字，未讀舊版條文核對字句 / dates from the history text; no old version was read to check the words'


def cn(s):
    if s.isdigit():
        return int(s)
    if '十' not in s and '百' not in s:
        return int(''.join(str(DIGIT[ch]) for ch in s))  # the register sometimes writes 一零九 for 一百零九
    n = cur = 0
    for ch in s:
        if ch == '百':
            n, cur = n + (cur or 1) * 100, 0
        elif ch == '十':
            n, cur = n + (cur or 1) * 10, 0
        else:
            cur = DIGIT[ch]
    return n + cur


def day(m):
    return f'{cn(m.group(1)) + 1911:04d}-{cn(m.group(2)):02d}-{cn(m.group(3)):02d}'


def key(label):
    m = re.search(r'([\d]+(?:-[\d]+)?)', label.replace('‑', '-'))
    return m.group(1) if m else None


def expand(spec):
    out = []
    for part in re.split(r'[、，,及]', spec):
        if not part:
            continue
        r = re.split(r'[～~至]', part)
        if len(r) == 2 and r[0] and r[1]:
            a, b = r[0].split('-'), r[1].split('-')
            if len(a) == 1 and len(b) == 1:
                out += [str(i) for i in range(int(a[0]), int(b[0]) + 1)]
            elif a[0] == b[0] and len(b) == 2:
                lo = int(a[1]) if len(a) == 2 else 1
                out += ([a[0]] if len(a) == 1 else []) + [f'{a[0]}-{i}' for i in range(lo, int(b[1]) + 1)]
            else:
                out += [r[0], r[1]]
        else:
            out.append(part)
    return out


def arts(text, paras=None):
    """The articles a text names. With paras, an article named with a paragraph (第 5 條第 2 項) goes into paras
    as (article, paragraph) instead."""
    found = []
    for m in re.finditer(r'第?(\d[\d\-～~、，,及至]*)條(?:第(\d+)項)?', text):
        if paras is not None and m.group(2):
            paras.update((a, int(m.group(2))) for a in expand(m.group(1).strip('-')))
        else:
            found += expand(m.group(1).strip('-'))
    return found


def effective(body, promulgated, art=None):
    on = rf'[自於](?:中華民國)?({NUM})年({NUM})月({NUM})日(?:起)?(?:施行|實施|廢止)'
    exc = re.search(rf'除(.*?){on}外', body)
    if exc:
        if art in arts(exc.group(1)):
            return day(re.search(on, exc.group(0))), 'stated'
        body = body[exc.end():]
    exc = re.search(r'除(.*?)由[^，；]*?定之外', body)
    if exc:
        if art in arts(exc.group(1)):
            return None, 'set by order'
        body = body[exc.end():]
    if re.search(r'由行政院|以命令定之|另定之', body):
        return None, 'set by order'
    m = re.search(on, body)
    if m:
        return day(m), 'stated'
    if re.search(r'自(?:公布|發布)日(?:起)?(?:施行|實施)|(?:公布|發布)(?:施行|實施)', body):
        return promulgated, 'stated'
    if re.search(r'自(?:公布|發布)', body):
        return None, 'relative'
    return None, 'not stated'


def events(history):
    entries, cur = [], None
    for line in history.replace('\r', '').split('\n'):
        m = re.match(r'\s*\d+\.\s*(.*)', line)
        if m:
            cur = [m.group(1)]
            entries.append(cur)
        elif cur is None:
            cur = [line]
            entries.append(cur)
        else:
            cur.append(line.strip())
    out = []
    for e in entries:
        text = re.sub(r'\s+', '', ''.join(e))
        cuts = [0] + [m.start() for m in re.finditer('中華民國', text) if m.start() and text[m.start() - 1] not in '自於']
        primary = None
        for a, b in zip(cuts, cuts[1:] + [len(text)]):
            seg = text[a:b]
            m = DATE.search(seg)
            if not m:
                continue
            body = seg[m.end():]
            if not re.search(r'公布|制定|訂定|全文|廢止|(?:修正|增訂|刪除)(?:發布|公布|第|\d|名稱)', body):
                # not a text: an order that only sets the day a text takes effect, or a notice moving a power
                owner = primary or (out[-1] if out else None)
                if owner is not None and '施行' in body and (re.search('[自於]', body) or re.fullmatch('起?施行', body)):
                    owner['commencements'].append({'body': body, 'day': day(m) if re.fullmatch('起?施行', body) else None,
                                                   'same_entry': owner is primary, 'text': seg, 'date': day(m)})
                continue
            ev = {'date': day(m), 'text': seg, 'set': set(), 'deleted': set(), 'deleted_paras': set(), 'full': False,
                  'bare': False, 'repealed': False, 'commencements': []}
            primary = primary or ev
            parts = re.split(r'(?=修正|增訂|刪除|廢止)', body)
            head, rest = parts[0], parts[1:]
            if re.search('制定|訂定', head) or '全文' in head or (not rest and re.search('公布|發布', head)):
                ev['full'] = True
            for p in rest:
                nums = arts(p)
                if p.startswith('廢止'):
                    if not nums:
                        ev['repealed'] = True
                elif '全文' in p:
                    ev['full'] = True
                elif p.startswith('刪除'):
                    ev['deleted'].update(arts(p, ev['deleted_paras']))
                elif nums:
                    ev['set'].update(nums)
                elif p.startswith('修正') and not re.search('名稱|表|附件|[編章節目]名?', p):
                    ev['bare'] = True
            if re.search('公布廢止|發布廢止|令廢止', body):
                ev['repealed'] = True
            x = re.search(rf'(?:期間|期限)[於至](?:中華民國)?({NUM})年({NUM})月({NUM})日(?:屆滿|期滿)', body)
            if ev['repealed'] and x:
                ev['expired_on'] = day(x)
            if ev['set'] or ev['deleted'] or ev['deleted_paras'] or ev['full'] or ev['repealed']:
                ev['bare'] = False
            ev['body'] = body
            out.append(ev)
    return out


def eff_for(ev, k):
    """The day the entry's text took effect for article k: stated in the entry, or, where the entry leaves it to an
    order (由行政院定之), by a later order. An order that names articles applies only to those."""
    v, how = effective(ev['body'], ev['date'], k)
    if how == 'stated' or how == 'relative':
        return v
    for c in ev['commencements']:
        if how == 'not stated' and not (c['same_entry'] and c['day']):
            continue  # an entry can group an unrelated order (香港澳門關係條例 entry 2: the Macau part, 1999)
        if c['day']:
            return c['day']
        body = re.sub(r'除.*?外', '', c['body'])
        named = arts(body)
        if named and k not in named:
            continue
        if re.search('[自於]即日', c['body']):
            return c['date']
        v2, how2 = effective(c['body'], None, k)
        if v2:
            return v2
    return None


def last_set(evs, k):
    for ev in reversed(evs):
        if k in ev['set'] or ev['full']:
            return ev, None
        if ev['bare']:
            return None, 'bare'
    return None, 'none'


def load(paths):
    laws = {}
    for p in paths:
        data = json.loads(open(p, encoding='utf-8-sig').read())
        for l in data['Laws']:
            laws[re.search(r'pcode=(\w+)', l['LawURL']).group(1)] = l
        stamp = data['UpdateDate']
    return laws, stamp


def cite(ev):
    return ev['text'][:240]


def date_row(r, laws):
    src, tgt = laws[r['pcode']], laws[r['target_pcode']]
    sev, tev = events(src['LawHistories']), events(tgt['LawHistories'])
    ak, tk = key(r['art']), key(r['tart']) if r.get('tart') else None
    out = {'basis': BASIS}
    text = re.sub(r'\s', '', next((a['ArticleContent'] for a in src['LawArticles']
                                    if a['ArticleType'] == 'A' and key(a['ArticleNo']) == ak), ''))
    out['quote_in_text'] = re.sub(r'\s', '', r.get('quote', '')) in text if r.get('quote') else None
    s, why_s = last_set(sev, ak)
    form = None
    if r['kind'] in ('repealed-law', 'mentions-repealed-law'):
        e = next((ev for ev in reversed(tev) if ev['repealed']), None)
        why_e = None if e else ('沿革未載廢止', 'the history names no repeal')
    elif r['kind'] in ('deleted-article', 'no-article'):
        e = next((ev for ev in reversed(tev) if tk in ev['deleted']), None)
        why_e = None if e else (f'沿革未載刪除第 {tk} 條；可能因全文修正而不存在，未讀舊版',
                                f'no entry deletes article {tk}; a full rewrite may have removed it, and no old version was read')
    else:
        e = next((ev for ev in reversed(tev) if r['kind'] == 'no-paragraph' and (tk, r.get('tpara')) in ev['deleted_paras']), None)
        form, _ = last_set(tev, tk)
        why_e = None if e else (
            f'沿革不載項款之刪除，故無終止日；第 {tk} 條現行文字始自 {form["date"]}，未讀舊版，不知此前是否有該項款' if form else
            f'沿革不載項款之刪除，故無終止日；亦未指明第 {tk} 條最後修正',
            f'the history names no deletion of a paragraph or item, so there is no end; article {tk} has had its present text since {form["date"]}, and no old version was read to show whether it had one before' if form else
            f'the history names no deletion of a paragraph or item, so there is no end, and no entry names the last change to article {tk}')
    for name, ev, k in (('written', s, ak), ('ended', e, tk)):
        out[name] = ev['date'] if ev else None
        out[name + '_effective'] = eff_for(ev, k) if ev else None
        out[name + '_by'] = cite(ev) if ev else None
    out['written_is'] = None if not s else 'exact' if s['full'] else 'upper-bound'
    if e and e.get('expired_on'):
        out['expired_on'] = e['expired_on']
    if r['kind'] in ('no-paragraph', 'no-item', 'no-subitem'):
        out['target_text_since'] = form['date'] if form else None
        out['target_text_since_by'] = cite(form) if form else None
    if not s:
        out['timing'] = 'undetermined'
        out['reason'], out['reason_en'] = (
            (f'沿革有一筆修正未列條號，無法確定第 {ak} 條何時取得現行文字', f'an entry amends the law without naming articles, so the day article {ak} took its words is unknown')
            if why_s == 'bare' else
            (f'沿革未載第 {ak} 條之制定或修正', f'no entry names article {ak} or writes the whole law'))
        return out
    if not e:
        out['timing'] = 'undetermined'
        out['reason'], out['reason_en'] = why_e
        return out
    se, ee = out['written_effective'], out['ended_effective']
    if se and ee and (se > ee) != (s['date'] > e['date']):
        out['timing'] = 'undetermined'
        out['reason'], out['reason_en'] = ('公布日與施行日先後不一致', 'promulgation and effective days give a different order')
        return out
    end = e.get('expired_on') or e['date']
    if end <= s['date'] and not s['full']:
        out['timing'] = 'undetermined'
        out['reason'], out['reason_en'] = (
            f'引用文字最遲自 {s["date"]} 起即在條文中，可能更早；未讀舊版，不知是否早於 {end}',
            f'the citing words stood in the article on or before {s["date"]}, perhaps long before; no old version was read to show whether they predate {end}')
        return out
    out['timing'] = 'after' if end > s['date'] else 'before' if end < s['date'] else 'same-day'
    out['reason'], out['reason_en'] = {
        'after': ('引用文字公布在先，被引法規或條文其後廢止、刪除', 'the citing words came first; the cited law or article ended later'),
        'before': ('被引法規或條文廢止、刪除在先，其後才隨全文公布引用文字', 'the cited law or article ended before the citing words were promulgated with the whole text'),
        'same-day': ('被引法規或條文與引用文字同日公布廢止、刪除', 'the cited law or article ended on the day the citing words were promulgated with the whole text'),
    }[out['timing']]
    return out


def main():
    law, order, faults, reviews, dest = sys.argv[1:6]
    n = int(sys.argv[6]) if len(sys.argv) > 6 else None
    laws, stamp = load([law, order])
    rv = json.load(open(reviews, encoding='utf-8'))
    pool = [r for r in json.load(open(faults, encoding='utf-8'))
            if r['kind'] in KINDS and rv[r['id']]['verdict'] == 'confirmed']
    rows = [pool[i] for i in sorted(random.Random(20261216).sample(range(len(pool)), n))] if n else pool
    out = {r['id']: date_row(r, laws) for r in rows}
    out['_source'] = {
        'attribution': '資料來源：全國法規資料庫（法務部），政府資料開放授權條款-第1版 / Source: Laws & Regulations Database (Ministry of Justice), Open Government Data License, version 1.0',
        'database': stamp, 'files': ['https://law.moj.gov.tw/api/ch/law/json', 'https://law.moj.gov.tw/api/ch/order/json'],
        'field': 'LawHistories (沿革內容)', 'basis': BASIS,
        'written_is': 'exact：引用文字隨全文制定或修正公布；upper-bound：最後列出該條之修正，引用文字可能更早 / exact: the citing words were promulgated with the whole text; upper-bound: the last amendment that names the article, so the words may be older',
        'expired_on': '僅限施行期間屆滿而廢止之列：沿革所載期間屆滿之日，可能早於、同於或晚於公告廢止之日（ended）；判定 timing 時以此日為準 / only rows whose law ended when its period ran out: the day the history prints as the end of the period, which may fall before, on or after the announcement in ended; timing compares written with this day',
        'target_text_since': '項款列：被引條文現行文字之公布日，不是終止日 / paragraph and item rows: the day the cited article took its present text, not an end',
        'read_by': '程式讀取；這些列先由 AI 模型讀過，沒有律師審閱 / read by a program; an AI model read the rows and no lawyer reviewed them',
    }
    with open(dest, 'w', encoding='utf-8') as f:
        f.write(json.dumps(out, ensure_ascii=False, indent=0, sort_keys=True) + '\n')


if __name__ == '__main__':
    main()
